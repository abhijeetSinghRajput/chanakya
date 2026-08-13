#include "eval/eval_nnue.hpp"
#include "nnue/network.h"
#include "core/board.hpp"
#include "nnue/nnue_misc.h"
#include <cmath>
#include <memory>
#include <tuple>
#include <iomanip>

namespace SF = Stockfish;
namespace NNUE = Stockfish::Eval::NNUE;

static NNUE::Networks networks(
    NNUE::NetworkBig(
        NNUE::EvalFile{"nn-1c0000000000.nnue", "", ""},
        NNUE::EmbeddedNNUEType::BIG
    ),
    NNUE::NetworkSmall(
        NNUE::EvalFile{"nn-37f18f62d772.nnue", "", ""},
        NNUE::EmbeddedNNUEType::SMALL
    )
);

static std::unique_ptr<NNUE::AccumulatorCaches> caches;
static NNUE::AccumulatorStack  accumulatorStack;
static SF::Position            nnuePos;

void nnuePush()
{
    accumulatorStack.push(pendingDP);
}

void nnuePop()
{
    accumulatorStack.pop();
}

void initNNUE() {
    networks.big.load("", "nn-1c0000000000.nnue");
    networks.small.load("", "nn-37f18f62d772.nnue");
    caches = std::make_unique<NNUE::AccumulatorCaches>(networks);
}

void resetNNUEAccumulator() {
    accumulatorStack.reset(nnuePos, networks, *caches);
}


int eval_trace() {

    if (board->checkSq != SQ_NONE)
    {
        // or whatever sentinel your search treats as "don't trust this"
        std::cout << "Final evaluation: none (in check)\n";
        return VALUE_ZERO;  
    }

    // ------------------------------------------------------------
    // Stockfish simple_eval() / use_smallnet()
    // ------------------------------------------------------------
    auto simple_eval = [](const Stockfish::Position& pos,
                          Stockfish::Color c) -> int {

        return Stockfish::PawnValue
                 * (pos.count<Stockfish::PAWN>(c)
                  - pos.count<Stockfish::PAWN>(~c))
             + pos.non_pawn_material(c)
             - pos.non_pawn_material(~c);
    };

    bool smallNet =
        std::abs(simple_eval(
            nnuePos,
            nnuePos.side_to_move()
        )) > 962;


    // ------------------------------------------------------------
    // Select the same NNUE network as Stockfish
    // ------------------------------------------------------------
    auto [psqt, positional] =
        smallNet
            ? networks.small.evaluate(
                nnuePos,
                accumulatorStack,
                &caches->small
            )
            : networks.big.evaluate(
                nnuePos,
                accumulatorStack,
                &caches->big
            );


    // ------------------------------------------------------------
    // Raw NNUE evaluation
    // ------------------------------------------------------------
    auto [tracePsqt, tracePositional] =
        networks.big.evaluate(
            nnuePos,
            accumulatorStack,
            &caches->big
        );

    SF::Value rawNNUE =
        tracePsqt + tracePositional;

    SF::Value whiteRaw =
        (nnuePos.side_to_move() == SF::WHITE)
            ? rawNNUE
            : -rawNNUE;

    int nnueCp =
        Stockfish::Eval::NNUE::to_cp(
            whiteRaw,
            nnuePos
        );


    // ------------------------------------------------------------
    // Stockfish 17.1 NNUE combination
    // ------------------------------------------------------------
    int optimism = 0;

    int nnue =
        (125 * psqt + 131 * positional) / 128;


    // ------------------------------------------------------------
    // Stockfish small-net -> big-net fallback
    //
    // Important: this happens BEFORE complexity scaling.
    // ------------------------------------------------------------
    if (smallNet && std::abs(nnue) < 236) {

        std::tie(psqt, positional) =
            networks.big.evaluate(
                nnuePos,
                accumulatorStack,
                &caches->big
            );

        nnue =
            (125 * psqt + 131 * positional) / 128;

        smallNet = false;
    }


    // ------------------------------------------------------------
    // Stockfish 17.1 scaling
    // ------------------------------------------------------------
    int complexity =
        std::abs(psqt - positional);

    optimism += optimism * complexity / 468;

    nnue -= nnue * complexity / 18000;


    int material =
        535 * nnuePos.count<SF::PAWN>()
        + nnuePos.non_pawn_material();


    // ------------------------------------------------------------
    // Debug: match Stockfish evaluate.cpp
    // ------------------------------------------------------------
    std::cerr
        << "[dbg] smallNet=" << smallNet
        << " psqt=" << psqt
        << " positional=" << positional
        << " nnue=" << nnue
        << " complexity=" << complexity
        << " material=" << material
        << " fiftyMove=" << nnuePos.rule50_count()
        << std::endl;


    int finalValue =
        (nnue * (77777 + material)
         + optimism * (7777 + material))
        / 77777;


    std::cerr
        << "[dbg] finalValue(before rule50)="
        << finalValue
        << std::endl;


    // Use the adapter Position directly, same as Stockfish
    finalValue -=
        finalValue * nnuePos.rule50_count() / 212;


    std::cerr
        << "[dbg] finalValue(after rule50)="
        << finalValue
        << std::endl;


    // ------------------------------------------------------------
    // Convert final Stockfish Value to White perspective
    // ------------------------------------------------------------
    SF::Value whiteFinal =
        (nnuePos.side_to_move() == SF::WHITE)
            ? SF::Value(finalValue)
            : SF::Value(-finalValue);

    int finalCp =
        Stockfish::Eval::NNUE::to_cp(
            whiteFinal,
            nnuePos
        );


    // ------------------------------------------------------------
    // Stockfish-style output
    // ------------------------------------------------------------
    std::cout << std::fixed << std::setprecision(2);

    std::cout
        << "NNUE evaluation        "
        << std::showpos
        << std::setw(5)
        << (nnueCp / 100.0)
        << " (white side)\n";

    std::cout
        << "Final evaluation       "
        << std::showpos
        << std::setw(5)
        << (finalCp / 100.0)
        << " (white side) [with scaled NNUE, ...]\n";

    std::cout << std::noshowpos;


    // ------------------------------------------------------------
    // Return evaluation from side-to-move perspective
    // ------------------------------------------------------------
    return finalValue;
}



int evalPositionNNUE() {

    if (board->checkSq != SQ_NONE)
    {
        // or whatever sentinel your search treats as "don't trust this"
        std::cout << "Final evaluation: none (in check)\n";
        return VALUE_ZERO;  
    }

    // ------------------------------------------------------------
    // Stockfish simple_eval() / use_smallnet()
    // ------------------------------------------------------------
    auto simple_eval = [](const Stockfish::Position& pos,
                          Stockfish::Color c) -> int {

        return Stockfish::PawnValue
                 * (pos.count<Stockfish::PAWN>(c)
                  - pos.count<Stockfish::PAWN>(~c))
             + pos.non_pawn_material(c)
             - pos.non_pawn_material(~c);
    };

    bool smallNet =
        std::abs(simple_eval(
            nnuePos,
            nnuePos.side_to_move()
        )) > 962;


    // ------------------------------------------------------------
    // Select the same NNUE network as Stockfish
    // ------------------------------------------------------------
    auto [psqt, positional] =
        smallNet
            ? networks.small.evaluate(
                nnuePos,
                accumulatorStack,
                &caches->small
            )
            : networks.big.evaluate(
                nnuePos,
                accumulatorStack,
                &caches->big
            );


    // ------------------------------------------------------------
    // Stockfish 17.1 NNUE combination
    // ------------------------------------------------------------
    int optimism = 0;

    int nnue =
        (125 * psqt + 131 * positional) / 128;


    // ------------------------------------------------------------
    // Stockfish small-net -> big-net fallback
    //
    // Important: this happens BEFORE complexity scaling.
    // ------------------------------------------------------------
    if (smallNet && std::abs(nnue) < 236) {

        std::tie(psqt, positional) =
            networks.big.evaluate(
                nnuePos,
                accumulatorStack,
                &caches->big
            );

        nnue =
            (125 * psqt + 131 * positional) / 128;

        smallNet = false;
    }


    // ------------------------------------------------------------
    // Stockfish 17.1 scaling
    // ------------------------------------------------------------
    int complexity =
        std::abs(psqt - positional);

    optimism += optimism * complexity / 468;

    nnue -= nnue * complexity / 18000;


    int material =
        535 * nnuePos.count<SF::PAWN>()
        + nnuePos.non_pawn_material();


    // ------------------------------------------------------------
    // Debug: match Stockfish evaluate.cpp
    // ------------------------------------------------------------
    int finalValue =
        (nnue * (77777 + material)
         + optimism * (7777 + material))
        / 77777;

    // Use the adapter Position directly, same as Stockfish
    finalValue -=
        finalValue * nnuePos.rule50_count() / 212;


    // ------------------------------------------------------------
    // Return evaluation from side-to-move perspective
    // ------------------------------------------------------------
    return finalValue;
}
















