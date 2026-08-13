Chanakya
// ===== /src/bitboard.h =====
// src/bitboard.h  (the stub, NOT your core/bitboard.hpp)
#pragma once
#include <cstdint>
#include "types.h"

namespace Stockfish {
using Bitboard = uint64_t;

inline Square pop_lsb(Bitboard& b) {
    Square s = (Square)__builtin_ctzll(b);
    b &= b - 1;
    return s;
}
}
// ===== /src/core/bitboard.cpp =====
#include "core/defs.hpp"
#include "core/bitboard.hpp"
#include <iomanip>
#include <random>
#include <iostream>

U64 randomU64()
{
    static std::random_device rd;                                 // Seed
    static std::mt19937_64 gen(rd());                             // Mersenne Twister engine
    static std::uniform_int_distribution<U64> dis(0, UINT64_MAX); // Uniform distribution

    return dis(gen);
}
U64 random_64_fewbits()
{
    return randomU64() & randomU64() & randomU64();
}

// ==========================================================
// ======================= constructor ======================
// ==========================================================

U64 Bitboard::rookLookupTable[64][4096] = {};
U64 Bitboard::bishopLookupTable[64][4096] = {};
U64 Bitboard::fileMasks[8] = {};
U64 Bitboard::rankMasks[8] = {};
U64 Bitboard::isolatedPawnMask[64] = {};
U64 Bitboard::passedPawnMask[2][64] = {};
std::vector<U64> Bitboard::rookBlockers[64];
std::vector<U64> Bitboard::bishopBlockers[64];

// ==========================================================
// ======================= constructor ======================
// ==========================================================

Bitboard *bitboard = new Bitboard;

Bitboard::Bitboard()
{
    for (int i = 0; i < 13; ++i)
    {
        pieces[i] = 0ULL;
    }
    occupied[WHITE] = 0ULL;
    occupied[BLACK] = 0ULL;

    initMasks();
    init_attackMasks();

    generateBlockersFor(rookAttacks, rookBlockers);
    generateBlockersFor(bishopAttacks, bishopBlockers);
}

// ==========================================================
// ===================== helper functions ===================
// ==========================================================

void Bitboard::clearBit(int piece, int sq)
{
    U64 bit = 1ULL << sq;
    pieces[piece] &= ~bit;
    occupied[PIECE_COLOR[piece]] &= ~bit;
}
void Bitboard::setBit(U64 &bitBoard, int sq)
{
    bitBoard |= (1ULL << sq);
}
void Bitboard::setBit(int piece, int sq)
{
    U64 bit = 1ULL << sq;
    pieces[piece] |= bit;
    occupied[PIECE_COLOR[piece]] |= bit;
}
int Bitboard::getPieceCount(int piece)
{
    return __builtin_popcountll(pieces[piece]);
}
void Bitboard::movePiece(int piece, int fromSq, int toSq)
{
    // Dropped the "is this piece actually on fromSq" guard that used to
    // sit here: it's a defensive check against a state move generation
    // should never produce, and this function runs on every make/unmake
    // of every move in the tree. Trust the invariant; if it's ever
    // violated, perft will tell you loudly instead of this silently
    // no-op'ing.
    U64 mask = (1ULL << fromSq) | (1ULL << toSq);
    pieces[piece] ^= mask;
    occupied[PIECE_COLOR[piece]] ^= mask;
}

void Bitboard::print(int piece)
{
    U64 bitBoard = pieces[piece];
    printf("bitMask for piece \033[32m%s\033[0m\n", PIECE_NAME[piece]);
    std::cout << "0x" << std::hex << bitboard << std::dec << std::endl;
    for (int rank = RANK_8; rank >= RANK_1; --rank)
    {
        std::cout << rank + 1 << "   ";
        for (int file = FILE_A; file <= FILE_H; ++file)
        {
            int sq = rank * 8 + file;
            std::cout << ((bitBoard & (1ULL << sq)) ? "\033[32m1\033[0m" : "\033[90m.\033[0m") << " ";
        }
        std::cout << std::endl;
    }
    std::cout<<"    ";
    for (char file = 'a'; file <= 'h'; ++file)
    {
        std::cout << file << " ";
    }
    std::cout << std::endl
              << std::endl;
}
void Bitboard::print(U64 bitBoard)
{
    std::cout << "0x" << std::hex << bitBoard << std::dec << std::endl;
    for (int rank = RANK_8; rank >= RANK_1; --rank)
    {
        std::cout << rank + 1 << "   ";
        for (int file = FILE_A; file <= FILE_H; ++file)
        {
            int sq = rank * 8 + file;
            std::cout << ((bitBoard & (1ULL << sq)) ? "\033[32m1\033[0m" : "\033[90m.\033[0m") << " ";
        }
        std::cout << std::endl;
    }
    std::cout<<"    ";
    for (char file = 'a'; file <= 'h'; ++file)
    {
        std::cout << file << " ";
    }
    std::cout << std::endl
              << std::endl;
}

// ex key = (blokerBitboard * rookmagic[sq]) >> rookShifts[sq];
// call this function for each different 64 squares
/**
 * @param sq square for which you want to get magic number.
 * @param blockerBitboards all the possible blockerBitboards of 'sq' you are giving.
 * @param ortho true for rook : false for bishop
 * @return magic number if found
 */
U64 Bitboard::findMagic(int sq, const std::vector<U64> &blockerBitboards, bool ortho)
{
    std::vector<U64> attacksBitboards(blockerBitboards.size());
    U64 used[4096];
    U64 attackMask = ortho ? rookAttacks[sq] : bishopAttacks[sq];
    bool fail = false;

    // Generate attack bitboards for each blocker
    for (size_t i = 0; i < blockerBitboards.size(); ++i)
    {
        attacksBitboards[i] = legalMoveBitboardFromBlockers(sq, blockerBitboards[i], ortho);
    }

    // Try finding a suitable magic number
    for (int i = 0; i < 100000000; ++i)
    {
        U64 magic = random_64_fewbits();
        if (__builtin_popcountll((attackMask * magic) & 0xFF00000000000000ULL) < 6)
        {
            continue;
        }

        // Clear used array
        for (int i = 0; i < 4096; ++i)
        {
            used[i] = 0;
        }
        fail = false;

        for (size_t j = 0; j < blockerBitboards.size(); ++j)
        {
            int index = (blockerBitboards[j] * magic) >> (64 - 12); // Adjust shift for your table size
            if (used[index] == 0)
            {
                used[index] = attacksBitboards[j];
            }
            else if (used[index] != attacksBitboards[j])
            {
                fail = true;
                break;
            }
        }

        if (!fail)
        {
            return magic;
        }
    }

    // If no suitable magic number found, return 0
    return 0;
}

U64 Bitboard::getPieces(int side)
{
    if (side == WHITE)
    {
        return occupied[WHITE];
    }
    if (side == BLACK)
    {
        return occupied[BLACK];
    }
    return occupied[WHITE] | occupied[BLACK];
}

// ==========================================================
// ============ function to initialize the makes ============
// ==========================================================

void Bitboard::initMasks()
{
    init_fileMasks();
    init_rankMasks();
    init_isolatedPawnMask();
    init_passedPawnMask();
}

void Bitboard::init_fileMasks()
{
    for (int file = FILE_A; file <= FILE_H; ++file)
    {
        for (int rank = RANK_1; rank <= RANK_8; ++rank)
        {
            fileMasks[file] |= (1ULL << file) << (8 * rank);
        }
    }
}

void Bitboard::init_rankMasks()
{
    for (int rank = RANK_1; rank <= RANK_8; ++rank)
    {
        rankMasks[rank] |= 255ULL << (rank * 8);
    }
}
void Bitboard::init_isolatedPawnMask()
{
    for (int sq = 0; sq < 64; sq++)
    {
        int file = fileOf(sq);
        if (file > FILE_A)
        {
            isolatedPawnMask[sq] |= fileMasks[file - 1];
        }
        if (file < FILE_H)
        {
            isolatedPawnMask[sq] |= fileMasks[file + 1];
        }
    }
}

void Bitboard::init_passedPawnMask()
{
    for (int i = 0; i < 2; ++i)
    {

        for (int sq = 0; sq < 64; sq++)
        {
            int file = fileOf(sq);
            int rank = rankOf(sq);

            passedPawnMask[i][sq] |= fileMasks[file];
            if (file > FILE_A)
            {
                passedPawnMask[i][sq] |= fileMasks[file - 1];
            }
            if (file < FILE_H)
            {
                passedPawnMask[i][sq] |= fileMasks[file + 1];
            }
            if (i == WHITE)
            {
                while (rank >= RANK_1)
                {
                    passedPawnMask[i][sq] &= ~rankMasks[rank--];
                }
            }
            else
            {
                while (rank <= RANK_8)
                {
                    passedPawnMask[i][sq] &= ~rankMasks[rank++];
                }
            }
        }
    }
}

// ==========================================================
// ============= function to initialize Blockers ============
// ==========================================================

void Bitboard::generateBlockersFor(U64 (&attackMasks)[64], std::vector<U64> (&storage)[64])
{
    for (int i = 0; i < 64; ++i)
    {
        U64 bit = attackMasks[i];
        generateBlockerBoards(bit, storage[i]);
    }
}

void Bitboard::generateBlockerBoards(U64 bitBoard, std::vector<U64> &blockerBoards)
{
    std::vector<int> setBitIndices;
    while (bitBoard)
    {
        setBitIndices.push_back(__builtin_ctzll(bitBoard)); // store the least significant set bit
        bitBoard &= (bitBoard - 1);                         // Remove the least significant set bit
    }

    int setBitCount = setBitIndices.size();
    int totalCombinations = 1 << setBitCount; // 2 ^ n
    blockerBoards.resize(totalCombinations, 0ULL);

    for (int i = 0; i < totalCombinations; ++i)
    {
        // for each bit of i, shift bits correcponding to bitBoard's setBitIndices
        for (int j = 0; j < setBitCount; ++j)
        {
            U64 bit = (i >> j) & 1;
            blockerBoards[i] |= bit << setBitIndices[j];
        }
    }
}

// ==========================================================
// ============== functions that needs board ref =============
// ==========================================================

void Bitboard::initBoard(Board *board)
{
    this->board = board;
    init_pieces();

    init_rookLookupTable();
    init_bishopLookupTable();
}

void Bitboard::init_attackMasks()
{
    for (int sq = SQ_A1; sq <= SQ_H8; sq++)
    {
        Board::pieces[sq] = PIECE_EMPTY;
    }

    init_pawnAttacks();
    init_kingAttacks();
    init_knighAttack();
    init_rookAttacks();
    init_bishopAttacks();
}

void Bitboard::init_pieces()
{
    for (int i = 0; i < 13; ++i)
    {
        pieces[i] = 0ULL;
    }
    occupied[WHITE] = 0ULL;
    occupied[BLACK] = 0ULL;

    for (int rank = RANK_1; rank <= RANK_8; ++rank)
    {
        for (int file = FILE_A; file <= FILE_H; ++file)
        {
            int sq = fileRank2Sq(file, rank);
            int piece = board->pieces[sq];
            if (piece)
            {
                setBit(piece, sq);
            }
        }
    }
}

// ============== functions to initialize LOOKUP TABLES =============

void Bitboard::init_rookLookupTable()
{
    for (int sq = 0; sq < 64; ++sq)
    {
        U64 magic = rookMagics[sq];
        for (U64 blocker : rookBlockers[sq])
        {
            int index = (blocker * magic) >> (64 - 12);
            rookLookupTable[sq][index] = legalMoveBitboardFromBlockers(sq, blocker, true);
        }
    }
}

void Bitboard::init_bishopLookupTable()
{
    for (int sq = 0; sq < 64; ++sq)
    {
        U64 magic = bishopMagics[sq];
        for (U64 blocker : bishopBlockers[sq])
        {
            int index = (blocker * magic) >> (64 - 12);
            bishopLookupTable[sq][index] = legalMoveBitboardFromBlockers(sq, blocker, false);
        }
    }
}

U64 Bitboard::legalMoveBitboardFromBlockers(int sq, U64 blockerBitboard, bool ortho)
{
    U64 bitboard = 0ULL;
    const int *df = ortho ? ROOK_DF : BISHOP_DF;
    const int *dr = ortho ? ROOK_DR : BISHOP_DR;
    int f0 = fileOf(sq), r0 = rankOf(sq);

    for (int i = 0; i < 4; ++i)
    {
        int f = f0 + df[i], r = r0 + dr[i];
        while (f >= 0 && f < 8 && r >= 0 && r < 8)
        {
            int targetSq = fileRank2Sq(f, r);
            setBit(bitboard, targetSq);
            if (blockerBitboard & (1ULL << targetSq))
                break;
            f += df[i];
            r += dr[i];
        }
    }
    return bitboard;
}

// ============== functions to initialize attacker =============

void Bitboard::init_pawnAttacks()
{
    for (int sq = 0; sq < 64; ++sq)
    {
        int f = fileOf(sq), r = rankOf(sq);
        U64 bb = 0ULL;
        if (f > FILE_A && r < RANK_8) setBit(bb, fileRank2Sq(f - 1, r + 1));
        if (f < FILE_H && r < RANK_8) setBit(bb, fileRank2Sq(f + 1, r + 1));
        pawnAttacks[WHITE][sq] = bb;

        bb = 0ULL;
        if (f > FILE_A && r > RANK_1) setBit(bb, fileRank2Sq(f - 1, r - 1));
        if (f < FILE_H && r > RANK_1) setBit(bb, fileRank2Sq(f + 1, r - 1));
        pawnAttacks[BLACK][sq] = bb;
    }
}

void Bitboard::init_kingAttacks()
{
    for (int sq = 0; sq < 64; ++sq)
    {
        int f = fileOf(sq), r = rankOf(sq);
        U64 bb = 0ULL;
        for (int i = 0; i < 8; ++i)
        {
            int nf = f + KING_DF[i], nr = r + KING_DR[i];
            if (nf >= 0 && nf < 8 && nr >= 0 && nr < 8)
                setBit(bb, fileRank2Sq(nf, nr));
        }
        kingAttacks[sq] = bb;
    }
}

void Bitboard::init_knighAttack()
{
    for (int sq = 0; sq < 64; ++sq)
    {
        int f = fileOf(sq), r = rankOf(sq);
        U64 bb = 0ULL;
        for (int i = 0; i < 8; ++i)
        {
            int nf = f + KNIGHT_DF[i], nr = r + KNIGHT_DR[i];
            if (nf >= 0 && nf < 8 && nr >= 0 && nr < 8)
                setBit(bb, fileRank2Sq(nf, nr));
        }
        knightAttacks[sq] = bb;
    }
}

void Bitboard::init_rookAttacks()
{
    for (int rank = RANK_1; rank <= RANK_8; ++rank)
    {
        for (int file = FILE_A; file <= FILE_H; ++file)
        {
            int sq = fileRank2Sq(file, rank);
            U64 bitBoard = 0ULL;

            for (int i = 0; i < 4; ++i)
            {
                int f = file + ROOK_DF[i], r = rank + ROOK_DR[i];
                while (f >= 0 && f < 8 && r >= 0 && r < 8)
                {
                    setBit(bitBoard, fileRank2Sq(f, r));
                    if (rank != RANK_8) bitBoard &= ~rankMasks[RANK_8];
                    if (rank != RANK_1) bitBoard &= ~rankMasks[RANK_1];
                    if (file != FILE_A) bitBoard &= ~fileMasks[FILE_A];
                    if (file != FILE_H) bitBoard &= ~fileMasks[FILE_H];
                    f += ROOK_DF[i];
                    r += ROOK_DR[i];
                }
            }
            rookAttacks[sq] = bitBoard;
        }
    }
}

void Bitboard::init_bishopAttacks()
{
    for (int rank = RANK_1; rank <= RANK_8; ++rank)
    {
        for (int file = FILE_A; file <= FILE_H; ++file)
        {
            int sq = fileRank2Sq(file, rank);
            U64 bitBoard = 0ULL;

            for (int i = 0; i < 4; ++i)
            {
                int f = file + BISHOP_DF[i], r = rank + BISHOP_DR[i];
                while (f >= 0 && f < 8 && r >= 0 && r < 8)
                {
                    setBit(bitBoard, fileRank2Sq(f, r));
                    if (rank != RANK_8) bitBoard &= ~rankMasks[RANK_8];
                    if (rank != RANK_1) bitBoard &= ~rankMasks[RANK_1];
                    if (file != FILE_A) bitBoard &= ~fileMasks[FILE_A];
                    if (file != FILE_H) bitBoard &= ~fileMasks[FILE_H];
                    f += BISHOP_DF[i];
                    r += BISHOP_DR[i];
                }
            }
            bishopAttacks[sq] = bitBoard;
        }
    }
}

// ==========================================================
// =============== pre computed magic numbers ===============
// ==========================================================

U64 bishopMagics[64] = {
    2253999440997636ULL,
    4903012653716226048ULL,
    864979750796656656ULL,
    9223689804573606017ULL,
    40533607827128336ULL,
    299577372120728576ULL,
    36319073592672642ULL,
    1193489111416705024ULL,
    4972541375373120016ULL,
    22946000217964576ULL,
    9017369804408064ULL,
    3388696984813568ULL,
    633602500984850ULL,
    18014982910509200ULL,
    1747683700970094752ULL,
    150997106696ULL,
    145140010793862272ULL,
    2458965397656174612ULL,
    29863011310239776ULL,
    8797192194216ULL,
    4670759777813568ULL,
    35253162883232ULL,
    234188280696938656ULL,
    4611880121018812945ULL,
    1157425173266301226ULL,
    622350107178172992ULL,
    2676266277592369729ULL,
    9250683922902554882ULL,
    9223512860276032512ULL,
    1161999141891559424ULL,
    9225677714898289537ULL,
    6197257669300996096ULL,
    585503204652123136ULL,
    624038862544443456ULL,
    281613086916618ULL,
    3379903173004288ULL,
    71606768502992ULL,
    13835077846525296706ULL,
    60948414703601026ULL,
    2960160785041410ULL,
    1190711721468114945ULL,
    232203117691904ULL,
    4646048265597371456ULL,
    6920132971833983234ULL,
    1405739018628378688ULL,
    17731810263041ULL,
    5770289833626896641ULL,
    563581347168260ULL,
    9873263690475642898ULL,
    4611686646584181764ULL,
    1137445337841741ULL,
    4899992261091393536ULL,
    9583351950742017ULL,
    2307012889862610973ULL,
    297259565815443456ULL,
    19826995167362ULL,
    5188166566236659712ULL,
    18300824511054208ULL,
    10376294709798123520ULL,
    9029279748760768ULL,
    9512447113385230912ULL,
    140738830565512ULL,
    2307540725094547536ULL,
    2883579206178964483ULL,
};
U64 rookMagics[64] = {
    108086959066380448ULL,
    9007336962131968ULL,
    13839579385616926736ULL,
    2310346695413203024ULL,
    37154971937934368ULL,
    2310347175777075266ULL,
    9270695171966632192ULL,
    648541994433397504ULL,
    9223389629485498368ULL,
    292804413244833800ULL,
    13228534924356ULL,
    9223416051750930564ULL,
    423708386069121024ULL,
    9223547960964808713ULL,
    580966688661717504ULL,
    77194669145985088ULL,
    36028968855404576ULL,
    37383530719360ULL,
    76561743832162304ULL,
    4611791597347079232ULL,
    4629735679759221012ULL,
    563035855929602ULL,
    1126467379528008ULL,
    324498868114884752ULL,
    2315202052466147872ULL,
    4611725688087777296ULL,
    2814784328433793ULL,
    1441332200800813570ULL,
    9223514973504816128ULL,
    9038294851649544ULL,
    4616263560882963200ULL,
    31669233551149124ULL,
    2594214397734289984ULL,
    4611897133258768968ULL,
    2355382622305130496ULL,
    40533498574012484ULL,
    2251825585586433ULL,
    2317664961459916832ULL,
    73482665268871689ULL,
    2936496526060945440ULL,
    1162069993523775488ULL,
    141838073790472ULL,
    576883171061665844ULL,
    2452212201562310666ULL,
    2199041736724ULL,
    148763923307316353ULL,
    27030397087006724ULL,
    9007487051276304ULL,
    4616190992530358284ULL,
    1805970939508187392ULL,
    579022633732669472ULL,
    10964294838882935297ULL,
    4828003974864974976ULL,
    40816070730195104ULL,
    9026990487119512ULL,
    576481644251185280ULL,
    9314642635405000834ULL,
    5348096498864514ULL,
    4611827039452269586ULL,
    2310384043809572930ULL,
    4755802350109720610ULL,
    360332020515111170ULL,
    5841169267563171908ULL,
    578994029245104193ULL,
};
// ===== /src/core/bitboard.hpp =====
#pragma once

#include "core/defs.hpp"
#include "core/board.hpp"
#include <vector>

extern U64 bishopMagics[64];
extern U64 rookMagics[64];

U64 randomU64();
U64 random_64_fewbits();

class Bitboard
{
private:
    Board *board;
    void initMasks();
    void init_attackMasks();
    void init_pawnAttacks();
    void init_kingAttacks();
    void init_knighAttack();
    void init_rookAttacks();
    void init_bishopAttacks();
    void init_fileMasks();
    void init_rankMasks();
    void init_isolatedPawnMask();
    void init_passedPawnMask();
    void init_pieces();
    void generateBlockerBoards(U64 bitBoard, std::vector<U64> &blockerBoards);
    void generateBlockersFor(U64 (&attackMasks)[64], std::vector<U64> (&storage)[64]);
    void init_rookLookupTable();
    void init_bishopLookupTable();
    U64 legalMoveBitboardFromBlockers(int sq, U64 blockerBitboard, bool ortho);

public:
    //static variables
    static U64 rookLookupTable[64][4096];
    static U64 bishopLookupTable[64][4096];
    static U64 fileMasks[8];
    static U64 rankMasks[8];
    static U64 isolatedPawnMask[64];
    static U64 passedPawnMask[2][64];
    static std::vector<U64> rookBlockers[64];
    static std::vector<U64> bishopBlockers[64];

    //non static variables
    U64 pieces[13];
    // Incrementally maintained per-side occupancy, kept in sync by
    // setBit/clearBit/movePiece. getPieces() used to OR together up to
    // 12 piece bitboards on every single call (every sliding-attack
    // lookup, every isUnderAttack call, every move-gen call) - now it's
    // an O(1) load (or a single OR for "both sides").
    U64 occupied[2] = {0ULL, 0ULL};
    U64 pawnAttacks[2][64] = {};
    U64 kingAttacks[64] = {};
    U64 knightAttacks[64] = {};
    U64 rookAttacks[64] = {};
    U64 bishopAttacks[64] = {};

    Bitboard();
    void initBoard(Board *board);
    void clearBit(int piece, int sq);
    void setBit(U64 &bitBoard, int sq);
    void setBit(int piece, int sq);
    int getPieceCount(int piece);
    void movePiece(int piece, int fromSq, int toSq);
    void print(int piece);
    void print(U64 bitBoard);
    U64 findMagic(int sq, const std::vector<U64> &blockerBitboards, bool ortho);
    U64 getPieces(int side);
};

inline int pop_lsb(U64& bb)
{
    int sq = __builtin_ctzll(bb);
    bb &= bb - 1;
    return sq;
}

extern Bitboard *bitboard;
// ===== /src/core/board.cpp =====
// board.cpp
#include "core/utils.hpp"
#include "core/board.hpp"
#include "core/bitboard.hpp"
#include "core/zobristKeys.hpp"
#include "search/transpositionTable.hpp"
#include <iostream>
#include <iomanip>

Board *board = new Board;
int Board::pieces[64];

Board::Board()
{
    reset();
}

void Board::pushMoveToHistory(int move)
{
    history[ply].fiftyMove = this->fiftyMove;
    history[ply].fiftyMove = this->fiftyMove;
    history[ply].positionKey = this->positionKey;
    history[ply].enPassantSq = this->enPassantSq;
    history[ply].castlePermission = this->castlePermission;
    history[ply].checkSq = this->checkSq;
    history[ply].move = move;
    ply++;
}
MoveInfo *Board::popMoveFromHistory()
{
    if (ply > 0)
    {
        MoveInfo *moveInfo = &history[--ply];
        return moveInfo;
    }
    else
    {
        std::cerr << "No moves to pop!" << std::endl;
        return nullptr;
    }
}

U64 Board::generatePositionKey()
{
    U64 hashKey = 0;
    for (int sq = SQ_A1; sq <= SQ_H8; sq++)
    {
        int piece = pieces[sq];
        if (piece != PIECE_EMPTY)
        {
            hashKey ^= pieceKeys[piece][sq];
        }
    }

    hashKey ^= castleKeys[castlePermission];

    if (side == WHITE)
        hashKey ^= sideKey;
    if (enPassantSq != SQ_NONE)
    {
        hashKey ^= pieceKeys[PIECE_EMPTY][enPassantSq];
    }
    return hashKey;
}

void Board::updateMaterial()
{
    for (int sq = SQ_A1; sq <= SQ_H8; sq++)
    {
        int piece = pieces[sq];
        if (piece != PIECE_EMPTY)
        {
            pieceCount[piece]++;
            material[PIECE_COLOR[piece]] += pieceValue[piece];
        }
    }
}

void Board::reset()
{
    if (transpositionTable) transpositionTable->clear();

    for (int i = 0; i < 1024; ++i)
    {
        history[i].fiftyMove = 0;
        history[i].positionKey = 0ULL;
        history[i].enPassantSq = SQ_NONE;
        history[i].castlePermission = 0;
        history[i].checkSq = SQ_NONE;
        history[i].move = 0;
    }

    for (int sq = SQ_A1; sq <= SQ_H8; sq++)
    {
        pieces[sq] = PIECE_EMPTY;
    }

    for (int i = 0; i < 13; ++i)
    {
        pieceCount[i] = 0;
    }
    material[WHITE] = 0;
    material[BLACK] = 0;
    side = WHITE;
    castlePermission = 0;
    fiftyMove = 0;
    checkSq = SQ_NONE;
    positionKey = 0;
    ply = 0;

}
void Board::print()
{
    int sq, piece;
    std::cout << std::endl;
    for (int rank = RANK_8; rank >= RANK_1; --rank)
    {
        std::cout << rank + 1 << "   ";
        for (int file = FILE_A; file <= FILE_H; ++file)
        {
            sq = fileRank2Sq(file, rank);
            piece = pieces[sq];
            if(board->checkSq == sq){
                printf("\033[31m%c  \033[0m", PIECE_CHAR[piece]);
            }
            else if (PIECE_COLOR[piece] == BLACK)
            {
                printf("\033[2m%c  \033[0m", PIECE_CHAR[piece]);
            }
            else
            {
                printf("%c  ", PIECE_CHAR[piece]);
            }
        }
        std::cout << std::endl;
    }
    std::cout << "\n    ";
    for (int file = FILE_A; file <= FILE_H; ++file)
    {
        std::cout << FILE_CHAR[file] << "  ";
    }
    std::cout << std::endl
              << std::endl;
    std::cout << "side : " << side << std::endl;
    std::cout << "Key: 0x" << std::hex << positionKey << std::dec << std::endl;
    std::cout << "Fen: " << getFen() << std::endl;
    std::cout << "Castle: "
              << ((castlePermission & CASTLE_WK) ? "K" : "_")
              << ((castlePermission & CASTLE_WQ) ? "Q" : "_")
              << ((castlePermission & CASTLE_BK) ? "k" : "_")
              << ((castlePermission & CASTLE_BQ) ? "q" : "_")
              << std::endl;

    if (board->checkSq != SQ_NONE)
    {
        printf("\033[31mcheck: %s\033[0m\n", SQUARE_CHAR[board->checkSq]);
    }
    if (board->enPassantSq != SQ_NONE)
    {
        printf("\033[33mEP: %s\033[0m\n", SQUARE_CHAR[board->enPassantSq]);
    }
}

void Board::parseFen(std::string &fen)
{
    reset();

    int i = 0;
    int file = FILE_A;
    int rank = RANK_8;
    int sq;
    while (fen[i] == ' ') i++; // skip white space

    while (fen[i] != ' ')
    {
        sq = fileRank2Sq(file, rank);
        if (fen[i] == '/')
        {
            --rank;
            file = FILE_A;
        }
        else if (isalpha(fen[i]))
        {
            switch (fen[i])
            {
                case 'P': pieces[sq] = PIECE_WP; break;
                case 'N': pieces[sq] = PIECE_WN; break;
                case 'B': pieces[sq] = PIECE_WB; break;
                case 'R': pieces[sq] = PIECE_WR; break;
                case 'Q': pieces[sq] = PIECE_WQ; break;
                case 'K': pieces[sq] = PIECE_WK; break;

                case 'p': pieces[sq] = PIECE_BP; break;
                case 'n': pieces[sq] = PIECE_BN; break;
                case 'b': pieces[sq] = PIECE_BB; break;
                case 'r': pieces[sq] = PIECE_BR; break;
                case 'q': pieces[sq] = PIECE_BQ; break;
                case 'k': pieces[sq] = PIECE_BK; break;

                default: return;
            }
            file++;
        }
        else
        {
            file += fen[i] - '0';
        }
        ++i;
    }
    while (fen[++i] == ' '); // skip white space
    side = (fen[i] == 'w') ? WHITE : BLACK;
    while (fen[++i] == ' '); // skip white space
    while (fen[i] != ' ')
    {
        switch (fen[i++])
        {
            case 'K': castlePermission |= CASTLE_WK; break;
            case 'Q': castlePermission |= CASTLE_WQ; break;
            case 'k': castlePermission |= CASTLE_BK; break;
            case 'q': castlePermission |= CASTLE_BQ; break;
            default: break;
        }
    }

    while (fen[++i] == ' '); // skip white space

    // enapsant
    if (fen[i] != '-')
    {
        int file = fen[i++] - 'a';
        int rank = fen[i++] - '1';
        enPassantSq = fileRank2Sq(file, rank);
    }
    else
    {
        enPassantSq = SQ_NONE;
        ++i;
    }

    // halfmove clock (fifty-move rule counter). Optional field — many
    // FENs (especially shortened ones used by puzzle sets, GUIs, etc.)
    // omit it entirely, so bail out to the fiftyMove=0 that reset()
    // already set if there's nothing left to parse.
    fiftyMove = 0;
    if (i < (int)fen.size())
    {
        while (i < (int)fen.size() && fen[i] == ' ') ++i;
        while (i < (int)fen.size() && isdigit(fen[i]))
        {
            fiftyMove = fiftyMove * 10 + (fen[i] - '0');
            ++i;
        }
    }

    // Fullmove number follows but isn't stored on Board — ply is
    // derived from moves actually played after this position is set,
    // not from the FEN's fullmove field, so it's intentionally
    // discarded here.

    updateMaterial();
    bitboard->initBoard(this);

    // is in check
    int kingOnSq = __builtin_ctzll(bitboard->pieces[Kings[side]]);
    board->checkSq = isUnderAttack(kingOnSq, board->side ^ 1) ? kingOnSq : SQ_NONE;

    // generate a uniqe position key
    positionKey = generatePositionKey();
}

std::string Board::getFen()
{
    std::string fen;
    int emptySq = 0, sq;
    int piece;

    for (int rank = RANK_8; rank >= RANK_1; --rank)
    {
        emptySq = 0;
        for (int file = FILE_A; file <= FILE_H; ++file)
        {
            sq = fileRank2Sq(file, rank);
            piece = pieces[sq];
            if (piece == PIECE_EMPTY)
            {
                emptySq++;
            }
            else
            {
                if (emptySq)
                {
                    fen += std::to_string(emptySq);
                    emptySq = 0;
                }
                fen += PIECE_CHAR[piece];
            }
        }
        if (emptySq)
        {
            fen += std::to_string(emptySq);
        }
        if (rank != RANK_1)
        {
            fen += '/';
        }
    }

    fen += ' ';
    fen += (side == WHITE) ? 'w' : 'b';
    fen += ' ';

    if (castlePermission)
    {
        if (castlePermission & CASTLE_WK) fen += 'K';
        if (castlePermission & CASTLE_WQ) fen += 'Q';
        if (castlePermission & CASTLE_BK) fen += 'k';
        if (castlePermission & CASTLE_BQ) fen += 'q';
    }
    else
    {
        fen += '-';
    }

    fen += ' ';
    if (enPassantSq != SQ_NONE)
    {
        fen += SQUARE_CHAR[enPassantSq];
    }
    else
    {
        fen += '-';
    }

    fen += ' ';
    fen += std::to_string(fiftyMove);
    fen += ' ';
    fen += std::to_string(1 + (ply - (side == BLACK)) / 2);

    return fen;
}

// ===== /src/core/board.hpp =====
// board.hpp
#pragma once

#include <string>
#include "core/defs.hpp"

class Board
{
    U64 generatePositionKey();
    void updateMaterial();

public:
    static int pieces[64];
    int side = WHITE;
    int castlePermission = 0;
    int fiftyMove = 0;
    int enPassantSq = SQ_NONE;
    int checkSq = SQ_NONE;
    int ply = 0;

    int pieceCount[13];
    int material[2];
    U64 positionKey = 0;
    MoveInfo history[1024];

    Board();
    void pushMoveToHistory(int move);
    MoveInfo *popMoveFromHistory();

    void parseFen(std::string &fen);
    std::string getFen();
    void print();
    void reset();
};

extern Board* board;

// ===== /src/core/defs.cpp =====
// defs.cpp
#include "core/defs.hpp"
#include "core/move.hpp"
#include <chrono>

// Initialize global variables
std::string START_FEN = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1";

const char* PIECE_ICON[] = {
    ".",
    u8"♙", u8"♘", u8"♗", u8"♖", u8"♕", u8"♔",
    u8"♟", u8"♞", u8"♝", u8"♜", u8"♛", u8"♚"
};
const char PIECE_CHAR[] = ".PNBRQKpnbrqk";
const char PIECE_TYPE[] = ".pnbrqkpnbrqk";
const char FILE_CHAR[] = "abcdefgh";
const int  PIECE_COLOR[] = {
    2,
    WHITE, WHITE, WHITE, WHITE, WHITE, WHITE,
    BLACK, BLACK, BLACK, BLACK, BLACK, BLACK,
};
const char *SQUARE_CHAR[] = {
    "a1", "b1", "c1", "d1", "e1", "f1", "g1", "h1",
    "a2", "b2", "c2", "d2", "e2", "f2", "g2", "h2",
    "a3", "b3", "c3", "d3", "e3", "f3", "g3", "h3",
    "a4", "b4", "c4", "d4", "e4", "f4", "g4", "h4",
    "a5", "b5", "c5", "d5", "e5", "f5", "g5", "h5",
    "a6", "b6", "c6", "d6", "e6", "f6", "g6", "h6",
    "a7", "b7", "c7", "d7", "e7", "f7", "g7", "h7",
    "a8", "b8", "c8", "d8", "e8", "f8", "g8", "h8",
};
const char *PIECE_NAME[] = {
    ".",
    "wp", "wn", "wb", "wr", "wq", "wk",
    "bp", "bn", "bb", "br", "bq", "bk"
};

const int pieceValue[13] = {
    VALUE_ZERO,      // empty
    PAWN_VALUE,      // wp
    KNIGHT_VALUE,    // wn  (approx 3.2 pawns)
    BISHOP_VALUE,    // wb  (approx 3.3 pawns)
    ROOK_VALUE,      // wr  (5 pawns)
    QUEEN_VALUE,     // wq  (9 pawns)
    KING_VALUE,      // wk  (king has no material value)
    
    PAWN_VALUE,      // bp
    KNIGHT_VALUE,    // bn
    BISHOP_VALUE,    // bb
    ROOK_VALUE,      // br
    QUEEN_VALUE,     // bq
    KING_VALUE       // bk
};


const int Kings[] = {PIECE_WK, PIECE_BK};  

const int CASTLE_PERMISSION[64] = {
    13, 15, 15, 15, 12, 15, 15, 14,   // rank 1: a1..h1
    15, 15, 15, 15, 15, 15, 15, 15,   // rank 2
    15, 15, 15, 15, 15, 15, 15, 15,   // rank 3
    15, 15, 15, 15, 15, 15, 15, 15,   // rank 4
    15, 15, 15, 15, 15, 15, 15, 15,   // rank 5
    15, 15, 15, 15, 15, 15, 15, 15,   // rank 6
    15, 15, 15, 15, 15, 15, 15, 15,   // rank 7
     7, 15, 15, 15,  3, 15, 15, 11,   // rank 8: a8..h8
};

const int MIRROR_64[] = {
    56	,	57	,	58	,	59	,	60	,	61	,	62	,	63	,
    48	,	49	,	50	,	51	,	52	,	53	,	54	,	55	,
    40	,	41	,	42	,	43	,	44	,	45	,	46	,	47	,
    32	,	33	,	34	,	35	,	36	,	37	,	38	,	39	,
    24	,	25	,	26	,	27	,	28	,	29	,	30	,	31	,
    16	,	17	,	18	,	19	,	20	,	21	,	22	,	23	,
    8	,	9	,	10	,	11	,	12	,	13	,	14	,	15	,
    0	,	1	,	2	,	3	,	4	,	5	,	6	,	7
};


const int ROOK_DIRECTIONS  [] = {-8, 1, 8, -1};
const int KNIGHT_DIRECTIONS[] = {15, 17, 10, 6, -15, -17, -10, -6};
const int BISHOP_DIRECTIONS[] = {-7, -9, 7, 9};
const int KING_DIRECTIONS  [] = {-8, 1, 8, -1, -7, -9, 7, 9};
const int QUEEN_DIRECTIONS [] = {-8, 1, 8, -1, -7, -9, 7, 9};

// defs.cpp — definitions
const int ROOK_DF  []  =  { 0,  1,  0, -1};
const int ROOK_DR  []  =  {-1,  0,  1,  0};
const int BISHOP_DF[]  =  {-1,  1, -1,  1};
const int BISHOP_DR[]  =  {-1, -1,  1,  1};
const int KNIGHT_DF[]  =  { 1,  2,  2,  1, -1, -2, -2, -1};
const int KNIGHT_DR[]  =  { 2,  1, -1, -2, -2, -1,  1,  2};
const int KING_DF  []  =  {-1, -1, -1,  0,  0,  1,  1,  1};
const int KING_DR  []  =  {-1,  0,  1, -1,  1, -1,  0,  1};

const int slidingPieces[2][3] = {
    { PIECE_WR, PIECE_WB, PIECE_WQ },
    { PIECE_BR, PIECE_BB, PIECE_BQ },
};
const int nonSlidingPieces[2][2] = {
    { PIECE_WN, PIECE_WK },
    { PIECE_BN, PIECE_BK },
};


std::string moveStr(int move)
{
    if (!move) return "";

    char moveStr[6];

    int from = move::getFrom(move);
    int to = move::getTo(move);

    moveStr[0] = 'a' + fileOf(from);
    moveStr[1] = '1' + rankOf(from);
    moveStr[2] = 'a' + fileOf(to);
    moveStr[3] = '1' + rankOf(to);

    switch (move::getPromotionPiece(move))
    {
        case PIECE_WQ: case PIECE_BQ:   moveStr[4] = 'q'; moveStr[5] = '\0'; break;
        case PIECE_WR: case PIECE_BR:   moveStr[4] = 'r'; moveStr[5] = '\0'; break;
        case PIECE_WB: case PIECE_BB:   moveStr[4] = 'b'; moveStr[5] = '\0'; break;
        case PIECE_WN: case PIECE_BN:   moveStr[4] = 'n'; moveStr[5] = '\0'; break;

        default:                              moveStr[4] = '\0'; break;
    }

    return std::string(moveStr);
}

long long getCurrTime() {
    // Get current time with milliseconds since epoch
    auto now = std::chrono::system_clock::now();
    auto duration = now.time_since_epoch();
    auto milliseconds = std::chrono::duration_cast<std::chrono::milliseconds>(duration).count();

    return milliseconds;
}
// ===== /src/core/defs.hpp =====
// defs.hpp
#pragma once

#include <algorithm>
#include <vector>
#include <string>
#include <algorithm>
#include <cstdint>
#include <unordered_map>


extern std::string START_FEN;

extern const char *PIECE_ICON[];
extern const char PIECE_CHAR[];
extern const char PIECE_TYPE[];
extern const char FILE_CHAR[];
extern const int PIECE_COLOR[];
extern const char *SQUARE_CHAR[];
extern const char *PIECE_NAME[];
extern const int pieceValue[];
extern const int CASTLE_PERMISSION[];
extern const int MIRROR_64[];

constexpr int MAX_DEPTH = 64;
constexpr int INFINITE = 32000;
constexpr int AB_BOUND = 30000;
constexpr int MATE = (AB_BOUND - MAX_DEPTH);  

extern const int ROOK_DIRECTIONS[];
extern const int KNIGHT_DIRECTIONS[];
extern const int BISHOP_DIRECTIONS[];
extern const int KING_DIRECTIONS[];
extern const int QUEEN_DIRECTIONS[];
extern const int Kings[];

extern const int ROOK_DF  [];
extern const int ROOK_DR  [];
extern const int BISHOP_DF[];
extern const int BISHOP_DR[];
extern const int KNIGHT_DF[];
extern const int KNIGHT_DR[];
extern const int KING_DF  [];
extern const int KING_DR  [];

extern const int MAX_DEPTH;
extern const int INFINITE;
extern const int AB_BOUND;
extern const int MATE;

extern const int slidingPieces[2][3];
extern const int nonSlidingPieces[2][2];

constexpr int VALUE_ZERO   = 0;
constexpr int PAWN_VALUE   = 208;
constexpr int KNIGHT_VALUE = 781;
constexpr int BISHOP_VALUE = 825;
constexpr int ROOK_VALUE   = 1276;
constexpr int QUEEN_VALUE  = 2538;
constexpr int KING_VALUE   = 50000;

enum
{
    PIECE_EMPTY,

    PIECE_WP, PIECE_WN, PIECE_WB, PIECE_WR, PIECE_WQ, PIECE_WK,
    PIECE_BP, PIECE_BN, PIECE_BB, PIECE_BR, PIECE_BQ, PIECE_BK
};
enum
{
    WHITE,
    BLACK,
    BOTH
};
enum {FILE_A, FILE_B, FILE_C, FILE_D, FILE_E, FILE_F, FILE_G, FILE_H};
enum {RANK_1, RANK_2, RANK_3, RANK_4, RANK_5, RANK_6, RANK_7, RANK_8};

enum MobilityPiece { MOB_ROOK = 2, MOB_KNIGHT = 3, MOB_BISHOP = 4, MOB_QUEEN = 5 };


typedef unsigned long long U64;

 enum
{
    CASTLE_WK = 0b0001,  // white kingside
    CASTLE_WQ = 0b0010,  // white queenside
    CASTLE_BK = 0b0100,  // black kingside
    CASTLE_BQ = 0b1000   // black queenside
};

enum
{
    SQ_A1, SQ_B1, SQ_C1, SQ_D1, SQ_E1, SQ_F1, SQ_G1, SQ_H1, 
    SQ_A2, SQ_B2, SQ_C2, SQ_D2, SQ_E2, SQ_F2, SQ_G2, SQ_H2, 
    SQ_A3, SQ_B3, SQ_C3, SQ_D3, SQ_E3, SQ_F3, SQ_G3, SQ_H3, 
    SQ_A4, SQ_B4, SQ_C4, SQ_D4, SQ_E4, SQ_F4, SQ_G4, SQ_H4, 
    SQ_A5, SQ_B5, SQ_C5, SQ_D5, SQ_E5, SQ_F5, SQ_G5, SQ_H5, 
    SQ_A6, SQ_B6, SQ_C6, SQ_D6, SQ_E6, SQ_F6, SQ_G6, SQ_H6, 
    SQ_A7, SQ_B7, SQ_C7, SQ_D7, SQ_E7, SQ_F7, SQ_G7, SQ_H7, 
    SQ_A8, SQ_B8, SQ_C8, SQ_D8, SQ_E8, SQ_F8, SQ_G8, SQ_H8, 
    SQ_NONE = -1
};

struct ScoredMove {
    int move;
    int score;
};

struct MoveList {
    ScoredMove moves[256];
    uint16_t  count = 0;
};

struct MoveInfo
{
    int fiftyMove;
    U64 positionKey;
    int enPassantSq;
    int castlePermission;
    int checkSq;
    int move;
};

struct TableData
{
    U64 smp_data;
    U64 smp_key;
    int age;
};

struct polyEntry{
    // U64 key;
    uint16_t move;   // 2 bytes
    uint16_t weight; // 2 bytes    
    uint32_t learn;  // 4 bytes
};                   // 8 bytes
extern std::unordered_map<U64, std::vector<polyEntry>> openingBook;

// functions
inline int fileRank2Sq(int file, int rank) { return rank * 8 + file; }
inline int fileOf(int sq) { return sq & 7; }
inline int rankOf(int sq) { return sq >> 3; }
std::string moveStr(int move);
long long getCurrTime();
// ===== /src/core/main.cpp =====
// main.cpp
#include <iostream>
#include <string>

#include "core/uci.hpp"
#include "core/utils.hpp"
#include "core/polyglot.hpp"
#include "eval/eval_nnue.hpp"

using namespace std;

#include "core/board.hpp"


int main(int argc, char* argv[])
{
    setvbuf(stdout, nullptr, _IONBF, 0);
    
    if (argc > 1 && (std::string(argv[1]) == "--help" || std::string(argv[1]) == "-h"))
    {
        printHelp();
        return 0;
    }
    cout << "=============================================="  << endl;
    cout << " Chanakya v1.0.0 - UCI Chess Engine"             << endl;
    cout << " by Abhijeet Singh Rajput (Mr. Codium)"          << endl;
    cout << "=============================================="  << endl;
    cout << "Type 'help' for commands, 'uci' for UCI mode.\n" << endl;
    
    initNNUE();
    string path = "./performance.bin";
    newGame();
    loadPolyBook(path);
    UCI();
    return 0;
}

// ===== /src/core/move.cpp =====
#include "core/move.hpp"
#include "core/utils.hpp"
#include "core/bitboard.hpp"
#include "eval/eval_nnue.hpp"
#include "../types.h"
#include "../position.h"

#include <iostream>

Stockfish::DirtyPiece pendingDP;
bool recordingDirty = false;

void move::print(int move)
{
    if (!move)
        return;

    printf("from : %s\n", SQUARE_CHAR[move::getFrom(move)]);
    printf("to : %s\n", SQUARE_CHAR[move::getTo(move)]);
    printf("capture : %c\n", PIECE_CHAR[move::getCapturedPiece(move)]);
    printf("promotion : %c\n", PIECE_CHAR[move::getPromotionPiece(move)]);

    if (move::isEnPassant(move))  printf("flag : enPassant\n");
    if (move::isPawnStart(move))  printf("flag : pawn start\n");
    if (move::isCastle(move))     printf("flag : castle\n");
    printf("\n");
}

void move::movePiece(int from, int to)
{
    int piece = board->pieces[from];

    hashPiece(from, piece);
    board->pieces[from] = PIECE_EMPTY;

    hashPiece(to, piece);
    board->pieces[to] = piece;

    bitboard->movePiece(piece, from, to); 
    
    if (recordingDirty) {
        int i = pendingDP.dirty_num++;
        pendingDP.piece[i] = Stockfish::toSFPiece(piece);
        pendingDP.from[i]  = (Stockfish::Square)from;
        pendingDP.to[i]    = (Stockfish::Square)to;
    }
}

void move::addPiece(int sq, int piece)
{
    // Removed the "if already occupied" defensive check: it was a dead
    // branch (empty body) that still cost a compare on every single
    // move::addPiece call - millions of times per second in make/unmake.
    // Callers already guarantee sq is empty before calling this.
    hashPiece(sq, piece);
    board->pieces[sq] = piece;
    board->material[PIECE_COLOR[piece]] += pieceValue[piece];
    board->pieceCount[piece]++;

    bitboard->setBit(piece, sq);

    if (recordingDirty) {
        int i = pendingDP.dirty_num++;
        pendingDP.piece[i] = Stockfish::toSFPiece(piece);
        pendingDP.from[i]  = Stockfish::SQ_NONE;
        pendingDP.to[i]    = (Stockfish::Square)sq;
    }
}

void move::removePiece(int sq)
{
    int piece = board->pieces[sq];
    hashPiece(sq, piece);
    board->pieces[sq] = PIECE_EMPTY;
    board->material[PIECE_COLOR[piece]] -= pieceValue[piece];
    board->pieceCount[piece]--;

    bitboard->clearBit(piece, sq);

    if (recordingDirty) {
        int i = pendingDP.dirty_num++;
        pendingDP.piece[i] = Stockfish::toSFPiece(piece);
        pendingDP.from[i]  = (Stockfish::Square)sq;
        pendingDP.to[i]    = Stockfish::SQ_NONE;
    }
}


int takeMove() {
    if (board->ply == 0) {
        return 0;
    }

    recordingDirty = false;
    nnuePop();

    MoveInfo *moveInfo = board->popMoveFromHistory(); 
    if (board->enPassantSq != SQ_NONE) {
        hashEnPassant();
    }
    hashCastle();

    board->fiftyMove = moveInfo->fiftyMove;
    board->enPassantSq = moveInfo->enPassantSq;
    board->castlePermission = moveInfo->castlePermission;
    board->checkSq = moveInfo->checkSq;

    if (board->enPassantSq != SQ_NONE) {
        hashEnPassant();
    }
    hashCastle();
    board->side ^= 1;
    hashSide();

    const int move = moveInfo->move;
    const int from = move::getFrom(move);
    const int to = move::getTo(move);

    if (move::isEnPassant(move)) {
        if (board->side == WHITE) {
            move::addPiece(to - 8, PIECE_BP);
        }
        else {
            move::addPiece(to + 8, PIECE_WP);
        }
    }
    else if (move::isCastle(move)) {
        switch (to) {
            case SQ_G1: move::movePiece(SQ_F1, SQ_H1); break;
            case SQ_C1: move::movePiece(SQ_D1, SQ_A1); break;

            case SQ_G8: move::movePiece(SQ_F8, SQ_H8); break;
            case SQ_C8: move::movePiece(SQ_D8, SQ_A8); break;

            default: break;
        }
    }


    move::movePiece(to, from);
    if (move::getCapturedPiece(move) != 0) {
        move::addPiece(to, move::getCapturedPiece(move));
    }
    if (move::getPromotionPiece(move) != 0) {
        move::removePiece(from);
        move::addPiece(from, PIECE_COLOR[move::getPromotionPiece(move)] == WHITE ? PIECE_WP : PIECE_BP);
    }

    return move;
}



bool makeMove(int move)
{
    if (!move)
    {
        return false;
    }

    const int from = move::getFrom(move);
    const int to = move::getTo(move);
    const int piece = move::getPiece(move);
    const int side = board->side;

    // Reserve dirty[0] for the moving piece's own from->to, exactly like
    // Stockfish's Position::do_move (dp.dirty_num = 1 up front; slot 0
    // is always the actually-moving piece — the king for castling too,
    // since our move encoding already stores the king's real destination
    // in `to`, unlike Stockfish's Chess960 "king captures rook" encoding
    // which needs a special detour). Everything else (captures,
    // castling's rook, promotions) appends starting at slot 1.
    pendingDP.dirty_num = 1;
    pendingDP.piece[0]  = Stockfish::toSFPiece(piece);
    pendingDP.from[0]   = (Stockfish::Square)from;
    pendingDP.to[0]     = (Stockfish::Square)to;
    recordingDirty = true; // todo true

    board->pushMoveToHistory(move);

    if (move::isEnPassant(move))
    {
        if (side == WHITE)
            move::removePiece(to - 8);
        else
            move::removePiece(to + 8);
    }

    if (board->enPassantSq != SQ_NONE)
        hashEnPassant();
    hashCastle();

    board->castlePermission &= CASTLE_PERMISSION[from];
    board->castlePermission &= CASTLE_PERMISSION[to];
    board->enPassantSq = SQ_NONE;

    hashCastle();

    board->fiftyMove++;

    if (piece == PIECE_WP || piece == PIECE_BP)
    {
        board->fiftyMove = 0;
        if (move::isPawnStart(move))
        {
            board->enPassantSq = (side == WHITE) ? from + 8 : from - 8;
            hashEnPassant();
        }
    }

    if (move::getCapturedPiece(move) != 0)
    {
        board->fiftyMove = 0;
        move::removePiece(to);
    }

    if (move::getPromotionPiece(move) != 0)
    {
        move::removePiece(from);
        move::addPiece(to, move::getPromotionPiece(move));
        // Note: dirty[0] currently records the pawn's own from->to as if
        // it simply moved there, but the pawn actually vanished (removed
        // above, promoted piece added). To match Stockfish's promotion
        // handling exactly, slot 0's `to` should become SQ_NONE and the
        // promoted piece should be its own added entry — see note below.
        pendingDP.to[0] = Stockfish::SQ_NONE;
    }
    else
    {
        // The piece's own from->to already occupies dirty[0] (reserved
        // above) — perform the raw board mutation without letting
        // move::movePiece append a duplicate entry.
        recordingDirty = false;
        move::movePiece(from, to);
        recordingDirty = true; // todo true

        if (move::isCastle(move))
        {
            switch (to)
            {
                case SQ_G1: move::movePiece(SQ_H1, SQ_F1); break;
                case SQ_C1: move::movePiece(SQ_A1, SQ_D1); break;
                case SQ_G8: move::movePiece(SQ_H8, SQ_F8); break;
                case SQ_C8: move::movePiece(SQ_A8, SQ_D8); break;
                default: break;
            }
        }
    }

    board->side ^= 1;
    hashSide();

    recordingDirty = false;
    nnuePush();

    int kingOnSq = __builtin_ctzll(bitboard->pieces[Kings[side]]);

    if (isUnderAttack(kingOnSq, board->side))
    {
        takeMove();
        return false;
    }

    int enemyKingOnSq = __builtin_ctzll(bitboard->pieces[Kings[board->side]]);
    board->checkSq = isUnderAttack(enemyKingOnSq, side) ? enemyKingOnSq : SQ_NONE;

    return true;
}


void makeNullMove() {
    if (board->checkSq != SQ_NONE)  return;

    board->pushMoveToHistory(0);

    if (board->enPassantSq != SQ_NONE) {
        hashEnPassant();
    }

    board->enPassantSq = SQ_NONE;
    board->side ^= 1;
    hashSide();
}

int takeNullMove(){
    if (board->ply == 0) {
        return 0;
    }

    MoveInfo *moveInfo = board->popMoveFromHistory(); 


    if(board->enPassantSq != SQ_NONE) {
        hashEnPassant();
    }

    board->castlePermission = moveInfo->castlePermission;
    board->fiftyMove = moveInfo->fiftyMove;
    board->enPassantSq = moveInfo->enPassantSq;
    board->checkSq = moveInfo->checkSq;

    if(board->enPassantSq != SQ_NONE) {
        hashEnPassant();
    }
    board->side ^= 1;
    hashSide();

    return 0;
}
// ===== /src/core/move.hpp =====
#pragma once

#include <cstdint>

// int encoding:
// move structure                      set Mask
// 0000 0000 0000 0000 0000 0000 1111   0x3f            piece moved
// 0000 0000 0000 0000 0011 1111 0000   0x3f >>  4      from
// 0000 0000 0000 1111 1100 0000 0000   0x3f >> 10      to
// 0000 0000 1111 0000 0000 0000 0000   0xf  >> 16      capture piece
// 0000 1111 0000 0000 0000 0000 0000   0xf  >> 20      promoted piece
// 0001 0000 0000 0000 0000 0000 0000   0x10000         enpassant
// 0010 0000 0000 0000 0000 0000 0000   0x20000         castle
// 1000 0000 0000 0000 0000 0000 0000   0x4000000       pawnstart

namespace move {
    // Masks
    constexpr int PIECE_MASK         = 0xF;
    constexpr int SQUARE_MASK        = 0x3F;
    constexpr int CAPTURE_MASK       = 0xF;
    constexpr int PROMOTION_MASK     = 0xF;

    // Flags
    constexpr int EN_PASSANT_FLAG    = 1u << 24;
    constexpr int CASTLE_FLAG        = 1u << 25;
    constexpr int PAWN_START_FLAG    = 1u << 26;


    inline int getPiece(int m)          { return m & PIECE_MASK;}
    inline int getFrom(int m)           { return (m >> 4) & SQUARE_MASK;}
    inline int getTo(int m)             { return (m >> 10) & SQUARE_MASK;}
    inline int getCapturedPiece(int m)  { return (m >> 16) & CAPTURE_MASK;}
    inline int getPromotionPiece(int m) { return (m >> 20) & PROMOTION_MASK;}
    inline bool isEnPassant(int m)      { return m & move::EN_PASSANT_FLAG;}
    inline bool isCastle(int m)         { return m & move::CASTLE_FLAG;}
    inline bool isPawnStart(int m)      { return m & move::PAWN_START_FLAG;}


    inline int encode(
        int piece,
        int from,
        int to,
        int capturedPiece,
        int promotedPiece,
        int flags
    ) {
        return piece | (from << 4) | (to << 10) | 
               (capturedPiece << 16) | (promotedPiece << 20) | flags;
    }

    void print(int m);
    void movePiece(int from, int to);
    void addPiece(int sq, int piece);
    void removePiece(int sq);

}

bool makeMove(int move);
int takeMove();
void makeNullMove();
int takeNullMove();
// ===== /src/core/movegen.cpp =====
// movegen.cpp
#include "core/defs.hpp"
#include "core/board.hpp"
#include "core/bitboard.hpp"
#include "core/utils.hpp"
#include "core/move.hpp"
#include "search/search.hpp"
#include "search/see.hpp" 
#include "core/movegen.hpp"
#include <vector>

// move ordering score priority
// SCORE_TT_MOVE 
// SCORE_CAPTURE 
// SCORE_KILLER_1
// SCORE_KILLER_2
// SCORE_COUNTER

// MvvLva = [victim][attacker]
int MvvLva[13][13] = {
    {0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0,   0},
    {0, 105, 102, 104, 103, 101, 100, 105, 102, 104, 103, 101, 100},
    {0, 405, 402, 404, 403, 401, 400, 405, 402, 404, 403, 401, 400},
    {0, 205, 202, 204, 203, 201, 200, 205, 202, 204, 203, 201, 200},
    {0, 305, 302, 304, 303, 301, 300, 305, 302, 304, 303, 301, 300},
    {0, 505, 502, 504, 503, 501, 500, 505, 502, 504, 503, 501, 500},
    {0, 605, 602, 604, 603, 601, 600, 605, 602, 604, 603, 601, 600},
    {0, 105, 102, 104, 103, 101, 100, 105, 102, 104, 103, 101, 100},
    {0, 405, 402, 404, 403, 401, 400, 405, 402, 404, 403, 401, 400},
    {0, 205, 202, 204, 203, 201, 200, 205, 202, 204, 203, 201, 200},
    {0, 305, 302, 304, 303, 301, 300, 305, 302, 304, 303, 301, 300},
    {0, 505, 502, 504, 503, 501, 500, 505, 502, 504, 503, 501, 500},
    {0, 605, 602, 604, 603, 601, 600, 605, 602, 604, 603, 601, 600},
};

inline void addCaptureMove(MoveList &moveList, int move)
{
    // replace MVV LVA with SEE
    // int victim = move::getCapturedPiece(move);
    // int attacker = board->pieces[move::getFrom(move)];
    // int score = MvvLva[victim][attacker] + SCORE_CAPTURE;

    int seeScore = see(move);
    // Winning/equal captures stay above all quiet-move scores (SCORE_CAPTURE
    // floor, same as before). Losing captures sink below killers/counters so
    // a good quiet move gets tried first — but they keep their *relative*
    // SEE ordering among themselves, and stay above plain history moves.
    int score = (seeScore >= 0)
        ? SCORE_CAPTURE + seeScore
        : SCORE_KILLER_2 - 1 + seeScore;
    moveList.moves[moveList.count++] = {move, score};
}

inline void addQuietMove(MoveList &moveList, int move)
{
    int score = 0;
    if (searchController->killers[searchController->ply][0] == move)
        score = SCORE_KILLER_1;
    else if (searchController->killers[searchController->ply][1] == move)
        score = SCORE_KILLER_2;
    else
    {
        // check countermove
        int prevMove = 0;
        prevMove = board->history[board->ply - 1].move;
        
        if (prevMove) {
            int prevFrom = move::getFrom(prevMove);  // ← FIXED: prevMove, not prevFrom!
            int prevTo = move::getTo(prevMove);
            // check if this move is a countermove to previous move
            if (searchController->counterMoves[prevFrom][prevTo] == move) {
                score = SCORE_COUNTER;
            }
        }
        
        // If not a countermove, use history
        if (score == 0) {
            int piece = board->pieces[move::getFrom(move)];
            int toSq = move::getTo(move);
            score = searchController->history[piece][toSq];
            if (score == 0)
                score = 1 + (move::getFrom(move) % 1000);
        }
    }
    moveList.moves[moveList.count++] = {move, score};
}

inline void addEnPassantMove(MoveList &moveList, int move)
{
    int score = MvvLva[PIECE_WP][PIECE_BP] + SCORE_CAPTURE;
    moveList.moves[moveList.count++] = {move, score};
}


// ==========================================================
// ===================== pawn move gen (bitboard) ===========
// ==========================================================
// Whole pawn bitboard shifted at once instead of walking each pawn on

void genWhitePawnMoves(MoveList &moveList, U64 empty, U64 enemy, bool capturesOnly)
{
    U64 whitePawns = bitboard->pieces[PIECE_WP];

    if (!capturesOnly)
    {
        U64 singlePush = (whitePawns << 8) & empty;
        U64 doublePush = (((whitePawns & Bitboard::rankMasks[RANK_2]) << 8) & empty) << 8 & empty;

        U64 pushPromo = singlePush & Bitboard::rankMasks[RANK_8];
        U64 pushQuiet = singlePush & ~Bitboard::rankMasks[RANK_8];

        while (pushQuiet)
        {
            int to = pop_lsb(pushQuiet);
            addQuietMove(
                moveList,
                move::encode(PIECE_WP, to - 8, to, 0, 0, 0)
            );
        }
        while (doublePush)
        {
            int to = pop_lsb(doublePush);
            addQuietMove(
                moveList,
                move::encode(PIECE_WP, to - 16, to, 0, 0, move::PAWN_START_FLAG)
            );
        }
        while (pushPromo)
        {
            int to = pop_lsb(pushPromo);
            int from = to - 8;

            addQuietMove(
                moveList,
                move::encode(PIECE_WP, from, to, 0, PIECE_WQ, 0)
            );
            addQuietMove(
                moveList,
                move::encode(PIECE_WP, from, to, 0, PIECE_WR, 0)
            );
            addQuietMove(
                moveList,
                move::encode(PIECE_WP, from, to, 0, PIECE_WB, 0)
            );
            addQuietMove(
                moveList,
                move::encode(PIECE_WP, from, to, 0, PIECE_WN, 0)
            );
        }
    }

    U64 captNE = ((whitePawns & ~Bitboard::fileMasks[FILE_H]) << 9) & enemy;
    U64 captNW = ((whitePawns & ~Bitboard::fileMasks[FILE_A]) << 7) & enemy;

    U64 captNEPromo = captNE & Bitboard::rankMasks[RANK_8];
    U64 captNEQuiet = captNE & ~Bitboard::rankMasks[RANK_8];
    U64 captNWPromo = captNW & Bitboard::rankMasks[RANK_8];
    U64 captNWQuiet = captNW & ~Bitboard::rankMasks[RANK_8];

    while (captNEQuiet)
    {
        int to = pop_lsb(captNEQuiet);

        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, to - 9, to, board->pieces[to], 0, 0)
        );
    }
    while (captNEPromo)
    {
        int to = pop_lsb(captNEPromo);
        int from = to - 9;

        int cap = board->pieces[to];
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WQ, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WR, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WB, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WN, 0)
        );
    }
    while (captNWQuiet)
    {
        int to = pop_lsb(captNWQuiet);

        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, to - 7, to, board->pieces[to], 0, 0)
        );
    }
    while (captNWPromo)
    {
        int to = pop_lsb(captNWPromo);
        int from = to - 7;

        int cap = board->pieces[to];
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WQ, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WR, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WB, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_WP, from, to, cap, PIECE_WN, 0)
        );
    }

    // En passant: rare, so a cheap per-pawn scan is fine.
    // Sentinel confirmed as SQ_NONE from move.cpp (not 0).
    if (board->enPassantSq != SQ_NONE)
    {
        U64 epPawns = whitePawns;
        while (epPawns)
        {
            int sq64 = pop_lsb(epPawns);
            int sq = sq64;

            if (fileOf(sq) < FILE_H && sq + 9 == board->enPassantSq)
                addEnPassantMove(
                    moveList,
                    move::encode(PIECE_WP, sq, sq + 9, 0, 0, move::EN_PASSANT_FLAG)
                );
            if (fileOf(sq) > FILE_A && sq + 7 == board->enPassantSq)
                addEnPassantMove(
                    moveList,
                    move::encode(PIECE_WP, sq, sq + 7, 0, 0, move::EN_PASSANT_FLAG)
                );
        }
    }
}

void genBlackPawnMoves(MoveList &moveList, U64 empty, U64 enemy, bool capturesOnly)
{
    U64 blackPawns = bitboard->pieces[PIECE_BP];

    if (!capturesOnly)
    {
        U64 singlePush = (blackPawns >> 8) & empty;
        U64 doublePush = (((blackPawns & Bitboard::rankMasks[RANK_7]) >> 8) & empty) >> 8 & empty;

        U64 pushPromo = singlePush & Bitboard::rankMasks[RANK_1];
        U64 pushQuiet = singlePush & ~Bitboard::rankMasks[RANK_1];

        while (pushQuiet)
        {
            int to = pop_lsb(pushQuiet);
            addQuietMove(
                moveList,
                move::encode(PIECE_BP, to + 8, to, 0, 0, 0)
            );
        }
        while (doublePush)
        {
            int to = pop_lsb(doublePush);
            addQuietMove(
                moveList,
                move::encode(PIECE_BP, to + 16, to, 0, 0, move::PAWN_START_FLAG)
            );
        }
        while (pushPromo)
        {
            int to = pop_lsb(pushPromo);
            int from = to + 8;

            addQuietMove(
                moveList,
                move::encode(PIECE_BP, from, to, 0, PIECE_BQ, 0)
            );
            addQuietMove(
                moveList,
                move::encode(PIECE_BP, from, to, 0, PIECE_BR, 0)
            );
            addQuietMove(
                moveList,
                move::encode(PIECE_BP, from, to, 0, PIECE_BB, 0)
            );
            addQuietMove(
                moveList,
                move::encode(PIECE_BP, from, to, 0, PIECE_BN, 0)
            );
        }
    }

    U64 captSW = ((blackPawns & ~Bitboard::fileMasks[FILE_A]) >> 9) & enemy;
    U64 captSE = ((blackPawns & ~Bitboard::fileMasks[FILE_H]) >> 7) & enemy;

    U64 captSWPromo = captSW & Bitboard::rankMasks[RANK_1];
    U64 captSWQuiet = captSW & ~Bitboard::rankMasks[RANK_1];
    U64 captSEPromo = captSE & Bitboard::rankMasks[RANK_1];
    U64 captSEQuiet = captSE & ~Bitboard::rankMasks[RANK_1];

    while (captSWQuiet)
    {
        int to = pop_lsb(captSWQuiet);

        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, to + 9, to, board->pieces[to], 0, 0)
        );
    }
    while (captSWPromo)
    {
        int to = pop_lsb(captSWPromo);
        int from = to + 9;

        int cap = board->pieces[to];
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BQ, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BR, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BB, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BN, 0)
        );
    }
    while (captSEQuiet)
    {
        int to = pop_lsb(captSEQuiet);

        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, to + 7, to, board->pieces[to], 0, 0)
        );
    }
    while (captSEPromo)
    {
        int to = pop_lsb(captSEPromo);
        int from = to + 7;

        int cap = board->pieces[to];
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BQ, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BR, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BB, 0)
        );
        addCaptureMove(
            moveList,
            move::encode(PIECE_BP, from, to, cap, PIECE_BN, 0)
        );
    }

    if (board->enPassantSq != SQ_NONE)
    {
        U64 epPawns = blackPawns;
        while (epPawns)
        {
            int sq64 = pop_lsb(epPawns);
            int sq = sq64;

            if (fileOf(sq) > FILE_A && sq - 9 == board->enPassantSq)
                addEnPassantMove(
                    moveList,
                    move::encode(PIECE_BP, sq, sq - 9, 0, 0, move::EN_PASSANT_FLAG)
                );
            if (fileOf(sq) < FILE_H && sq - 7 == board->enPassantSq)
                addEnPassantMove(
                    moveList,
                    move::encode(PIECE_BP, sq, sq - 7, 0, 0, move::EN_PASSANT_FLAG)
                );
        }
    }
}

// ==========================================================
// ================= knight/king/sliding move gen ============
// ==========================================================
// Enemy-piece test now happens directly on the 64-index bit ctzll

void genNonSlidingMoves(MoveList &moveList, bool capturesOnly)
{
    U64 friendlyPiecesBitboard = bitboard->getPieces(board->side);
    U64 enemyPiecesBitboard = bitboard->getPieces(board->side ^ 1);

    for (int piece : nonSlidingPieces[board->side])
    {
        U64 pieceBitboard = bitboard->pieces[piece];

        while (pieceBitboard)
        {
            int sq = pop_lsb(pieceBitboard);

            U64 attacksPattern = (PIECE_TYPE[piece] == 'n') ? bitboard->knightAttacks[sq] : bitboard->kingAttacks[sq];
            attacksPattern &= ~friendlyPiecesBitboard;

            while (attacksPattern)
            {
                int targetSq = pop_lsb(attacksPattern);

                if (enemyPiecesBitboard & (1ULL << targetSq))
                {
                    addCaptureMove(
                        moveList,
                        move::encode(piece, sq, targetSq, board->pieces[targetSq], 0, 0)
                    );
                }
                else if (!capturesOnly)
                {
                    addQuietMove(
                        moveList,
                        move::encode(piece, sq, targetSq, 0, 0, 0)
                    );
                }
            }
        }
    }
}

void genSlidingMoves(MoveList &moveList, bool capturesOnly)
{
    U64 friendlyPiecesBitboard = bitboard->getPieces(board->side);
    U64 enemyPiecesBitboard = bitboard->getPieces(board->side ^ 1);

    for (int piece : slidingPieces[board->side])
    {
        U64 pieceBitboard = bitboard->pieces[piece];
        while (pieceBitboard)
        {
            int sq = pop_lsb(pieceBitboard);
            U64 attacksPattern = 0ULL;

            switch (PIECE_TYPE[piece])
            {
            case 'r':
                attacksPattern = getRookAttacks(sq);
                break;
            case 'b':
                attacksPattern = getBishopAttacks(sq);
                break;
            case 'q':
                attacksPattern = getBishopAttacks(sq) | getRookAttacks(sq);
                break;
            default:
                break;
            }
            attacksPattern &= ~friendlyPiecesBitboard;

            while (attacksPattern)
            {
                int targetSq = pop_lsb(attacksPattern);

                if (enemyPiecesBitboard & (1ULL << targetSq))
                {
                    addCaptureMove(
                        moveList,
                        move::encode(piece, sq, targetSq, board->pieces[targetSq], 0, 0)
                    );
                }
                else if (!capturesOnly)
                {
                    addQuietMove(
                        moveList,
                        move::encode(piece, sq, targetSq, 0, 0, 0)
                    );
                }
            }
        }
    }
}

void generateMoves(MoveList &moveList)
{
    moveList.count = 0;
    U64 friendly = bitboard->getPieces(board->side);
    U64 enemy = bitboard->getPieces(board->side ^ 1);
    U64 empty = ~(friendly | enemy);

    if (board->side == WHITE)
    {
        genWhitePawnMoves(moveList, empty, enemy, false);

        if (board->castlePermission & CASTLE_WK)
        {
            if (board->pieces[SQ_F1] == PIECE_EMPTY && board->pieces[SQ_G1] == PIECE_EMPTY)
            {
                if (board->checkSq == SQ_NONE && !isUnderAttack(SQ_F1, BLACK))
                {
                    addQuietMove(
                        moveList,
                        move::encode(PIECE_WK, SQ_E1, SQ_G1, 0, 0, move::CASTLE_FLAG)
                    );
                }
            }
        }
        if (board->castlePermission & CASTLE_WQ)
        {
            if (board->pieces[SQ_D1] == PIECE_EMPTY && board->pieces[SQ_C1] == PIECE_EMPTY && board->pieces[SQ_B1] == PIECE_EMPTY)
            {
                if (board->checkSq == SQ_NONE && !isUnderAttack(SQ_D1, BLACK))
                {
                    addQuietMove(
                        moveList,
                        move::encode(PIECE_WK, SQ_E1, SQ_C1, 0, 0, move::CASTLE_FLAG)
                    );
                }
            }
        }
    }
    else
    {
        genBlackPawnMoves(moveList, empty, enemy, false);

        if (board->castlePermission & CASTLE_BK)
        {
            if (board->pieces[SQ_F8] == PIECE_EMPTY && board->pieces[SQ_G8] == PIECE_EMPTY)
            {
                if (board->checkSq == SQ_NONE && !isUnderAttack(SQ_F8, WHITE))
                {
                    addQuietMove(
                        moveList,
                        move::encode(PIECE_BK, SQ_E8, SQ_G8, 0, 0, move::CASTLE_FLAG)
                    );
                }
            }
        }
        if (board->castlePermission & CASTLE_BQ)
        {
            if (board->pieces[SQ_D8] == PIECE_EMPTY && board->pieces[SQ_C8] == PIECE_EMPTY && board->pieces[SQ_B8] == PIECE_EMPTY)
            {
                if (board->checkSq == SQ_NONE && !isUnderAttack(SQ_D8, WHITE))
                {
                    addQuietMove(
                        moveList,
                        move::encode(PIECE_BK, SQ_E8, SQ_C8, 0, 0, move::CASTLE_FLAG)
                    );
                }
            }
        }
    }

    genSlidingMoves(moveList, false);
    genNonSlidingMoves(moveList, false);
}

void generateCaptureMoves(MoveList &moveList)
{
    moveList.count = 0;
    U64 friendly = bitboard->getPieces(board->side);
    U64 enemy = bitboard->getPieces(board->side ^ 1);
    U64 empty = ~(friendly | enemy);

    if (board->side == WHITE)
        genWhitePawnMoves(moveList, empty, enemy, true);
    else
        genBlackPawnMoves(moveList, empty, enemy, true);

    genSlidingMoves(moveList, true);
    genNonSlidingMoves(moveList, true);
}
// ===== /src/core/movegen.hpp =====
// movegen.hpp
#pragma once

inline void addCaptureMove(MoveList &list, int move);
inline void addQuietMove(MoveList &list, int move);
inline void addEnPassantMove(MoveList &list, int move);

// move ordering score 
constexpr int SCORE_TT_MOVE       = 2'000'000;   // Highest priority
constexpr int SCORE_CAPTURE       = 1'000'000;   // MVV-LVA captures
constexpr int SCORE_KILLER_1      =   900'000;   // First killer
constexpr int SCORE_KILLER_2      =   800'000;   // Second killer
constexpr int SCORE_COUNTER       =   700'000;   // counter move score

void generateMoves(MoveList &list);
void generateCaptureMoves(MoveList &list);

void generateMoves(MoveList &list);
void generateCaptureMoves(MoveList &list);

// ===== /src/core/polyglot.cpp =====
#include "core/polyglot.hpp"
#include "core/board.hpp"
#include "core/utils.hpp"
#include <fstream>
#include <iostream>
#include <cstring>
#include <random>

// endian_swap_u32 visual representation
//    11111111 00000000 00000000 00000000       00000000 00000000 00000000 11111111
//    00000000 11111111 00000000 00000000       00000000 00000000 11111111 00000000
//    00000000 00000000 11111111 00000000       00000000 11111111 00000000 00000000
//    00000000 00000000 00000000 11111111       11111111 00000000 00000000 00000000

// swap the byte order of a 16-bit unsigned integer
uint16_t endian_swap_u16(uint16_t value)
{
    return (value >> 8) | (value << 8);
}

// swap the byte order of a 32-bit unsigned integer
uint32_t endian_swap_u32(uint32_t value)
{
    return ((value >> 24) & 0x000000ff) |
           ((value >> 8) & 0x0000ff00) |
           ((value << 8) & 0x00ff0000) |
           ((value << 24) & 0xff000000);
}

// swap the byte order of a 64-bit unsigned integer
uint64_t endian_swap_u64(uint64_t value)
{
    return ((value >> 56) & 0x00000000000000ff) |
           ((value >> 40) & 0x000000000000ff00) |
           ((value >> 24) & 0x0000000000ff0000) |
           ((value >> 8) & 0x00000000ff000000) |
           ((value << 8) & 0x000000ff00000000) |
           ((value << 24) & 0x0000ff0000000000) |
           ((value << 40) & 0x00ff000000000000) |
           ((value << 56) & 0xff00000000000000);
}

// Is there actually a pawn of the side to move that could legally execute
// the en passant capture? (Polyglot only XORs the en-passant key in when
// this is true.) Offsets are for a flat 0-63 board (a1=0 .. h8=63).
// File-edge checks prevent wrapping onto the opposite side of the board.
bool hasPawnToCapture()
{
    int ep = board->enPassantSq;
    int f = fileOf(ep);

    if (board->side == WHITE)
    {
        if (f != 0 && board->pieces[ep - 9] == PIECE_WP) return true; // capture from the file to the left
        if (f != 7 && board->pieces[ep - 7] == PIECE_WP) return true; // capture from the file to the right
    }
    else
    {
        if (f != 0 && board->pieces[ep + 7] == PIECE_BP) return true; // capture from the file to the left
        if (f != 7 && board->pieces[ep + 9] == PIECE_BP) return true; // capture from the file to the right
    }
    return false;
}

U64 getPolyKey()
{
    U64 polyKey = 0ULL;
    int piece;

    for (int sq = 0; sq < 64; ++sq)
    {
        piece = board->pieces[sq];
        if (piece != PIECE_EMPTY)
        {
            polyKey ^= piecePolyKeys[polyPieces[piece]][sq];
        }
    }

    if (board->castlePermission & CASTLE_WK) polyKey ^= castlePolyKeys[0];
    if (board->castlePermission & CASTLE_WQ) polyKey ^= castlePolyKeys[1];
    if (board->castlePermission & CASTLE_BK) polyKey ^= castlePolyKeys[2];
    if (board->castlePermission & CASTLE_BQ) polyKey ^= castlePolyKeys[3];

    if (board->side == WHITE) polyKey ^= sidePolyKey;
    if (board->enPassantSq != SQ_NONE && hasPawnToCapture())
    {
        polyKey ^= enPassantPolyKeys[fileOf(board->enPassantSq)];
    }

    return polyKey;
}

std::unordered_map<U64, std::vector<polyEntry>> openingBook;

void loadPolyBook(const std::string &path)
{
    // open the .bin file
    std::ifstream file(path, std::ios::binary | std::ios::ate);

    // check if it succefully opened
    if (!file)
    {
        std::cerr << "\033[31mgetting error while reading\033[0m" << std::endl;
        return;
    }

    std::streampos fileSize = file.tellg();
    file.seekg(0, std::ios::beg);

    if (fileSize < 16)
    {
        std::cerr << "\033[31mno entries found\033[0m" << std::endl;
        return;
    }

    if (fileSize % 16 != 0)
    {
        std::cerr << "\033[31mwarning: file size is not a multiple of 16 bytes, book may be truncated/corrupt\033[0m" << std::endl;
    }

    size_t entriesSize = fileSize / 16;
    std::cout << entriesSize << " entries found in file" << std::endl;

    char buffer[16];
    U64 key;
    polyEntry entry;

    // Polyglot books are stored big-endian. Byte-swap once here, at load
    // time, so every other site in the engine can treat openingBook as
    // already being in host byte order and never has to swap again.
    while (file.read(buffer, sizeof(buffer)))
    {
        std::memcpy(&key, buffer, sizeof(key));
        std::memcpy(&entry, buffer + sizeof(key), sizeof(polyEntry));

        key = endian_swap_u64(key);
        entry.move = endian_swap_u16(entry.move);
        entry.weight = endian_swap_u16(entry.weight);
        entry.learn = endian_swap_u32(entry.learn);

        openingBook[key].push_back(entry);
    }

    std::cout << openingBook.size() << " position loaded in Opening Book" << std::endl;
    file.close();
}

void readBook()
{
    if (openingBook.empty())
    {
        std::cout << "book is empty" << std::endl;
        return;
    }

    U64 currPolyKey = getPolyKey();
    auto it = openingBook.find(currPolyKey);
    if (it == openingBook.end())
    {
        std::cout << "no move found for this position" << std::endl;
        return;
    }

    printf("\nbook key: %llx\n", currPolyKey);
    // Entries are already in host byte order (swapped once in loadPolyBook),
    // so no endian_swap calls are needed here.
    for (auto &entry : it->second)
    {
        printf("move: %-5s  weight: %-5d  learn: %-10d\n",
            extractPolyMove(entry.move).c_str(),
            entry.weight,
            entry.learn
        );
    }
    std::cout << std::endl;
}

int getRandBookMove()
{
    if (openingBook.empty())
    {
        return 0;
    }

    U64 currPolyKey = getPolyKey();
    auto it = openingBook.find(currPolyKey);
    if (it == openingBook.end())
    {
        return 0;
    }

    std::vector<std::string> moves;
    // Entries are already in host byte order (swapped once in loadPolyBook).
    for (auto &entry : it->second)
    {
        moves.push_back(extractPolyMove(entry.move));
    }

    if (moves.empty()) return 0;

    // Seeded once (function-local static, initialized exactly once in
    // C++11+), instead of reseeding with time(0) on every call — reseeding
    // every call gave identical results for calls within the same second.
    static std::mt19937 rng(std::random_device{}());
    std::uniform_int_distribution<size_t> dist(0, moves.size() - 1);
    size_t randIndex = dist(rng);

    int move = parseMove(moves[randIndex]);
    return move;
}

// MOVE

// bits                meaning                   promotion pieces
// ===================================           ================
// 0,1,2               to file                   none       0
// 3,4,5               to row                    knight     1
// 6,7,8               from file                 bishop     2
// 9,10,11             from row                  rook       3
// 12,13,14            promotion piece           queen      4

std::string extractPolyMove(uint16_t move)
{
    int toFile = (move & 0x7);
    int toRow = ((move >> 3) & 0x7);
    int fromFile = ((move >> 6) & 0x7);
    int fromRow = ((move >> 9) & 0x7);
    int promotionPiece = ((move >> 12) & 0x7);

    char fromFileChar = 'a' + fromFile;
    char toFileChar = 'a' + toFile;
    int fromRank = fromRow + 1;
    int toRank = toRow + 1;

    // Convert to standard king-destination UCI notation so it matches what
    // e1h1 → e1g1
    // e1a1 → e1c1
    // e8h8 → e8g8
    // e8a8 → e8c8
    int fromSq = (fromRank - 1) * 8 + (fromFile);
    int fromPiece = board->pieces[fromSq];
    bool isKing = (fromPiece == PIECE_WK || fromPiece == PIECE_BK);
    
    if(isKing){
        if      (fromFileChar == 'e' && fromRank == 1 && toFileChar == 'h' && toRank == 1) { toFileChar = 'g'; }
        else if (fromFileChar == 'e' && fromRank == 1 && toFileChar == 'a' && toRank == 1) { toFileChar = 'c'; }
        else if (fromFileChar == 'e' && fromRank == 8 && toFileChar == 'h' && toRank == 8) { toFileChar = 'g'; }
        else if (fromFileChar == 'e' && fromRank == 8 && toFileChar == 'a' && toRank == 8) { toFileChar = 'c'; }
    }

    std::string promotion;
    switch (promotionPiece)
    {
        case 1: promotion = "n"; break;
        case 2: promotion = "b"; break;
        case 3: promotion = "r"; break;
        case 4: promotion = "q"; break;
        default: promotion = ""; break;
    }

    std::string result;
    result += fromFileChar;
    result += std::to_string(fromRank);
    result += toFileChar;
    result += std::to_string(toRank);
    result += promotion;
    return result;
}
// Castling moves
// white short      e1h1
// white long       e1a1
// black short      e8h8
// black long       e8a8
// ===== /src/core/polyglot.hpp =====
// polyglot.hpp
#pragma once
#include "core/defs.hpp"

U64 getPolyKey();
void loadPolyBook(const std::string &path);
std::string extractPolyMove(uint16_t move);
int getRandBookMove();
void readBook();

const U64 enPassantPolyKeys[8] = {
   0x70CC73D90BC26E24Ull, 0xE21A6B35DF0C3AD7Ull, 0x003A93D8B2806962Ull, 0x1C99DED33CB890A1Ull,
   0xCF3145DE0ADD4289Ull, 0xD0E4427A5514FB72Ull, 0x77C621CC9FB3A483Ull, 0x67A34DAC4356550BUll,
};

const U64 castlePolyKeys[4] = {
   0x31D71DCE64B2C310Ull, 0xF165B587DF898190Ull, 0xA57E6339DD2CF3A0Ull, 0x1EF6E6DBB1961EC9Ull,
};

// polyPieces[PIECE_EMPTY] = -1
// polyPieces[PIECE_WP]    = 1
// polyPieces[PIECE_WN]    = 3
// polyPieces[PIECE_WB]    = 5
// polyPieces[PIECE_WR]    = 7
// polyPieces[PIECE_WQ]    = 9
// polyPieces[PIECE_WK]    = 11

// polyPieces[PIECE_BP]    = 0
// polyPieces[PIECE_BN]    = 2
// polyPieces[PIECE_BB]    = 4
// polyPieces[PIECE_BR]    = 6
// polyPieces[PIECE_BQ]    = 8
// polyPieces[PIECE_BK]    = 11
const int polyPieces[] = {
   -1,
   1,3,5,7,9,11,
   0,2,4,6,8,10
};


const U64 sidePolyKey = 0xF8D626AAAF278509Ull;


const U64 piecePolyKeys[12][64] = {
   {
      0x9D39247E33776D41Ull, 0x2AF7398005AAA5C7Ull, 0x44DB015024623547Ull, 0x9C15F73E62A76AE2Ull,0x75834465489C0C89Ull, 0x3290AC3A203001BFUll, 0x0FBBAD1F61042279Ull, 0xE83A908FF2FB60CAUll,
      0x0D7E765D58755C10Ull, 0x1A083822CEAFE02DUll, 0x9605D5F0E25EC3B0Ull, 0xD021FF5CD13A2ED5Ull,0x40BDF15D4A672E32Ull, 0x011355146FD56395Ull, 0x5DB4832046F3D9E5Ull, 0x239F8B2D7FF719CCUll,
      0x05D1A1AE85B49AA1Ull, 0x679F848F6E8FC971Ull, 0x7449BBFF801FED0BUll, 0x7D11CDB1C3B7ADF0Ull,0x82C7709E781EB7CCUll, 0xF3218F1C9510786CUll, 0x331478F3AF51BBE6Ull, 0x4BB38DE5E7219443Ull,
      0xAA649C6EBCFD50FCUll, 0x8DBD98A352AFD40BUll, 0x87D2074B81D79217Ull, 0x19F3C751D3E92AE1Ull,0xB4AB30F062B19ABFUll, 0x7B0500AC42047AC4Ull, 0xC9452CA81A09D85DUll, 0x24AA6C514DA27500Ull,
      0x4C9F34427501B447Ull, 0x14A68FD73C910841Ull, 0xA71B9B83461CBD93Ull, 0x03488B95B0F1850FUll,0x637B2B34FF93C040Ull, 0x09D1BC9A3DD90A94Ull, 0x3575668334A1DD3BUll, 0x735E2B97A4C45A23Ull,
      0x18727070F1BD400BUll, 0x1FCBACD259BF02E7Ull, 0xD310A7C2CE9B6555Ull, 0xBF983FE0FE5D8244Ull,0x9F74D14F7454A824Ull, 0x51EBDC4AB9BA3035Ull, 0x5C82C505DB9AB0FAUll, 0xFCF7FE8A3430B241Ull,
      0x3253A729B9BA3DDEUll, 0x8C74C368081B3075Ull, 0xB9BC6C87167C33E7Ull, 0x7EF48F2B83024E20Ull,0x11D505D4C351BD7FUll, 0x6568FCA92C76A243Ull, 0x4DE0B0F40F32A7B8Ull, 0x96D693460CC37E5DUll,
      0x42E240CB63689F2FUll, 0x6D2BDCDAE2919661Ull, 0x42880B0236E4D951Ull, 0x5F0F4A5898171BB6Ull,0x39F890F579F92F88Ull, 0x93C5B5F47356388BUll, 0x63DC359D8D231B78Ull, 0xEC16CA8AEA98AD76Ull,
   },
   {
      0x5355F900C2A82DC7Ull, 0x07FB9F855A997142Ull, 0x5093417AA8A7ED5EUll, 0x7BCBC38DA25A7F3CUll,0x19FC8A768CF4B6D4Ull, 0x637A7780DECFC0D9Ull, 0x8249A47AEE0E41F7Ull, 0x79AD695501E7D1E8Ull,
      0x14ACBAF4777D5776Ull, 0xF145B6BECCDEA195Ull, 0xDABF2AC8201752FCUll, 0x24C3C94DF9C8D3F6Ull,0xBB6E2924F03912EAUll, 0x0CE26C0B95C980D9Ull, 0xA49CD132BFBF7CC4Ull, 0xE99D662AF4243939Ull,
      0x27E6AD7891165C3FUll, 0x8535F040B9744FF1Ull, 0x54B3F4FA5F40D873Ull, 0x72B12C32127FED2BUll,0xEE954D3C7B411F47Ull, 0x9A85AC909A24EAA1Ull, 0x70AC4CD9F04F21F5Ull, 0xF9B89D3E99A075C2Ull,
      0x87B3E2B2B5C907B1Ull, 0xA366E5B8C54F48B8Ull, 0xAE4A9346CC3F7CF2Ull, 0x1920C04D47267BBDUll,0x87BF02C6B49E2AE9Ull, 0x092237AC237F3859Ull, 0xFF07F64EF8ED14D0Ull, 0x8DE8DCA9F03CC54EUll,
      0x9C1633264DB49C89Ull, 0xB3F22C3D0B0B38EDUll, 0x390E5FB44D01144BUll, 0x5BFEA5B4712768E9Ull,0x1E1032911FA78984Ull, 0x9A74ACB964E78CB3Ull, 0x4F80F7A035DAFB04Ull, 0x6304D09A0B3738C4Ull,
      0x2171E64683023A08Ull, 0x5B9B63EB9CEFF80CUll, 0x506AACF489889342Ull, 0x1881AFC9A3A701D6Ull,0x6503080440750644Ull, 0xDFD395339CDBF4A7Ull, 0xEF927DBCF00C20F2Ull, 0x7B32F7D1E03680ECUll,
      0xB9FD7620E7316243Ull, 0x05A7E8A57DB91B77Ull, 0xB5889C6E15630A75Ull, 0x4A750A09CE9573F7Ull,0xCF464CEC899A2F8AUll, 0xF538639CE705B824Ull, 0x3C79A0FF5580EF7FUll, 0xEDE6C87F8477609DUll,
      0x799E81F05BC93F31Ull, 0x86536B8CF3428A8CUll, 0x97D7374C60087B73Ull, 0xA246637CFF328532Ull,0x043FCAE60CC0EBA0Ull, 0x920E449535DD359EUll, 0x70EB093B15B290CCUll, 0x73A1921916591CBDUll,
   },
   {
      0x56436C9FE1A1AA8DUll, 0xEFAC4B70633B8F81Ull, 0xBB215798D45DF7AFUll, 0x45F20042F24F1768Ull,0x930F80F4E8EB7462Ull, 0xFF6712FFCFD75EA1Ull, 0xAE623FD67468AA70Ull, 0xDD2C5BC84BC8D8FCUll,
      0x7EED120D54CF2DD9Ull, 0x22FE545401165F1CUll, 0xC91800E98FB99929Ull, 0x808BD68E6AC10365Ull,0xDEC468145B7605F6Ull, 0x1BEDE3A3AEF53302Ull, 0x43539603D6C55602Ull, 0xAA969B5C691CCB7AUll,
      0xA87832D392EFEE56Ull, 0x65942C7B3C7E11AEUll, 0xDED2D633CAD004F6Ull, 0x21F08570F420E565Ull,0xB415938D7DA94E3CUll, 0x91B859E59ECB6350Ull, 0x10CFF333E0ED804AUll, 0x28AED140BE0BB7DDUll,
      0xC5CC1D89724FA456Ull, 0x5648F680F11A2741Ull, 0x2D255069F0B7DAB3Ull, 0x9BC5A38EF729ABD4Ull,0xEF2F054308F6A2BCUll, 0xAF2042F5CC5C2858Ull, 0x480412BAB7F5BE2AUll, 0xAEF3AF4A563DFE43Ull,
      0x19AFE59AE451497FUll, 0x52593803DFF1E840Ull, 0xF4F076E65F2CE6F0Ull, 0x11379625747D5AF3Ull,0xBCE5D2248682C115Ull, 0x9DA4243DE836994FUll, 0x066F70B33FE09017Ull, 0x4DC4DE189B671A1CUll,
      0x51039AB7712457C3Ull, 0xC07A3F80C31FB4B4Ull, 0xB46EE9C5E64A6E7CUll, 0xB3819A42ABE61C87Ull,0x21A007933A522A20Ull, 0x2DF16F761598AA4FUll, 0x763C4A1371B368FDUll, 0xF793C46702E086A0Ull,
      0xD7288E012AEB8D31Ull, 0xDE336A2A4BC1C44BUll, 0x0BF692B38D079F23Ull, 0x2C604A7A177326B3Ull,0x4850E73E03EB6064Ull, 0xCFC447F1E53C8E1BUll, 0xB05CA3F564268D99Ull, 0x9AE182C8BC9474E8Ull,
      0xA4FC4BD4FC5558CAUll, 0xE755178D58FC4E76Ull, 0x69B97DB1A4C03DFEUll, 0xF9B5B7C4ACC67C96Ull,0xFC6A82D64B8655FBUll, 0x9C684CB6C4D24417Ull, 0x8EC97D2917456ED0Ull, 0x6703DF9D2924E97EUll,
   },
   {
      0xC547F57E42A7444EUll, 0x78E37644E7CAD29EUll, 0xFE9A44E9362F05FAUll, 0x08BD35CC38336615Ull,0x9315E5EB3A129ACEUll, 0x94061B871E04DF75Ull, 0xDF1D9F9D784BA010Ull, 0x3BBA57B68871B59DUll,
      0xD2B7ADEEDED1F73FUll, 0xF7A255D83BC373F8Ull, 0xD7F4F2448C0CEB81Ull, 0xD95BE88CD210FFA7Ull,0x336F52F8FF4728E7Ull, 0xA74049DAC312AC71Ull, 0xA2F61BB6E437FDB5Ull, 0x4F2A5CB07F6A35B3Ull,
      0x87D380BDA5BF7859Ull, 0x16B9F7E06C453A21Ull, 0x7BA2484C8A0FD54EUll, 0xF3A678CAD9A2E38CUll,0x39B0BF7DDE437BA2Ull, 0xFCAF55C1BF8A4424Ull, 0x18FCF680573FA594Ull, 0x4C0563B89F495AC3Ull,
      0x40E087931A00930DUll, 0x8CFFA9412EB642C1Ull, 0x68CA39053261169FUll, 0x7A1EE967D27579E2Ull,0x9D1D60E5076F5B6FUll, 0x3810E399B6F65BA2Ull, 0x32095B6D4AB5F9B1Ull, 0x35CAB62109DD038AUll,
      0xA90B24499FCFAFB1Ull, 0x77A225A07CC2C6BDUll, 0x513E5E634C70E331Ull, 0x4361C0CA3F692F12Ull,0xD941ACA44B20A45BUll, 0x528F7C8602C5807BUll, 0x52AB92BEB9613989Ull, 0x9D1DFA2EFC557F73Ull,
      0x722FF175F572C348Ull, 0x1D1260A51107FE97Ull, 0x7A249A57EC0C9BA2Ull, 0x04208FE9E8F7F2D6Ull,0x5A110C6058B920A0Ull, 0x0CD9A497658A5698Ull, 0x56FD23C8F9715A4CUll, 0x284C847B9D887AAEUll,
      0x04FEABFBBDB619CBUll, 0x742E1E651C60BA83Ull, 0x9A9632E65904AD3CUll, 0x881B82A13B51B9E2Ull,0x506E6744CD974924Ull, 0xB0183DB56FFC6A79Ull, 0x0ED9B915C66ED37EUll, 0x5E11E86D5873D484Ull,
      0xF678647E3519AC6EUll, 0x1B85D488D0F20CC5Ull, 0xDAB9FE6525D89021Ull, 0x0D151D86ADB73615Ull,0xA865A54EDCC0F019Ull, 0x93C42566AEF98FFBUll, 0x99E7AFEABE000731Ull, 0x48CBFF086DDF285AUll,
   },
   {  
      0x7F9B6AF1EBF78BAFUll, 0x58627E1A149BBA21Ull, 0x2CD16E2ABD791E33Ull, 0xD363EFF5F0977996Ull,0x0CE2A38C344A6EEDUll, 0x1A804AADB9CFA741Ull, 0x907F30421D78C5DEUll, 0x501F65EDB3034D07Ull,
      0x37624AE5A48FA6E9Ull, 0x957BAF61700CFF4EUll, 0x3A6C27934E31188AUll, 0xD49503536ABCA345Ull,0x088E049589C432E0Ull, 0xF943AEE7FEBF21B8Ull, 0x6C3B8E3E336139D3Ull, 0x364F6FFA464EE52EUll,
      0xD60F6DCEDC314222Ull, 0x56963B0DCA418FC0Ull, 0x16F50EDF91E513AFUll, 0xEF1955914B609F93Ull,0x565601C0364E3228Ull, 0xECB53939887E8175Ull, 0xBAC7A9A18531294BUll, 0xB344C470397BBA52Ull,
      0x65D34954DAF3CEBDUll, 0xB4B81B3FA97511E2Ull, 0xB422061193D6F6A7Ull, 0x071582401C38434DUll,0x7A13F18BBEDC4FF5Ull, 0xBC4097B116C524D2Ull, 0x59B97885E2F2EA28Ull, 0x99170A5DC3115544Ull,
      0x6F423357E7C6A9F9Ull, 0x325928EE6E6F8794Ull, 0xD0E4366228B03343Ull, 0x565C31F7DE89EA27Ull,0x30F5611484119414Ull, 0xD873DB391292ED4FUll, 0x7BD94E1D8E17DEBCUll, 0xC7D9F16864A76E94Ull,
      0x947AE053EE56E63CUll, 0xC8C93882F9475F5FUll, 0x3A9BF55BA91F81CAUll, 0xD9A11FBB3D9808E4Ull,0x0FD22063EDC29FCAUll, 0xB3F256D8ACA0B0B9Ull, 0xB03031A8B4516E84Ull, 0x35DD37D5871448AFUll,
      0xE9F6082B05542E4EUll, 0xEBFAFA33D7254B59Ull, 0x9255ABB50D532280Ull, 0xB9AB4CE57F2D34F3Ull,0x693501D628297551Ull, 0xC62C58F97DD949BFUll, 0xCD454F8F19C5126AUll, 0xBBE83F4ECC2BDECBUll,
      0xDC842B7E2819E230Ull, 0xBA89142E007503B8Ull, 0xA3BC941D0A5061CBUll, 0xE9F6760E32CD8021Ull,0x09C7E552BC76492FUll, 0x852F54934DA55CC9Ull, 0x8107FCCF064FCF56Ull, 0x098954D51FFF6580Ull,
   },
   {
      0x23B70EDB1955C4BFUll, 0xC330DE426430F69DUll, 0x4715ED43E8A45C0AUll, 0xA8D7E4DAB780A08DUll,0x0572B974F03CE0BBUll, 0xB57D2E985E1419C7Ull, 0xE8D9ECBE2CF3D73FUll, 0x2FE4B17170E59750Ull,
      0x11317BA87905E790Ull, 0x7FBF21EC8A1F45ECUll, 0x1725CABFCB045B00Ull, 0x964E915CD5E2B207Ull,0x3E2B8BCBF016D66DUll, 0xBE7444E39328A0ACUll, 0xF85B2B4FBCDE44B7Ull, 0x49353FEA39BA63B1Ull,
      0x1DD01AAFCD53486AUll, 0x1FCA8A92FD719F85Ull, 0xFC7C95D827357AFAUll, 0x18A6A990C8B35EBDUll,0xCCCB7005C6B9C28DUll, 0x3BDBB92C43B17F26Ull, 0xAA70B5B4F89695A2Ull, 0xE94C39A54A98307FUll,
      0xB7A0B174CFF6F36EUll, 0xD4DBA84729AF48ADUll, 0x2E18BC1AD9704A68Ull, 0x2DE0966DAF2F8B1CUll,0xB9C11D5B1E43A07EUll, 0x64972D68DEE33360Ull, 0x94628D38D0C20584Ull, 0xDBC0D2B6AB90A559Ull,
      0xD2733C4335C6A72FUll, 0x7E75D99D94A70F4DUll, 0x6CED1983376FA72BUll, 0x97FCAACBF030BC24Ull,0x7B77497B32503B12Ull, 0x8547EDDFB81CCB94Ull, 0x79999CDFF70902CBUll, 0xCFFE1939438E9B24Ull,
      0x829626E3892D95D7Ull, 0x92FAE24291F2B3F1Ull, 0x63E22C147B9C3403Ull, 0xC678B6D860284A1CUll,0x5873888850659AE7Ull, 0x0981DCD296A8736DUll, 0x9F65789A6509A440Ull, 0x9FF38FED72E9052FUll,
      0xE479EE5B9930578CUll, 0xE7F28ECD2D49EECDUll, 0x56C074A581EA17FEUll, 0x5544F7D774B14AEFUll,0x7B3F0195FC6F290FUll, 0x12153635B2C0CF57Ull, 0x7F5126DBBA5E0CA7Ull, 0x7A76956C3EAFB413Ull,
      0x3D5774A11D31AB39Ull, 0x8A1B083821F40CB4Ull, 0x7B4A38E32537DF62Ull, 0x950113646D1D6E03Ull,0x4DA8979A0041E8A9Ull, 0x3BC36E078F7515D7Ull, 0x5D0A12F27AD310D1Ull, 0x7F9D1A2E1EBE1327Ull,
   },
   {

      
      0xDA3A361B1C5157B1Ull, 0xDCDD7D20903D0C25Ull, 0x36833336D068F707Ull, 0xCE68341F79893389Ull,0xAB9090168DD05F34Ull, 0x43954B3252DC25E5Ull, 0xB438C2B67F98E5E9Ull, 0x10DCD78E3851A492Ull,
      0xDBC27AB5447822BFUll, 0x9B3CDB65F82CA382Ull, 0xB67B7896167B4C84Ull, 0xBFCED1B0048EAC50Ull,0xA9119B60369FFEBDUll, 0x1FFF7AC80904BF45Ull, 0xAC12FB171817EEE7Ull, 0xAF08DA9177DDA93DUll,
      0x1B0CAB936E65C744Ull, 0xB559EB1D04E5E932Ull, 0xC37B45B3F8D6F2BAUll, 0xC3A9DC228CAAC9E9Ull,0xF3B8B6675A6507FFUll, 0x9FC477DE4ED681DAUll, 0x67378D8ECCEF96CBUll, 0x6DD856D94D259236Ull,
      0xA319CE15B0B4DB31Ull, 0x073973751F12DD5EUll, 0x8A8E849EB32781A5Ull, 0xE1925C71285279F5Ull,0x74C04BF1790C0EFEUll, 0x4DDA48153C94938AUll, 0x9D266D6A1CC0542CUll, 0x7440FB816508C4FEUll,
      0x13328503DF48229FUll, 0xD6BF7BAEE43CAC40Ull, 0x4838D65F6EF6748FUll, 0x1E152328F3318DEAUll,0x8F8419A348F296BFUll, 0x72C8834A5957B511Ull, 0xD7A023A73260B45CUll, 0x94EBC8ABCFB56DAEUll,
      0x9FC10D0F989993E0Ull, 0xDE68A2355B93CAE6Ull, 0xA44CFE79AE538BBEUll, 0x9D1D84FCCE371425Ull,0x51D2B1AB2DDFB636Ull, 0x2FD7E4B9E72CD38CUll, 0x65CA5B96B7552210Ull, 0xDD69A0D8AB3B546DUll,
      0x604D51B25FBF70E2Ull, 0x73AA8A564FB7AC9EUll, 0x1A8C1E992B941148Ull, 0xAAC40A2703D9BEA0Ull,0x764DBEAE7FA4F3A6Ull, 0x1E99B96E70A9BE8BUll, 0x2C5E9DEB57EF4743Ull, 0x3A938FEE32D29981Ull,
      0x26E6DB8FFDF5ADFEUll, 0x469356C504EC9F9DUll, 0xC8763C5B08D1908CUll, 0x3F6C6AF859D80055Ull,0x7F7CC39420A3A545Ull, 0x9BFB227EBDF4C5CEUll, 0x89039D79D6FC5C5CUll, 0x8FE88B57305E2AB6Ull,
   },
   {
      
      
      0xA09E8C8C35AB96DEUll, 0xFA7E393983325753Ull, 0xD6B6D0ECC617C699Ull, 0xDFEA21EA9E7557E3Ull,0xB67C1FA481680AF8Ull, 0xCA1E3785A9E724E5Ull, 0x1CFC8BED0D681639Ull, 0xD18D8549D140CAEAUll,
      0x4ED0FE7E9DC91335Ull, 0xE4DBF0634473F5D2Ull, 0x1761F93A44D5AEFEUll, 0x53898E4C3910DA55Ull,0x734DE8181F6EC39AUll, 0x2680B122BAA28D97Ull, 0x298AF231C85BAFABUll, 0x7983EED3740847D5Ull,
      0x66C1A2A1A60CD889Ull, 0x9E17E49642A3E4C1Ull, 0xEDB454E7BADC0805Ull, 0x50B704CAB602C329Ull,0x4CC317FB9CDDD023Ull, 0x66B4835D9EAFEA22Ull, 0x219B97E26FFC81BDUll, 0x261E4E4C0A333A9DUll,
      0x1FE2CCA76517DB90Ull, 0xD7504DFA8816EDBBUll, 0xB9571FA04DC089C8Ull, 0x1DDC0325259B27DEUll,0xCF3F4688801EB9AAUll, 0xF4F5D05C10CAB243Ull, 0x38B6525C21A42B0EUll, 0x36F60E2BA4FA6800Ull,
      0xEB3593803173E0CEUll, 0x9C4CD6257C5A3603Ull, 0xAF0C317D32ADAA8AUll, 0x258E5A80C7204C4BUll,0x8B889D624D44885DUll, 0xF4D14597E660F855Ull, 0xD4347F66EC8941C3Ull, 0xE699ED85B0DFB40DUll,
      0x2472F6207C2D0484Ull, 0xC2A1E7B5B459AEB5Ull, 0xAB4F6451CC1D45ECUll, 0x63767572AE3D6174Ull,0xA59E0BD101731A28Ull, 0x116D0016CB948F09Ull, 0x2CF9C8CA052F6E9FUll, 0x0B090A7560A968E3Ull,
      0xABEEDDB2DDE06FF1Ull, 0x58EFC10B06A2068DUll, 0xC6E57A78FBD986E0Ull, 0x2EAB8CA63CE802D7Ull,0x14A195640116F336Ull, 0x7C0828DD624EC390Ull, 0xD74BBE77E6116AC7Ull, 0x804456AF10F5FB53Ull,
      0xEBE9EA2ADF4321C7Ull, 0x03219A39EE587A30Ull, 0x49787FEF17AF9924Ull, 0xA1E9300CD8520548Ull,0x5B45E522E4B1B4EFUll, 0xB49C3B3995091A36Ull, 0xD4490AD526F14431Ull, 0x12A8F216AF9418C2Ull,
   },
   {  
      0x001F837CC7350524Ull, 0x1877B51E57A764D5Ull, 0xA2853B80F17F58EEUll, 0x993E1DE72D36D310Ull,0xB3598080CE64A656Ull, 0x252F59CF0D9F04BBUll, 0xD23C8E176D113600Ull, 0x1BDA0492E7E4586EUll,
      0x21E0BD5026C619BFUll, 0x3B097ADAF088F94EUll, 0x8D14DEDB30BE846EUll, 0xF95CFFA23AF5F6F4Ull,0x3871700761B3F743Ull, 0xCA672B91E9E4FA16Ull, 0x64C8E531BFF53B55Ull, 0x241260ED4AD1E87DUll,
      0x106C09B972D2E822Ull, 0x7FBA195410E5CA30Ull, 0x7884D9BC6CB569D8Ull, 0x0647DFEDCD894A29Ull,0x63573FF03E224774Ull, 0x4FC8E9560F91B123Ull, 0x1DB956E450275779Ull, 0xB8D91274B9E9D4FBUll,
      0xA2EBEE47E2FBFCE1Ull, 0xD9F1F30CCD97FB09Ull, 0xEFED53D75FD64E6BUll, 0x2E6D02C36017F67FUll,0xA9AA4D20DB084E9BUll, 0xB64BE8D8B25396C1Ull, 0x70CB6AF7C2D5BCF0Ull, 0x98F076A4F7A2322EUll,
      0xBF84470805E69B5FUll, 0x94C3251F06F90CF3Ull, 0x3E003E616A6591E9Ull, 0xB925A6CD0421AFF3Ull,0x61BDD1307C66E300Ull, 0xBF8D5108E27E0D48Ull, 0x240AB57A8B888B20Ull, 0xFC87614BAF287E07Ull,
      0xEF02CDD06FFDB432Ull, 0xA1082C0466DF6C0AUll, 0x8215E577001332C8Ull, 0xD39BB9C3A48DB6CFUll,0x2738259634305C14Ull, 0x61CF4F94C97DF93DUll, 0x1B6BACA2AE4E125BUll, 0x758F450C88572E0BUll,
      0x959F587D507A8359Ull, 0xB063E962E045F54DUll, 0x60E8ED72C0DFF5D1Ull, 0x7B64978555326F9FUll,0xFD080D236DA814BAUll, 0x8C90FD9B083F4558Ull, 0x106F72FE81E2C590Ull, 0x7976033A39F7D952Ull,
      0xA4EC0132764CA04BUll, 0x733EA705FAE4FA77Ull, 0xB4D8F77BC3E56167Ull, 0x9E21F4F903B33FD9Ull,0x9D765E419FB69F6DUll, 0xD30C088BA61EA5EFUll, 0x5D94337FBFAF7F5BUll, 0x1A4E4822EB4D7A59Ull,
   },
   {
      0x6FFE73E81B637FB3Ull, 0xDDF957BC36D8B9CAUll, 0x64D0E29EEA8838B3Ull, 0x08DD9BDFD96B9F63Ull,0x087E79E5A57D1D13Ull, 0xE328E230E3E2B3FBUll, 0x1C2559E30F0946BEUll, 0x720BF5F26F4D2EAAUll,
      0xB0774D261CC609DBUll, 0x443F64EC5A371195Ull, 0x4112CF68649A260EUll, 0xD813F2FAB7F5C5CAUll,0x660D3257380841EEUll, 0x59AC2C7873F910A3Ull, 0xE846963877671A17Ull, 0x93B633ABFA3469F8Ull,
      0xC0C0F5A60EF4CDCFUll, 0xCAF21ECD4377B28CUll, 0x57277707199B8175Ull, 0x506C11B9D90E8B1DUll,0xD83CC2687A19255FUll, 0x4A29C6465A314CD1Ull, 0xED2DF21216235097Ull, 0xB5635C95FF7296E2Ull,
      0x22AF003AB672E811Ull, 0x52E762596BF68235Ull, 0x9AEBA33AC6ECC6B0Ull, 0x944F6DE09134DFB6Ull,0x6C47BEC883A7DE39Ull, 0x6AD047C430A12104Ull, 0xA5B1CFDBA0AB4067Ull, 0x7C45D833AFF07862Ull,
      0x5092EF950A16DA0BUll, 0x9338E69C052B8E7BUll, 0x455A4B4CFE30E3F5Ull, 0x6B02E63195AD0CF8Ull,0x6B17B224BAD6BF27Ull, 0xD1E0CCD25BB9C169Ull, 0xDE0C89A556B9AE70Ull, 0x50065E535A213CF6Ull,
      0x9C1169FA2777B874Ull, 0x78EDEFD694AF1EEDUll, 0x6DC93D9526A50E68Ull, 0xEE97F453F06791EDUll,0x32AB0EDB696703D3Ull, 0x3A6853C7E70757A7Ull, 0x31865CED6120F37DUll, 0x67FEF95D92607890Ull,
      0x1F2B1D1F15F6DC9CUll, 0xB69E38A8965C6B65Ull, 0xAA9119FF184CCCF4Ull, 0xF43C732873F24C13Ull,0xFB4A3D794A9A80D2Ull, 0x3550C2321FD6109CUll, 0x371F77E76BB8417EUll, 0x6BFA9AAE5EC05779Ull,
      0xCD04F3FF001A4778Ull, 0xE3273522064480CAUll, 0x9F91508BFFCFC14AUll, 0x049A7F41061A9E60Ull,0xFCB6BE43A9F2FE9BUll, 0x08DE8A1C7797DA9BUll, 0x8F9887E6078735A1Ull, 0xB5B4071DBFC73A66Ull,
   },
   {
      0x230E343DFBA08D33Ull, 0x43ED7F5A0FAE657DUll, 0x3A88A0FBBCB05C63Ull, 0x21874B8B4D2DBC4FUll,0x1BDEA12E35F6A8C9Ull, 0x53C065C6C8E63528Ull, 0xE34A1D250E7A8D6BUll, 0xD6B04D3B7651DD7EUll,
      0x5E90277E7CB39E2DUll, 0x2C046F22062DC67DUll, 0xB10BB459132D0A26Ull, 0x3FA9DDFB67E2F199Ull,0x0E09B88E1914F7AFUll, 0x10E8B35AF3EEAB37Ull, 0x9EEDECA8E272B933Ull, 0xD4C718BC4AE8AE5FUll,
      0x81536D601170FC20Ull, 0x91B534F885818A06Ull, 0xEC8177F83F900978Ull, 0x190E714FADA5156EUll,0xB592BF39B0364963Ull, 0x89C350C893AE7DC1Ull, 0xAC042E70F8B383F2Ull, 0xB49B52E587A1EE60Ull,
      0xFB152FE3FF26DA89Ull, 0x3E666E6F69AE2C15Ull, 0x3B544EBE544C19F9Ull, 0xE805A1E290CF2456Ull,0x24B33C9D7ED25117Ull, 0xE74733427B72F0C1Ull, 0x0A804D18B7097475Ull, 0x57E3306D881EDB4FUll,
      0x4AE7D6A36EB5DBCBUll, 0x2D8D5432157064C8Ull, 0xD1E649DE1E7F268BUll, 0x8A328A1CEDFE552CUll,0x07A3AEC79624C7DAUll, 0x84547DDC3E203C94Ull, 0x990A98FD5071D263Ull, 0x1A4FF12616EEFC89Ull,
      0xF6F7FD1431714200Ull, 0x30C05B1BA332F41CUll, 0x8D2636B81555A786Ull, 0x46C9FEB55D120902Ull,0xCCEC0A73B49C9921Ull, 0x4E9D2827355FC492Ull, 0x19EBB029435DCB0FUll, 0x4659D2B743848A2CUll,
      0x963EF2C96B33BE31Ull, 0x74F85198B05A2E7DUll, 0x5A0F544DD2B1FB18Ull, 0x03727073C2E134B1Ull,0xC7F6AA2DE59AEA61Ull, 0x352787BAA0D7C22FUll, 0x9853EAB63B5E0B35Ull, 0xABBDCDD7ED5C0860Ull,
      0xCF05DAF5AC8D77B0Ull, 0x49CAD48CEBF4A71EUll, 0x7A4C10EC2158C4A6Ull, 0xD9E92AA246BF719EUll,0x13AE978D09FE5557Ull, 0x730499AF921549FFUll, 0x4E4B705B92903BA4Ull, 0xFF577222C14F0A3AUll,
      
   },
   {
      0x55B6344CF97AAFAEUll, 0xB862225B055B6960Ull, 0xCAC09AFBDDD2CDB4Ull, 0xDAF8E9829FE96B5FUll,0xB5FDFC5D3132C498Ull, 0x310CB380DB6F7503Ull, 0xE87FBB46217A360EUll, 0x2102AE466EBB1148Ull,
      0xF8549E1A3AA5E00DUll, 0x07A69AFDCC42261AUll, 0xC4C118BFE78FEAAEUll, 0xF9F4892ED96BD438Ull,0x1AF3DBE25D8F45DAUll, 0xF5B4B0B0D2DEEEB4Ull, 0x962ACEEFA82E1C84Ull, 0x046E3ECAAF453CE9Ull,
      0xF05D129681949A4CUll, 0x964781CE734B3C84Ull, 0x9C2ED44081CE5FBDUll, 0x522E23F3925E319EUll,0x177E00F9FC32F791Ull, 0x2BC60A63A6F3B3F2Ull, 0x222BBFAE61725606Ull, 0x486289DDCC3D6780Ull,
      0x7DC7785B8EFDFC80Ull, 0x8AF38731C02BA980Ull, 0x1FAB64EA29A2DDF7Ull, 0xE4D9429322CD065AUll,0x9DA058C67844F20CUll, 0x24C0E332B70019B0Ull, 0x233003B5A6CFE6ADUll, 0xD586BD01C5C217F6Ull,
      0x5E5637885F29BC2BUll, 0x7EBA726D8C94094BUll, 0x0A56A5F0BFE39272Ull, 0xD79476A84EE20D06Ull,0x9E4C1269BAA4BF37Ull, 0x17EFEE45B0DEE640Ull, 0x1D95B0A5FCF90BC6Ull, 0x93CBE0B699C2585DUll,
      0x65FA4F227A2B6D79Ull, 0xD5F9E858292504D5Ull, 0xC2B5A03F71471A6FUll, 0x59300222B4561E00Ull,0xCE2F8642CA0712DCUll, 0x7CA9723FBB2E8988Ull, 0x2785338347F2BA08Ull, 0xC61BB3A141E50E8CUll,
      0x150F361DAB9DEC26Ull, 0x9F6A419D382595F4Ull, 0x64A53DC924FE7AC9Ull, 0x142DE49FFF7A7C3DUll,0x0C335248857FA9E7Ull, 0x0A9C32D5EAE45305Ull, 0xE6C42178C4BBB92EUll, 0x71F1CE2490D20B07Ull,
      0xF1BCC3D275AFE51AUll, 0xE728E8C83C334074Ull, 0x96FBF83A12884624Ull, 0x81A1549FD6573DA5Ull,0x5FA7867CAF35E149Ull, 0x56986E2EF3ED091BUll, 0x917F1DD5F8886C61Ull, 0xD20D8C88C8FFE65FUll,
   },
};

// ===== /src/core/uci.cpp =====
// uci.cpp
#include <iostream>
#include <sstream>
#include <vector>
#include <thread>
#include "search/perft.hpp"
#include "core/uci.hpp"
#include "core/utils.hpp"
#include "core/board.hpp"
#include "core/move.hpp"
#include "core/polyglot.hpp"
#include "eval/evaluation.hpp"
#include "eval/eval_nnue.hpp"
#include "search/search.hpp"
#include "search/transpositionTable.hpp"

std::thread searchThread;

void handlePosition(std::istringstream &iss)
{
    std::string positionType, token;
    std::string fen = "";

    iss >> positionType;
    
    if (positionType == "startpos")
    {
        board->parseFen(START_FEN);
        resetNNUEAccumulator();
    }
    else if (positionType == "fen")
    {
        // Read exactly 6 FEN fields
        for (int i = 0; i < 6; i++) {
            std::string field;
            iss >> field;
            fen += field;
            if (i < 5) fen += " ";
        }
        
        // std::cout << "fen : " << fen << std::endl; // todo 
        board->parseFen(fen);
        resetNNUEAccumulator();
    }

    // Now read remaining tokens (should be "moves" if present)
    while (iss >> token)
    {
        if (token == "moves")
        {
            while (iss >> token)
            {
                int move = parseMove(token);
                if (!move) break;
                makeMove(move);
            }
            break;  // No need to process more after "moves"
        }
    }
}

void handleSearch(std::istringstream &iss)
{
    int depth = MAX_DEPTH, time = 0, inc = 0, movetime = 0, movestogo = 30;
    std::string token;

    while (iss >> token)
    {
        if (token == "depth")
            iss >> depth;
        else if (token == "perft"){
            iss >> depth;
            perftTest(depth);
            return;
        }
        else if (token == "movetime")
            iss >> movetime;
        else if (token == "movestogo")
            iss >> movestogo;
        else if (board->side == WHITE && token == "wtime")
            iss >> time;
        else if (board->side == BLACK && token == "btime")
            iss >> time;
        else if (board->side == WHITE && token == "winc")
            iss >> inc;
        else if (board->side == BLACK && token == "binc")
            iss >> inc;
    }

    searchController->depth = depth;
    searchController->startTime = getCurrTime();

    if (movetime > 0)
    {
        searchController->timeSet = true;
        time = movetime;
    }
    else
    {
        time += inc;
        searchController->timeSet = static_cast<bool>(time);

        if (movestogo <= 0)
        {
            movestogo = 1; // Avoid division by zero
        }
        int perMove = time / movestogo;

        // Safety cap: never allocate more than 70% of the RAW remaining clock
        // to a single move, no matter how small movestogo is (e.g. movestogo=1).
        int maxAllowed = static_cast<int>(time * 0.7);
        perMove = std::min(perMove, maxAllowed);

        constexpr int MOVE_OVERHEAD = 50;
        perMove -= MOVE_OVERHEAD;
        if (perMove < 1)
            perMove = 1;

        time = perMove;
    }

    // std::cout<<"time: " <<time <<std::endl;
    // std::cout<<"startTime: " <<searchController->startTime <<std::endl;
    // std::cout<<"stopTime: " <<searchController->stopTime <<std::endl;
    // std::cout<<"timeSet: " <<searchController->timeSet <<std::endl;

    if (searchThread.joinable())
    {
        searchController->stopped = true;
        searchThread.join();
        searchController->stopped = false;
    }

    searchController->stopTime = searchController->startTime + time;
    searchThread = std::thread(searchPosition);
}

void handleOptions(std::istringstream &iss)
{
    std::string token;
    std::string optionName;
    std::string optionValue;

    while (iss >> token)
    {
        if (token == "name")
        {
            iss >> optionName;
        }
        else if (token == "value")
        {
            iss >> optionValue;
        }
    }
    if (optionName == "usebook")
    {
        searchController->useBook = (optionValue == "true") ? true : false;
        if (searchController->useBook)
        {
            printf("book move on\n");
        }
        else{
            printf("book move off\n");
        }
    }
    else if ( optionName == "Hash"){
        int mb = std::stoi(optionValue);
        transpositionTable->resize(mb);
    }
}

void UCI()
{
    std::string input, command;
    std::string positionType, fen;

    while (true)
    {
        std::getline(std::cin, input);
        std::istringstream iss(input);
        iss >> command;
        if (command == "uci")
        {
            std::cout << "id name " << name << std::endl;
            std::cout << "id author " << author << std::endl;
            std::cout << "option name Hash type spin default 16 min 1 max 4096\n";
            std::cout << "option name usebook type check default " 
                      << (searchController->useBook ? "true" : "false") 
                      << std::endl;

            std::cout << "uciok" << std::endl;
        }
        else if (command == "isready")
        {
            std::cout << "readyok" << std::endl;
        }
        else if (command == "setoption")
        {
            handleOptions(iss);
        }
        else if (command == "ucinewgame")
        {
            newGame();
        }
        else if (command == "position")
        {
            handlePosition(iss);
        }
        else if (command == "go")
        {
            handleSearch(iss);
        }
        else if (command == "stop")
        {
            if (searchThread.joinable())
            {
                searchController->stopped = true;
                searchThread.join();
            }
        }
        else if (command == "quit")
        {
            if (searchThread.joinable())
            {
                searchController->stopped = true;
                searchThread.join();
            }
            break;
        }
        else if (command == "d")
        {
            board->print();
        }
        else if (command == "flip"){
            board->side ^= 1;
            board->print();
        }
        else if (command == "move")
        {
            std::string token;
            iss >> token;
            int move = parseMove(token);
            if (!move)
            {
                printf("enter a valid move\n");
                continue;
            }
            makeMove(move);
            board->print();

            // engine move
            if(isGameOver()){
                if(board->checkSq != SQ_NONE){
                    printf("Game over by Checkmate\n");
                }
                else{
                    printf("Draw\n");
                }
                continue;
            }

            searchController->depth = MAX_DEPTH;
            searchController->startTime = getCurrTime();
            searchController->stopTime = searchController->startTime + 2000;
            searchController->timeSet = true;

            int engineMove = searchPosition();
            if (engineMove)
            {
                makeMove(engineMove);
                board->print();
            }
            else
            {
                printf("engine is unable to think\n");
            }
        }
        else if (command == "undo")
        {
            takeMove();
        }
        else if (command == "book")
        {
            readBook();
        }
        else if (command == "eval")
        {
            std::cout << "evalscore "
                    << eval_trace()
                    << std::endl;
        }
        if(command == "help" || command == "--help" || command == "-help" || command == "?"){
            printHelp();
        }
    }
}

// ===== /src/core/uci.hpp =====
// uci.hpp
#pragma once
#include <string>

// Engine name and author
const std::string name = "Chanakya";
const std::string author = "Abhijeet Singh";

void UCI();

// ===== /src/core/utils.cpp =====
#include "core/bitboard.hpp"
#include "core/zobristKeys.hpp"
#include "core/movegen.hpp"
#include "core/move.hpp"
#include "eval/eval_nnue.hpp"
#include <iostream>

void hashPiece(int sq, int piece)
{
    board->positionKey ^= pieceKeys[piece][sq];
}
void hashEnPassant()
{
    board->positionKey ^= pieceKeys[PIECE_EMPTY][board->enPassantSq];
}
void hashCastle()
{
    board->positionKey ^= castleKeys[board->castlePermission];
}
void hashSide()
{
    board->positionKey ^= sideKey;
}

U64 getRookAttacks(int sq)
{
    // getPieces(BOTH) is now an O(1) load off Bitboard::occupied[] (see
    // bitboard.hpp/cpp) instead of OR-ing 12 piece bitboards together
    // on every call - this function runs on every sliding move
    // generated and every isUnderAttack() check.
    U64 allPieces = bitboard->getPieces(BOTH);
    U64 blocker = allPieces & bitboard->rookAttacks[sq];

    int index = (blocker * rookMagics[sq]) >> (64 - 12);
    return bitboard->rookLookupTable[sq][index];
}

U64 getBishopAttacks(int sq)
{
    U64 allPieces = bitboard->getPieces(BOTH);
    U64 blocker = allPieces & bitboard->bishopAttacks[sq];

    int index = (blocker * bishopMagics[sq]) >> (64 - 12);
    return bitboard->bishopLookupTable[sq][index];
}

bool isUnderAttack(int sq, int attackingSide)
{
    if (attackingSide == BLACK)
    {
        // Pawn, knight, and king attacks - cheap array lookups, checked first
        if (bitboard->pieces[PIECE_BP] & bitboard->pawnAttacks[WHITE][sq])
            return true;
        if (bitboard->pieces[PIECE_BN] & bitboard->knightAttacks[sq])
            return true;
        if (bitboard->pieces[PIECE_BK] & bitboard->kingAttacks[sq])
            return true;

        // Rook + queen share the rook attack pattern. Skip the magic
        // lookup entirely (multiply, shift, 32KB table probe) when
        // black has neither piece left on the board - common in
        // endgames and free when it doesn't apply.
        U64 rookLike = bitboard->pieces[PIECE_BR] | bitboard->pieces[PIECE_BQ];
        if (rookLike && (rookLike & getRookAttacks(sq)))
            return true;

        // Bishop + queen share the bishop attack pattern - same skip.
        U64 bishopLike = bitboard->pieces[PIECE_BB] | bitboard->pieces[PIECE_BQ];
        if (bishopLike && (bishopLike & getBishopAttacks(sq)))
            return true;
    }
    else
    {
        if (bitboard->pieces[PIECE_WP] & bitboard->pawnAttacks[BLACK][sq])
            return true;
        if (bitboard->pieces[PIECE_WN] & bitboard->knightAttacks[sq])
            return true;
        if (bitboard->pieces[PIECE_WK] & bitboard->kingAttacks[sq])
            return true;

        U64 rookLike = bitboard->pieces[PIECE_WR] | bitboard->pieces[PIECE_WQ];
        if (rookLike && (rookLike & getRookAttacks(sq)))
            return true;

        U64 bishopLike = bitboard->pieces[PIECE_WB] | bitboard->pieces[PIECE_WQ];
        if (bishopLike && (bishopLike & getBishopAttacks(sq)))
            return true;
    }
    return false;
}

int materialDraw()
{

    if (!board->pieceCount[PIECE_WR] && !board->pieceCount[PIECE_BR] && !board->pieceCount[PIECE_WQ] && !board->pieceCount[PIECE_BQ])
    {
        if (!board->pieceCount[PIECE_BB] && !board->pieceCount[PIECE_WB])
        {
            if (board->pieceCount[PIECE_WN] < 3 && board->pieceCount[PIECE_BN] < 3)
            {
                return true;
            }
        }
        else if (!board->pieceCount[PIECE_WN] && !board->pieceCount[PIECE_BN])
        {
            if (abs(board->pieceCount[PIECE_WB] - board->pieceCount[PIECE_BB]) < 2)
            {
                return true;
            }
        }
        else if ((board->pieceCount[PIECE_WN] < 3 && !board->pieceCount[PIECE_WB]) || (board->pieceCount[PIECE_WB] == 1 && !board->pieceCount[PIECE_WN]))
        {
            if ((board->pieceCount[PIECE_BN] < 3 && !board->pieceCount[PIECE_BB]) || (board->pieceCount[PIECE_BB] == 1 && !board->pieceCount[PIECE_BN]))
            {
                return true;
            }
        }
    }
    else if (!board->pieceCount[PIECE_WQ] && !board->pieceCount[PIECE_BQ])
    {
        if (board->pieceCount[PIECE_WR] == 1 && board->pieceCount[PIECE_BR] == 1)
        {
            if ((board->pieceCount[PIECE_WN] + board->pieceCount[PIECE_WB]) < 2 && (board->pieceCount[PIECE_BN] + board->pieceCount[PIECE_BB]) < 2)
            {
                return true;
            }
        }
        else if (board->pieceCount[PIECE_WR] == 1 && !board->pieceCount[PIECE_BR])
        {
            if ((board->pieceCount[PIECE_WN] + board->pieceCount[PIECE_WB] == 0) && (((board->pieceCount[PIECE_BN] + board->pieceCount[PIECE_BB]) == 1) || ((board->pieceCount[PIECE_BN] + board->pieceCount[PIECE_BB]) == 2)))
            {
                return true;
            }
        }
        else if (board->pieceCount[PIECE_BR] == 1 && !board->pieceCount[PIECE_WR])
        {
            if ((board->pieceCount[PIECE_BN] + board->pieceCount[PIECE_BB] == 0) && (((board->pieceCount[PIECE_WN] + board->pieceCount[PIECE_WB]) == 1) || ((board->pieceCount[PIECE_WN] + board->pieceCount[PIECE_WB]) == 2)))
            {
                return true;
            }
        }
    }
    return false;
}

void newGame()
{
    board->parseFen(START_FEN);
    // call after every parseFen (full refresh, not incremental)
    resetNNUEAccumulator();
    // more
}

int parseMove(std::string &move_str)
{
    if (move_str.length() < 4) return 0;
    if (move_str[0] < 'a' && move_str[0] > 'h') return 0;
    if (move_str[1] < '1' && move_str[1] > '8') return 0;
    if (move_str[2] < 'a' && move_str[2] > 'h') return 0;
    if (move_str[3] < '1' && move_str[3] > '8') return 0;

    int from = fileRank2Sq(move_str[0] - 'a', move_str[1] - '1');
    int to = fileRank2Sq(move_str[2] - 'a', move_str[3] - '1');
    int move;
    int promotionPiece = PIECE_EMPTY;

    if (move_str.length() == 5)
    {
        switch (move_str[4])
        {
            case 'q': promotionPiece = (move_str[3] == '8')? PIECE_WQ : PIECE_BQ; break;
            case 'r': promotionPiece = (move_str[3] == '8')? PIECE_WR : PIECE_BR; break;
            case 'b': promotionPiece = (move_str[3] == '8')? PIECE_WB : PIECE_BB; break;
            case 'n': promotionPiece = (move_str[3] == '8')? PIECE_WN : PIECE_BN; break;

            default: break;
        }
    }

    MoveList moves;
    generateMoves(moves);
    for (int i = 0; i < moves.count; ++i)
    {
        move = moves.moves[i].move;

        if (move::getFrom(move) == from &&
            move::getTo(move) == to &&
            move::getPromotionPiece(move) == promotionPiece)
        {
            return move;
        }
    }
    return 0;
}

int bigPieceCount(int side)
{
    if (side == WHITE)
        return board->pieceCount[PIECE_WN] + board->pieceCount[PIECE_WB] + board->pieceCount[PIECE_WR] + board->pieceCount[PIECE_WQ];
    else
        return board->pieceCount[PIECE_BN] + board->pieceCount[PIECE_BB] + board->pieceCount[PIECE_BR] + board->pieceCount[PIECE_BQ];
}

bool isGameOver()
{
    MoveList moves;
    generateMoves(moves);
    // No move left to play
    if (moves.count == 0) return true;

    // Check Legal move
    for (int i = 0; i < moves.count; ++i)
    {
        int move = moves.moves[i].move;
        if (makeMove(move))
        {
            takeMove();
            return false;
        }
    }

    return true;
}

void printHelp()
{
    std::cout
        << "\n"
        << "Chanakya Chess Engine - Command Reference\n"
        << "=========================================\n"
        << "\n"
        << "UCI Protocol Commands:\n"
        << "  uci                       Identify engine, list options, print 'uciok'\n"
        << "  isready                   Sync command, engine replies 'readyok'\n"
        << "  setoption name <n> value <v>\n"
        << "                            Set an engine option, e.g.:\n"
        << "                              setoption name usebook value true\n"
        << "                              setoption name Hash value 128\n"
        << "\n"
        << "  ucinewgame                Reset engine state for a new game\n"
        << "  position startpos [moves <m1> <m2> ...]\n"
        << "                            Set position to the standard start, optionally\n"
        << "                            followed by moves in long algebraic form\n"
        << "\n"
        << "  position fen <fen> [moves <m1> <m2> ...]\n"
        << "                            Set position from a FEN string\n"
        << "\n"
        << "  go [depth <d>] [movetime <ms>] [wtime <ms>] [btime <ms>]\n"
        << "     [winc <ms>] [binc <ms>] [movestogo <n>] [perft <d>]\n"
        << "                            Start a search with the given time/depth controls\n"
        << "                            'go perft <d>' runs a perft test instead of a search\n"
        << "\n"
        << "  stop                      Stop the current search early\n"
        << "  quit                      Exit the engine\n"
        << "\n\n"
        << "Debug / Manual Testing Commands (non-UCI, not sent by GUIs):\n"
        << "  d                         Print the current board position\n"
        << "  move <move>               Make a move (e.g. move e2e4)\n"
        << "  undo                      Undo the last move made\n"
        << "  book                      Show opening book moves for the current position\n"
        << "  eval                      Print the static evaluation of the current position\n"
        << "  help                      Show this message\n"
        << std::endl;
}
// ===== /src/core/utils.hpp =====
// utils.hpp
#pragma once
#include "core/defs.hpp"

void hashPiece(int sq, int piece);
void hashEnPassant();
void hashCastle();
void hashSide();

bool isUnderAttack(int sq, int attackingSide);
U64 getRookAttacks(int sq);
U64 getBishopAttacks(int sq);
int materialDraw();
void newGame();
int parseMove(std::string &move_str);
int bigPieceCount(int side);
bool isGameOver();
void printHelp();
// ===== /src/core/zobristKeys.hpp =====
// zobristKeys.hpp
#pragma once

const long long pieceKeys[13][64]{
    {
        0x5b1ecd20, 0x7ed83b59, 0x7a0e679e, 0xbf1323b,  0x10625894, 0x65c92c15, 0x142dd5d9, 0x4b929997,
        0x730cd6aa, 0x23c44eae, 0x7288f23d, 0x2a5943c1, 0x6b1ca129, 0x1ba6c98,  0x50c085a9, 0x4b33da6d,
        0x6e91b0bc, 0x2cd2e761, 0x473a249c, 0x7692dee0, 0x4d826ef5, 0x172f99b1, 0x29fc7565, 0x627f93fc,
        0x79a49257, 0x5b01094,  0x26ea13db, 0x6f11dbb4, 0x79c47588, 0x1df93d8e, 0x6de14d40, 0x34b466d8,
        0x1a9ba3f3, 0x40d8762c, 0x1f09fe0c, 0x5ea0f1c,  0x4484b84a, 0x5358488d, 0x61cc9dda, 0xa3a201,
        0x23f6560c, 0x31e9e85e, 0x2047963e, 0x469bc08d, 0x78eb35be, 0x1888f60d, 0x3ad85904, 0x66b9a994,
        0x31a81865, 0x59ba0aee, 0x764b4a3b, 0x78743c2a, 0x5f9547a6, 0xa563efc,  0x2ff2fcf6, 0x5846c84,
        0x3d935b41, 0x30bfc48d, 0x249103b4, 0xfab712b,  0x5af01880, 0x60baec87, 0x33700a56, 0x2d89296d
    },
    {
        0x2be5d589, 0x7d965169, 0x5398c310, 0x15d4dd41, 0x7bd974b0, 0x60d3fa3a, 0x3e82a336, 0x78a1ded6,
        0x6735c287, 0x19ac0e28, 0x5f0946d,  0x638226fd, 0x24f4d70c, 0x38dcf5d5, 0x40bb98d8, 0x78176eca,
        0x16cf7f39, 0x43f66022, 0x499b71ed, 0x34de008e, 0x7fa605b7, 0x209637a2, 0x3ed9ca6,  0x798c7b24,
        0x6fbc5e69, 0x16c83c7b, 0x2ac6c24,  0x2582a9d7, 0x5e814041, 0x59c14bd9, 0x1b6eb630, 0x1837db42,
        0x51d87804, 0x3d9edc63, 0x7cf58375, 0x3296e4f9, 0x4cf7869c, 0x69eae335, 0x46a15abe, 0x26cf7e73,
        0x5c3fed,   0x588b87c5, 0x789f4346, 0x317aa21f, 0x2ba8467c, 0x1ebba18f, 0x60cfb58c, 0x4ab3c187,
        0x40ac4c9f, 0x75052d83, 0x6f64e925, 0x6169e517, 0x5ac22714, 0x4fc6f259, 0x150c40b5, 0x3a0c3f98,
        0x5b667a70, 0x3f8137c5, 0x6a782f6d, 0x3c715d3c, 0x69e39327, 0x62a97589, 0x5bcf03fd, 0x6081bb00
    },
    {
        0x6d900e5d, 0x1ed243bb, 0x2e9c3fcc, 0x52443a66, 0x45f382c2, 0x4c8da845, 0x528e8cee, 0x18e4a829,
        0x5f91a7c2, 0x1ed86ba6, 0xefcac8d,  0x4dd81f01, 0x217c420a, 0x73745aa5, 0x7de3f285, 0x7aad5212,
        0x28cbb63b, 0x3ef8da16, 0x567c3db5, 0x78d89931, 0xbf9b96b,  0x50b4951f, 0x5e25808f, 0x74c38003,
        0x6de4ea07, 0x396285c,  0x20882cee, 0x2693931c, 0x6b8a8b17, 0x23d0aec3, 0x1f24407a, 0x50670bef,
        0x15675978, 0x31c0c5a2, 0x1ce62565, 0x3a9c49e5, 0x70482ffb, 0x428afa62, 0x7c8bf41b, 0x7ae0667b,
        0x449779bc, 0x6ba232b4, 0x43aecc70, 0x2f04176,  0x34f76771, 0x4abeda85, 0x543f9962, 0x9a755a5,
        0x16989b2d, 0x52d71d3f, 0x628563e9, 0x68e4bffb, 0x35ec3306, 0x392b99e6, 0x17f74d72, 0x18fa7698,
        0x4dca888e, 0x77b9b9e8, 0x45f388e2, 0xdfe6c9e,  0x5bfe5562, 0x7f6eba81, 0x6d50094c, 0x7a4b18f8
    },
    {
        0x55825584, 0x70b25ce6, 0x4ee3afda, 0x61e2d04b, 0x58d36c9f, 0x7d0e6d0,  0x145ebc6b, 0x24ca8151,
        0x53ac85c2, 0x1f8e2989, 0x5f587934, 0x56e89e13, 0x3893efbc, 0x75a47108, 0x5e8d215,  0x13064d96,
        0x26ab8416, 0x78dad039, 0x30d756f3, 0x559df23e, 0x4dfb96fc, 0xbaa199e,  0x47de4343, 0x238e9224,
        0x1fe0deb0, 0x5d79bab6, 0x18de6437, 0x7b1ad033, 0x742bd9b6, 0x2f307450, 0x5f9efe18, 0xc844fbc,
        0x7f78e42e, 0x4459bab2, 0x31fc83f2, 0x74940651, 0x3c9c5b8d, 0x4d8d49c9, 0x2bb21d28, 0x2cd72cd8,
        0x5ef3e894, 0x2dfdcae6, 0x7386549d, 0x218b01f8, 0x102da6a3, 0x7ac3d2e6, 0xda14321,  0x5ef6d4cc,
        0x6be6f829, 0x13a9070e, 0x7bb995b4, 0x496f8c4f, 0x5ad145ab, 0x3af867d5, 0x52f8ae69, 0x6f6b1688,
        0x4eb24f24, 0x2ad5188e, 0x76b2649e, 0x3ad7f567, 0x6db6d33a, 0x88da637,  0x31293c3e, 0x56cffa58
    },
    {
        0x1ea9310f, 0x53efe576, 0x268215a3, 0x6f2440aa, 0x7c9eb4a7, 0x62e58f54, 0x44c7cb21, 0x43a9e24b,
        0x2aecc4b7, 0x10f14e9a, 0x1b1fb6cb, 0x4cb95a11, 0x35265a9f, 0x45213563, 0x63e30fe,  0x3a8005dc,
        0x43c477f2, 0x42a44769, 0x31e6d29c, 0x31f611ac, 0x6ec9cd73, 0x4ccd693b, 0x31f2a5a8, 0x6a75d1e2,
        0x7bf3c3e9, 0x2b84d6f9, 0x5fcb131a, 0x6ef9948e, 0xefb93f2,  0x33eed695, 0x67977fb4, 0x62f2571c,
        0xe813520,  0x5dd1feae, 0x60cbaa00, 0x78c276a2, 0x71a8edc8, 0x3daac9cd, 0x47ad36ad, 0x49cc47aa,
        0x972cd21,  0x7ef21f13, 0x61c41fba, 0x53b475c0, 0x15c1d89d, 0x2a6466e4, 0x66d72cd9, 0x76ede51d,
        0x78be8c87, 0x55e6324d, 0x51d8fee1, 0x3ad4d1be, 0x41d830ed, 0x75cba8d4, 0x74ba20a9, 0x6a670ef6,
        0x177de56c, 0x59caaa6d, 0x14a43089, 0x6fc2df1c, 0x3aa3cb97, 0x34321c39, 0x59a22b90, 0x41ad6bd3
    },
    {
        0x7ae217c,  0x60ebf174, 0x10edd21b, 0x5c7a50d9, 0x5dfbb87c, 0x41c4e301, 0x58cc0424, 0x7ebd756,
        0xef0a34e,  0x2c2ecd01, 0x6ce4e16f, 0x5b8564d6, 0x2fe16777, 0x5ec197d,  0x20ef8f71, 0x48a8499a,
        0x1baf9f13, 0x2d1aa37f, 0x99e464d,  0x13f27d1c, 0x3b9829f4, 0x4a32cd8f, 0xb3e3e3b,  0x2b8e4238,
        0x759e0d69, 0x28e59c6d, 0x78a6ec12, 0x29ed9a1f, 0x4cadad43, 0x5c62fa2,  0x1a705527, 0x51ae0bf0,
        0x4d444537, 0x7559d7eb, 0x148bb7eb, 0x4890d498, 0x79c7ec5c, 0x32b3d012, 0x3387e0bd, 0x2f30f0,
        0x544e0b94, 0x5bf5dd74, 0x33beae4d, 0x54806af5, 0x2810fbb9, 0x38af3fc9, 0x57be35c4, 0x9902062,
        0x885aaba,  0x29e7aa5b, 0x57e7b249, 0x7fe9a12,  0x14819901, 0x45aa0323, 0x1f976290, 0x7537ef46,
        0x5bd17b52, 0x6ea5daaa, 0xeb9b48e,  0x629f21f6, 0x16bc309c, 0xce7b2c9,  0x13bc0fdb, 0x768f4541
    },
    {
        0x64908e15, 0xe852791,  0x52a66cb3, 0x81ffb49,  0x16808770, 0x51e6f0fe, 0x73b45b20, 0x38da63ab,
        0x609e3404, 0x25ef26d9, 0x450620ca, 0x78cb0a6a, 0x2a6cf187, 0x1f37d9a,  0x5bac54d2, 0x1fe3ed90,
        0x16e71280, 0x11ca1ef4, 0x5d5014a0, 0x7e0ae5b6, 0x139fe102, 0x33f15b10, 0x6fed9523, 0x350a16d3,
        0x17cb6aa2, 0x70b18645, 0x3ecd72ca, 0x6a882003, 0x16b121d8, 0x4fa16e2,  0x7bb9dc3b, 0x185bb846,
        0x459ace33, 0x318dd142, 0x17112503, 0x69c35dc9, 0x43ce6eef, 0x78a0cdbf, 0x563dee65, 0x60b0bd5a,
        0x1bdd5ccf, 0x500d7e14, 0x5f887d4c, 0x46c1fb15, 0x29a0e382, 0x4622de6d, 0x66bce877, 0x5589b6f5,
        0x4cfe1275, 0x2674e844, 0x16e361f,  0x3192c869, 0x7d120e50, 0x5feb27bf, 0x502c0b2a, 0x4ed5b81b,
        0x903313e,  0x30058044, 0x6af2ccf2, 0x42349b1b, 0xccf8514,  0x1af7afc1, 0x16c59bf4, 0x1fcd1164
    },
    {
        0x3d86d11f, 0x7c8e8ec2, 0x56defe7a, 0x58bc08fe, 0x664604df, 0x44f75bba, 0x68fff3b8, 0x6698474b,
        0x26705a63, 0x12d7b653, 0x722f01f9, 0x72b633b8, 0x101c8f38, 0x58a30f66, 0x7df6bb51, 0x467f8544,
        0x5807bdef, 0x28fa1611, 0x268f09f0, 0x5fa27b7f, 0xe9de1fb,  0x7688fbba, 0x1a17c642, 0x5215263f,
        0x58b31169, 0x65c7c43e, 0x4c665623, 0x6fe31412, 0x2073ddc7, 0x2dcc0c95, 0x20b72f67, 0x37b4aec3,
        0x2d997f40, 0x645072e0, 0x1ce3c311, 0x254a4c9a, 0x7dc04e0d, 0x427df820, 0x4c8385c4, 0x5890500d,
        0x178af56b, 0x2a3c44fa, 0x600d2fb6, 0x5ac0dac2, 0x22a039dd, 0x6f633ca5, 0x772592cf, 0x4ef65156,
        0x79fc8cdc, 0x47782508, 0x2ab734ec, 0x18e846d5, 0x4cb65ff1, 0x2d5f54e2, 0x26900139, 0x2831b6dc,
        0xcd6e113,  0x4aec3e7a, 0x98682f0,  0x17dcd21b, 0x689dbb73, 0x3bf764ba, 0xd9fbeb8,  0x54ed69c1
    },
    {
        0x14b1f84f, 0x41add185, 0x1b8f62dd, 0x63912e7b, 0x33f3e3a5, 0x32c9f376, 0x2adbbbec, 0x6de324f8,
        0x3c4e0c77, 0x478607f0, 0x4d9971b9, 0x52e211fc, 0x3ce385d6, 0x37d80c00, 0x6554bc30, 0x4538586a,
        0x1c6d8113, 0x1255c396, 0x184bec8,  0x1f885206, 0x2356d977, 0x6f78cbc,  0x61a60319, 0x64753115,
        0x7dd27879, 0x69fc77d0, 0xcc6fb43,  0x6ef5a139, 0x6dbbbdf0, 0x589b6da0, 0x56bcdbc,  0x2a96dd4d,
        0xf100133,  0x15e41d2e, 0x2a89258e, 0x79b2c337, 0x376d13f9, 0x79afe5d1, 0x7badd8ad, 0x539c9594,
        0x14eeb502, 0x6eaee823, 0x54edd009, 0x68e164cc, 0x49090604, 0x39846ad5, 0x3486baa9, 0x412bf6cd,
        0x76c29f51, 0x69b9eb71, 0x5e3ffce2, 0x312a2c0e, 0x4ebdf85f, 0xccb3f46,  0x45b8a4dd, 0x43b2c970,
        0x6a80d2e,  0x2d55bdaa, 0x277a4088, 0x20eef5ee, 0x63bb2e74, 0x51c8ab48, 0x608afa46, 0x5ee56b7c
    },
    {
        0x3c842e42, 0x54cde5d9, 0x2ab72123, 0x5d36ddcf, 0x4d259e48, 0x36829dee, 0x28804ccf, 0x51f38c8,
        0x5e05d99,  0x67b7fd55, 0x24a9f878, 0x75e3d050, 0x15a3cd98, 0xac54a22,  0x4b5f7708, 0x26f0d02d,
        0x26e301c6, 0x40947f2a, 0x4be1ab80, 0x8811ec8,  0x32b85553, 0xdd838c4,  0x5ca5d8e4, 0x4f85a44,
        0x12866752, 0x13cb81f8, 0x4dae99ca, 0x1ab78f15, 0x248c819f, 0x4c10e173, 0x5dde35be, 0x7aa4227a,
        0x23f4fb0f, 0x6e927053, 0x59ecf6a2, 0x3fa55b0e, 0x4640fd7e, 0x2dfc87a3, 0x419fc115, 0x663a2be8,
        0x6ad06f9c, 0x7d158462, 0x5fcd8bd5, 0x5cddfaca, 0x4d92f37f, 0x3a02fb4,  0x2d5d626a, 0x14d01189,
        0x20c9fc8e, 0x54a1867b, 0x3aea404a, 0x7f8acf6d, 0x7aaee497, 0x7c9efec4, 0x462e6dd7, 0x4727170c,
        0x3c0511c7, 0x2bf9b950, 0x7d33379,  0x41ddd951, 0x4d497c2b, 0x73cdc4eb, 0x6c22c4,   0x32dfe2ed
    },
    {
        0x5d2add8,  0x1c5f15bd, 0x2896775e, 0x1c059ba5, 0x42b7fe78, 0x9d47336,  0x872a201,  0x48c5fbb5,
        0x27d09f82, 0x39a20eee, 0x7fa9495e, 0x77fb1661, 0x79f9c5fe, 0x22fa1a3d, 0x36da8017, 0x49fb2344,
        0x20bf7b1a, 0x782224e1, 0x20fc8fa,  0x37b3355b, 0x246086a5, 0x4ba086f,  0x55ea6c21, 0x44bde456,
        0x36a52ddb, 0x6352248e, 0x429db965, 0x4f88edf1, 0x3acde1df, 0x1cc9aadc, 0x3ae010c4, 0x56a00e52,
        0x32ca9c63, 0x6f475e3b, 0x7a984a85, 0x718328cf, 0x4fba7de4, 0x5283d77f, 0x757822c1, 0x2dcc88e8,
        0x179cc220, 0x7196a8bc, 0x69c554bc, 0x36b1ed93, 0x7bdf0322, 0x4f71cc42, 0x664b9997, 0x10a1e7eb,
        0x16de753e, 0xb88b5a6,  0x46f64143, 0x5a3749cf, 0x95f1a86,  0x58164f3a, 0x79b7d448, 0xce5dbad,
        0x7b5ac23e, 0x12e2d146, 0x40f82ca7, 0x7692ebf9, 0x4aad7fa4, 0x258a6d78, 0x1082ce06, 0x2e14960a
    },
    {
        0xad5af77,  0x53a4e85a, 0x2efc8cce, 0x7682c6b,  0x1a73f7de, 0x40ea313a, 0x515ef778, 0x17e421e1,
        0x22e4e0c9, 0x6b10ab55, 0xfb04cc6,  0x4a51e013, 0x49da8201, 0x568fb09b, 0x5b39c192, 0x57d23303,
        0x56ec73cd, 0x3aa0310b, 0x274db855, 0x6fd7f3c0, 0x1bce49ee, 0x5908325e, 0x1e6ab5c7, 0xd6061fc,
        0x42dccdb1, 0xb959e0b,  0x41edc70a, 0x5396f0b2, 0x4e2c16cf, 0x428e6d00, 0x11b154f1, 0x68fde79e,
        0x388bc7bb, 0x7780fa12, 0x61b3c343, 0x4eb8eea3, 0x51d0a9c5, 0x61093a09, 0x7838ead9, 0x5de7bf2e,
        0x2fcdde3a, 0x1731a15d, 0x11527b7a, 0x592da2c,  0xeba5ff6,  0x16d05fc6, 0x3fb5d111, 0x4b4c66a5,
        0x423060be, 0x162e75fd, 0x8f2de47,  0x605f8384, 0x5ec5cc1a, 0x2fd8fcda, 0x775a2d28, 0x39e70252,
        0x4fd8965a, 0x248dd340, 0x18ba3bde, 0x6bcd490,  0x66507779, 0x71a0aa0,  0x20f20680, 0x2c40f1a2
    },
    {
        0x18f9b0bf, 0x2ec0ef3b, 0x6dcc39c2, 0x741ad5ec, 0x6580babf, 0x8a930fa,  0x6fb470a,  0x4dbc767f,
        0x72f79487, 0x10e34c87, 0x7cdedca2, 0x61ca5ce6, 0x3f3be6c1, 0x573732bd, 0x3c01a928, 0x47d8adaf,
        0x4cf7da73, 0x33a32f12, 0x42631bba, 0x50f972ab, 0x17a15a85, 0x58d9a915, 0x3a521095, 0x42e1ce89,
        0x1da5ceb6, 0x7a827738, 0x1d6fb48,  0x14e571d2, 0x7291aa11, 0x5693ee43, 0x2416c909, 0x6b4cf117,
        0xdaa8570,  0x2b1672e5, 0x443db226, 0x6e884a1,  0x1db1fbc0, 0x54c220df, 0x6c0fdb4,  0x363b4917,
        0x24a96c78, 0x73cb38e4, 0x1824488d, 0x74c9b74,  0x4fb9b4bb, 0x1ef89271, 0x3edb714b, 0xedf2d7e,
        0x51b31a69, 0x5b96111d, 0xfa55610,  0x19347afb, 0x5e63a733, 0x724db89c, 0x10fe9400, 0x1a120bc0,
        0x19840bc3, 0x1f2b3f4a, 0x7097b050, 0x28d7ce85, 0x3b1865ec, 0x41dd453d, 0x2ee0b862, 0x779a9b72
    }
};

const long long castleKeys[] = {
    0x6899fce0, 0x1f8f64bf, 0x18ef168f, 0x61a20fe3, 0x1bf5aee3, 0x14bd1cf6, 0x76ed6f58, 0x5f02036,
    0x3c781964, 0x399217d, 0x6ec85518, 0x4ecfc41c, 0x64ce2ea2, 0x788f8236, 0x277fcb54, 0x7e927d8b,
};

const long long sideKey = 0x4af0b3d2;
// ===== /src/eval/eval_nnue.cpp =====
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
    return (nnuePos.side_to_move() == SF::WHITE)
        ? finalValue
        : -finalValue;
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
    return (nnuePos.side_to_move() == SF::WHITE)
        ? finalValue
        : -finalValue;
}

















// ===== /src/eval/eval_nnue.hpp =====
#pragma once
#include "types.h"     // Stockfish::DirtyPiece
#include "position.h"  // Stockfish::Position, toSFPiece()

// Shared with core/move.cpp's makeMove/takeMove DirtyPiece hook
extern Stockfish::DirtyPiece pendingDP;
extern bool recordingDirty;

void initNNUE();              // call once at startup, before any position is set
void resetNNUEAccumulator();  // call after every parseFen (full refresh, not incremental)
int  evalPositionNNUE();      // replacement for evalPosition()
int  eval_trace();      // replacement for evalPosition()

// eval_nnue.hpp
void nnuePush();
void nnuePop();
// ===== /src/eval/evaluation.cpp =====
// evaluation.cpp
#include "eval/evaluation.hpp"
#include "core/defs.hpp"
#include "core/board.hpp"
#include "core/bitboard.hpp"
#include "core/utils.hpp"
#include <iostream>

const int PawnTable[] = {
    0, 0, 0, 0, 0, 0, 0, 0,
    10, 10, 0, -10, -10, 0, 10, 10,
    5, 0, 0, 5, 5, 0, 0, 5,
    0, 0, 10, 20, 20, 10, 0, 0,
    5, 5, 5, 10, 10, 5, 5, 5,
    10, 10, 10, 20, 20, 10, 10, 10,
    20, 20, 20, 30, 30, 20, 20, 20,
    0, 0, 0, 0, 0, 0, 0, 0};

const int KnightTable[] = {
    0, -10, 0, 0, 0, 0, -10, 0,
    0, 0, 0, 5, 5, 0, 0, 0,
    0, 0, 10, 10, 10, 10, 0, 0,
    0, 0, 10, 20, 20, 10, 5, 0,
    5, 10, 15, 20, 20, 15, 10, 5,
    5, 10, 10, 20, 20, 10, 10, 5,
    0, 0, 5, 10, 10, 5, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0};

const int BishopTable[] = {
    0, 0, -10, 0, 0, -10, 0, 0,
    0, 0, 0, 10, 10, 0, 0, 0,
    0, 0, 10, 15, 15, 10, 0, 0,
    0, 10, 15, 20, 20, 15, 10, 0,
    0, 10, 15, 20, 20, 15, 10, 0,
    0, 0, 10, 15, 15, 10, 0, 0,
    0, 0, 0, 10, 10, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0};

const int RookTable[] = {
    0, 0, 5, 10, 10, 5, 0, 0,
    0, 0, 5, 10, 10, 5, 0, 0,
    0, 0, 5, 10, 10, 5, 0, 0,
    0, 0, 5, 10, 10, 5, 0, 0,
    0, 0, 5, 10, 10, 5, 0, 0,
    0, 0, 5, 10, 10, 5, 0, 0,
    25, 25, 25, 25, 25, 25, 25, 25,
    0, 0, 5, 10, 10, 5, 0, 0};

const int KingO[] = {
    0, 5, 5, -10, -10, 0, 10, 5,
    -30, -30, -30, -30, -30, -30, -30, -30,
    -50, -50, -50, -50, -50, -50, -50, -50,
    -70, -70, -70, -70, -70, -70, -70, -70,
    -70, -70, -70, -70, -70, -70, -70, -70,
    -70, -70, -70, -70, -70, -70, -70, -70,
    -70, -70, -70, -70, -70, -70, -70, -70,
    -70, -70, -70, -70, -70, -70, -70, -70};

const int KingE[] = {
    -50, -10, 0, 0, 0, 0, -10, -50,
    -10, 0, 10, 10, 10, 10, 0, -10,
    0, 10, 20, 20, 20, 20, 10, 0,
    0, 10, 20, 40, 40, 20, 10, 0,
    0, 10, 20, 40, 40, 20, 10, 0,
    0, 10, 20, 20, 20, 20, 10, 0,
    -10, 0, 10, 10, 10, 10, 0, -10,
    -50, -10, 0, 0, 0, 0, -10, -50};

const int BishopPair = 40;
const int PawnIsolated = -10;
const int PawnPassed[] = {0, 5, 10, 20, 35, 60, 100, 200};
const int rookSupportSameFile = 10;
const int rookSupportSameRank = 5;
const int RookOpenFile = 20;
const int RookSemiOpenFile = 10;
const int QueenOpenFile = 10;
const int QueenSemiOpenFile = 5;
const int DoublePawnPenality = -5;
const int PawnSupport = 5;
const int brokenPawnShieldPenalty = -20;
const int exposedKingPenalty = -30;
const int kingZoneAttackPenalty = -10;
const int pawnStormPenalty[2][8] = {
    {0, 65, 35, 20, 10, 5, 0, 0}, // [0] = white
    {0, 0, 5, 10, 20, 35, 65, 0}, // [1] = black
};
const int EndGame_Material = (1 * pieceValue[PIECE_WR]) + (2 * pieceValue[PIECE_WN]) + (2 * pieceValue[PIECE_WP]) + (pieceValue[PIECE_WK]);

// MobilityBonus[phase][piece][mobility];
const int MobilityBonus[2][6][32] = {
    // midgame
    {
        /* Empty  */  {0},                                                                                                                           
        /* Pawns  */  {0},                                                                                                                           
        /* Rooks  */  {-20, -14, -8, -2, 4, 10, 14, 19, 23, 26, 27, 28, 29, 30, 31, 32},                                                            
        /* Knights*/  {-38, -25, -12, 0, 12, 25, 31, 38, 38},                                                                                       
        /* Bishops*/  {-25, -11, 3, 17, 31, 45, 57, 65, 71, 74, 76, 78, 79, 80, 81, 81},                                                            
        /* Queens */  {-10, -8, -6, -3, -1, 1, 3, 5, 8, 10, 12, 15, 16, 17, 18, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20} 
    },
    // endgame
    {
        /* Empty   */ {0},
        /* Pawns   */ {0},
        /* Rooks   */ {-36, -19, -3, 13, 29, 46, 62, 79, 95, 106, 111, 114, 116, 117, 118, 118},
        /* Knights */ {-33, -23, -13, -3, 7, 17, 22, 27, 27},
        /* Bishops */ {-30, -16, -2, 12, 26, 40, 52, 60, 65, 69, 71, 73, 74, 75, 76, 76},
        /* Queens  */ {-18, -13, -7, -2, 3, 8, 13, 19, 23, 27, 32, 34, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35} 
    }
};

int kingSafety(int kingSq, int color)
{
    if (kingSq >= 64) return 0;

    int score = 0, sq;
    U64 pawnBitboard = (color == WHITE) ? bitboard->pieces[PIECE_WP] : bitboard->pieces[PIECE_BP];
    U64 enemyPawnBitboard = (color == WHITE) ? bitboard->pieces[PIECE_BP] : bitboard->pieces[PIECE_WP];

    U64 pawnShieldMask = 0ULL, missingPawn, pawnStorm;

    switch (kingSq)
    {
        case SQ_B1:
            pawnShieldMask = (7ULL << 8);
            pawnStorm = enemyPawnBitboard & 0x70707070700ULL;
            break;
        case SQ_C1:
            pawnShieldMask = (7ULL << 9);
            pawnStorm = enemyPawnBitboard & 0xe0e0e0e0e00ULL;
            break;
        case SQ_G1:
            pawnShieldMask = (7ULL << 13);
            pawnStorm = enemyPawnBitboard & 0xe0e0e0e0e000ULL;
            break;
        case SQ_B8:
            pawnShieldMask = (7ULL << 48);
            pawnStorm = enemyPawnBitboard & 0x7070707070000ULL;
            break;
        case SQ_C8:
            pawnShieldMask = (7ULL << 49);
            pawnStorm = enemyPawnBitboard & 0xe0e0e0e0e0000ULL;
            break;
        case SQ_G8:
            pawnShieldMask = (7ULL << 53);
            pawnStorm = enemyPawnBitboard & 0xe0e0e0e0e00000ULL;
            break;

        default:
            break;
    }

    // non zero pawnShildMask indicating king is on reasonalbe sq
    if (pawnShieldMask)
    {
        missingPawn = (~pawnBitboard) & pawnShieldMask;

        // ============== pawn shield evaluation
        score += __builtin_popcountll(missingPawn) * brokenPawnShieldPenalty;
        while (missingPawn)
        {
            sq = __builtin_ctzll(missingPawn);
            if ((pawnBitboard & bitboard->fileMasks[sq % 8]) == 0)
            {
                score += exposedKingPenalty;
            }
            missingPawn &= missingPawn - 1;
        }

        // ============== pawn storm evaluation
        while (pawnStorm)
        {
            sq = __builtin_ctzll(pawnStorm);
            score += pawnStormPenalty[color][sq / 8];
            pawnStorm &= pawnStorm - 1;
        }
    }

    // minor piece attack on a king zone

    U64 knightBitboard = (color == WHITE) ? bitboard->pieces[PIECE_BN] : bitboard->pieces[PIECE_WN];
    U64 bishopBitboard = (color == WHITE) ? bitboard->pieces[PIECE_BB] : bitboard->pieces[PIECE_WB];
    U64 kingAttack = bitboard->kingAttacks[kingSq];

    while (knightBitboard)
    {
        sq = __builtin_ctzll(knightBitboard);
        U64 knightAttack = bitboard->knightAttacks[sq];
        score += kingZoneAttackPenalty * __builtin_popcountll(kingAttack & knightAttack);
        knightBitboard &= knightBitboard - 1;
    }

    while (bishopBitboard)
    {
        sq = __builtin_ctzll(bishopBitboard);
        U64 bishopAttack = getBishopAttacks(sq);
        if (kingAttack & bishopAttack)
            score += kingZoneAttackPenalty;
        bishopBitboard &= bishopBitboard - 1;
    }

    return score;
}

int evalPosition()
{

    int score = board->material[WHITE] - board->material[BLACK];
    int mobility = 0, sq;
    U64 allWhitePieces = bitboard->getPieces(WHITE);
    U64 allBlackPieces = bitboard->getPieces(BLACK);

    bool isEndgame = (board->material[BLACK] <= EndGame_Material && board->material[WHITE] <= EndGame_Material) ||
                     (board->material[BLACK] + board->material[WHITE] <= EndGame_Material * 2) ||
                     (board->pieceCount[PIECE_WP] <= 4 && board->pieceCount[PIECE_BP] <= 4);

    // printf("material: %d\n", score);
    // =================================================================
    // ============================= PAWN ==============================
    // =================================================================
    U64 pieceBitboard = bitboard->pieces[PIECE_WP];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score += PawnTable[sq];

        // supporter pawn
        if (bitboard->pawnAttacks[WHITE][sq] & bitboard->pieces[PIECE_WP])
        {
            score += PawnSupport;
        }
        // isolated pawn penality
        if ((bitboard->isolatedPawnMask[sq] & bitboard->pieces[PIECE_WP]) == 0)
        {
            score += PawnIsolated;
        }
        // passed pawn
        if ((bitboard->passedPawnMask[WHITE][sq] & bitboard->pieces[PIECE_BP]) == 0)
        {
            score += PawnPassed[sq / 8];
        }
    }
    pieceBitboard = bitboard->pieces[PIECE_BP];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= PawnTable[MIRROR_64[sq]];

        // supporter pawn
        if (bitboard->pawnAttacks[BLACK][sq] & bitboard->pieces[PIECE_BP])
        {
            score -= PawnSupport;
        }
        // isolated pawn penality
        if ((bitboard->isolatedPawnMask[sq] & bitboard->pieces[PIECE_BP]) == 0)
        {
            score -= PawnIsolated;
        }
        // passed pawn
        if ((bitboard->passedPawnMask[BLACK][sq] & bitboard->pieces[PIECE_WP]) == 0)
        {
            score -= PawnPassed[7 - sq / 8];
        }
    }

    U64 whitePawns = bitboard->pieces[PIECE_WP];
    U64 blackPawns = bitboard->pieces[PIECE_BP];

    for (int file = 0; file < 8; file++)
    {
        int whiteCount = __builtin_popcountll(whitePawns & bitboard->fileMasks[file]);
        int blackCount = __builtin_popcountll(blackPawns & bitboard->fileMasks[file]);

        if (whiteCount > 1)
            score += whiteCount * DoublePawnPenality;

        if (blackCount > 1)
            score -= blackCount * DoublePawnPenality;
    }

    // =================================================================
    // ============================ KNIGHT =============================
    // =================================================================

    pieceBitboard = bitboard->pieces[PIECE_WN];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score += KnightTable[sq];

        // mobility bonus
        mobility = __builtin_popcountll(bitboard->knightAttacks[sq] & ~allWhitePieces);
        score += MobilityBonus[isEndgame][MOB_KNIGHT][mobility];
    }

    pieceBitboard = bitboard->pieces[PIECE_BN];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= KnightTable[MIRROR_64[sq]];

        // mobility bonus
        mobility = __builtin_popcountll(bitboard->knightAttacks[sq] & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][MOB_KNIGHT][mobility];
    }
    // printf("Knight: %d\n", score);
    // =================================================================
    // ============================ BISHOP =============================
    // =================================================================
    pieceBitboard = bitboard->pieces[PIECE_WB];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score += BishopTable[sq];

        // mobility bonus
        mobility = __builtin_popcountll(getBishopAttacks(sq) & ~allWhitePieces);
        score += MobilityBonus[isEndgame][MOB_BISHOP][mobility];
    }

    pieceBitboard = bitboard->pieces[PIECE_BB];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= BishopTable[MIRROR_64[sq]];

        // mobility bonus
        mobility = __builtin_popcountll(getBishopAttacks(sq) & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][MOB_BISHOP][mobility];
    }
    // printf("Bishop: %d\n", score);

    // =================================================================
    // ============================= ROOK ==============================
    // =================================================================

    U64 rookAttack = 0ULL;
    U64 allWhiteRooks = bitboard->pieces[PIECE_WR];
    pieceBitboard = allWhiteRooks;
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        rookAttack = getRookAttacks(sq);
        score += RookTable[sq];

        // Build a mask of all OTHER white rooks (exclude current sq)
        U64 otherRooks = allWhiteRooks & ~(1ULL << sq);

        // Brothers
        if (rookAttack & bitboard->fileMasks[sq % 8] & otherRooks)
        {
            score += rookSupportSameFile;
        }
        if (rookAttack & bitboard->rankMasks[sq / 8] & otherRooks)
        {
            score += rookSupportSameRank;
        }

        // mobility bonus
        mobility = __builtin_popcountll(rookAttack & ~allWhitePieces);
        score += MobilityBonus[isEndgame][MOB_ROOK][mobility];

        // Taretary penetration
        if (rankOf(sq) == RANK_7) {
            // bonus if white rook attacks black pawns on 7th rank
            U64 attackedPawns = rookAttack & bitboard->pieces[PIECE_BP] & bitboard->rankMasks[RANK_7];
            if (attackedPawns) {
                score += 20 * __builtin_popcountll(attackedPawns);  // Per pawn attacked
            }
            // bonus if white rook is on same file/rank as black king
            int blackKingSq = __builtin_ctzll(bitboard->pieces[PIECE_BK]);
            int rookFile = fileOf(sq);
            int kingFile = fileOf(blackKingSq);
            if (abs(rookFile - kingFile) <= 1) {
                score += 40;  // Rook near king = dangerous!
            }
        }

        // Check if there are no pawns (both white and black) on this file.
        if (((bitboard->pieces[PIECE_WP] | bitboard->pieces[PIECE_BP]) & bitboard->fileMasks[sq % 8]) == 0)
        {
            score += RookOpenFile;
        }
        // Otherwise, if only the opponent's pawns remain on this file,
        else if ((bitboard->pieces[PIECE_WP] & bitboard->fileMasks[sq % 8]) == 0)
        {
            score += RookSemiOpenFile;
        }
    }

    U64 allBlackRooks = bitboard->pieces[PIECE_BR];
    pieceBitboard = allBlackRooks;

    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= RookTable[MIRROR_64[sq]];
        rookAttack = getRookAttacks(sq);

        U64 otherRooks = allBlackRooks & ~(1ULL << sq);

        // Brothers
        if (rookAttack & bitboard->fileMasks[sq % 8] & otherRooks)
        {
            score -= rookSupportSameFile;
        }
        if (rookAttack & bitboard->rankMasks[sq / 8] & otherRooks)
        {
            score -= rookSupportSameRank;
        }

        // Mobility bonus
        mobility = __builtin_popcountll(rookAttack & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][MOB_ROOK][mobility];

        // Taretary penetration
        if (rankOf(sq) == RANK_2) {
            // bonus if black rook attacks white pawns on 2nd rank
            U64 attackedPawns = rookAttack & bitboard->pieces[PIECE_WP] & bitboard->rankMasks[RANK_2];
            if (attackedPawns) {
                score -= 20 * __builtin_popcountll(attackedPawns);  // Per pawn attacked
            }
            // bonus if black rook is on same file/rank as white king
            int whiteKingSq = __builtin_ctzll(bitboard->pieces[PIECE_WK]);
            int rookFile = fileOf(sq);
            int kingFile = fileOf(whiteKingSq);
            if (abs(rookFile - kingFile) <= 1) {
                score -= 40;  // Rook near king = dangerous!
            }
        }

        // Check if there are no pawns (both white and black) on this file.
        if (((bitboard->pieces[PIECE_WP] | bitboard->pieces[PIECE_BP]) & bitboard->fileMasks[sq % 8]) == 0)
        {
            score -= RookOpenFile;
        }
        // Otherwise, if only the opponent's pawns remain on this file,
        else if ((bitboard->pieces[PIECE_BP] & bitboard->fileMasks[sq % 8]) == 0)
        {
            score -= RookSemiOpenFile;
        }
    }

    // printf("Rook: %d\n", score);
    // =================================================================
    // ============================= QUEEN =============================
    // =================================================================

    pieceBitboard = bitboard->pieces[PIECE_WQ];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        // an orthogonal support to rook
        if (getRookAttacks(sq) & bitboard->pieces[PIECE_WR])
        {
            score += rookSupportSameFile;
        }

        // mobility bonus
        mobility = __builtin_popcountll((getRookAttacks(sq) | getBishopAttacks(sq)) & ~allWhitePieces);
        score += MobilityBonus[isEndgame][MOB_QUEEN][mobility];

        // open file bonus
        if (((bitboard->pieces[PIECE_WP] | bitboard->pieces[PIECE_BP]) & bitboard->fileMasks[sq % 8]) == 0)
        {
            score += QueenOpenFile;
        }
        else if ((bitboard->pieces[PIECE_WP] & bitboard->fileMasks[sq % 8]) == 0)
        {
            score += QueenSemiOpenFile;
        }
    }

    pieceBitboard = bitboard->pieces[PIECE_BQ];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        // an orthogonal support from queen
        if (getRookAttacks(sq) & bitboard->pieces[PIECE_BR])
        {
            score -= rookSupportSameFile;
        }

        // mobility bonus
        mobility = __builtin_popcountll((getRookAttacks(sq) | getBishopAttacks(sq)) & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][MOB_QUEEN][mobility];

        // open file bonus
        if (((bitboard->pieces[PIECE_WP] | bitboard->pieces[PIECE_BP]) & bitboard->fileMasks[sq % 8]) == 0)
        {
            score -= QueenOpenFile;
        }
        else if ((bitboard->pieces[PIECE_BP] & bitboard->fileMasks[sq % 8]) == 0)
        {
            score -= QueenSemiOpenFile;
        }
    }
    // printf("Queen: %d\n", score);
    // =================================================================
    // ======================= WHITE KING ==============================
    // =================================================================

    int kingSq = (bitboard->pieces[PIECE_WK]) ? __builtin_ctzll(bitboard->pieces[PIECE_WK]) : 64;

    if (kingSq < 64 && board->material[BLACK] <= EndGame_Material)
    {
        score += KingE[kingSq];
    }
    else if (kingSq < 64)
    {
        score += KingO[kingSq];
    }
    score += kingSafety(kingSq, WHITE);

    // =================================================================
    // ======================= BLACK KING ==============================
    // =================================================================

    kingSq = (bitboard->pieces[PIECE_BK]) ? __builtin_ctzll(bitboard->pieces[PIECE_BK]) : 64;

    if (kingSq < 64 && board->material[WHITE] <= EndGame_Material)
    {
        score -= KingE[MIRROR_64[kingSq]];
    }
    else if (kingSq < 64)
    {
        score -= KingO[MIRROR_64[kingSq]];
    }
    score -= kingSafety(kingSq, BLACK);

    // printf("king: %d\n", score);
    // =================================================================
    // ============================ ADD ON =============================
    // =================================================================

    if (board->pieceCount[PIECE_WB] >= 2)
    {
        score += BishopPair;
    }

    if (board->pieceCount[PIECE_BB] >= 2)
    {
        score -= BishopPair;
    }
    // printf("bonus: %d\n", score);
    return (board->side == WHITE) ? score : -score;
}

// ===== /src/eval/evaluation.hpp =====
// evaluation.hpp
#pragma once
extern const int PawnTable[];
extern const int KnightTable[];
extern const int BishopTable[];
extern const int RookTable[];
extern const int KingO[];
extern const int KingE[];

extern const int BishopPair;
extern const int PawnIsolated;
extern const int PawnPassed[];
extern const int RookOpenFile;
extern const int RookSemiOpenFile;
extern const int QueenOpenFile;
extern const int QueenSemiOpenFile;
extern const int EndGame_Material;

int evalPosition();
// ===== /src/incbin/incbin.h =====
/**
 * @file incbin.h
 * @author Dale Weiler
 * @brief Utility for including binary files
 *
 * Facilities for including binary files into the current translation unit and
 * making use from them externally in other translation units.
 */
#ifndef INCBIN_HDR
#define INCBIN_HDR
#include <limits.h>
#if   defined(__AVX512BW__) || \
      defined(__AVX512CD__) || \
      defined(__AVX512DQ__) || \
      defined(__AVX512ER__) || \
      defined(__AVX512PF__) || \
      defined(__AVX512VL__) || \
      defined(__AVX512F__)
# define INCBIN_ALIGNMENT_INDEX 6
#elif defined(__AVX__)      || \
      defined(__AVX2__)
# define INCBIN_ALIGNMENT_INDEX 5
#elif defined(__SSE__)      || \
      defined(__SSE2__)     || \
      defined(__SSE3__)     || \
      defined(__SSSE3__)    || \
      defined(__SSE4_1__)   || \
      defined(__SSE4_2__)   || \
      defined(__neon__)     || \
      defined(__ARM_NEON)   || \
      defined(__ALTIVEC__)
# define INCBIN_ALIGNMENT_INDEX 4
#elif ULONG_MAX != 0xffffffffu
# define INCBIN_ALIGNMENT_INDEX 3
# else
# define INCBIN_ALIGNMENT_INDEX 2
#endif

/* Lookup table of (1 << n) where `n' is `INCBIN_ALIGNMENT_INDEX' */
#define INCBIN_ALIGN_SHIFT_0 1
#define INCBIN_ALIGN_SHIFT_1 2
#define INCBIN_ALIGN_SHIFT_2 4
#define INCBIN_ALIGN_SHIFT_3 8
#define INCBIN_ALIGN_SHIFT_4 16
#define INCBIN_ALIGN_SHIFT_5 32
#define INCBIN_ALIGN_SHIFT_6 64

/* Actual alignment value */
#define INCBIN_ALIGNMENT \
    INCBIN_CONCATENATE( \
        INCBIN_CONCATENATE(INCBIN_ALIGN_SHIFT, _), \
        INCBIN_ALIGNMENT_INDEX)

/* Stringize */
#define INCBIN_STR(X) \
    #X
#define INCBIN_STRINGIZE(X) \
    INCBIN_STR(X)
/* Concatenate */
#define INCBIN_CAT(X, Y) \
    X ## Y
#define INCBIN_CONCATENATE(X, Y) \
    INCBIN_CAT(X, Y)
/* Deferred macro expansion */
#define INCBIN_EVAL(X) \
    X
#define INCBIN_INVOKE(N, ...) \
    INCBIN_EVAL(N(__VA_ARGS__))
/* Variable argument count for overloading by arity */
#define INCBIN_VA_ARG_COUNTER(_1, _2, _3, N, ...) N
#define INCBIN_VA_ARGC(...) INCBIN_VA_ARG_COUNTER(__VA_ARGS__, 3, 2, 1, 0)

/* Green Hills uses a different directive for including binary data */
#if defined(__ghs__)
#  if (__ghs_asm == 2)
#    define INCBIN_MACRO ".file"
/* Or consider the ".myrawdata" entry in the ld file */
#  else
#    define INCBIN_MACRO "\tINCBIN"
#  endif
#else
#  define INCBIN_MACRO ".incbin"
#endif

#ifndef _MSC_VER
#  define INCBIN_ALIGN \
    __attribute__((aligned(INCBIN_ALIGNMENT)))
#else
#  define INCBIN_ALIGN __declspec(align(INCBIN_ALIGNMENT))
#endif

#if defined(__arm__) || /* GNU C and RealView */ \
    defined(__arm) || /* Diab */ \
    defined(_ARM) /* ImageCraft */
#  define INCBIN_ARM
#endif

#ifdef __GNUC__
/* Utilize .balign where supported */
#  define INCBIN_ALIGN_HOST ".balign " INCBIN_STRINGIZE(INCBIN_ALIGNMENT) "\n"
#  define INCBIN_ALIGN_BYTE ".balign 1\n"
#elif defined(INCBIN_ARM)
/*
 * On arm assemblers, the alignment value is calculated as (1 << n) where `n' is
 * the shift count. This is the value passed to `.align'
 */
#  define INCBIN_ALIGN_HOST ".align " INCBIN_STRINGIZE(INCBIN_ALIGNMENT_INDEX) "\n"
#  define INCBIN_ALIGN_BYTE ".align 0\n"
#else
/* We assume other inline assembler's treat `.align' as `.balign' */
#  define INCBIN_ALIGN_HOST ".align " INCBIN_STRINGIZE(INCBIN_ALIGNMENT) "\n"
#  define INCBIN_ALIGN_BYTE ".align 1\n"
#endif

/* INCBIN_CONST is used by incbin.c generated files */
#if defined(__cplusplus)
#  define INCBIN_EXTERNAL extern "C"
#  define INCBIN_CONST    extern const
#else
#  define INCBIN_EXTERNAL extern
#  define INCBIN_CONST    const
#endif

/**
 * @brief Optionally override the linker section into which size and data is
 * emitted.
 * 
 * @warning If you use this facility, you might have to deal with
 * platform-specific linker output section naming on your own.
 */
#if !defined(INCBIN_OUTPUT_SECTION)
#  if defined(__APPLE__)
#    define INCBIN_OUTPUT_SECTION ".const_data"
#  else
#    define INCBIN_OUTPUT_SECTION ".rodata"
#  endif
#endif

/**
 * @brief Optionally override the linker section into which data is emitted.
 *
 * @warning If you use this facility, you might have to deal with
 * platform-specific linker output section naming on your own.
 */
#if !defined(INCBIN_OUTPUT_DATA_SECTION)
#  define INCBIN_OUTPUT_DATA_SECTION INCBIN_OUTPUT_SECTION
#endif

/**
 * @brief Optionally override the linker section into which size is emitted.
 *
 * @warning If you use this facility, you might have to deal with
 * platform-specific linker output section naming on your own.
 * 
 * @note This is useful for Harvard architectures where program memory cannot
 * be directly read from the program without special instructions. With this you
 * can chose to put the size variable in RAM rather than ROM.
 */
#if !defined(INCBIN_OUTPUT_SIZE_SECTION)
#  define INCBIN_OUTPUT_SIZE_SECTION INCBIN_OUTPUT_SECTION
#endif

#if defined(__APPLE__)
#  include "TargetConditionals.h"
#  if defined(TARGET_OS_IPHONE) && !defined(INCBIN_SILENCE_BITCODE_WARNING)
#    warning "incbin is incompatible with bitcode. Using the library will break upload to App Store if you have bitcode enabled. Add `#define INCBIN_SILENCE_BITCODE_WARNING` before including this header to silence this warning."
#  endif
/* The directives are different for Apple branded compilers */
#  define INCBIN_SECTION         INCBIN_OUTPUT_SECTION "\n"
#  define INCBIN_GLOBAL(NAME)    ".globl " INCBIN_MANGLE INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME "\n"
#  define INCBIN_INT             ".long "
#  define INCBIN_MANGLE          "_"
#  define INCBIN_BYTE            ".byte "
#  define INCBIN_TYPE(...)
#else
#  define INCBIN_SECTION         ".section " INCBIN_OUTPUT_SECTION "\n"
#  define INCBIN_GLOBAL(NAME)    ".global " INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME "\n"
#  if defined(__ghs__)
#    define INCBIN_INT           ".word "
#  else
#    define INCBIN_INT           ".int "
#  endif
#  if defined(__USER_LABEL_PREFIX__)
#    define INCBIN_MANGLE        INCBIN_STRINGIZE(__USER_LABEL_PREFIX__)
#  else
#    define INCBIN_MANGLE        ""
#  endif
#  if defined(INCBIN_ARM)
/* On arm assemblers, `@' is used as a line comment token */
#    define INCBIN_TYPE(NAME)    ".type " INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME ", %object\n"
#  elif defined(__MINGW32__) || defined(__MINGW64__)
/* Mingw doesn't support this directive either */
#    define INCBIN_TYPE(NAME)
#  else
/* It's safe to use `@' on other architectures */
#    define INCBIN_TYPE(NAME)    ".type " INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME ", @object\n"
#  endif
#  define INCBIN_BYTE            ".byte "
#endif

/* List of style types used for symbol names */
#define INCBIN_STYLE_CAMEL 0
#define INCBIN_STYLE_SNAKE 1

/**
 * @brief Specify the prefix to use for symbol names.
 *
 * @note By default this is "g".
 *
 * @code
 * #define INCBIN_PREFIX incbin
 * #include "incbin.h"
 * INCBIN(Foo, "foo.txt");
 *
 * // Now you have the following symbols instead:
 * // const unsigned char incbinFoo<data>[];
 * // const unsigned char *const incbinFoo<end>;
 * // const unsigned int incbinFoo<size>;
 * @endcode
 */
#if !defined(INCBIN_PREFIX)
#  define INCBIN_PREFIX g
#endif

/**
 * @brief Specify the style used for symbol names.
 *
 * Possible options are
 * - INCBIN_STYLE_CAMEL "CamelCase"
 * - INCBIN_STYLE_SNAKE "snake_case"
 *
 * @note By default this is INCBIN_STYLE_CAMEL
 *
 * @code
 * #define INCBIN_STYLE INCBIN_STYLE_SNAKE
 * #include "incbin.h"
 * INCBIN(foo, "foo.txt");
 *
 * // Now you have the following symbols:
 * // const unsigned char <prefix>foo_data[];
 * // const unsigned char *const <prefix>foo_end;
 * // const unsigned int <prefix>foo_size;
 * @endcode
 */
#if !defined(INCBIN_STYLE)
#  define INCBIN_STYLE INCBIN_STYLE_CAMEL
#endif

/* Style lookup tables */
#define INCBIN_STYLE_0_DATA Data
#define INCBIN_STYLE_0_END End
#define INCBIN_STYLE_0_SIZE Size
#define INCBIN_STYLE_1_DATA _data
#define INCBIN_STYLE_1_END _end
#define INCBIN_STYLE_1_SIZE _size

/* Style lookup: returning identifier */
#define INCBIN_STYLE_IDENT(TYPE) \
    INCBIN_CONCATENATE( \
        INCBIN_STYLE_, \
        INCBIN_CONCATENATE( \
            INCBIN_EVAL(INCBIN_STYLE), \
            INCBIN_CONCATENATE(_, TYPE)))

/* Style lookup: returning string literal */
#define INCBIN_STYLE_STRING(TYPE) \
    INCBIN_STRINGIZE( \
        INCBIN_STYLE_IDENT(TYPE)) \

/* Generate the global labels by indirectly invoking the macro with our style
 * type and concatenating the name against them. */
#define INCBIN_GLOBAL_LABELS(NAME, TYPE) \
    INCBIN_INVOKE( \
        INCBIN_GLOBAL, \
        INCBIN_CONCATENATE( \
            NAME, \
            INCBIN_INVOKE( \
                INCBIN_STYLE_IDENT, \
                TYPE))) \
    INCBIN_INVOKE( \
        INCBIN_TYPE, \
        INCBIN_CONCATENATE( \
            NAME, \
            INCBIN_INVOKE( \
                INCBIN_STYLE_IDENT, \
                TYPE)))

/**
 * @brief Externally reference binary data included in another translation unit.
 *
 * Produces three external symbols that reference the binary data included in
 * another translation unit.
 *
 * The symbol names are a concatenation of `INCBIN_PREFIX' before *NAME*; with
 * "Data", as well as "End" and "Size" after. An example is provided below.
 *
 * @param TYPE Optional array type. Omitting this picks a default of `unsigned char`.
 * @param NAME The name given for the binary data
 *
 * @code
 * INCBIN_EXTERN(Foo);
 *
 * // Now you have the following symbols:
 * // extern const unsigned char <prefix>Foo<data>[];
 * // extern const unsigned char *const <prefix>Foo<end>;
 * // extern const unsigned int <prefix>Foo<size>;
 * @endcode
 * 
 * You may specify a custom optional data type as well as the first argument.
 * @code
 * INCBIN_EXTERN(custom_type, Foo);
 * 
 * // Now you have the following symbols:
 * // extern const custom_type <prefix>Foo<data>[];
 * // extern const custom_type *const <prefix>Foo<end>;
 * // extern const unsigned int <prefix>Foo<size>;
 * @endcode
 */
#define INCBIN_EXTERN(...) \
    INCBIN_CONCATENATE(INCBIN_EXTERN_, INCBIN_VA_ARGC(__VA_ARGS__))(__VA_ARGS__)
#define INCBIN_EXTERN_1(NAME, ...) \
    INCBIN_EXTERN_2(unsigned char, NAME)
#define INCBIN_EXTERN_2(TYPE, NAME) \
    INCBIN_EXTERNAL const INCBIN_ALIGN TYPE \
        INCBIN_CONCATENATE( \
            INCBIN_CONCATENATE(INCBIN_PREFIX, NAME), \
            INCBIN_STYLE_IDENT(DATA))[]; \
    INCBIN_EXTERNAL const INCBIN_ALIGN TYPE *const \
    INCBIN_CONCATENATE( \
        INCBIN_CONCATENATE(INCBIN_PREFIX, NAME), \
        INCBIN_STYLE_IDENT(END)); \
    INCBIN_EXTERNAL const unsigned int \
        INCBIN_CONCATENATE( \
            INCBIN_CONCATENATE(INCBIN_PREFIX, NAME), \
            INCBIN_STYLE_IDENT(SIZE))

/**
 * @brief Externally reference textual data included in another translation unit.
 *
 * Produces three external symbols that reference the textual data included in
 * another translation unit.
 *
 * The symbol names are a concatenation of `INCBIN_PREFIX' before *NAME*; with
 * "Data", as well as "End" and "Size" after. An example is provided below.
 *
 * @param NAME The name given for the textual data
 *
 * @code
 * INCBIN_EXTERN(Foo);
 *
 * // Now you have the following symbols:
 * // extern const char <prefix>Foo<data>[];
 * // extern const char *const <prefix>Foo<end>;
 * // extern const unsigned int <prefix>Foo<size>;
 * @endcode
 */
#define INCTXT_EXTERN(NAME) \
    INCBIN_EXTERN_2(char, NAME)

/**
 * @brief Include a binary file into the current translation unit.
 *
 * Includes a binary file into the current translation unit, producing three symbols
 * for objects that encode the data and size respectively.
 *
 * The symbol names are a concatenation of `INCBIN_PREFIX' before *NAME*; with
 * "Data", as well as "End" and "Size" after. An example is provided below.
 *
 * @param TYPE Optional array type. Omitting this picks a default of `unsigned char`.
 * @param NAME The name to associate with this binary data (as an identifier.)
 * @param FILENAME The file to include (as a string literal.)
 *
 * @code
 * INCBIN(Icon, "icon.png");
 *
 * // Now you have the following symbols:
 * // const unsigned char <prefix>Icon<data>[];
 * // const unsigned char *const <prefix>Icon<end>;
 * // const unsigned int <prefix>Icon<size>;
 * @endcode
 * 
 * You may specify a custom optional data type as well as the first argument.
 * These macros are specialized by arity.
 * @code
 * INCBIN(custom_type, Icon, "icon.png");
 *
 * // Now you have the following symbols:
 * // const custom_type <prefix>Icon<data>[];
 * // const custom_type *const <prefix>Icon<end>;
 * // const unsigned int <prefix>Icon<size>;
 * @endcode
 *
 * @warning This must be used in global scope
 * @warning The identifiers may be different if INCBIN_STYLE is not default
 *
 * To externally reference the data included by this in another translation unit
 * please @see INCBIN_EXTERN.
 */
#ifdef _MSC_VER
#  define INCBIN(NAME, FILENAME) \
      INCBIN_EXTERN(NAME)
#else
#  define INCBIN(...) \
     INCBIN_CONCATENATE(INCBIN_, INCBIN_VA_ARGC(__VA_ARGS__))(__VA_ARGS__)
#  if defined(__GNUC__)
#    define INCBIN_1(...) _Pragma("GCC error \"Single argument INCBIN not allowed\"")
#  elif defined(__clang__)
#    define INCBIN_1(...) _Pragma("clang error \"Single argument INCBIN not allowed\"")
#  else
#    define INCBIN_1(...) /* Cannot do anything here */
#  endif
#  define INCBIN_2(NAME, FILENAME) \
      INCBIN_3(unsigned char, NAME, FILENAME)
#  define INCBIN_3(TYPE, NAME, FILENAME) INCBIN_COMMON(TYPE, NAME, FILENAME, /* No terminator for binary data */)
#  define INCBIN_COMMON(TYPE, NAME, FILENAME, TERMINATOR) \
    __asm__(INCBIN_SECTION \
            INCBIN_GLOBAL_LABELS(NAME, DATA) \
            INCBIN_ALIGN_HOST \
            INCBIN_MANGLE INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME INCBIN_STYLE_STRING(DATA) ":\n" \
            INCBIN_MACRO " \"" FILENAME "\"\n" \
                TERMINATOR \
            INCBIN_GLOBAL_LABELS(NAME, END) \
            INCBIN_ALIGN_BYTE \
            INCBIN_MANGLE INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME INCBIN_STYLE_STRING(END) ":\n" \
                INCBIN_BYTE "1\n" \
            INCBIN_GLOBAL_LABELS(NAME, SIZE) \
            INCBIN_ALIGN_HOST \
            INCBIN_MANGLE INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME INCBIN_STYLE_STRING(SIZE) ":\n" \
                INCBIN_INT INCBIN_MANGLE INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME INCBIN_STYLE_STRING(END) " - " \
                           INCBIN_MANGLE INCBIN_STRINGIZE(INCBIN_PREFIX) #NAME INCBIN_STYLE_STRING(DATA) "\n" \
            INCBIN_ALIGN_HOST \
            ".text\n" \
    ); \
    INCBIN_EXTERN(TYPE, NAME)
#endif

/**
 * @brief Include a textual file into the current translation unit.
 * 
 * This behaves the same as INCBIN except it produces char compatible arrays
 * and implicitly adds a null-terminator byte, thus the size of data included
 * by this is one byte larger than that of INCBIN.
 *
 * Includes a textual file into the current translation unit, producing three
 * symbols for objects that encode the data and size respectively.
 *
 * The symbol names are a concatenation of `INCBIN_PREFIX' before *NAME*; with
 * "Data", as well as "End" and "Size" after. An example is provided below.
 *
 * @param NAME The name to associate with this binary data (as an identifier.)
 * @param FILENAME The file to include (as a string literal.)
 *
 * @code
 * INCTXT(Readme, "readme.txt");
 *
 * // Now you have the following symbols:
 * // const char <prefix>Readme<data>[];
 * // const char *const <prefix>Readme<end>;
 * // const unsigned int <prefix>Readme<size>;
 * @endcode
 *
 * @warning This must be used in global scope
 * @warning The identifiers may be different if INCBIN_STYLE is not default
 *
 * To externally reference the data included by this in another translation unit
 * please @see INCBIN_EXTERN.
 */
#if defined(_MSC_VER)
#  define INCTXT(NAME, FILENAME) \
     INCBIN_EXTERN(NAME)
#else
#  define INCTXT(NAME, FILENAME) \
     INCBIN_COMMON(char, NAME, FILENAME, INCBIN_BYTE "0\n")
#endif

#endif
// ===== /src/memory.cpp =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#include "memory.h"

#include <cstdlib>

#if __has_include("features.h")
    #include <features.h>
#endif

#if defined(__linux__) && !defined(__ANDROID__)
    #include <sys/mman.h>
#endif

#if defined(__APPLE__) || defined(__ANDROID__) || defined(__OpenBSD__) \
  || (defined(__GLIBCXX__) && !defined(_GLIBCXX_HAVE_ALIGNED_ALLOC) && !defined(_WIN32)) \
  || defined(__e2k__)
    #define POSIXALIGNEDALLOC
    #include <stdlib.h>
#endif

#ifdef _WIN32
    #if _WIN32_WINNT < 0x0601
        #undef _WIN32_WINNT
        #define _WIN32_WINNT 0x0601  // Force to include needed API prototypes
    #endif

    #ifndef NOMINMAX
        #define NOMINMAX
    #endif

    #include <ios>       // std::hex, std::dec
    #include <iostream>  // std::cerr
    #include <ostream>   // std::endl
    #include <windows.h>

// The needed Windows API for processor groups could be missed from old Windows
// versions, so instead of calling them directly (forcing the linker to resolve
// the calls at compile time), try to load them at runtime. To do this we need
// first to define the corresponding function pointers.

extern "C" {
using OpenProcessToken_t      = bool (*)(HANDLE, DWORD, PHANDLE);
using LookupPrivilegeValueA_t = bool (*)(LPCSTR, LPCSTR, PLUID);
using AdjustTokenPrivileges_t =
  bool (*)(HANDLE, BOOL, PTOKEN_PRIVILEGES, DWORD, PTOKEN_PRIVILEGES, PDWORD);
}
#endif


namespace Stockfish {

// Wrappers for systems where the c++17 implementation does not guarantee the
// availability of aligned_alloc(). Memory allocated with std_aligned_alloc()
// must be freed with std_aligned_free().

void* std_aligned_alloc(size_t alignment, size_t size) {
#if defined(_ISOC11_SOURCE)
    return aligned_alloc(alignment, size);
#elif defined(POSIXALIGNEDALLOC)
    void* mem = nullptr;
    posix_memalign(&mem, alignment, size);
    return mem;
#elif defined(_WIN32) && !defined(_M_ARM) && !defined(_M_ARM64)
    return _mm_malloc(size, alignment);
#elif defined(_WIN32)
    return _aligned_malloc(size, alignment);
#else
    return std::aligned_alloc(alignment, size);
#endif
}

void std_aligned_free(void* ptr) {

#if defined(POSIXALIGNEDALLOC)
    free(ptr);
#elif defined(_WIN32) && !defined(_M_ARM) && !defined(_M_ARM64)
    _mm_free(ptr);
#elif defined(_WIN32)
    _aligned_free(ptr);
#else
    free(ptr);
#endif
}

// aligned_large_pages_alloc() will return suitably aligned memory,
// if possible using large pages.

#if defined(_WIN32)

static void* aligned_large_pages_alloc_windows([[maybe_unused]] size_t allocSize) {

    #if !defined(_WIN64)
    return nullptr;
    #else

    HANDLE hProcessToken{};
    LUID   luid{};
    void*  mem = nullptr;

    const size_t largePageSize = GetLargePageMinimum();
    if (!largePageSize)
        return nullptr;

    // Dynamically link OpenProcessToken, LookupPrivilegeValue and AdjustTokenPrivileges

    HMODULE hAdvapi32 = GetModuleHandle(TEXT("advapi32.dll"));

    if (!hAdvapi32)
        hAdvapi32 = LoadLibrary(TEXT("advapi32.dll"));

    auto OpenProcessToken_f =
      OpenProcessToken_t((void (*)()) GetProcAddress(hAdvapi32, "OpenProcessToken"));
    if (!OpenProcessToken_f)
        return nullptr;
    auto LookupPrivilegeValueA_f =
      LookupPrivilegeValueA_t((void (*)()) GetProcAddress(hAdvapi32, "LookupPrivilegeValueA"));
    if (!LookupPrivilegeValueA_f)
        return nullptr;
    auto AdjustTokenPrivileges_f =
      AdjustTokenPrivileges_t((void (*)()) GetProcAddress(hAdvapi32, "AdjustTokenPrivileges"));
    if (!AdjustTokenPrivileges_f)
        return nullptr;

    // We need SeLockMemoryPrivilege, so try to enable it for the process

    if (!OpenProcessToken_f(  // OpenProcessToken()
          GetCurrentProcess(), TOKEN_ADJUST_PRIVILEGES | TOKEN_QUERY, &hProcessToken))
        return nullptr;

    if (LookupPrivilegeValueA_f(nullptr, "SeLockMemoryPrivilege", &luid))
    {
        TOKEN_PRIVILEGES tp{};
        TOKEN_PRIVILEGES prevTp{};
        DWORD            prevTpLen = 0;

        tp.PrivilegeCount           = 1;
        tp.Privileges[0].Luid       = luid;
        tp.Privileges[0].Attributes = SE_PRIVILEGE_ENABLED;

        // Try to enable SeLockMemoryPrivilege. Note that even if AdjustTokenPrivileges()
        // succeeds, we still need to query GetLastError() to ensure that the privileges
        // were actually obtained.

        if (AdjustTokenPrivileges_f(hProcessToken, FALSE, &tp, sizeof(TOKEN_PRIVILEGES), &prevTp,
                                    &prevTpLen)
            && GetLastError() == ERROR_SUCCESS)
        {
            // Round up size to full pages and allocate
            allocSize = (allocSize + largePageSize - 1) & ~size_t(largePageSize - 1);
            mem       = VirtualAlloc(nullptr, allocSize, MEM_RESERVE | MEM_COMMIT | MEM_LARGE_PAGES,
                                     PAGE_READWRITE);

            // Privilege no longer needed, restore previous state
            AdjustTokenPrivileges_f(hProcessToken, FALSE, &prevTp, 0, nullptr, nullptr);
        }
    }

    CloseHandle(hProcessToken);

    return mem;

    #endif
}

void* aligned_large_pages_alloc(size_t allocSize) {

    // Try to allocate large pages
    void* mem = aligned_large_pages_alloc_windows(allocSize);

    // Fall back to regular, page-aligned, allocation if necessary
    if (!mem)
        mem = VirtualAlloc(nullptr, allocSize, MEM_RESERVE | MEM_COMMIT, PAGE_READWRITE);

    return mem;
}

#else

void* aligned_large_pages_alloc(size_t allocSize) {

    #if defined(__linux__)
    constexpr size_t alignment = 2 * 1024 * 1024;  // 2MB page size assumed
    #else
    constexpr size_t alignment = 4096;  // small page size assumed
    #endif

    // Round up to multiples of alignment
    size_t size = ((allocSize + alignment - 1) / alignment) * alignment;
    void*  mem  = std_aligned_alloc(alignment, size);
    #if defined(MADV_HUGEPAGE)
    madvise(mem, size, MADV_HUGEPAGE);
    #endif
    return mem;
}

#endif

bool has_large_pages() {

#if defined(_WIN32)

    constexpr size_t page_size = 2 * 1024 * 1024;  // 2MB page size assumed
    void*            mem       = aligned_large_pages_alloc_windows(page_size);
    if (mem == nullptr)
    {
        return false;
    }
    else
    {
        aligned_large_pages_free(mem);
        return true;
    }

#elif defined(__linux__)

    #if defined(MADV_HUGEPAGE)
    return true;
    #else
    return false;
    #endif

#else

    return false;

#endif
}


// aligned_large_pages_free() will free the previously memory allocated
// by aligned_large_pages_alloc(). The effect is a nop if mem == nullptr.

#if defined(_WIN32)

void aligned_large_pages_free(void* mem) {

    if (mem && !VirtualFree(mem, 0, MEM_RELEASE))
    {
        DWORD err = GetLastError();
        std::cerr << "Failed to free large page memory. Error code: 0x" << std::hex << err
                  << std::dec << std::endl;
        exit(EXIT_FAILURE);
    }
}

#else

void aligned_large_pages_free(void* mem) { std_aligned_free(mem); }

#endif
}  // namespace Stockfish

// ===== /src/memory.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#ifndef MEMORY_H_INCLUDED
#define MEMORY_H_INCLUDED

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <memory>
#include <new>
#include <type_traits>
#include <utility>

#include "types.h"

namespace Stockfish {

void* std_aligned_alloc(size_t alignment, size_t size);
void  std_aligned_free(void* ptr);

// Memory aligned by page size, min alignment: 4096 bytes
void* aligned_large_pages_alloc(size_t size);
void  aligned_large_pages_free(void* mem);

bool has_large_pages();

// Frees memory which was placed there with placement new.
// Works for both single objects and arrays of unknown bound.
template<typename T, typename FREE_FUNC>
void memory_deleter(T* ptr, FREE_FUNC free_func) {
    if (!ptr)
        return;

    // Explicitly needed to call the destructor
    if constexpr (!std::is_trivially_destructible_v<T>)
        ptr->~T();

    free_func(ptr);
    return;
}

// Frees memory which was placed there with placement new.
// Works for both single objects and arrays of unknown bound.
template<typename T, typename FREE_FUNC>
void memory_deleter_array(T* ptr, FREE_FUNC free_func) {
    if (!ptr)
        return;


    // Move back on the pointer to where the size is allocated
    const size_t array_offset = std::max(sizeof(size_t), alignof(T));
    char*        raw_memory   = reinterpret_cast<char*>(ptr) - array_offset;

    if constexpr (!std::is_trivially_destructible_v<T>)
    {
        const size_t size = *reinterpret_cast<size_t*>(raw_memory);

        // Explicitly call the destructor for each element in reverse order
        for (size_t i = size; i-- > 0;)
            ptr[i].~T();
    }

    free_func(raw_memory);
}

// Allocates memory for a single object and places it there with placement new
template<typename T, typename ALLOC_FUNC, typename... Args>
inline std::enable_if_t<!std::is_array_v<T>, T*> memory_allocator(ALLOC_FUNC alloc_func,
                                                                  Args&&... args) {
    void* raw_memory = alloc_func(sizeof(T));
    ASSERT_ALIGNED(raw_memory, alignof(T));
    return new (raw_memory) T(std::forward<Args>(args)...);
}

// Allocates memory for an array of unknown bound and places it there with placement new
template<typename T, typename ALLOC_FUNC>
inline std::enable_if_t<std::is_array_v<T>, std::remove_extent_t<T>*>
memory_allocator(ALLOC_FUNC alloc_func, size_t num) {
    using ElementType = std::remove_extent_t<T>;

    const size_t array_offset = std::max(sizeof(size_t), alignof(ElementType));

    // Save the array size in the memory location
    char* raw_memory =
      reinterpret_cast<char*>(alloc_func(array_offset + num * sizeof(ElementType)));
    ASSERT_ALIGNED(raw_memory, alignof(T));

    new (raw_memory) size_t(num);

    for (size_t i = 0; i < num; ++i)
        new (raw_memory + array_offset + i * sizeof(ElementType)) ElementType();

    // Need to return the pointer at the start of the array so that
    // the indexing in unique_ptr<T[]> works.
    return reinterpret_cast<ElementType*>(raw_memory + array_offset);
}

//
//
// aligned large page unique ptr
//
//

template<typename T>
struct LargePageDeleter {
    void operator()(T* ptr) const { return memory_deleter<T>(ptr, aligned_large_pages_free); }
};

template<typename T>
struct LargePageArrayDeleter {
    void operator()(T* ptr) const { return memory_deleter_array<T>(ptr, aligned_large_pages_free); }
};

template<typename T>
using LargePagePtr =
  std::conditional_t<std::is_array_v<T>,
                     std::unique_ptr<T, LargePageArrayDeleter<std::remove_extent_t<T>>>,
                     std::unique_ptr<T, LargePageDeleter<T>>>;

// make_unique_large_page for single objects
template<typename T, typename... Args>
std::enable_if_t<!std::is_array_v<T>, LargePagePtr<T>> make_unique_large_page(Args&&... args) {
    static_assert(alignof(T) <= 4096,
                  "aligned_large_pages_alloc() may fail for such a big alignment requirement of T");

    T* obj = memory_allocator<T>(aligned_large_pages_alloc, std::forward<Args>(args)...);

    return LargePagePtr<T>(obj);
}

// make_unique_large_page for arrays of unknown bound
template<typename T>
std::enable_if_t<std::is_array_v<T>, LargePagePtr<T>> make_unique_large_page(size_t num) {
    using ElementType = std::remove_extent_t<T>;

    static_assert(alignof(ElementType) <= 4096,
                  "aligned_large_pages_alloc() may fail for such a big alignment requirement of T");

    ElementType* memory = memory_allocator<T>(aligned_large_pages_alloc, num);

    return LargePagePtr<T>(memory);
}

//
//
// aligned unique ptr
//
//

template<typename T>
struct AlignedDeleter {
    void operator()(T* ptr) const { return memory_deleter<T>(ptr, std_aligned_free); }
};

template<typename T>
struct AlignedArrayDeleter {
    void operator()(T* ptr) const { return memory_deleter_array<T>(ptr, std_aligned_free); }
};

template<typename T>
using AlignedPtr =
  std::conditional_t<std::is_array_v<T>,
                     std::unique_ptr<T, AlignedArrayDeleter<std::remove_extent_t<T>>>,
                     std::unique_ptr<T, AlignedDeleter<T>>>;

// make_unique_aligned for single objects
template<typename T, typename... Args>
std::enable_if_t<!std::is_array_v<T>, AlignedPtr<T>> make_unique_aligned(Args&&... args) {
    const auto func = [](size_t size) { return std_aligned_alloc(alignof(T), size); };
    T*         obj  = memory_allocator<T>(func, std::forward<Args>(args)...);

    return AlignedPtr<T>(obj);
}

// make_unique_aligned for arrays of unknown bound
template<typename T>
std::enable_if_t<std::is_array_v<T>, AlignedPtr<T>> make_unique_aligned(size_t num) {
    using ElementType = std::remove_extent_t<T>;

    const auto   func   = [](size_t size) { return std_aligned_alloc(alignof(ElementType), size); };
    ElementType* memory = memory_allocator<T>(func, num);

    return AlignedPtr<T>(memory);
}


// Get the first aligned element of an array.
// ptr must point to an array of size at least `sizeof(T) * N + alignment` bytes,
// where N is the number of elements in the array.
template<uintptr_t Alignment, typename T>
T* align_ptr_up(T* ptr) {
    static_assert(alignof(T) < Alignment);

    const uintptr_t ptrint = reinterpret_cast<uintptr_t>(reinterpret_cast<char*>(ptr));
    return reinterpret_cast<T*>(
      reinterpret_cast<char*>((ptrint + (Alignment - 1)) / Alignment * Alignment));
}


}  // namespace Stockfish

#endif  // #ifndef MEMORY_H_INCLUDED

// ===== /src/misc.cpp =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#include "misc.h"

#include <array>
#include <atomic>
#include <cassert>
#include <cctype>
#include <cmath>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <iterator>
#include <limits>
#include <mutex>
#include <sstream>
#include <string_view>

#include "types.h"

namespace Stockfish {

namespace {

// Version number or dev.
constexpr std::string_view version = "17.1";

// Our fancy logging facility. The trick here is to replace cin.rdbuf() and
// cout.rdbuf() with two Tie objects that tie cin and cout to a file stream. We
// can toggle the logging of std::cout and std:cin at runtime whilst preserving
// usual I/O functionality, all without changing a single line of code!
// Idea from http://groups.google.com/group/comp.lang.c++/msg/1d941c0f26ea0d81

struct Tie: public std::streambuf {  // MSVC requires split streambuf for cin and cout

    Tie(std::streambuf* b, std::streambuf* l) :
        buf(b),
        logBuf(l) {}

    int sync() override { return logBuf->pubsync(), buf->pubsync(); }
    int overflow(int c) override { return log(buf->sputc(char(c)), "<< "); }
    int underflow() override { return buf->sgetc(); }
    int uflow() override { return log(buf->sbumpc(), ">> "); }

    std::streambuf *buf, *logBuf;

    int log(int c, const char* prefix) {

        static int last = '\n';  // Single log file

        if (last == '\n')
            logBuf->sputn(prefix, 3);

        return last = logBuf->sputc(char(c));
    }
};

class Logger {

    Logger() :
        in(std::cin.rdbuf(), file.rdbuf()),
        out(std::cout.rdbuf(), file.rdbuf()) {}
    ~Logger() { start(""); }

    std::ofstream file;
    Tie           in, out;

   public:
    static void start(const std::string& fname) {

        static Logger l;

        if (l.file.is_open())
        {
            std::cout.rdbuf(l.out.buf);
            std::cin.rdbuf(l.in.buf);
            l.file.close();
        }

        if (!fname.empty())
        {
            l.file.open(fname, std::ifstream::out);

            if (!l.file.is_open())
            {
                std::cerr << "Unable to open debug log file " << fname << std::endl;
                exit(EXIT_FAILURE);
            }

            std::cin.rdbuf(&l.in);
            std::cout.rdbuf(&l.out);
        }
    }
};

}  // namespace


// Returns the full name of the current Stockfish version.
//
// For local dev compiles we try to append the commit SHA and
// commit date from git. If that fails only the local compilation
// date is set and "nogit" is specified:
//      Stockfish dev-YYYYMMDD-SHA
//      or
//      Stockfish dev-YYYYMMDD-nogit
//
// For releases (non-dev builds) we only include the version number:
//      Stockfish version
std::string engine_version_info() {
    std::stringstream ss;
    ss << "Stockfish " << version << std::setfill('0');

    if constexpr (version == "dev")
    {
        ss << "-";
#ifdef GIT_DATE
        ss << stringify(GIT_DATE);
#else
        constexpr std::string_view months("Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec");

        std::string       month, day, year;
        std::stringstream date(__DATE__);  // From compiler, format is "Sep 21 2008"

        date >> month >> day >> year;
        ss << year << std::setw(2) << std::setfill('0') << (1 + months.find(month) / 4)
           << std::setw(2) << std::setfill('0') << day;
#endif

        ss << "-";

#ifdef GIT_SHA
        ss << stringify(GIT_SHA);
#else
        ss << "nogit";
#endif
    }

    return ss.str();
}

std::string engine_info(bool to_uci) {
    return engine_version_info() + (to_uci ? "\nid author " : " by ")
         + "the Stockfish developers (see AUTHORS file)";
}


// Returns a string trying to describe the compiler we use
std::string compiler_info() {

#define make_version_string(major, minor, patch) \
    stringify(major) "." stringify(minor) "." stringify(patch)

    // Predefined macros hell:
    //
    // __GNUC__                Compiler is GCC, Clang or ICX
    // __clang__               Compiler is Clang or ICX
    // __INTEL_LLVM_COMPILER   Compiler is ICX
    // _MSC_VER                Compiler is MSVC
    // _WIN32                  Building on Windows (any)
    // _WIN64                  Building on Windows 64 bit

    std::string compiler = "\nCompiled by                : ";

#if defined(__INTEL_LLVM_COMPILER)
    compiler += "ICX ";
    compiler += stringify(__INTEL_LLVM_COMPILER);
#elif defined(__clang__)
    compiler += "clang++ ";
    compiler += make_version_string(__clang_major__, __clang_minor__, __clang_patchlevel__);
#elif _MSC_VER
    compiler += "MSVC ";
    compiler += "(version ";
    compiler += stringify(_MSC_FULL_VER) "." stringify(_MSC_BUILD);
    compiler += ")";
#elif defined(__e2k__) && defined(__LCC__)
    #define dot_ver2(n) \
        compiler += char('.'); \
        compiler += char('0' + (n) / 10); \
        compiler += char('0' + (n) % 10);

    compiler += "MCST LCC ";
    compiler += "(version ";
    compiler += std::to_string(__LCC__ / 100);
    dot_ver2(__LCC__ % 100) dot_ver2(__LCC_MINOR__) compiler += ")";
#elif __GNUC__
    compiler += "g++ (GNUC) ";
    compiler += make_version_string(__GNUC__, __GNUC_MINOR__, __GNUC_PATCHLEVEL__);
#else
    compiler += "Unknown compiler ";
    compiler += "(unknown version)";
#endif

#if defined(__APPLE__)
    compiler += " on Apple";
#elif defined(__CYGWIN__)
    compiler += " on Cygwin";
#elif defined(__MINGW64__)
    compiler += " on MinGW64";
#elif defined(__MINGW32__)
    compiler += " on MinGW32";
#elif defined(__ANDROID__)
    compiler += " on Android";
#elif defined(__linux__)
    compiler += " on Linux";
#elif defined(_WIN64)
    compiler += " on Microsoft Windows 64-bit";
#elif defined(_WIN32)
    compiler += " on Microsoft Windows 32-bit";
#else
    compiler += " on unknown system";
#endif

    compiler += "\nCompilation architecture   : ";
#if defined(ARCH)
    compiler += stringify(ARCH);
#else
    compiler += "(undefined architecture)";
#endif

    compiler += "\nCompilation settings       : ";
    compiler += (Is64Bit ? "64bit" : "32bit");
#if defined(USE_VNNI)
    compiler += " VNNI";
#endif
#if defined(USE_AVX512)
    compiler += " AVX512";
#endif
    compiler += (HasPext ? " BMI2" : "");
#if defined(USE_AVX2)
    compiler += " AVX2";
#endif
#if defined(USE_SSE41)
    compiler += " SSE41";
#endif
#if defined(USE_SSSE3)
    compiler += " SSSE3";
#endif
#if defined(USE_SSE2)
    compiler += " SSE2";
#endif
    compiler += (HasPopCnt ? " POPCNT" : "");
#if defined(USE_NEON_DOTPROD)
    compiler += " NEON_DOTPROD";
#elif defined(USE_NEON)
    compiler += " NEON";
#endif

#if !defined(NDEBUG)
    compiler += " DEBUG";
#endif

    compiler += "\nCompiler __VERSION__ macro : ";
#ifdef __VERSION__
    compiler += __VERSION__;
#else
    compiler += "(undefined macro)";
#endif

    compiler += "\n";

    return compiler;
}


// Debug functions used mainly to collect run-time statistics
constexpr int MaxDebugSlots = 32;

namespace {

template<size_t N>
struct DebugInfo {
    std::array<std::atomic<int64_t>, N> data = {0};

    [[nodiscard]] constexpr std::atomic<int64_t>& operator[](size_t index) {
        assert(index < N);
        return data[index];
    }

    constexpr DebugInfo& operator=(const DebugInfo& other) {
        for (size_t i = 0; i < N; i++)
            data[i].store(other.data[i].load());
        return *this;
    }
};

struct DebugExtremes: public DebugInfo<3> {
    DebugExtremes() {
        data[1] = std::numeric_limits<int64_t>::min();
        data[2] = std::numeric_limits<int64_t>::max();
    }
};

std::array<DebugInfo<2>, MaxDebugSlots>  hit;
std::array<DebugInfo<2>, MaxDebugSlots>  mean;
std::array<DebugInfo<3>, MaxDebugSlots>  stdev;
std::array<DebugInfo<6>, MaxDebugSlots>  correl;
std::array<DebugExtremes, MaxDebugSlots> extremes;

}  // namespace

void dbg_hit_on(bool cond, int slot) {

    ++hit.at(slot)[0];
    if (cond)
        ++hit.at(slot)[1];
}

void dbg_mean_of(int64_t value, int slot) {

    ++mean.at(slot)[0];
    mean.at(slot)[1] += value;
}

void dbg_stdev_of(int64_t value, int slot) {

    ++stdev.at(slot)[0];
    stdev.at(slot)[1] += value;
    stdev.at(slot)[2] += value * value;
}

void dbg_extremes_of(int64_t value, int slot) {
    ++extremes.at(slot)[0];

    int64_t current_max = extremes.at(slot)[1].load();
    while (current_max < value && !extremes.at(slot)[1].compare_exchange_weak(current_max, value))
    {}

    int64_t current_min = extremes.at(slot)[2].load();
    while (current_min > value && !extremes.at(slot)[2].compare_exchange_weak(current_min, value))
    {}
}

void dbg_correl_of(int64_t value1, int64_t value2, int slot) {

    ++correl.at(slot)[0];
    correl.at(slot)[1] += value1;
    correl.at(slot)[2] += value1 * value1;
    correl.at(slot)[3] += value2;
    correl.at(slot)[4] += value2 * value2;
    correl.at(slot)[5] += value1 * value2;
}

void dbg_print() {

    int64_t n;
    auto    E   = [&n](int64_t x) { return double(x) / n; };
    auto    sqr = [](double x) { return x * x; };

    for (int i = 0; i < MaxDebugSlots; ++i)
        if ((n = hit[i][0]))
            std::cerr << "Hit #" << i << ": Total " << n << " Hits " << hit[i][1]
                      << " Hit Rate (%) " << 100.0 * E(hit[i][1]) << std::endl;

    for (int i = 0; i < MaxDebugSlots; ++i)
        if ((n = mean[i][0]))
        {
            std::cerr << "Mean #" << i << ": Total " << n << " Mean " << E(mean[i][1]) << std::endl;
        }

    for (int i = 0; i < MaxDebugSlots; ++i)
        if ((n = stdev[i][0]))
        {
            double r = sqrt(E(stdev[i][2]) - sqr(E(stdev[i][1])));
            std::cerr << "Stdev #" << i << ": Total " << n << " Stdev " << r << std::endl;
        }

    for (int i = 0; i < MaxDebugSlots; ++i)
        if ((n = extremes[i][0]))
        {
            std::cerr << "Extremity #" << i << ": Total " << n << " Min " << extremes[i][2]
                      << " Max " << extremes[i][1] << std::endl;
        }

    for (int i = 0; i < MaxDebugSlots; ++i)
        if ((n = correl[i][0]))
        {
            double r = (E(correl[i][5]) - E(correl[i][1]) * E(correl[i][3]))
                     / (sqrt(E(correl[i][2]) - sqr(E(correl[i][1])))
                        * sqrt(E(correl[i][4]) - sqr(E(correl[i][3]))));
            std::cerr << "Correl. #" << i << ": Total " << n << " Coefficient " << r << std::endl;
        }
}

void dbg_clear() {
    hit.fill({});
    mean.fill({});
    stdev.fill({});
    correl.fill({});
    extremes.fill({});
}

// Used to serialize access to std::cout
// to avoid multiple threads writing at the same time.
std::ostream& operator<<(std::ostream& os, SyncCout sc) {

    static std::mutex m;

    if (sc == IO_LOCK)
        m.lock();

    if (sc == IO_UNLOCK)
        m.unlock();

    return os;
}

void sync_cout_start() { std::cout << IO_LOCK; }
void sync_cout_end() { std::cout << IO_UNLOCK; }

// Trampoline helper to avoid moving Logger to misc.h
void start_logger(const std::string& fname) { Logger::start(fname); }


#ifdef NO_PREFETCH

void prefetch(const void*) {}

#else

void prefetch(const void* addr) {

    #if defined(_MSC_VER)
    _mm_prefetch((char const*) addr, _MM_HINT_T0);
    #else
    __builtin_prefetch(addr);
    #endif
}

#endif

#ifdef _WIN32
    #include <direct.h>
    #define GETCWD _getcwd
#else
    #include <unistd.h>
    #define GETCWD getcwd
#endif

size_t str_to_size_t(const std::string& s) {
    unsigned long long value = std::stoull(s);
    if (value > std::numeric_limits<size_t>::max())
        std::exit(EXIT_FAILURE);
    return static_cast<size_t>(value);
}

std::optional<std::string> read_file_to_string(const std::string& path) {
    std::ifstream f(path, std::ios_base::binary);
    if (!f)
        return std::nullopt;
    return std::string(std::istreambuf_iterator<char>(f), std::istreambuf_iterator<char>());
}

void remove_whitespace(std::string& s) {
    s.erase(std::remove_if(s.begin(), s.end(), [](char c) { return std::isspace(c); }), s.end());
}

bool is_whitespace(std::string_view s) {
    return std::all_of(s.begin(), s.end(), [](char c) { return std::isspace(c); });
}

std::string CommandLine::get_binary_directory(std::string argv0) {
    std::string pathSeparator;

#ifdef _WIN32
    pathSeparator = "\\";
    #ifdef _MSC_VER
    // Under windows argv[0] may not have the extension. Also _get_pgmptr() had
    // issues in some Windows 10 versions, so check returned values carefully.
    char* pgmptr = nullptr;
    if (!_get_pgmptr(&pgmptr) && pgmptr != nullptr && *pgmptr)
        argv0 = pgmptr;
    #endif
#else
    pathSeparator = "/";
#endif

    // Extract the working directory
    auto workingDirectory = CommandLine::get_working_directory();

    // Extract the binary directory path from argv0
    auto   binaryDirectory = argv0;
    size_t pos             = binaryDirectory.find_last_of("\\/");
    if (pos == std::string::npos)
        binaryDirectory = "." + pathSeparator;
    else
        binaryDirectory.resize(pos + 1);

    // Pattern replacement: "./" at the start of path is replaced by the working directory
    if (binaryDirectory.find("." + pathSeparator) == 0)
        binaryDirectory.replace(0, 1, workingDirectory);

    return binaryDirectory;
}

std::string CommandLine::get_working_directory() {
    std::string workingDirectory = "";
    char        buff[40000];
    char*       cwd = GETCWD(buff, 40000);
    if (cwd)
        workingDirectory = cwd;

    return workingDirectory;
}


}  // namespace Stockfish

// ===== /src/misc.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#ifndef MISC_H_INCLUDED
#define MISC_H_INCLUDED

#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <iosfwd>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

#define stringify2(x) #x
#define stringify(x) stringify2(x)

namespace Stockfish {

std::string engine_version_info();
std::string engine_info(bool to_uci = false);
std::string compiler_info();

// Preloads the given address in L1/L2 cache. This is a non-blocking
// function that doesn't stall the CPU waiting for data to be loaded from memory,
// which can be quite slow.
void prefetch(const void* addr);

void start_logger(const std::string& fname);

size_t str_to_size_t(const std::string& s);

#if defined(__linux__)

struct PipeDeleter {
    void operator()(FILE* file) const {
        if (file != nullptr)
        {
            pclose(file);
        }
    }
};

#endif

// Reads the file as bytes.
// Returns std::nullopt if the file does not exist.
std::optional<std::string> read_file_to_string(const std::string& path);

void dbg_hit_on(bool cond, int slot = 0);
void dbg_mean_of(int64_t value, int slot = 0);
void dbg_stdev_of(int64_t value, int slot = 0);
void dbg_extremes_of(int64_t value, int slot = 0);
void dbg_correl_of(int64_t value1, int64_t value2, int slot = 0);
void dbg_print();
void dbg_clear();

using TimePoint = std::chrono::milliseconds::rep;  // A value in milliseconds
static_assert(sizeof(TimePoint) == sizeof(int64_t), "TimePoint should be 64 bits");
inline TimePoint now() {
    return std::chrono::duration_cast<std::chrono::milliseconds>(
             std::chrono::steady_clock::now().time_since_epoch())
      .count();
}

inline std::vector<std::string_view> split(std::string_view s, std::string_view delimiter) {
    std::vector<std::string_view> res;

    if (s.empty())
        return res;

    size_t begin = 0;
    for (;;)
    {
        const size_t end = s.find(delimiter, begin);
        if (end == std::string::npos)
            break;

        res.emplace_back(s.substr(begin, end - begin));
        begin = end + delimiter.size();
    }

    res.emplace_back(s.substr(begin));

    return res;
}

void remove_whitespace(std::string& s);
bool is_whitespace(std::string_view s);

enum SyncCout {
    IO_LOCK,
    IO_UNLOCK
};
std::ostream& operator<<(std::ostream&, SyncCout);

#define sync_cout std::cout << IO_LOCK
#define sync_endl std::endl << IO_UNLOCK

void sync_cout_start();
void sync_cout_end();

// True if and only if the binary is compiled on a little-endian machine
static inline const std::uint16_t Le             = 1;
static inline const bool          IsLittleEndian = *reinterpret_cast<const char*>(&Le) == 1;


template<typename T, std::size_t MaxSize>
class ValueList {

   public:
    std::size_t size() const { return size_; }
    void        push_back(const T& value) { values_[size_++] = value; }
    const T*    begin() const { return values_; }
    const T*    end() const { return values_ + size_; }
    const T&    operator[](int index) const { return values_[index]; }

   private:
    T           values_[MaxSize];
    std::size_t size_ = 0;
};


template<typename T, std::size_t Size, std::size_t... Sizes>
class MultiArray;

namespace Detail {

template<typename T, std::size_t Size, std::size_t... Sizes>
struct MultiArrayHelper {
    using ChildType = MultiArray<T, Sizes...>;
};

template<typename T, std::size_t Size>
struct MultiArrayHelper<T, Size> {
    using ChildType = T;
};

template<typename To, typename From>
constexpr bool is_strictly_assignable_v =
  std::is_assignable_v<To&, From> && (std::is_same_v<To, From> || !std::is_convertible_v<From, To>);

}

// MultiArray is a generic N-dimensional array.
// The template parameters (Size and Sizes) encode the dimensions of the array.
template<typename T, std::size_t Size, std::size_t... Sizes>
class MultiArray {
    using ChildType = typename Detail::MultiArrayHelper<T, Size, Sizes...>::ChildType;
    using ArrayType = std::array<ChildType, Size>;
    ArrayType data_;

   public:
    using value_type             = typename ArrayType::value_type;
    using size_type              = typename ArrayType::size_type;
    using difference_type        = typename ArrayType::difference_type;
    using reference              = typename ArrayType::reference;
    using const_reference        = typename ArrayType::const_reference;
    using pointer                = typename ArrayType::pointer;
    using const_pointer          = typename ArrayType::const_pointer;
    using iterator               = typename ArrayType::iterator;
    using const_iterator         = typename ArrayType::const_iterator;
    using reverse_iterator       = typename ArrayType::reverse_iterator;
    using const_reverse_iterator = typename ArrayType::const_reverse_iterator;

    constexpr auto&       at(size_type index) noexcept { return data_.at(index); }
    constexpr const auto& at(size_type index) const noexcept { return data_.at(index); }

    constexpr auto&       operator[](size_type index) noexcept { return data_[index]; }
    constexpr const auto& operator[](size_type index) const noexcept { return data_[index]; }

    constexpr auto&       front() noexcept { return data_.front(); }
    constexpr const auto& front() const noexcept { return data_.front(); }
    constexpr auto&       back() noexcept { return data_.back(); }
    constexpr const auto& back() const noexcept { return data_.back(); }

    auto*       data() { return data_.data(); }
    const auto* data() const { return data_.data(); }

    constexpr auto begin() noexcept { return data_.begin(); }
    constexpr auto end() noexcept { return data_.end(); }
    constexpr auto begin() const noexcept { return data_.begin(); }
    constexpr auto end() const noexcept { return data_.end(); }
    constexpr auto cbegin() const noexcept { return data_.cbegin(); }
    constexpr auto cend() const noexcept { return data_.cend(); }

    constexpr auto rbegin() noexcept { return data_.rbegin(); }
    constexpr auto rend() noexcept { return data_.rend(); }
    constexpr auto rbegin() const noexcept { return data_.rbegin(); }
    constexpr auto rend() const noexcept { return data_.rend(); }
    constexpr auto crbegin() const noexcept { return data_.crbegin(); }
    constexpr auto crend() const noexcept { return data_.crend(); }

    constexpr bool      empty() const noexcept { return data_.empty(); }
    constexpr size_type size() const noexcept { return data_.size(); }
    constexpr size_type max_size() const noexcept { return data_.max_size(); }

    template<typename U>
    void fill(const U& v) {
        static_assert(Detail::is_strictly_assignable_v<T, U>,
                      "Cannot assign fill value to entry type");
        for (auto& ele : data_)
        {
            if constexpr (sizeof...(Sizes) == 0)
                ele = v;
            else
                ele.fill(v);
        }
    }

    constexpr void swap(MultiArray<T, Size, Sizes...>& other) noexcept { data_.swap(other.data_); }
};


// xorshift64star Pseudo-Random Number Generator
// This class is based on original code written and dedicated
// to the public domain by Sebastiano Vigna (2014).
// It has the following characteristics:
//
//  -  Outputs 64-bit numbers
//  -  Passes Dieharder and SmallCrush test batteries
//  -  Does not require warm-up, no zeroland to escape
//  -  Internal state is a single 64-bit integer
//  -  Period is 2^64 - 1
//  -  Speed: 1.60 ns/call (Core i7 @3.40GHz)
//
// For further analysis see
//   <http://vigna.di.unimi.it/ftp/papers/xorshift.pdf>

class PRNG {

    uint64_t s;

    uint64_t rand64() {

        s ^= s >> 12, s ^= s << 25, s ^= s >> 27;
        return s * 2685821657736338717LL;
    }

   public:
    PRNG(uint64_t seed) :
        s(seed) {
        assert(seed);
    }

    template<typename T>
    T rand() {
        return T(rand64());
    }

    // Special generator used to fast init magic numbers.
    // Output values only have 1/8th of their bits set on average.
    template<typename T>
    T sparse_rand() {
        return T(rand64() & rand64() & rand64());
    }
};

inline uint64_t mul_hi64(uint64_t a, uint64_t b) {
#if defined(__GNUC__) && defined(IS_64BIT)
    __extension__ using uint128 = unsigned __int128;
    return (uint128(a) * uint128(b)) >> 64;
#else
    uint64_t aL = uint32_t(a), aH = a >> 32;
    uint64_t bL = uint32_t(b), bH = b >> 32;
    uint64_t c1 = (aL * bL) >> 32;
    uint64_t c2 = aH * bL + c1;
    uint64_t c3 = aL * bH + uint32_t(c2);
    return aH * bH + (c2 >> 32) + (c3 >> 32);
#endif
}


struct CommandLine {
   public:
    CommandLine(int _argc, char** _argv) :
        argc(_argc),
        argv(_argv) {}

    static std::string get_binary_directory(std::string argv0);
    static std::string get_working_directory();

    int    argc;
    char** argv;
};

namespace Utility {

template<typename T, typename Predicate>
void move_to_front(std::vector<T>& vec, Predicate pred) {
    auto it = std::find_if(vec.begin(), vec.end(), pred);

    if (it != vec.end())
    {
        std::rotate(vec.begin(), it, it + 1);
    }
}
}

}  // namespace Stockfish

#endif  // #ifndef MISC_H_INCLUDED

// ===== /src/nnue/features/half_ka_v2_hm.cpp =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

//Definition of input features HalfKAv2_hm of NNUE evaluation function

#include "half_ka_v2_hm.h"

#include "../../bitboard.h"
#include "../../position.h"
#include "../../types.h"
#include "../nnue_accumulator.h"

namespace Stockfish::Eval::NNUE::Features {

// Index of a feature for a given king position and another piece on some square
template<Color Perspective>
inline IndexType HalfKAv2_hm::make_index(Square s, Piece pc, Square ksq) {
    return IndexType((int(s) ^ OrientTBL[Perspective][ksq]) + PieceSquareIndex[Perspective][pc]
                     + KingBuckets[Perspective][ksq]);
}

// Get a list of indices for active features
template<Color Perspective>
void HalfKAv2_hm::append_active_indices(const Position& pos, IndexList& active) {
    Square   ksq = pos.square<KING>(Perspective);
    Bitboard bb  = pos.pieces();
    while (bb)
    {
        Square s = pop_lsb(bb);
        active.push_back(make_index<Perspective>(s, pos.piece_on(s), ksq));
    }
}

// Explicit template instantiations
template void HalfKAv2_hm::append_active_indices<WHITE>(const Position& pos, IndexList& active);
template void HalfKAv2_hm::append_active_indices<BLACK>(const Position& pos, IndexList& active);
template IndexType HalfKAv2_hm::make_index<WHITE>(Square s, Piece pc, Square ksq);
template IndexType HalfKAv2_hm::make_index<BLACK>(Square s, Piece pc, Square ksq);

// Get a list of indices for recently changed features
template<Color Perspective>
void HalfKAv2_hm::append_changed_indices(Square            ksq,
                                         const DirtyPiece& dp,
                                         IndexList&        removed,
                                         IndexList&        added) {
    for (int i = 0; i < dp.dirty_num; ++i)
    {
        if (dp.from[i] != SQ_NONE)
            removed.push_back(make_index<Perspective>(dp.from[i], dp.piece[i], ksq));
        if (dp.to[i] != SQ_NONE)
            added.push_back(make_index<Perspective>(dp.to[i], dp.piece[i], ksq));
    }
}

// Explicit template instantiations
template void HalfKAv2_hm::append_changed_indices<WHITE>(Square            ksq,
                                                         const DirtyPiece& dp,
                                                         IndexList&        removed,
                                                         IndexList&        added);
template void HalfKAv2_hm::append_changed_indices<BLACK>(Square            ksq,
                                                         const DirtyPiece& dp,
                                                         IndexList&        removed,
                                                         IndexList&        added);

bool HalfKAv2_hm::requires_refresh(const DirtyPiece& dirtyPiece, Color perspective) {
    return dirtyPiece.piece[0] == make_piece(perspective, KING);
}

}  // namespace Stockfish::Eval::NNUE::Features

// ===== /src/nnue/features/half_ka_v2_hm.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

//Definition of input features HalfKP of NNUE evaluation function

#ifndef NNUE_FEATURES_HALF_KA_V2_HM_H_INCLUDED
#define NNUE_FEATURES_HALF_KA_V2_HM_H_INCLUDED

#include <cstdint>

#include "../../misc.h"
#include "../../types.h"
#include "../nnue_common.h"

namespace Stockfish {
class Position;
}

namespace Stockfish::Eval::NNUE::Features {

// Feature HalfKAv2_hm: Combination of the position of own king and the
// position of pieces. Position mirrored such that king is always on e..h files.
class HalfKAv2_hm {

    // Unique number for each piece type on each square
    enum {
        PS_NONE     = 0,
        PS_W_PAWN   = 0,
        PS_B_PAWN   = 1 * SQUARE_NB,
        PS_W_KNIGHT = 2 * SQUARE_NB,
        PS_B_KNIGHT = 3 * SQUARE_NB,
        PS_W_BISHOP = 4 * SQUARE_NB,
        PS_B_BISHOP = 5 * SQUARE_NB,
        PS_W_ROOK   = 6 * SQUARE_NB,
        PS_B_ROOK   = 7 * SQUARE_NB,
        PS_W_QUEEN  = 8 * SQUARE_NB,
        PS_B_QUEEN  = 9 * SQUARE_NB,
        PS_KING     = 10 * SQUARE_NB,
        PS_NB       = 11 * SQUARE_NB
    };

    static constexpr IndexType PieceSquareIndex[COLOR_NB][PIECE_NB] = {
      // Convention: W - us, B - them
      // Viewed from other side, W and B are reversed
      {PS_NONE, PS_W_PAWN, PS_W_KNIGHT, PS_W_BISHOP, PS_W_ROOK, PS_W_QUEEN, PS_KING, PS_NONE,
       PS_NONE, PS_B_PAWN, PS_B_KNIGHT, PS_B_BISHOP, PS_B_ROOK, PS_B_QUEEN, PS_KING, PS_NONE},
      {PS_NONE, PS_B_PAWN, PS_B_KNIGHT, PS_B_BISHOP, PS_B_ROOK, PS_B_QUEEN, PS_KING, PS_NONE,
       PS_NONE, PS_W_PAWN, PS_W_KNIGHT, PS_W_BISHOP, PS_W_ROOK, PS_W_QUEEN, PS_KING, PS_NONE}};

   public:
    // Feature name
    static constexpr const char* Name = "HalfKAv2_hm(Friend)";

    // Hash value embedded in the evaluation file
    static constexpr std::uint32_t HashValue = 0x7f234cb8u;

    // Number of feature dimensions
    static constexpr IndexType Dimensions =
      static_cast<IndexType>(SQUARE_NB) * static_cast<IndexType>(PS_NB) / 2;

#define B(v) (v * PS_NB)
    // clang-format off
    static constexpr int KingBuckets[COLOR_NB][SQUARE_NB] = {
      { B(28), B(29), B(30), B(31), B(31), B(30), B(29), B(28),
        B(24), B(25), B(26), B(27), B(27), B(26), B(25), B(24),
        B(20), B(21), B(22), B(23), B(23), B(22), B(21), B(20),
        B(16), B(17), B(18), B(19), B(19), B(18), B(17), B(16),
        B(12), B(13), B(14), B(15), B(15), B(14), B(13), B(12),
        B( 8), B( 9), B(10), B(11), B(11), B(10), B( 9), B( 8),
        B( 4), B( 5), B( 6), B( 7), B( 7), B( 6), B( 5), B( 4),
        B( 0), B( 1), B( 2), B( 3), B( 3), B( 2), B( 1), B( 0) },
      { B( 0), B( 1), B( 2), B( 3), B( 3), B( 2), B( 1), B( 0),
        B( 4), B( 5), B( 6), B( 7), B( 7), B( 6), B( 5), B( 4),
        B( 8), B( 9), B(10), B(11), B(11), B(10), B( 9), B( 8),
        B(12), B(13), B(14), B(15), B(15), B(14), B(13), B(12),
        B(16), B(17), B(18), B(19), B(19), B(18), B(17), B(16),
        B(20), B(21), B(22), B(23), B(23), B(22), B(21), B(20),
        B(24), B(25), B(26), B(27), B(27), B(26), B(25), B(24),
        B(28), B(29), B(30), B(31), B(31), B(30), B(29), B(28) }
    };
    // clang-format on
#undef B
    // clang-format off
    // Orient a square according to perspective (rotates by 180 for black)
    static constexpr int OrientTBL[COLOR_NB][SQUARE_NB] = {
      { SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1,
        SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1,
        SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1,
        SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1,
        SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1,
        SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1,
        SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1,
        SQ_H1, SQ_H1, SQ_H1, SQ_H1, SQ_A1, SQ_A1, SQ_A1, SQ_A1 },
      { SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8,
        SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8,
        SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8,
        SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8,
        SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8,
        SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8,
        SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8,
        SQ_H8, SQ_H8, SQ_H8, SQ_H8, SQ_A8, SQ_A8, SQ_A8, SQ_A8 }
    };
    // clang-format on

    // Maximum number of simultaneously active features.
    static constexpr IndexType MaxActiveDimensions = 32;
    using IndexList                                = ValueList<IndexType, MaxActiveDimensions>;

    // Index of a feature for a given king position and another piece on some square
    template<Color Perspective>
    static IndexType make_index(Square s, Piece pc, Square ksq);

    // Get a list of indices for active features
    template<Color Perspective>
    static void append_active_indices(const Position& pos, IndexList& active);

    // Get a list of indices for recently changed features
    template<Color Perspective>
    static void
    append_changed_indices(Square ksq, const DirtyPiece& dp, IndexList& removed, IndexList& added);

    // Returns whether the change stored in this DirtyPiece means
    // that a full accumulator refresh is required.
    static bool requires_refresh(const DirtyPiece& dirtyPiece, Color perspective);
};

}  // namespace Stockfish::Eval::NNUE::Features

#endif  // #ifndef NNUE_FEATURES_HALF_KA_V2_HM_H_INCLUDED

// ===== /src/nnue/layers/affine_transform.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Definition of layer AffineTransform of NNUE evaluation function

#ifndef NNUE_LAYERS_AFFINE_TRANSFORM_H_INCLUDED
#define NNUE_LAYERS_AFFINE_TRANSFORM_H_INCLUDED

#include <cstdint>
#include <iostream>

#include "../nnue_common.h"
#include "simd.h"

/*
  This file contains the definition for a fully connected layer (aka affine transform).

    - expected use-case is for when PaddedInputDimensions == 32 and InputDimensions <= 32.
      - that's why AVX512 is hard to implement
    - expected use-case is small layers
    - inputs are processed in chunks of 4, weights are respectively transposed
    - accumulation happens directly to int32s
*/

namespace Stockfish::Eval::NNUE::Layers {

#if defined(USE_SSSE3) || defined(USE_NEON_DOTPROD)
    #define ENABLE_SEQ_OPT
#endif

// Fallback implementation for older/other architectures.
// Requires the input to be padded to at least 16 values.
#ifndef ENABLE_SEQ_OPT

template<IndexType InputDimensions, IndexType PaddedInputDimensions, IndexType OutputDimensions>
static void affine_transform_non_ssse3(std::int32_t*       output,
                                       const std::int8_t*  weights,
                                       const std::int32_t* biases,
                                       const std::uint8_t* input) {
    #if defined(USE_SSE2) || defined(USE_NEON)
        #if defined(USE_SSE2)
    // At least a multiple of 16, with SSE2.
    constexpr IndexType NumChunks   = ceil_to_multiple<IndexType>(InputDimensions, 16) / 16;
    const __m128i       Zeros       = _mm_setzero_si128();
    const auto          inputVector = reinterpret_cast<const __m128i*>(input);

        #elif defined(USE_NEON)
    constexpr IndexType NumChunks   = ceil_to_multiple<IndexType>(InputDimensions, 16) / 16;
    const auto          inputVector = reinterpret_cast<const int8x8_t*>(input);
        #endif

    for (IndexType i = 0; i < OutputDimensions; ++i)
    {
        const IndexType offset = i * PaddedInputDimensions;

        #if defined(USE_SSE2)
        __m128i    sumLo = _mm_cvtsi32_si128(biases[i]);
        __m128i    sumHi = Zeros;
        const auto row   = reinterpret_cast<const __m128i*>(&weights[offset]);
        for (IndexType j = 0; j < NumChunks; ++j)
        {
            __m128i row_j           = _mm_load_si128(&row[j]);
            __m128i input_j         = _mm_load_si128(&inputVector[j]);
            __m128i extendedRowLo   = _mm_srai_epi16(_mm_unpacklo_epi8(row_j, row_j), 8);
            __m128i extendedRowHi   = _mm_srai_epi16(_mm_unpackhi_epi8(row_j, row_j), 8);
            __m128i extendedInputLo = _mm_unpacklo_epi8(input_j, Zeros);
            __m128i extendedInputHi = _mm_unpackhi_epi8(input_j, Zeros);
            __m128i productLo       = _mm_madd_epi16(extendedRowLo, extendedInputLo);
            __m128i productHi       = _mm_madd_epi16(extendedRowHi, extendedInputHi);
            sumLo                   = _mm_add_epi32(sumLo, productLo);
            sumHi                   = _mm_add_epi32(sumHi, productHi);
        }
        __m128i sum           = _mm_add_epi32(sumLo, sumHi);
        __m128i sumHigh_64    = _mm_shuffle_epi32(sum, _MM_SHUFFLE(1, 0, 3, 2));
        sum                   = _mm_add_epi32(sum, sumHigh_64);
        __m128i sum_second_32 = _mm_shufflelo_epi16(sum, _MM_SHUFFLE(1, 0, 3, 2));
        sum                   = _mm_add_epi32(sum, sum_second_32);
        output[i]             = _mm_cvtsi128_si32(sum);

        #elif defined(USE_NEON)

        int32x4_t  sum = {biases[i]};
        const auto row = reinterpret_cast<const int8x8_t*>(&weights[offset]);
        for (IndexType j = 0; j < NumChunks; ++j)
        {
            int16x8_t product = vmull_s8(inputVector[j * 2], row[j * 2]);
            product           = vmlal_s8(product, inputVector[j * 2 + 1], row[j * 2 + 1]);
            sum               = vpadalq_s16(sum, product);
        }
        output[i] = Simd::neon_m128_reduce_add_epi32(sum);

        #endif
    }
    #else
    std::memcpy(output, biases, sizeof(std::int32_t) * OutputDimensions);

    // Traverse weights in transpose order to take advantage of input sparsity
    for (IndexType i = 0; i < InputDimensions; ++i)
        if (input[i])
        {
            const std::int8_t* w  = &weights[i];
            const int          in = input[i];
            for (IndexType j = 0; j < OutputDimensions; ++j)
                output[j] += w[j * PaddedInputDimensions] * in;
        }
    #endif
}

#endif  // !ENABLE_SEQ_OPT

template<IndexType InDims, IndexType OutDims>
class AffineTransform {
   public:
    // Input/output type
    using InputType  = std::uint8_t;
    using OutputType = std::int32_t;

    // Number of input/output dimensions
    static constexpr IndexType InputDimensions  = InDims;
    static constexpr IndexType OutputDimensions = OutDims;

    static constexpr IndexType PaddedInputDimensions =
      ceil_to_multiple<IndexType>(InputDimensions, MaxSimdWidth);
    static constexpr IndexType PaddedOutputDimensions =
      ceil_to_multiple<IndexType>(OutputDimensions, MaxSimdWidth);

    using OutputBuffer = OutputType[PaddedOutputDimensions];

    // Hash value embedded in the evaluation file
    static constexpr std::uint32_t get_hash_value(std::uint32_t prevHash) {
        std::uint32_t hashValue = 0xCC03DAE4u;
        hashValue += OutputDimensions;
        hashValue ^= prevHash >> 1;
        hashValue ^= prevHash << 31;
        return hashValue;
    }

    static constexpr IndexType get_weight_index_scrambled(IndexType i) {
        return (i / 4) % (PaddedInputDimensions / 4) * OutputDimensions * 4
             + i / PaddedInputDimensions * 4 + i % 4;
    }

    static constexpr IndexType get_weight_index(IndexType i) {
#ifdef ENABLE_SEQ_OPT
        return get_weight_index_scrambled(i);
#else
        return i;
#endif
    }

    // Read network parameters
    bool read_parameters(std::istream& stream) {
        read_little_endian<BiasType>(stream, biases, OutputDimensions);
        for (IndexType i = 0; i < OutputDimensions * PaddedInputDimensions; ++i)
            weights[get_weight_index(i)] = read_little_endian<WeightType>(stream);

        return !stream.fail();
    }

    // Write network parameters
    bool write_parameters(std::ostream& stream) const {
        write_little_endian<BiasType>(stream, biases, OutputDimensions);

        for (IndexType i = 0; i < OutputDimensions * PaddedInputDimensions; ++i)
            write_little_endian<WeightType>(stream, weights[get_weight_index(i)]);

        return !stream.fail();
    }
    // Forward propagation
    void propagate(const InputType* input, OutputType* output) const {

#ifdef ENABLE_SEQ_OPT

        if constexpr (OutputDimensions > 1)
        {
    #if defined(USE_AVX512)
            using vec_t = __m512i;
        #define vec_set_32 _mm512_set1_epi32
        #define vec_add_dpbusd_32 Simd::m512_add_dpbusd_epi32
    #elif defined(USE_AVX2)
            using vec_t = __m256i;
        #define vec_set_32 _mm256_set1_epi32
        #define vec_add_dpbusd_32 Simd::m256_add_dpbusd_epi32
    #elif defined(USE_SSSE3)
            using vec_t = __m128i;
        #define vec_set_32 _mm_set1_epi32
        #define vec_add_dpbusd_32 Simd::m128_add_dpbusd_epi32
    #elif defined(USE_NEON_DOTPROD)
            using vec_t = int32x4_t;
        #define vec_set_32 vdupq_n_s32
        #define vec_add_dpbusd_32(acc, a, b) \
            Simd::dotprod_m128_add_dpbusd_epi32(acc, vreinterpretq_s8_s32(a), \
                                                vreinterpretq_s8_s32(b))
    #endif

            static constexpr IndexType OutputSimdWidth = sizeof(vec_t) / sizeof(OutputType);

            static_assert(OutputDimensions % OutputSimdWidth == 0);

            constexpr IndexType NumChunks = ceil_to_multiple<IndexType>(InputDimensions, 8) / 4;
            constexpr IndexType NumRegs   = OutputDimensions / OutputSimdWidth;

            const auto   input32 = reinterpret_cast<const std::int32_t*>(input);
            const vec_t* biasvec = reinterpret_cast<const vec_t*>(biases);
            vec_t        acc[NumRegs];
            for (IndexType k = 0; k < NumRegs; ++k)
                acc[k] = biasvec[k];

            for (IndexType i = 0; i < NumChunks; ++i)
            {
                const vec_t in0 = vec_set_32(input32[i]);
                const auto  col0 =
                  reinterpret_cast<const vec_t*>(&weights[i * OutputDimensions * 4]);

                for (IndexType k = 0; k < NumRegs; ++k)
                    vec_add_dpbusd_32(acc[k], in0, col0[k]);
            }

            vec_t* outptr = reinterpret_cast<vec_t*>(output);
            for (IndexType k = 0; k < NumRegs; ++k)
                outptr[k] = acc[k];

    #undef vec_set_32
    #undef vec_add_dpbusd_32
        }
        else if constexpr (OutputDimensions == 1)
        {
    // We cannot use AVX512 for the last layer because there are only 32 inputs
    // and the buffer is not padded to 64 elements.
    #if defined(USE_AVX2)
            using vec_t = __m256i;
        #define vec_setzero() _mm256_setzero_si256()
        #define vec_set_32 _mm256_set1_epi32
        #define vec_add_dpbusd_32 Simd::m256_add_dpbusd_epi32
        #define vec_hadd Simd::m256_hadd
    #elif defined(USE_SSSE3)
            using vec_t = __m128i;
        #define vec_setzero() _mm_setzero_si128()
        #define vec_set_32 _mm_set1_epi32
        #define vec_add_dpbusd_32 Simd::m128_add_dpbusd_epi32
        #define vec_hadd Simd::m128_hadd
    #elif defined(USE_NEON_DOTPROD)
            using vec_t = int32x4_t;
        #define vec_setzero() vdupq_n_s32(0)
        #define vec_set_32 vdupq_n_s32
        #define vec_add_dpbusd_32(acc, a, b) \
            Simd::dotprod_m128_add_dpbusd_epi32(acc, vreinterpretq_s8_s32(a), \
                                                vreinterpretq_s8_s32(b))
        #define vec_hadd Simd::neon_m128_hadd
    #endif

            const auto inputVector = reinterpret_cast<const vec_t*>(input);

            static constexpr IndexType InputSimdWidth = sizeof(vec_t) / sizeof(InputType);

            static_assert(PaddedInputDimensions % InputSimdWidth == 0);

            constexpr IndexType NumChunks = PaddedInputDimensions / InputSimdWidth;
            vec_t               sum0      = vec_setzero();
            const auto          row0      = reinterpret_cast<const vec_t*>(&weights[0]);

            for (int j = 0; j < int(NumChunks); ++j)
            {
                const vec_t in = inputVector[j];
                vec_add_dpbusd_32(sum0, in, row0[j]);
            }
            output[0] = vec_hadd(sum0, biases[0]);

    #undef vec_setzero
    #undef vec_set_32
    #undef vec_add_dpbusd_32
    #undef vec_hadd
        }
#else
        // Use old implementation for the other architectures.
        affine_transform_non_ssse3<InputDimensions, PaddedInputDimensions, OutputDimensions>(
          output, weights, biases, input);
#endif
    }

   private:
    using BiasType   = OutputType;
    using WeightType = std::int8_t;

    alignas(CacheLineSize) BiasType biases[OutputDimensions];
    alignas(CacheLineSize) WeightType weights[OutputDimensions * PaddedInputDimensions];
};

}  // namespace Stockfish::Eval::NNUE::Layers

#endif  // #ifndef NNUE_LAYERS_AFFINE_TRANSFORM_H_INCLUDED

// ===== /src/nnue/layers/affine_transform_sparse_input.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Definition of layer AffineTransformSparseInput of NNUE evaluation function

#ifndef NNUE_LAYERS_AFFINE_TRANSFORM_SPARSE_INPUT_H_INCLUDED
#define NNUE_LAYERS_AFFINE_TRANSFORM_SPARSE_INPUT_H_INCLUDED

#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>

#include "../../bitboard.h"
#include "../nnue_common.h"
#include "affine_transform.h"
#include "simd.h"

/*
  This file contains the definition for a fully connected layer (aka affine transform) with block sparse input.
*/

namespace Stockfish::Eval::NNUE::Layers {

#if (USE_SSSE3 | (USE_NEON >= 8))
static constexpr int lsb_index64[64] = {
  0,  47, 1,  56, 48, 27, 2,  60, 57, 49, 41, 37, 28, 16, 3,  61, 54, 58, 35, 52, 50, 42,
  21, 44, 38, 32, 29, 23, 17, 11, 4,  62, 46, 55, 26, 59, 40, 36, 15, 53, 34, 51, 20, 43,
  31, 22, 10, 45, 25, 39, 14, 33, 19, 30, 9,  24, 13, 18, 8,  12, 7,  6,  5,  63};

constexpr int constexpr_lsb(uint64_t bb) {
    assert(bb != 0);
    constexpr uint64_t debruijn64 = 0x03F79D71B4CB0A89ULL;
    return lsb_index64[((bb ^ (bb - 1)) * debruijn64) >> 58];
}

alignas(CacheLineSize) static constexpr struct OffsetIndices {

    #if (USE_SSE41)
    std::uint8_t offset_indices[256][8];
    #else
    std::uint16_t offset_indices[256][8];
    #endif

    constexpr OffsetIndices() :
        offset_indices() {
        for (int i = 0; i < 256; ++i)
        {
            std::uint64_t j = i, k = 0;
            while (j)
            {
                offset_indices[i][k++] = constexpr_lsb(j);
                j &= j - 1;
            }
            while (k < 8)
                offset_indices[i][k++] = 0;
        }
    }

} Lookup;

// Find indices of nonzero numbers in an int32_t array
template<const IndexType InputDimensions>
void find_nnz(const std::int32_t* input, std::uint16_t* out, IndexType& count_out) {
    #if defined(USE_SSSE3)
        #if defined(USE_AVX512)
    using vec_t = __m512i;
            #define vec_nnz(a) _mm512_cmpgt_epi32_mask(a, _mm512_setzero_si512())
        #elif defined(USE_AVX2)
    using vec_t = __m256i;
            #if defined(USE_VNNI) && !defined(USE_AVXVNNI)
                #define vec_nnz(a) _mm256_cmpgt_epi32_mask(a, _mm256_setzero_si256())
            #else
                #define vec_nnz(a) \
                    _mm256_movemask_ps( \
                      _mm256_castsi256_ps(_mm256_cmpgt_epi32(a, _mm256_setzero_si256())))
            #endif
        #elif defined(USE_SSSE3)
    using vec_t = __m128i;
            #define vec_nnz(a) \
                _mm_movemask_ps(_mm_castsi128_ps(_mm_cmpgt_epi32(a, _mm_setzero_si128())))
        #endif
    using vec128_t = __m128i;
        #define vec128_zero _mm_setzero_si128()
        #define vec128_set_16(a) _mm_set1_epi16(a)
        #if (USE_SSE41)
            #define vec128_load(a) _mm_cvtepu8_epi16(_mm_loadl_epi64(a))
        #else
            #define vec128_load(a) _mm_load_si128(a)
        #endif
        #define vec128_storeu(a, b) _mm_storeu_si128(a, b)
        #define vec128_add(a, b) _mm_add_epi16(a, b)
    #elif defined(USE_NEON)
    using vec_t                        = uint32x4_t;
    static const std::uint32_t Mask[4] = {1, 2, 4, 8};
        #define vec_nnz(a) vaddvq_u32(vandq_u32(vtstq_u32(a, a), vld1q_u32(Mask)))
    using vec128_t                     = uint16x8_t;
        #define vec128_zero vdupq_n_u16(0)
        #define vec128_set_16(a) vdupq_n_u16(a)
        #define vec128_load(a) vld1q_u16(reinterpret_cast<const std::uint16_t*>(a))
        #define vec128_storeu(a, b) vst1q_u16(reinterpret_cast<std::uint16_t*>(a), b)
        #define vec128_add(a, b) vaddq_u16(a, b)
    #endif
    constexpr IndexType InputSimdWidth = sizeof(vec_t) / sizeof(std::int32_t);
    // Inputs are processed InputSimdWidth at a time and outputs are processed 8 at a time so we process in chunks of max(InputSimdWidth, 8)
    constexpr IndexType ChunkSize       = std::max<IndexType>(InputSimdWidth, 8);
    constexpr IndexType NumChunks       = InputDimensions / ChunkSize;
    constexpr IndexType InputsPerChunk  = ChunkSize / InputSimdWidth;
    constexpr IndexType OutputsPerChunk = ChunkSize / 8;

    const auto     inputVector = reinterpret_cast<const vec_t*>(input);
    IndexType      count       = 0;
    vec128_t       base        = vec128_zero;
    const vec128_t increment   = vec128_set_16(8);
    for (IndexType i = 0; i < NumChunks; ++i)
    {
        // bitmask of nonzero values in this chunk
        unsigned nnz = 0;
        for (IndexType j = 0; j < InputsPerChunk; ++j)
        {
            const vec_t inputChunk = inputVector[i * InputsPerChunk + j];
            nnz |= unsigned(vec_nnz(inputChunk)) << (j * InputSimdWidth);
        }
        for (IndexType j = 0; j < OutputsPerChunk; ++j)
        {
            const unsigned lookup = (nnz >> (j * 8)) & 0xFF;
            const vec128_t offsets =
              vec128_load(reinterpret_cast<const vec128_t*>(&Lookup.offset_indices[lookup]));
            vec128_storeu(reinterpret_cast<vec128_t*>(out + count), vec128_add(base, offsets));
            count += popcount(lookup);
            base = vec128_add(base, increment);
        }
    }
    count_out = count;
}
    #undef vec_nnz
    #undef vec128_zero
    #undef vec128_set_16
    #undef vec128_load
    #undef vec128_storeu
    #undef vec128_add
#endif

// Sparse input implementation
template<IndexType InDims, IndexType OutDims>
class AffineTransformSparseInput {
   public:
    // Input/output type
    using InputType  = std::uint8_t;
    using OutputType = std::int32_t;

    // Number of input/output dimensions
    static constexpr IndexType InputDimensions  = InDims;
    static constexpr IndexType OutputDimensions = OutDims;

    static_assert(OutputDimensions % 16 == 0,
                  "Only implemented for OutputDimensions divisible by 16.");

    static constexpr IndexType PaddedInputDimensions =
      ceil_to_multiple<IndexType>(InputDimensions, MaxSimdWidth);
    static constexpr IndexType PaddedOutputDimensions =
      ceil_to_multiple<IndexType>(OutputDimensions, MaxSimdWidth);

#if (USE_SSSE3 | (USE_NEON >= 8))
    static constexpr IndexType ChunkSize = 4;
#else
    static constexpr IndexType ChunkSize = 1;
#endif

    using OutputBuffer = OutputType[PaddedOutputDimensions];

    // Hash value embedded in the evaluation file
    static constexpr std::uint32_t get_hash_value(std::uint32_t prevHash) {
        std::uint32_t hashValue = 0xCC03DAE4u;
        hashValue += OutputDimensions;
        hashValue ^= prevHash >> 1;
        hashValue ^= prevHash << 31;
        return hashValue;
    }

    static constexpr IndexType get_weight_index_scrambled(IndexType i) {
        return (i / ChunkSize) % (PaddedInputDimensions / ChunkSize) * OutputDimensions * ChunkSize
             + i / PaddedInputDimensions * ChunkSize + i % ChunkSize;
    }

    static constexpr IndexType get_weight_index(IndexType i) {
#if (USE_SSSE3 | (USE_NEON >= 8))
        return get_weight_index_scrambled(i);
#else
        return i;
#endif
    }

    // Read network parameters
    bool read_parameters(std::istream& stream) {
        read_little_endian<BiasType>(stream, biases, OutputDimensions);
        for (IndexType i = 0; i < OutputDimensions * PaddedInputDimensions; ++i)
            weights[get_weight_index(i)] = read_little_endian<WeightType>(stream);

        return !stream.fail();
    }

    // Write network parameters
    bool write_parameters(std::ostream& stream) const {
        write_little_endian<BiasType>(stream, biases, OutputDimensions);

        for (IndexType i = 0; i < OutputDimensions * PaddedInputDimensions; ++i)
            write_little_endian<WeightType>(stream, weights[get_weight_index(i)]);

        return !stream.fail();
    }
    // Forward propagation
    void propagate(const InputType* input, OutputType* output) const {

#if (USE_SSSE3 | (USE_NEON >= 8))
    #if defined(USE_AVX512)
        using invec_t  = __m512i;
        using outvec_t = __m512i;
        #define vec_set_32 _mm512_set1_epi32
        #define vec_add_dpbusd_32 Simd::m512_add_dpbusd_epi32
    #elif defined(USE_AVX2)
        using invec_t  = __m256i;
        using outvec_t = __m256i;
        #define vec_set_32 _mm256_set1_epi32
        #define vec_add_dpbusd_32 Simd::m256_add_dpbusd_epi32
    #elif defined(USE_SSSE3)
        using invec_t  = __m128i;
        using outvec_t = __m128i;
        #define vec_set_32 _mm_set1_epi32
        #define vec_add_dpbusd_32 Simd::m128_add_dpbusd_epi32
    #elif defined(USE_NEON_DOTPROD)
        using invec_t  = int8x16_t;
        using outvec_t = int32x4_t;
        #define vec_set_32(a) vreinterpretq_s8_u32(vdupq_n_u32(a))
        #define vec_add_dpbusd_32 Simd::dotprod_m128_add_dpbusd_epi32
    #elif defined(USE_NEON)
        using invec_t  = int8x16_t;
        using outvec_t = int32x4_t;
        #define vec_set_32(a) vreinterpretq_s8_u32(vdupq_n_u32(a))
        #define vec_add_dpbusd_32 Simd::neon_m128_add_dpbusd_epi32
    #endif
        static constexpr IndexType OutputSimdWidth = sizeof(outvec_t) / sizeof(OutputType);

        constexpr IndexType NumChunks = ceil_to_multiple<IndexType>(InputDimensions, 8) / ChunkSize;
        constexpr IndexType NumRegs   = OutputDimensions / OutputSimdWidth;
        std::uint16_t       nnz[NumChunks];
        IndexType           count;

        const auto input32 = reinterpret_cast<const std::int32_t*>(input);

        // Find indices of nonzero 32-bit blocks
        find_nnz<NumChunks>(input32, nnz, count);

        const outvec_t* biasvec = reinterpret_cast<const outvec_t*>(biases);
        outvec_t        acc[NumRegs];
        for (IndexType k = 0; k < NumRegs; ++k)
            acc[k] = biasvec[k];

        for (IndexType j = 0; j < count; ++j)
        {
            const auto    i  = nnz[j];
            const invec_t in = vec_set_32(input32[i]);
            const auto    col =
              reinterpret_cast<const invec_t*>(&weights[i * OutputDimensions * ChunkSize]);
            for (IndexType k = 0; k < NumRegs; ++k)
                vec_add_dpbusd_32(acc[k], in, col[k]);
        }

        outvec_t* outptr = reinterpret_cast<outvec_t*>(output);
        for (IndexType k = 0; k < NumRegs; ++k)
            outptr[k] = acc[k];
    #undef vec_set_32
    #undef vec_add_dpbusd_32
#else
        // Use dense implementation for the other architectures.
        affine_transform_non_ssse3<InputDimensions, PaddedInputDimensions, OutputDimensions>(
          output, weights, biases, input);
#endif
    }

   private:
    using BiasType   = OutputType;
    using WeightType = std::int8_t;

    alignas(CacheLineSize) BiasType biases[OutputDimensions];
    alignas(CacheLineSize) WeightType weights[OutputDimensions * PaddedInputDimensions];
};

}  // namespace Stockfish::Eval::NNUE::Layers

#endif  // #ifndef NNUE_LAYERS_AFFINE_TRANSFORM_SPARSE_INPUT_H_INCLUDED

// ===== /src/nnue/layers/clipped_relu.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Definition of layer ClippedReLU of NNUE evaluation function

#ifndef NNUE_LAYERS_CLIPPED_RELU_H_INCLUDED
#define NNUE_LAYERS_CLIPPED_RELU_H_INCLUDED

#include <algorithm>
#include <cstdint>
#include <iosfwd>

#include "../nnue_common.h"

namespace Stockfish::Eval::NNUE::Layers {

// Clipped ReLU
template<IndexType InDims>
class ClippedReLU {
   public:
    // Input/output type
    using InputType  = std::int32_t;
    using OutputType = std::uint8_t;

    // Number of input/output dimensions
    static constexpr IndexType InputDimensions  = InDims;
    static constexpr IndexType OutputDimensions = InputDimensions;
    static constexpr IndexType PaddedOutputDimensions =
      ceil_to_multiple<IndexType>(OutputDimensions, 32);

    using OutputBuffer = OutputType[PaddedOutputDimensions];

    // Hash value embedded in the evaluation file
    static constexpr std::uint32_t get_hash_value(std::uint32_t prevHash) {
        std::uint32_t hashValue = 0x538D24C7u;
        hashValue += prevHash;
        return hashValue;
    }

    // Read network parameters
    bool read_parameters(std::istream&) { return true; }

    // Write network parameters
    bool write_parameters(std::ostream&) const { return true; }

    // Forward propagation
    void propagate(const InputType* input, OutputType* output) const {

#if defined(USE_AVX2)
        if constexpr (InputDimensions % SimdWidth == 0)
        {
            constexpr IndexType NumChunks = InputDimensions / SimdWidth;
            const __m256i       Offsets   = _mm256_set_epi32(7, 3, 6, 2, 5, 1, 4, 0);
            const auto          in        = reinterpret_cast<const __m256i*>(input);
            const auto          out       = reinterpret_cast<__m256i*>(output);
            for (IndexType i = 0; i < NumChunks; ++i)
            {
                const __m256i words0 =
                  _mm256_srli_epi16(_mm256_packus_epi32(_mm256_load_si256(&in[i * 4 + 0]),
                                                        _mm256_load_si256(&in[i * 4 + 1])),
                                    WeightScaleBits);
                const __m256i words1 =
                  _mm256_srli_epi16(_mm256_packus_epi32(_mm256_load_si256(&in[i * 4 + 2]),
                                                        _mm256_load_si256(&in[i * 4 + 3])),
                                    WeightScaleBits);
                _mm256_store_si256(&out[i], _mm256_permutevar8x32_epi32(
                                              _mm256_packs_epi16(words0, words1), Offsets));
            }
        }
        else
        {
            constexpr IndexType NumChunks = InputDimensions / (SimdWidth / 2);
            const auto          in        = reinterpret_cast<const __m128i*>(input);
            const auto          out       = reinterpret_cast<__m128i*>(output);
            for (IndexType i = 0; i < NumChunks; ++i)
            {
                const __m128i words0 = _mm_srli_epi16(
                  _mm_packus_epi32(_mm_load_si128(&in[i * 4 + 0]), _mm_load_si128(&in[i * 4 + 1])),
                  WeightScaleBits);
                const __m128i words1 = _mm_srli_epi16(
                  _mm_packus_epi32(_mm_load_si128(&in[i * 4 + 2]), _mm_load_si128(&in[i * 4 + 3])),
                  WeightScaleBits);
                _mm_store_si128(&out[i], _mm_packs_epi16(words0, words1));
            }
        }
        constexpr IndexType Start = InputDimensions % SimdWidth == 0
                                    ? InputDimensions / SimdWidth * SimdWidth
                                    : InputDimensions / (SimdWidth / 2) * (SimdWidth / 2);

#elif defined(USE_SSE2)
        constexpr IndexType NumChunks = InputDimensions / SimdWidth;

    #ifndef USE_SSE41
        const __m128i k0x80s = _mm_set1_epi8(-128);
    #endif

        const auto in  = reinterpret_cast<const __m128i*>(input);
        const auto out = reinterpret_cast<__m128i*>(output);
        for (IndexType i = 0; i < NumChunks; ++i)
        {
    #if defined(USE_SSE41)
            const __m128i words0 = _mm_srli_epi16(
              _mm_packus_epi32(_mm_load_si128(&in[i * 4 + 0]), _mm_load_si128(&in[i * 4 + 1])),
              WeightScaleBits);
            const __m128i words1 = _mm_srli_epi16(
              _mm_packus_epi32(_mm_load_si128(&in[i * 4 + 2]), _mm_load_si128(&in[i * 4 + 3])),
              WeightScaleBits);
            _mm_store_si128(&out[i], _mm_packs_epi16(words0, words1));
    #else
            const __m128i words0 = _mm_srai_epi16(
              _mm_packs_epi32(_mm_load_si128(&in[i * 4 + 0]), _mm_load_si128(&in[i * 4 + 1])),
              WeightScaleBits);
            const __m128i words1 = _mm_srai_epi16(
              _mm_packs_epi32(_mm_load_si128(&in[i * 4 + 2]), _mm_load_si128(&in[i * 4 + 3])),
              WeightScaleBits);
            const __m128i packedbytes = _mm_packs_epi16(words0, words1);
            _mm_store_si128(&out[i], _mm_subs_epi8(_mm_adds_epi8(packedbytes, k0x80s), k0x80s));
    #endif
        }
        constexpr IndexType Start = NumChunks * SimdWidth;

#elif defined(USE_NEON)
        constexpr IndexType NumChunks = InputDimensions / (SimdWidth / 2);
        const int8x8_t      Zero      = {0};
        const auto          in        = reinterpret_cast<const int32x4_t*>(input);
        const auto          out       = reinterpret_cast<int8x8_t*>(output);
        for (IndexType i = 0; i < NumChunks; ++i)
        {
            int16x8_t  shifted;
            const auto pack = reinterpret_cast<int16x4_t*>(&shifted);
            pack[0]         = vqshrn_n_s32(in[i * 2 + 0], WeightScaleBits);
            pack[1]         = vqshrn_n_s32(in[i * 2 + 1], WeightScaleBits);
            out[i]          = vmax_s8(vqmovn_s16(shifted), Zero);
        }
        constexpr IndexType Start = NumChunks * (SimdWidth / 2);
#else
        constexpr IndexType Start = 0;
#endif

        for (IndexType i = Start; i < InputDimensions; ++i)
        {
            output[i] = static_cast<OutputType>(std::clamp(input[i] >> WeightScaleBits, 0, 127));
        }
    }
};

}  // namespace Stockfish::Eval::NNUE::Layers

#endif  // NNUE_LAYERS_CLIPPED_RELU_H_INCLUDED

// ===== /src/nnue/layers/simd.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#ifndef STOCKFISH_SIMD_H_INCLUDED
#define STOCKFISH_SIMD_H_INCLUDED

#if defined(USE_AVX2)
    #include <immintrin.h>

#elif defined(USE_SSE41)
    #include <smmintrin.h>

#elif defined(USE_SSSE3)
    #include <tmmintrin.h>

#elif defined(USE_SSE2)
    #include <emmintrin.h>

#elif defined(USE_NEON)
    #include <arm_neon.h>
#endif

namespace Stockfish::Simd {

#if defined(USE_AVX512)

[[maybe_unused]] static int m512_hadd(__m512i sum, int bias) {
    return _mm512_reduce_add_epi32(sum) + bias;
}

[[maybe_unused]] static void m512_add_dpbusd_epi32(__m512i& acc, __m512i a, __m512i b) {

    #if defined(USE_VNNI)
    acc = _mm512_dpbusd_epi32(acc, a, b);
    #else
    __m512i product0 = _mm512_maddubs_epi16(a, b);
    product0         = _mm512_madd_epi16(product0, _mm512_set1_epi16(1));
    acc              = _mm512_add_epi32(acc, product0);
    #endif
}

#endif

#if defined(USE_AVX2)

[[maybe_unused]] static int m256_hadd(__m256i sum, int bias) {
    __m128i sum128 = _mm_add_epi32(_mm256_castsi256_si128(sum), _mm256_extracti128_si256(sum, 1));
    sum128         = _mm_add_epi32(sum128, _mm_shuffle_epi32(sum128, _MM_PERM_BADC));
    sum128         = _mm_add_epi32(sum128, _mm_shuffle_epi32(sum128, _MM_PERM_CDAB));
    return _mm_cvtsi128_si32(sum128) + bias;
}

[[maybe_unused]] static void m256_add_dpbusd_epi32(__m256i& acc, __m256i a, __m256i b) {

    #if defined(USE_VNNI)
    acc = _mm256_dpbusd_epi32(acc, a, b);
    #else
    __m256i product0 = _mm256_maddubs_epi16(a, b);
    product0         = _mm256_madd_epi16(product0, _mm256_set1_epi16(1));
    acc              = _mm256_add_epi32(acc, product0);
    #endif
}

#endif

#if defined(USE_SSSE3)

[[maybe_unused]] static int m128_hadd(__m128i sum, int bias) {
    sum = _mm_add_epi32(sum, _mm_shuffle_epi32(sum, 0x4E));  //_MM_PERM_BADC
    sum = _mm_add_epi32(sum, _mm_shuffle_epi32(sum, 0xB1));  //_MM_PERM_CDAB
    return _mm_cvtsi128_si32(sum) + bias;
}

[[maybe_unused]] static void m128_add_dpbusd_epi32(__m128i& acc, __m128i a, __m128i b) {

    __m128i product0 = _mm_maddubs_epi16(a, b);
    product0         = _mm_madd_epi16(product0, _mm_set1_epi16(1));
    acc              = _mm_add_epi32(acc, product0);
}

#endif

#if defined(USE_NEON_DOTPROD)

[[maybe_unused]] static void
dotprod_m128_add_dpbusd_epi32(int32x4_t& acc, int8x16_t a, int8x16_t b) {

    acc = vdotq_s32(acc, a, b);
}
#endif

#if defined(USE_NEON)

[[maybe_unused]] static int neon_m128_reduce_add_epi32(int32x4_t s) {
    #if USE_NEON >= 8
    return vaddvq_s32(s);
    #else
    return s[0] + s[1] + s[2] + s[3];
    #endif
}

[[maybe_unused]] static int neon_m128_hadd(int32x4_t sum, int bias) {
    return neon_m128_reduce_add_epi32(sum) + bias;
}

#endif

#if USE_NEON >= 8
[[maybe_unused]] static void neon_m128_add_dpbusd_epi32(int32x4_t& acc, int8x16_t a, int8x16_t b) {

    int16x8_t product0 = vmull_s8(vget_low_s8(a), vget_low_s8(b));
    int16x8_t product1 = vmull_high_s8(a, b);
    int16x8_t sum      = vpaddq_s16(product0, product1);
    acc                = vpadalq_s16(acc, sum);
}
#endif
}

#endif  // STOCKFISH_SIMD_H_INCLUDED

// ===== /src/nnue/layers/sqr_clipped_relu.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Definition of layer ClippedReLU of NNUE evaluation function

#ifndef NNUE_LAYERS_SQR_CLIPPED_RELU_H_INCLUDED
#define NNUE_LAYERS_SQR_CLIPPED_RELU_H_INCLUDED

#include <algorithm>
#include <cstdint>
#include <iosfwd>

#include "../nnue_common.h"

namespace Stockfish::Eval::NNUE::Layers {

// Clipped ReLU
template<IndexType InDims>
class SqrClippedReLU {
   public:
    // Input/output type
    using InputType  = std::int32_t;
    using OutputType = std::uint8_t;

    // Number of input/output dimensions
    static constexpr IndexType InputDimensions  = InDims;
    static constexpr IndexType OutputDimensions = InputDimensions;
    static constexpr IndexType PaddedOutputDimensions =
      ceil_to_multiple<IndexType>(OutputDimensions, 32);

    using OutputBuffer = OutputType[PaddedOutputDimensions];

    // Hash value embedded in the evaluation file
    static constexpr std::uint32_t get_hash_value(std::uint32_t prevHash) {
        std::uint32_t hashValue = 0x538D24C7u;
        hashValue += prevHash;
        return hashValue;
    }

    // Read network parameters
    bool read_parameters(std::istream&) { return true; }

    // Write network parameters
    bool write_parameters(std::ostream&) const { return true; }

    // Forward propagation
    void propagate(const InputType* input, OutputType* output) const {

#if defined(USE_SSE2)
        constexpr IndexType NumChunks = InputDimensions / 16;

        static_assert(WeightScaleBits == 6);
        const auto in  = reinterpret_cast<const __m128i*>(input);
        const auto out = reinterpret_cast<__m128i*>(output);
        for (IndexType i = 0; i < NumChunks; ++i)
        {
            __m128i words0 =
              _mm_packs_epi32(_mm_load_si128(&in[i * 4 + 0]), _mm_load_si128(&in[i * 4 + 1]));
            __m128i words1 =
              _mm_packs_epi32(_mm_load_si128(&in[i * 4 + 2]), _mm_load_si128(&in[i * 4 + 3]));

            // We shift by WeightScaleBits * 2 = 12 and divide by 128
            // which is an additional shift-right of 7, meaning 19 in total.
            // MulHi strips the lower 16 bits so we need to shift out 3 more to match.
            words0 = _mm_srli_epi16(_mm_mulhi_epi16(words0, words0), 3);
            words1 = _mm_srli_epi16(_mm_mulhi_epi16(words1, words1), 3);

            _mm_store_si128(&out[i], _mm_packs_epi16(words0, words1));
        }
        constexpr IndexType Start = NumChunks * 16;

#else
        constexpr IndexType Start = 0;
#endif

        for (IndexType i = Start; i < InputDimensions; ++i)
        {
            output[i] = static_cast<OutputType>(
              // Really should be /127 but we need to make it fast so we right-shift
              // by an extra 7 bits instead. Needs to be accounted for in the trainer.
              std::min(127ll, ((long long) (input[i]) * input[i]) >> (2 * WeightScaleBits + 7)));
        }
    }
};

}  // namespace Stockfish::Eval::NNUE::Layers

#endif  // NNUE_LAYERS_SQR_CLIPPED_RELU_H_INCLUDED

// ===== /src/nnue/network.cpp =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#include "network.h"

#include <cstdlib>
#include <fstream>
#include <iostream>
#include <memory>
#include <optional>
#include <type_traits>
#include <vector>

#define INCBIN_SILENCE_BITCODE_WARNING
#include "../incbin/incbin.h"

#include "../memory.h"
#include "../misc.h"
#include "../position.h"
#include "../types.h"
#include "nnue_architecture.h"
#include "nnue_common.h"
#include "nnue_misc.h"

#define EvalFileDefaultNameBig "nn-1c0000000000.nnue"
#define EvalFileDefaultNameSmall "nn-37f18f62d772.nnue"

// Macro to embed the default efficiently updatable neural network (NNUE) file
// data in the engine binary (using incbin.h, by Dale Weiler).
// This macro invocation will declare the following three variables
//     const unsigned char        gEmbeddedNNUEData[];  // a pointer to the embedded data
//     const unsigned char *const gEmbeddedNNUEEnd;     // a marker to the end
//     const unsigned int         gEmbeddedNNUESize;    // the size of the embedded file
// Note that this does not work in Microsoft Visual Studio.
#if !defined(_MSC_VER) && !defined(NNUE_EMBEDDING_OFF)
INCBIN(EmbeddedNNUEBig, EvalFileDefaultNameBig);
INCBIN(EmbeddedNNUESmall, EvalFileDefaultNameSmall);
#else
const unsigned char        gEmbeddedNNUEBigData[1]   = {0x0};
const unsigned char* const gEmbeddedNNUEBigEnd       = &gEmbeddedNNUEBigData[1];
const unsigned int         gEmbeddedNNUEBigSize      = 1;
const unsigned char        gEmbeddedNNUESmallData[1] = {0x0};
const unsigned char* const gEmbeddedNNUESmallEnd     = &gEmbeddedNNUESmallData[1];
const unsigned int         gEmbeddedNNUESmallSize    = 1;
#endif

namespace {

struct EmbeddedNNUE {
    EmbeddedNNUE(const unsigned char* embeddedData,
                 const unsigned char* embeddedEnd,
                 const unsigned int   embeddedSize) :
        data(embeddedData),
        end(embeddedEnd),
        size(embeddedSize) {}
    const unsigned char* data;
    const unsigned char* end;
    const unsigned int   size;
};

using namespace Stockfish::Eval::NNUE;

EmbeddedNNUE get_embedded(EmbeddedNNUEType type) {
    if (type == EmbeddedNNUEType::BIG)
        return EmbeddedNNUE(gEmbeddedNNUEBigData, gEmbeddedNNUEBigEnd, gEmbeddedNNUEBigSize);
    else
        return EmbeddedNNUE(gEmbeddedNNUESmallData, gEmbeddedNNUESmallEnd, gEmbeddedNNUESmallSize);
}

}


namespace Stockfish::Eval::NNUE {


namespace Detail {

// Read evaluation function parameters
template<typename T>
bool read_parameters(std::istream& stream, T& reference) {

    std::uint32_t header;
    header = read_little_endian<std::uint32_t>(stream);
    if (!stream || header != T::get_hash_value())
        return false;
    return reference.read_parameters(stream);
}

// Write evaluation function parameters
template<typename T>
bool write_parameters(std::ostream& stream, T& reference) {

    write_little_endian<std::uint32_t>(stream, T::get_hash_value());
    return reference.write_parameters(stream);
}

}  // namespace Detail

template<typename Arch, typename Transformer>
Network<Arch, Transformer>::Network(const Network<Arch, Transformer>& other) :
    evalFile(other.evalFile),
    embeddedType(other.embeddedType) {

    if (other.featureTransformer)
        featureTransformer = make_unique_large_page<Transformer>(*other.featureTransformer);

    network = make_unique_aligned<Arch[]>(LayerStacks);

    if (!other.network)
        return;

    for (std::size_t i = 0; i < LayerStacks; ++i)
        network[i] = other.network[i];
}

template<typename Arch, typename Transformer>
Network<Arch, Transformer>&
Network<Arch, Transformer>::operator=(const Network<Arch, Transformer>& other) {
    evalFile     = other.evalFile;
    embeddedType = other.embeddedType;

    if (other.featureTransformer)
        featureTransformer = make_unique_large_page<Transformer>(*other.featureTransformer);

    network = make_unique_aligned<Arch[]>(LayerStacks);

    if (!other.network)
        return *this;

    for (std::size_t i = 0; i < LayerStacks; ++i)
        network[i] = other.network[i];

    return *this;
}

template<typename Arch, typename Transformer>
void Network<Arch, Transformer>::load(const std::string& rootDirectory, std::string evalfilePath) {
#if defined(DEFAULT_NNUE_DIRECTORY)
    std::vector<std::string> dirs = {"<internal>", "", rootDirectory,
                                     stringify(DEFAULT_NNUE_DIRECTORY)};
#else
    std::vector<std::string> dirs = {"<internal>", "", rootDirectory};
#endif

    if (evalfilePath.empty())
        evalfilePath = evalFile.defaultName;

    for (const auto& directory : dirs)
    {
        if (evalFile.current != evalfilePath)
        {
            if (directory != "<internal>")
            {
                load_user_net(directory, evalfilePath);
            }

            if (directory == "<internal>" && evalfilePath == evalFile.defaultName)
            {
                load_internal();
            }
        }
    }
}


template<typename Arch, typename Transformer>
bool Network<Arch, Transformer>::save(const std::optional<std::string>& filename) const {
    std::string actualFilename;
    std::string msg;

    if (filename.has_value())
        actualFilename = filename.value();
    else
    {
        if (evalFile.current != evalFile.defaultName)
        {
            msg = "Failed to export a net. "
                  "A non-embedded net can only be saved if the filename is specified";

            sync_cout << msg << sync_endl;
            return false;
        }

        actualFilename = evalFile.defaultName;
    }

    std::ofstream stream(actualFilename, std::ios_base::binary);
    bool          saved = save(stream, evalFile.current, evalFile.netDescription);

    msg = saved ? "Network saved successfully to " + actualFilename : "Failed to export a net";

    sync_cout << msg << sync_endl;
    return saved;
}


template<typename Arch, typename Transformer>
NetworkOutput
Network<Arch, Transformer>::evaluate(const Position&                         pos,
                                     AccumulatorStack&                       accumulatorStack,
                                     AccumulatorCaches::Cache<FTDimensions>* cache) const {
    // We manually align the arrays on the stack because with gcc < 9.3
    // overaligning stack variables with alignas() doesn't work correctly.

    constexpr uint64_t alignment = CacheLineSize;

#if defined(ALIGNAS_ON_STACK_VARIABLES_BROKEN)
    TransformedFeatureType
      transformedFeaturesUnaligned[FeatureTransformer<FTDimensions, nullptr>::BufferSize
                                   + alignment / sizeof(TransformedFeatureType)];

    auto* transformedFeatures = align_ptr_up<alignment>(&transformedFeaturesUnaligned[0]);
#else
    alignas(alignment) TransformedFeatureType
      transformedFeatures[FeatureTransformer<FTDimensions, nullptr>::BufferSize];
#endif

    ASSERT_ALIGNED(transformedFeatures, alignment);

    const int  bucket = (pos.count<ALL_PIECES>() - 1) / 4;
    const auto psqt =
      featureTransformer->transform(pos, accumulatorStack, cache, transformedFeatures, bucket);
    const auto positional = network[bucket].propagate(transformedFeatures);
    return {static_cast<Value>(psqt / OutputScale), static_cast<Value>(positional / OutputScale)};
}


template<typename Arch, typename Transformer>
void Network<Arch, Transformer>::verify(std::string                                  evalfilePath,
                                        const std::function<void(std::string_view)>& f) const {
    if (evalfilePath.empty())
        evalfilePath = evalFile.defaultName;

    if (evalFile.current != evalfilePath)
    {
        if (f)
        {
            std::string msg1 =
              "Network evaluation parameters compatible with the engine must be available.";
            std::string msg2 = "The network file " + evalfilePath + " was not loaded successfully.";
            std::string msg3 = "The UCI option EvalFile might need to specify the full path, "
                               "including the directory name, to the network file.";
            std::string msg4 = "The default net can be downloaded from: "
                               "https://tests.stockfishchess.org/api/nn/"
                             + evalFile.defaultName;
            std::string msg5 = "The engine will be terminated now.";

            std::string msg = "ERROR: " + msg1 + '\n' + "ERROR: " + msg2 + '\n' + "ERROR: " + msg3
                            + '\n' + "ERROR: " + msg4 + '\n' + "ERROR: " + msg5 + '\n';

            f(msg);
        }

        exit(EXIT_FAILURE);
    }

    if (f)
    {
        size_t size = sizeof(*featureTransformer) + sizeof(Arch) * LayerStacks;
        f("NNUE evaluation using " + evalfilePath + " (" + std::to_string(size / (1024 * 1024))
          + "MiB, (" + std::to_string(featureTransformer->InputDimensions) + ", "
          + std::to_string(network[0].TransformedFeatureDimensions) + ", "
          + std::to_string(network[0].FC_0_OUTPUTS) + ", " + std::to_string(network[0].FC_1_OUTPUTS)
          + ", 1))");
    }
}


template<typename Arch, typename Transformer>
NnueEvalTrace
Network<Arch, Transformer>::trace_evaluate(const Position&                         pos,
                                           AccumulatorStack&                       accumulatorStack,
                                           AccumulatorCaches::Cache<FTDimensions>* cache) const {
    // We manually align the arrays on the stack because with gcc < 9.3
    // overaligning stack variables with alignas() doesn't work correctly.
    constexpr uint64_t alignment = CacheLineSize;

#if defined(ALIGNAS_ON_STACK_VARIABLES_BROKEN)
    TransformedFeatureType
      transformedFeaturesUnaligned[FeatureTransformer<FTDimensions, nullptr>::BufferSize
                                   + alignment / sizeof(TransformedFeatureType)];

    auto* transformedFeatures = align_ptr_up<alignment>(&transformedFeaturesUnaligned[0]);
#else
    alignas(alignment) TransformedFeatureType
      transformedFeatures[FeatureTransformer<FTDimensions, nullptr>::BufferSize];
#endif

    ASSERT_ALIGNED(transformedFeatures, alignment);

    NnueEvalTrace t{};
    t.correctBucket = (pos.count<ALL_PIECES>() - 1) / 4;
    for (IndexType bucket = 0; bucket < LayerStacks; ++bucket)
    {
        const auto materialist =
          featureTransformer->transform(pos, accumulatorStack, cache, transformedFeatures, bucket);
        const auto positional = network[bucket].propagate(transformedFeatures);

        t.psqt[bucket]       = static_cast<Value>(materialist / OutputScale);
        t.positional[bucket] = static_cast<Value>(positional / OutputScale);
    }

    return t;
}


template<typename Arch, typename Transformer>
void Network<Arch, Transformer>::load_user_net(const std::string& dir,
                                               const std::string& evalfilePath) {
    std::ifstream stream(dir + evalfilePath, std::ios::binary);
    auto          description = load(stream);

    if (description.has_value())
    {
        evalFile.current        = evalfilePath;
        evalFile.netDescription = description.value();
    }
}


template<typename Arch, typename Transformer>
void Network<Arch, Transformer>::load_internal() {
    class MemoryBuffer: public std::basic_streambuf<char> {
       public:
        MemoryBuffer(char* p, size_t n) {
            setg(p, p, p + n);
            setp(p, p + n);
        }
    };

    const auto embedded = get_embedded(embeddedType);

    MemoryBuffer buffer(const_cast<char*>(reinterpret_cast<const char*>(embedded.data)),
                        size_t(embedded.size));

    std::istream stream(&buffer);
    auto         description = load(stream);

    if (description.has_value())
    {
        evalFile.current        = evalFile.defaultName;
        evalFile.netDescription = description.value();
    }
}


template<typename Arch, typename Transformer>
void Network<Arch, Transformer>::initialize() {
    featureTransformer = make_unique_large_page<Transformer>();
    network            = make_unique_aligned<Arch[]>(LayerStacks);
}


template<typename Arch, typename Transformer>
bool Network<Arch, Transformer>::save(std::ostream&      stream,
                                      const std::string& name,
                                      const std::string& netDescription) const {
    if (name.empty() || name == "None")
        return false;

    return write_parameters(stream, netDescription);
}


template<typename Arch, typename Transformer>
std::optional<std::string> Network<Arch, Transformer>::load(std::istream& stream) {
    initialize();
    std::string description;
    bool ok = read_parameters(stream, description);
    return ok ? std::make_optional(description) : std::nullopt;
}


// Read network header
template<typename Arch, typename Transformer>
bool Network<Arch, Transformer>::read_header(std::istream&  stream,
                                             std::uint32_t* hashValue,
                                             std::string*   desc) const {
    std::uint32_t version, size;

    version    = read_little_endian<std::uint32_t>(stream);
    *hashValue = read_little_endian<std::uint32_t>(stream);
    size       = read_little_endian<std::uint32_t>(stream);
    if (!stream || version != Version)
        return false;
    desc->resize(size);
    stream.read(&(*desc)[0], size);
    return !stream.fail();
}


// Write network header
template<typename Arch, typename Transformer>
bool Network<Arch, Transformer>::write_header(std::ostream&      stream,
                                              std::uint32_t      hashValue,
                                              const std::string& desc) const {
    write_little_endian<std::uint32_t>(stream, Version);
    write_little_endian<std::uint32_t>(stream, hashValue);
    write_little_endian<std::uint32_t>(stream, std::uint32_t(desc.size()));
    stream.write(&desc[0], desc.size());
    return !stream.fail();
}


template<typename Arch, typename Transformer>
bool Network<Arch, Transformer>::read_parameters(std::istream& stream,
                                                 std::string&  netDescription) const {
    std::uint32_t hashValue;
    if (!read_header(stream, &hashValue, &netDescription))
        return false;
    if (hashValue != Network::hash)
        return false;
    if (!Detail::read_parameters(stream, *featureTransformer))
        return false;
    for (std::size_t i = 0; i < LayerStacks; ++i)
    {
        if (!Detail::read_parameters(stream, network[i]))
            return false;
    }
    return stream && stream.peek() == std::ios::traits_type::eof();
}


template<typename Arch, typename Transformer>
bool Network<Arch, Transformer>::write_parameters(std::ostream&      stream,
                                                  const std::string& netDescription) const {
    if (!write_header(stream, Network::hash, netDescription))
        return false;
    if (!Detail::write_parameters(stream, *featureTransformer))
        return false;
    for (std::size_t i = 0; i < LayerStacks; ++i)
    {
        if (!Detail::write_parameters(stream, network[i]))
            return false;
    }
    return bool(stream);
}

// Explicit template instantiations

template class Network<
  NetworkArchitecture<TransformedFeatureDimensionsBig, L2Big, L3Big>,
  FeatureTransformer<TransformedFeatureDimensionsBig, &AccumulatorState::accumulatorBig>>;

template class Network<
  NetworkArchitecture<TransformedFeatureDimensionsSmall, L2Small, L3Small>,
  FeatureTransformer<TransformedFeatureDimensionsSmall, &AccumulatorState::accumulatorSmall>>;

}  // namespace Stockfish::Eval::NNUE

// ===== /src/nnue/network.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#ifndef NETWORK_H_INCLUDED
#define NETWORK_H_INCLUDED

#include <cstdint>
#include <functional>
#include <iostream>
#include <optional>
#include <string>
#include <string_view>
#include <tuple>
#include <utility>

#include "../memory.h"
#include "../types.h"
#include "nnue_accumulator.h"
#include "nnue_architecture.h"
#include "nnue_feature_transformer.h"
#include "nnue_misc.h"

namespace Stockfish {
class Position;
}

namespace Stockfish::Eval::NNUE {

enum class EmbeddedNNUEType {
    BIG,
    SMALL,
};

using NetworkOutput = std::tuple<Value, Value>;

template<typename Arch, typename Transformer>
class Network {
    static constexpr IndexType FTDimensions = Arch::TransformedFeatureDimensions;

   public:
    Network(EvalFile file, EmbeddedNNUEType type) :
        evalFile(file),
        embeddedType(type) {}

    Network(const Network& other);
    Network(Network&& other) = default;

    Network& operator=(const Network& other);
    Network& operator=(Network&& other) = default;

    void load(const std::string& rootDirectory, std::string evalfilePath);
    bool save(const std::optional<std::string>& filename) const;

    NetworkOutput evaluate(const Position&                         pos,
                           AccumulatorStack&                       accumulatorStack,
                           AccumulatorCaches::Cache<FTDimensions>* cache) const;


    void verify(std::string evalfilePath, const std::function<void(std::string_view)>&) const;
    NnueEvalTrace trace_evaluate(const Position&                         pos,
                                 AccumulatorStack&                       accumulatorStack,
                                 AccumulatorCaches::Cache<FTDimensions>* cache) const;

   private:
    void load_user_net(const std::string&, const std::string&);
    void load_internal();

    void initialize();

    bool                       save(std::ostream&, const std::string&, const std::string&) const;
    std::optional<std::string> load(std::istream&);

    bool read_header(std::istream&, std::uint32_t*, std::string*) const;
    bool write_header(std::ostream&, std::uint32_t, const std::string&) const;

    bool read_parameters(std::istream&, std::string&) const;
    bool write_parameters(std::ostream&, const std::string&) const;

    // Input feature converter
    LargePagePtr<Transformer> featureTransformer;

    // Evaluation function
    AlignedPtr<Arch[]> network;

    EvalFile         evalFile;
    EmbeddedNNUEType embeddedType;

    // Hash value of evaluation function structure
    static constexpr std::uint32_t hash = Transformer::get_hash_value() ^ Arch::get_hash_value();

    template<IndexType Size>
    friend struct AccumulatorCaches::Cache;

    friend class AccumulatorStack;
};

// Definitions of the network types
using SmallFeatureTransformer =
  FeatureTransformer<TransformedFeatureDimensionsSmall, &AccumulatorState::accumulatorSmall>;
using SmallNetworkArchitecture =
  NetworkArchitecture<TransformedFeatureDimensionsSmall, L2Small, L3Small>;

using BigFeatureTransformer =
  FeatureTransformer<TransformedFeatureDimensionsBig, &AccumulatorState::accumulatorBig>;
using BigNetworkArchitecture = NetworkArchitecture<TransformedFeatureDimensionsBig, L2Big, L3Big>;

using NetworkBig   = Network<BigNetworkArchitecture, BigFeatureTransformer>;
using NetworkSmall = Network<SmallNetworkArchitecture, SmallFeatureTransformer>;


struct Networks {
    Networks(NetworkBig&& nB, NetworkSmall&& nS) :
        big(std::move(nB)),
        small(std::move(nS)) {}

    NetworkBig   big;
    NetworkSmall small;
};


}  // namespace Stockfish

#endif

// ===== /src/nnue/nnue_accumulator.cpp =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#include "nnue_accumulator.h"

#include <cassert>
#include <initializer_list>
#include <memory>

#include "../bitboard.h"
#include "../position.h"
#include "../types.h"
#include "network.h"
#include "nnue_architecture.h"
#include "nnue_common.h"
#include "nnue_feature_transformer.h"

namespace Stockfish::Eval::NNUE {

#if defined(__GNUC__) && !defined(__clang__)
    #define sf_assume(cond) \
        do \
        { \
            if (!(cond)) \
                __builtin_unreachable(); \
        } while (0)
#else
    // do nothing for other compilers
    #define sf_assume(cond)
#endif

namespace {

template<Color                                     Perspective,
         IncUpdateDirection                        Direction = FORWARD,
         IndexType                                 TransformedFeatureDimensions,
         Accumulator<TransformedFeatureDimensions> AccumulatorState::*accPtr>
void update_accumulator_incremental(
  const FeatureTransformer<TransformedFeatureDimensions, accPtr>& featureTransformer,
  const Square                                                    ksq,
  AccumulatorState&                                               target_state,
  const AccumulatorState&                                         computed);

template<Color Perspective, IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
void update_accumulator_refresh_cache(
  const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
  const Position&                               pos,
  AccumulatorState&                             accumulatorState,
  AccumulatorCaches::Cache<Dimensions>&         cache);

}

void AccumulatorState::reset(const DirtyPiece& dp) noexcept {
    dirtyPiece = dp;
    accumulatorBig.computed.fill(false);
    accumulatorSmall.computed.fill(false);
}

const AccumulatorState& AccumulatorStack::latest() const noexcept {
    return m_accumulators[m_current_idx - 1];
}

AccumulatorState& AccumulatorStack::mut_latest() noexcept {
    return m_accumulators[m_current_idx - 1];
}

void AccumulatorStack::reset(const Position&    rootPos,
                             const Networks&    networks,
                             AccumulatorCaches& caches) noexcept {
    m_current_idx = 1;

    update_accumulator_refresh_cache<WHITE, TransformedFeatureDimensionsBig,
                                     &AccumulatorState::accumulatorBig>(
      *networks.big.featureTransformer, rootPos, m_accumulators[0], caches.big);
    update_accumulator_refresh_cache<BLACK, TransformedFeatureDimensionsBig,
                                     &AccumulatorState::accumulatorBig>(
      *networks.big.featureTransformer, rootPos, m_accumulators[0], caches.big);

    update_accumulator_refresh_cache<WHITE, TransformedFeatureDimensionsSmall,
                                     &AccumulatorState::accumulatorSmall>(
      *networks.small.featureTransformer, rootPos, m_accumulators[0], caches.small);
    update_accumulator_refresh_cache<BLACK, TransformedFeatureDimensionsSmall,
                                     &AccumulatorState::accumulatorSmall>(
      *networks.small.featureTransformer, rootPos, m_accumulators[0], caches.small);
}

void AccumulatorStack::push(const DirtyPiece& dirtyPiece) noexcept {
    assert(m_current_idx + 1 < m_accumulators.size());
    m_accumulators[m_current_idx].reset(dirtyPiece);
    m_current_idx++;
}

void AccumulatorStack::pop() noexcept {
    assert(m_current_idx > 1);
    m_current_idx--;
}

template<IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
void AccumulatorStack::evaluate(const Position&                               pos,
                                const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
                                AccumulatorCaches::Cache<Dimensions>&         cache) noexcept {

    evaluate_side<WHITE>(pos, featureTransformer, cache);
    evaluate_side<BLACK>(pos, featureTransformer, cache);
}

template<Color Perspective, IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
void AccumulatorStack::evaluate_side(
  const Position&                               pos,
  const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
  AccumulatorCaches::Cache<Dimensions>&         cache) noexcept {

    const auto last_usable_accum = find_last_usable_accumulator<Perspective, Dimensions, accPtr>();

    if ((m_accumulators[last_usable_accum].*accPtr).computed[Perspective])
        forward_update_incremental<Perspective>(pos, featureTransformer, last_usable_accum);

    else
    {
        update_accumulator_refresh_cache<Perspective>(featureTransformer, pos, mut_latest(), cache);
        backward_update_incremental<Perspective>(pos, featureTransformer, last_usable_accum);
    }
}

// Find the earliest usable accumulator, this can either be a computed accumulator or the accumulator
// state just before a change that requires full refresh.
template<Color Perspective, IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
std::size_t AccumulatorStack::find_last_usable_accumulator() const noexcept {

    for (std::size_t curr_idx = m_current_idx - 1; curr_idx > 0; curr_idx--)
    {
        if ((m_accumulators[curr_idx].*accPtr).computed[Perspective])
            return curr_idx;

        if (FeatureSet::requires_refresh(m_accumulators[curr_idx].dirtyPiece, Perspective))
            return curr_idx;
    }

    return 0;
}

template<Color Perspective, IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
void AccumulatorStack::forward_update_incremental(
  const Position&                               pos,
  const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
  const std::size_t                             begin) noexcept {

    assert(begin < m_accumulators.size());
    assert((m_accumulators[begin].*accPtr).computed[Perspective]);

    const Square ksq = pos.square<KING>(Perspective);

    for (std::size_t next = begin + 1; next < m_current_idx; next++)
        update_accumulator_incremental<Perspective>(featureTransformer, ksq, m_accumulators[next],
                                                    m_accumulators[next - 1]);

    assert((latest().*accPtr).computed[Perspective]);
}

template<Color Perspective, IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
void AccumulatorStack::backward_update_incremental(
  const Position&                               pos,
  const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
  const std::size_t                             end) noexcept {

    assert(end < m_accumulators.size());
    assert(end < m_current_idx);
    assert((latest().*accPtr).computed[Perspective]);

    const Square ksq = pos.square<KING>(Perspective);

    for (std::size_t next = m_current_idx - 2; next >= end; next--)
        update_accumulator_incremental<Perspective, BACKWARDS>(
          featureTransformer, ksq, m_accumulators[next], m_accumulators[next + 1]);

    assert((m_accumulators[end].*accPtr).computed[Perspective]);
}

// Explicit template instantiations
template void
AccumulatorStack::evaluate<TransformedFeatureDimensionsBig, &AccumulatorState::accumulatorBig>(
  const Position& pos,
  const FeatureTransformer<TransformedFeatureDimensionsBig, &AccumulatorState::accumulatorBig>&
                                                             featureTransformer,
  AccumulatorCaches::Cache<TransformedFeatureDimensionsBig>& cache) noexcept;
template void
AccumulatorStack::evaluate<TransformedFeatureDimensionsSmall, &AccumulatorState::accumulatorSmall>(
  const Position& pos,
  const FeatureTransformer<TransformedFeatureDimensionsSmall, &AccumulatorState::accumulatorSmall>&
                                                               featureTransformer,
  AccumulatorCaches::Cache<TransformedFeatureDimensionsSmall>& cache) noexcept;


namespace {

template<Color                                     Perspective,
         IncUpdateDirection                        Direction,
         IndexType                                 TransformedFeatureDimensions,
         Accumulator<TransformedFeatureDimensions> AccumulatorState::*accPtr>
void update_accumulator_incremental(
  const FeatureTransformer<TransformedFeatureDimensions, accPtr>& featureTransformer,
  const Square                                                    ksq,
  AccumulatorState&                                               target_state,
  const AccumulatorState&                                         computed) {
    [[maybe_unused]] constexpr bool Forward   = Direction == FORWARD;
    [[maybe_unused]] constexpr bool Backwards = Direction == BACKWARDS;

    assert(Forward != Backwards);

    assert((computed.*accPtr).computed[Perspective]);
    assert(!(target_state.*accPtr).computed[Perspective]);

    // The size must be enough to contain the largest possible update.
    // That might depend on the feature set and generally relies on the
    // feature set's update cost calculation to be correct and never allow
    // updates with more added/removed features than MaxActiveDimensions.
    // In this case, the maximum size of both feature addition and removal
    // is 2, since we are incrementally updating one move at a time.
    FeatureSet::IndexList removed, added;
    if constexpr (Forward)
        FeatureSet::append_changed_indices<Perspective>(ksq, target_state.dirtyPiece, removed,
                                                        added);
    else
        FeatureSet::append_changed_indices<Perspective>(ksq, computed.dirtyPiece, added, removed);

    if (removed.size() == 0 && added.size() == 0)
    {
        std::memcpy((target_state.*accPtr).accumulation[Perspective],
                    (computed.*accPtr).accumulation[Perspective],
                    TransformedFeatureDimensions * sizeof(BiasType));
        std::memcpy((target_state.*accPtr).psqtAccumulation[Perspective],
                    (computed.*accPtr).psqtAccumulation[Perspective],
                    PSQTBuckets * sizeof(PSQTWeightType));
    }
    else
    {
        assert(added.size() == 1 || added.size() == 2);
        assert(removed.size() == 1 || removed.size() == 2);

        if (Forward)
            assert(added.size() <= removed.size());
        else
            assert(removed.size() <= added.size());

        // Workaround compiler warning for uninitialized variables, replicated on
        // profile builds on windows with gcc 14.2.0.
        // TODO remove once unneeded
        sf_assume(added.size() == 1 || added.size() == 2);
        sf_assume(removed.size() == 1 || removed.size() == 2);

#ifdef VECTOR
        auto* accIn =
          reinterpret_cast<const vec_t*>(&(computed.*accPtr).accumulation[Perspective][0]);
        auto* accOut =
          reinterpret_cast<vec_t*>(&(target_state.*accPtr).accumulation[Perspective][0]);

        const IndexType offsetA0 = TransformedFeatureDimensions * added[0];
        auto* columnA0 = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetA0]);
        const IndexType offsetR0 = TransformedFeatureDimensions * removed[0];
        auto* columnR0 = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetR0]);

        if ((Forward && removed.size() == 1) || (Backwards && added.size() == 1))
        {
            assert(added.size() == 1 && removed.size() == 1);
            for (IndexType i = 0;
                 i < TransformedFeatureDimensions * sizeof(WeightType) / sizeof(vec_t); ++i)
                accOut[i] = vec_add_16(vec_sub_16(accIn[i], columnR0[i]), columnA0[i]);
        }
        else if (Forward && added.size() == 1)
        {
            assert(removed.size() == 2);
            const IndexType offsetR1 = TransformedFeatureDimensions * removed[1];
            auto* columnR1 = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetR1]);

            for (IndexType i = 0;
                 i < TransformedFeatureDimensions * sizeof(WeightType) / sizeof(vec_t); ++i)
                accOut[i] = vec_sub_16(vec_add_16(accIn[i], columnA0[i]),
                                       vec_add_16(columnR0[i], columnR1[i]));
        }
        else if (Backwards && removed.size() == 1)
        {
            assert(added.size() == 2);
            const IndexType offsetA1 = TransformedFeatureDimensions * added[1];
            auto* columnA1 = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetA1]);

            for (IndexType i = 0;
                 i < TransformedFeatureDimensions * sizeof(WeightType) / sizeof(vec_t); ++i)
                accOut[i] = vec_add_16(vec_add_16(accIn[i], columnA0[i]),
                                       vec_sub_16(columnA1[i], columnR0[i]));
        }
        else
        {
            assert(added.size() == 2 && removed.size() == 2);
            const IndexType offsetA1 = TransformedFeatureDimensions * added[1];
            auto* columnA1 = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetA1]);
            const IndexType offsetR1 = TransformedFeatureDimensions * removed[1];
            auto* columnR1 = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetR1]);

            for (IndexType i = 0;
                 i < TransformedFeatureDimensions * sizeof(WeightType) / sizeof(vec_t); ++i)
                accOut[i] = vec_add_16(accIn[i], vec_sub_16(vec_add_16(columnA0[i], columnA1[i]),
                                                            vec_add_16(columnR0[i], columnR1[i])));
        }

        auto* accPsqtIn =
          reinterpret_cast<const psqt_vec_t*>(&(computed.*accPtr).psqtAccumulation[Perspective][0]);
        auto* accPsqtOut =
          reinterpret_cast<psqt_vec_t*>(&(target_state.*accPtr).psqtAccumulation[Perspective][0]);

        const IndexType offsetPsqtA0 = PSQTBuckets * added[0];
        auto*           columnPsqtA0 =
          reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offsetPsqtA0]);
        const IndexType offsetPsqtR0 = PSQTBuckets * removed[0];
        auto*           columnPsqtR0 =
          reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offsetPsqtR0]);

        if ((Forward && removed.size() == 1)
            || (Backwards && added.size() == 1))  // added.size() == removed.size() == 1
        {
            for (std::size_t i = 0; i < PSQTBuckets * sizeof(PSQTWeightType) / sizeof(psqt_vec_t);
                 ++i)
                accPsqtOut[i] =
                  vec_add_psqt_32(vec_sub_psqt_32(accPsqtIn[i], columnPsqtR0[i]), columnPsqtA0[i]);
        }
        else if (Forward && added.size() == 1)
        {
            const IndexType offsetPsqtR1 = PSQTBuckets * removed[1];
            auto*           columnPsqtR1 =
              reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offsetPsqtR1]);

            for (std::size_t i = 0; i < PSQTBuckets * sizeof(PSQTWeightType) / sizeof(psqt_vec_t);
                 ++i)
                accPsqtOut[i] = vec_sub_psqt_32(vec_add_psqt_32(accPsqtIn[i], columnPsqtA0[i]),
                                                vec_add_psqt_32(columnPsqtR0[i], columnPsqtR1[i]));
        }
        else if (Backwards && removed.size() == 1)
        {
            const IndexType offsetPsqtA1 = PSQTBuckets * added[1];
            auto*           columnPsqtA1 =
              reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offsetPsqtA1]);

            for (std::size_t i = 0; i < PSQTBuckets * sizeof(PSQTWeightType) / sizeof(psqt_vec_t);
                 ++i)
                accPsqtOut[i] = vec_add_psqt_32(vec_add_psqt_32(accPsqtIn[i], columnPsqtA0[i]),
                                                vec_sub_psqt_32(columnPsqtA1[i], columnPsqtR0[i]));
        }
        else
        {
            const IndexType offsetPsqtA1 = PSQTBuckets * added[1];
            auto*           columnPsqtA1 =
              reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offsetPsqtA1]);
            const IndexType offsetPsqtR1 = PSQTBuckets * removed[1];
            auto*           columnPsqtR1 =
              reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offsetPsqtR1]);

            for (std::size_t i = 0; i < PSQTBuckets * sizeof(PSQTWeightType) / sizeof(psqt_vec_t);
                 ++i)
                accPsqtOut[i] = vec_add_psqt_32(
                  accPsqtIn[i], vec_sub_psqt_32(vec_add_psqt_32(columnPsqtA0[i], columnPsqtA1[i]),
                                                vec_add_psqt_32(columnPsqtR0[i], columnPsqtR1[i])));
        }
#else
        std::memcpy((target_state.*accPtr).accumulation[Perspective],
                    (computed.*accPtr).accumulation[Perspective],
                    TransformedFeatureDimensions * sizeof(BiasType));
        std::memcpy((target_state.*accPtr).psqtAccumulation[Perspective],
                    (computed.*accPtr).psqtAccumulation[Perspective],
                    PSQTBuckets * sizeof(PSQTWeightType));

        // Difference calculation for the deactivated features
        for (const auto index : removed)
        {
            const IndexType offset = TransformedFeatureDimensions * index;
            for (IndexType i = 0; i < TransformedFeatureDimensions; ++i)
                (target_state.*accPtr).accumulation[Perspective][i] -=
                  featureTransformer.weights[offset + i];

            for (std::size_t i = 0; i < PSQTBuckets; ++i)
                (target_state.*accPtr).psqtAccumulation[Perspective][i] -=
                  featureTransformer.psqtWeights[index * PSQTBuckets + i];
        }

        // Difference calculation for the activated features
        for (const auto index : added)
        {
            const IndexType offset = TransformedFeatureDimensions * index;
            for (IndexType i = 0; i < TransformedFeatureDimensions; ++i)
                (target_state.*accPtr).accumulation[Perspective][i] +=
                  featureTransformer.weights[offset + i];

            for (std::size_t i = 0; i < PSQTBuckets; ++i)
                (target_state.*accPtr).psqtAccumulation[Perspective][i] +=
                  featureTransformer.psqtWeights[index * PSQTBuckets + i];
        }
#endif
    }

    (target_state.*accPtr).computed[Perspective] = true;
}

template<Color Perspective, IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
void update_accumulator_refresh_cache(
  const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
  const Position&                               pos,
  AccumulatorState&                             accumulatorState,
  AccumulatorCaches::Cache<Dimensions>&         cache) {
    using Tiling [[maybe_unused]] = SIMDTiling<Dimensions, Dimensions>;

    const Square          ksq   = pos.square<KING>(Perspective);
    auto&                 entry = cache[ksq][Perspective];
    FeatureSet::IndexList removed, added;

    for (Color c : {WHITE, BLACK})
    {
        for (PieceType pt = PAWN; pt <= KING; ++pt)
        {
            const Piece    piece    = make_piece(c, pt);
            const Bitboard oldBB    = entry.byColorBB[c] & entry.byTypeBB[pt];
            const Bitboard newBB    = pos.pieces(c, pt);
            Bitboard       toRemove = oldBB & ~newBB;
            Bitboard       toAdd    = newBB & ~oldBB;

            while (toRemove)
            {
                Square sq = pop_lsb(toRemove);
                removed.push_back(FeatureSet::make_index<Perspective>(sq, piece, ksq));
            }
            while (toAdd)
            {
                Square sq = pop_lsb(toAdd);
                added.push_back(FeatureSet::make_index<Perspective>(sq, piece, ksq));
            }
        }
    }

    auto& accumulator                 = accumulatorState.*accPtr;
    accumulator.computed[Perspective] = true;

#ifdef VECTOR
    const bool combineLast3 =
      std::abs((int) removed.size() - (int) added.size()) == 1 && removed.size() + added.size() > 2;
    vec_t      acc[Tiling::NumRegs];
    psqt_vec_t psqt[Tiling::NumPsqtRegs];

    for (IndexType j = 0; j < Dimensions / Tiling::TileHeight; ++j)
    {
        auto* accTile =
          reinterpret_cast<vec_t*>(&accumulator.accumulation[Perspective][j * Tiling::TileHeight]);
        auto* entryTile = reinterpret_cast<vec_t*>(&entry.accumulation[j * Tiling::TileHeight]);

        for (IndexType k = 0; k < Tiling::NumRegs; ++k)
            acc[k] = entryTile[k];

        std::size_t i = 0;
        for (; i < std::min(removed.size(), added.size()) - combineLast3; ++i)
        {
            IndexType       indexR  = removed[i];
            const IndexType offsetR = Dimensions * indexR + j * Tiling::TileHeight;
            auto* columnR = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetR]);
            IndexType       indexA  = added[i];
            const IndexType offsetA = Dimensions * indexA + j * Tiling::TileHeight;
            auto* columnA = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetA]);

            for (IndexType k = 0; k < Tiling::NumRegs; ++k)
                acc[k] = vec_add_16(acc[k], vec_sub_16(columnA[k], columnR[k]));
        }
        if (combineLast3)
        {
            IndexType       indexR  = removed[i];
            const IndexType offsetR = Dimensions * indexR + j * Tiling::TileHeight;
            auto* columnR = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetR]);
            IndexType       indexA  = added[i];
            const IndexType offsetA = Dimensions * indexA + j * Tiling::TileHeight;
            auto* columnA = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetA]);

            if (removed.size() > added.size())
            {
                IndexType       indexR2  = removed[i + 1];
                const IndexType offsetR2 = Dimensions * indexR2 + j * Tiling::TileHeight;
                auto*           columnR2 =
                  reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetR2]);

                for (IndexType k = 0; k < Tiling::NumRegs; ++k)
                    acc[k] = vec_sub_16(vec_add_16(acc[k], columnA[k]),
                                        vec_add_16(columnR[k], columnR2[k]));
            }
            else
            {
                IndexType       indexA2  = added[i + 1];
                const IndexType offsetA2 = Dimensions * indexA2 + j * Tiling::TileHeight;
                auto*           columnA2 =
                  reinterpret_cast<const vec_t*>(&featureTransformer.weights[offsetA2]);

                for (IndexType k = 0; k < Tiling::NumRegs; ++k)
                    acc[k] = vec_add_16(vec_sub_16(acc[k], columnR[k]),
                                        vec_add_16(columnA[k], columnA2[k]));
            }
        }
        else
        {
            for (; i < removed.size(); ++i)
            {
                IndexType       index  = removed[i];
                const IndexType offset = Dimensions * index + j * Tiling::TileHeight;
                auto* column = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offset]);

                for (IndexType k = 0; k < Tiling::NumRegs; ++k)
                    acc[k] = vec_sub_16(acc[k], column[k]);
            }
            for (; i < added.size(); ++i)
            {
                IndexType       index  = added[i];
                const IndexType offset = Dimensions * index + j * Tiling::TileHeight;
                auto* column = reinterpret_cast<const vec_t*>(&featureTransformer.weights[offset]);

                for (IndexType k = 0; k < Tiling::NumRegs; ++k)
                    acc[k] = vec_add_16(acc[k], column[k]);
            }
        }

        for (IndexType k = 0; k < Tiling::NumRegs; k++)
            vec_store(&entryTile[k], acc[k]);
        for (IndexType k = 0; k < Tiling::NumRegs; k++)
            vec_store(&accTile[k], acc[k]);
    }

    for (IndexType j = 0; j < PSQTBuckets / Tiling::PsqtTileHeight; ++j)
    {
        auto* accTilePsqt = reinterpret_cast<psqt_vec_t*>(
          &accumulator.psqtAccumulation[Perspective][j * Tiling::PsqtTileHeight]);
        auto* entryTilePsqt =
          reinterpret_cast<psqt_vec_t*>(&entry.psqtAccumulation[j * Tiling::PsqtTileHeight]);

        for (std::size_t k = 0; k < Tiling::NumPsqtRegs; ++k)
            psqt[k] = entryTilePsqt[k];

        for (std::size_t i = 0; i < removed.size(); ++i)
        {
            IndexType       index  = removed[i];
            const IndexType offset = PSQTBuckets * index + j * Tiling::PsqtTileHeight;
            auto*           columnPsqt =
              reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offset]);

            for (std::size_t k = 0; k < Tiling::NumPsqtRegs; ++k)
                psqt[k] = vec_sub_psqt_32(psqt[k], columnPsqt[k]);
        }
        for (std::size_t i = 0; i < added.size(); ++i)
        {
            IndexType       index  = added[i];
            const IndexType offset = PSQTBuckets * index + j * Tiling::PsqtTileHeight;
            auto*           columnPsqt =
              reinterpret_cast<const psqt_vec_t*>(&featureTransformer.psqtWeights[offset]);

            for (std::size_t k = 0; k < Tiling::NumPsqtRegs; ++k)
                psqt[k] = vec_add_psqt_32(psqt[k], columnPsqt[k]);
        }

        for (std::size_t k = 0; k < Tiling::NumPsqtRegs; ++k)
            vec_store_psqt(&entryTilePsqt[k], psqt[k]);
        for (std::size_t k = 0; k < Tiling::NumPsqtRegs; ++k)
            vec_store_psqt(&accTilePsqt[k], psqt[k]);
    }

#else

    for (const auto index : removed)
    {
        const IndexType offset = Dimensions * index;
        for (IndexType j = 0; j < Dimensions; ++j)
            entry.accumulation[j] -= featureTransformer.weights[offset + j];

        for (std::size_t k = 0; k < PSQTBuckets; ++k)
            entry.psqtAccumulation[k] -= featureTransformer.psqtWeights[index * PSQTBuckets + k];
    }
    for (const auto index : added)
    {
        const IndexType offset = Dimensions * index;
        for (IndexType j = 0; j < Dimensions; ++j)
            entry.accumulation[j] += featureTransformer.weights[offset + j];

        for (std::size_t k = 0; k < PSQTBuckets; ++k)
            entry.psqtAccumulation[k] += featureTransformer.psqtWeights[index * PSQTBuckets + k];
    }

    // The accumulator of the refresh entry has been updated.
    // Now copy its content to the actual accumulator we were refreshing.

    std::memcpy(accumulator.accumulation[Perspective], entry.accumulation,
                sizeof(BiasType) * Dimensions);

    std::memcpy(accumulator.psqtAccumulation[Perspective], entry.psqtAccumulation,
                sizeof(int32_t) * PSQTBuckets);
#endif

    for (Color c : {WHITE, BLACK})
        entry.byColorBB[c] = pos.pieces(c);

    for (PieceType pt = PAWN; pt <= KING; ++pt)
        entry.byTypeBB[pt] = pos.pieces(pt);
}

}

}

// ===== /src/nnue/nnue_accumulator.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Class for difference calculation of NNUE evaluation function

#ifndef NNUE_ACCUMULATOR_H_INCLUDED
#define NNUE_ACCUMULATOR_H_INCLUDED

#include <array>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <vector>

#include "../types.h"
#include "nnue_architecture.h"
#include "nnue_common.h"

namespace Stockfish {
class Position;
}

namespace Stockfish::Eval::NNUE {

using BiasType       = std::int16_t;
using PSQTWeightType = std::int32_t;
using IndexType      = std::uint32_t;

struct Networks;

template<IndexType Size>
struct alignas(CacheLineSize) Accumulator;

struct AccumulatorState;

template<IndexType                                 TransformedFeatureDimensions,
         Accumulator<TransformedFeatureDimensions> AccumulatorState::*accPtr>
class FeatureTransformer;

// Class that holds the result of affine transformation of input features
template<IndexType Size>
struct alignas(CacheLineSize) Accumulator {
    std::int16_t               accumulation[COLOR_NB][Size];
    std::int32_t               psqtAccumulation[COLOR_NB][PSQTBuckets];
    std::array<bool, COLOR_NB> computed;
};


// AccumulatorCaches struct provides per-thread accumulator caches, where each
// cache contains multiple entries for each of the possible king squares.
// When the accumulator needs to be refreshed, the cached entry is used to more
// efficiently update the accumulator, instead of rebuilding it from scratch.
// This idea, was first described by Luecx (author of Koivisto) and
// is commonly referred to as "Finny Tables".
struct AccumulatorCaches {

    template<typename Networks>
    AccumulatorCaches(const Networks& networks) {
        clear(networks);
    }

    template<IndexType Size>
    struct alignas(CacheLineSize) Cache {

        struct alignas(CacheLineSize) Entry {
            BiasType       accumulation[Size];
            PSQTWeightType psqtAccumulation[PSQTBuckets];
            Bitboard       byColorBB[COLOR_NB];
            Bitboard       byTypeBB[PIECE_TYPE_NB];

            // To initialize a refresh entry, we set all its bitboards empty,
            // so we put the biases in the accumulation, without any weights on top
            void clear(const BiasType* biases) {

                std::memcpy(accumulation, biases, sizeof(accumulation));
                std::memset((uint8_t*) this + offsetof(Entry, psqtAccumulation), 0,
                            sizeof(Entry) - offsetof(Entry, psqtAccumulation));
            }
        };

        template<typename Network>
        void clear(const Network& network) {
            for (auto& entries1D : entries)
                for (auto& entry : entries1D)
                    entry.clear(network.featureTransformer->biases);
        }

        std::array<Entry, COLOR_NB>& operator[](Square sq) { return entries[sq]; }

        std::array<std::array<Entry, COLOR_NB>, SQUARE_NB> entries;
    };

    template<typename Networks>
    void clear(const Networks& networks) {
        big.clear(networks.big);
        small.clear(networks.small);
    }

    Cache<TransformedFeatureDimensionsBig>   big;
    Cache<TransformedFeatureDimensionsSmall> small;
};


struct AccumulatorState {
    Accumulator<TransformedFeatureDimensionsBig>   accumulatorBig;
    Accumulator<TransformedFeatureDimensionsSmall> accumulatorSmall;
    DirtyPiece                                     dirtyPiece;

    void reset(const DirtyPiece& dp) noexcept;
};


class AccumulatorStack {
   public:
    AccumulatorStack() :
        m_accumulators(MAX_PLY + 1),
        m_current_idx{} {}

    [[nodiscard]] const AccumulatorState& latest() const noexcept;

    void
    reset(const Position& rootPos, const Networks& networks, AccumulatorCaches& caches) noexcept;
    void push(const DirtyPiece& dirtyPiece) noexcept;
    void pop() noexcept;

    template<IndexType Dimensions, Accumulator<Dimensions> AccumulatorState::*accPtr>
    void evaluate(const Position&                               pos,
                  const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
                  AccumulatorCaches::Cache<Dimensions>&         cache) noexcept;

   private:
    [[nodiscard]] AccumulatorState& mut_latest() noexcept;

    template<Color                   Perspective,
             IndexType               Dimensions,
             Accumulator<Dimensions> AccumulatorState::*accPtr>
    void evaluate_side(const Position&                               pos,
                       const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
                       AccumulatorCaches::Cache<Dimensions>&         cache) noexcept;

    template<Color                   Perspective,
             IndexType               Dimensions,
             Accumulator<Dimensions> AccumulatorState::*accPtr>
    [[nodiscard]] std::size_t find_last_usable_accumulator() const noexcept;

    template<Color                   Perspective,
             IndexType               Dimensions,
             Accumulator<Dimensions> AccumulatorState::*accPtr>
    void
    forward_update_incremental(const Position&                               pos,
                               const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
                               const std::size_t                             begin) noexcept;

    template<Color                   Perspective,
             IndexType               Dimensions,
             Accumulator<Dimensions> AccumulatorState::*accPtr>
    void
    backward_update_incremental(const Position&                               pos,
                                const FeatureTransformer<Dimensions, accPtr>& featureTransformer,
                                const std::size_t                             end) noexcept;

    std::vector<AccumulatorState> m_accumulators;
    std::size_t                   m_current_idx;
};

}  // namespace Stockfish::Eval::NNUE

#endif  // NNUE_ACCUMULATOR_H_INCLUDED

// ===== /src/nnue/nnue_architecture.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Input features and network structure used in NNUE evaluation function

#ifndef NNUE_ARCHITECTURE_H_INCLUDED
#define NNUE_ARCHITECTURE_H_INCLUDED

#include <cstdint>
#include <cstring>
#include <iosfwd>

#include "features/half_ka_v2_hm.h"
#include "layers/affine_transform.h"
#include "layers/affine_transform_sparse_input.h"
#include "layers/clipped_relu.h"
#include "layers/sqr_clipped_relu.h"
#include "nnue_common.h"

namespace Stockfish::Eval::NNUE {

// Input features used in evaluation function
using FeatureSet = Features::HalfKAv2_hm;

// Number of input feature dimensions after conversion
constexpr IndexType TransformedFeatureDimensionsBig = 3072;
constexpr int       L2Big                           = 15;
constexpr int       L3Big                           = 32;

constexpr IndexType TransformedFeatureDimensionsSmall = 128;
constexpr int       L2Small                           = 15;
constexpr int       L3Small                           = 32;

constexpr IndexType PSQTBuckets = 8;
constexpr IndexType LayerStacks = 8;

template<IndexType L1, int L2, int L3>
struct NetworkArchitecture {
    static constexpr IndexType TransformedFeatureDimensions = L1;
    static constexpr int       FC_0_OUTPUTS                 = L2;
    static constexpr int       FC_1_OUTPUTS                 = L3;

    Layers::AffineTransformSparseInput<TransformedFeatureDimensions, FC_0_OUTPUTS + 1> fc_0;
    Layers::SqrClippedReLU<FC_0_OUTPUTS + 1>                                           ac_sqr_0;
    Layers::ClippedReLU<FC_0_OUTPUTS + 1>                                              ac_0;
    Layers::AffineTransform<FC_0_OUTPUTS * 2, FC_1_OUTPUTS>                            fc_1;
    Layers::ClippedReLU<FC_1_OUTPUTS>                                                  ac_1;
    Layers::AffineTransform<FC_1_OUTPUTS, 1>                                           fc_2;

    // Hash value embedded in the evaluation file
    static constexpr std::uint32_t get_hash_value() {
        // input slice hash
        std::uint32_t hashValue = 0xEC42E90Du;
        hashValue ^= TransformedFeatureDimensions * 2;

        hashValue = decltype(fc_0)::get_hash_value(hashValue);
        hashValue = decltype(ac_0)::get_hash_value(hashValue);
        hashValue = decltype(fc_1)::get_hash_value(hashValue);
        hashValue = decltype(ac_1)::get_hash_value(hashValue);
        hashValue = decltype(fc_2)::get_hash_value(hashValue);

        return hashValue;
    }

    // Read network parameters
    bool read_parameters(std::istream& stream) {
        return fc_0.read_parameters(stream) && ac_0.read_parameters(stream)
            && fc_1.read_parameters(stream) && ac_1.read_parameters(stream)
            && fc_2.read_parameters(stream);
    }

    // Write network parameters
    bool write_parameters(std::ostream& stream) const {
        return fc_0.write_parameters(stream) && ac_0.write_parameters(stream)
            && fc_1.write_parameters(stream) && ac_1.write_parameters(stream)
            && fc_2.write_parameters(stream);
    }

    std::int32_t propagate(const TransformedFeatureType* transformedFeatures) {
        struct alignas(CacheLineSize) Buffer {
            alignas(CacheLineSize) typename decltype(fc_0)::OutputBuffer fc_0_out;
            alignas(CacheLineSize) typename decltype(ac_sqr_0)::OutputType
              ac_sqr_0_out[ceil_to_multiple<IndexType>(FC_0_OUTPUTS * 2, 32)];
            alignas(CacheLineSize) typename decltype(ac_0)::OutputBuffer ac_0_out;
            alignas(CacheLineSize) typename decltype(fc_1)::OutputBuffer fc_1_out;
            alignas(CacheLineSize) typename decltype(ac_1)::OutputBuffer ac_1_out;
            alignas(CacheLineSize) typename decltype(fc_2)::OutputBuffer fc_2_out;

            Buffer() { std::memset(this, 0, sizeof(*this)); }
        };

#if defined(__clang__) && (__APPLE__)
        // workaround for a bug reported with xcode 12
        static thread_local auto tlsBuffer = std::make_unique<Buffer>();
        // Access TLS only once, cache result.
        Buffer& buffer = *tlsBuffer;
#else
        alignas(CacheLineSize) static thread_local Buffer buffer;
#endif

        fc_0.propagate(transformedFeatures, buffer.fc_0_out);
        ac_sqr_0.propagate(buffer.fc_0_out, buffer.ac_sqr_0_out);
        ac_0.propagate(buffer.fc_0_out, buffer.ac_0_out);
        std::memcpy(buffer.ac_sqr_0_out + FC_0_OUTPUTS, buffer.ac_0_out,
                    FC_0_OUTPUTS * sizeof(typename decltype(ac_0)::OutputType));
        fc_1.propagate(buffer.ac_sqr_0_out, buffer.fc_1_out);
        ac_1.propagate(buffer.fc_1_out, buffer.ac_1_out);
        fc_2.propagate(buffer.ac_1_out, buffer.fc_2_out);

        // buffer.fc_0_out[FC_0_OUTPUTS] is such that 1.0 is equal to 127*(1<<WeightScaleBits) in
        // quantized form, but we want 1.0 to be equal to 600*OutputScale
        std::int32_t fwdOut =
          (buffer.fc_0_out[FC_0_OUTPUTS]) * (600 * OutputScale) / (127 * (1 << WeightScaleBits));
        std::int32_t outputValue = buffer.fc_2_out[0] + fwdOut;

        return outputValue;
    }
};

}  // namespace Stockfish::Eval::NNUE

#endif  // #ifndef NNUE_ARCHITECTURE_H_INCLUDED

// ===== /src/nnue/nnue_common.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Constants used in NNUE evaluation function

#ifndef NNUE_COMMON_H_INCLUDED
#define NNUE_COMMON_H_INCLUDED

#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <type_traits>

#include "../misc.h"

#if defined(USE_AVX2)
    #include <immintrin.h>

#elif defined(USE_SSE41)
    #include <smmintrin.h>

#elif defined(USE_SSSE3)
    #include <tmmintrin.h>

#elif defined(USE_SSE2)
    #include <emmintrin.h>

#elif defined(USE_NEON)
    #include <arm_neon.h>
#endif

namespace Stockfish::Eval::NNUE {

// Version of the evaluation file
constexpr std::uint32_t Version = 0x7AF32F20u;

// Constant used in evaluation value calculation
constexpr int OutputScale     = 16;
constexpr int WeightScaleBits = 6;

// Size of cache line (in bytes)
constexpr std::size_t CacheLineSize = 64;

constexpr const char        Leb128MagicString[]   = "COMPRESSED_LEB128";
constexpr const std::size_t Leb128MagicStringSize = sizeof(Leb128MagicString) - 1;

// SIMD width (in bytes)
#if defined(USE_AVX2)
constexpr std::size_t SimdWidth = 32;

#elif defined(USE_SSE2)
constexpr std::size_t SimdWidth = 16;

#elif defined(USE_NEON)
constexpr std::size_t SimdWidth = 16;
#endif

constexpr std::size_t MaxSimdWidth = 32;

// Type of input feature after conversion
using TransformedFeatureType = std::uint8_t;
using IndexType              = std::uint32_t;

// Round n up to be a multiple of base
template<typename IntType>
constexpr IntType ceil_to_multiple(IntType n, IntType base) {
    return (n + base - 1) / base * base;
}


// Utility to read an integer (signed or unsigned, any size)
// from a stream in little-endian order. We swap the byte order after the read if
// necessary to return a result with the byte ordering of the compiling machine.
template<typename IntType>
inline IntType read_little_endian(std::istream& stream) {
    IntType result;

    if (IsLittleEndian)
        stream.read(reinterpret_cast<char*>(&result), sizeof(IntType));
    else
    {
        std::uint8_t                  u[sizeof(IntType)];
        std::make_unsigned_t<IntType> v = 0;

        stream.read(reinterpret_cast<char*>(u), sizeof(IntType));
        for (std::size_t i = 0; i < sizeof(IntType); ++i)
            v = (v << 8) | u[sizeof(IntType) - i - 1];

        std::memcpy(&result, &v, sizeof(IntType));
    }

    return result;
}


// Utility to write an integer (signed or unsigned, any size)
// to a stream in little-endian order. We swap the byte order before the write if
// necessary to always write in little-endian order, independently of the byte
// ordering of the compiling machine.
template<typename IntType>
inline void write_little_endian(std::ostream& stream, IntType value) {

    if (IsLittleEndian)
        stream.write(reinterpret_cast<const char*>(&value), sizeof(IntType));
    else
    {
        std::uint8_t                  u[sizeof(IntType)];
        std::make_unsigned_t<IntType> v = value;

        std::size_t i = 0;
        // if constexpr to silence the warning about shift by 8
        if constexpr (sizeof(IntType) > 1)
        {
            for (; i + 1 < sizeof(IntType); ++i)
            {
                u[i] = std::uint8_t(v);
                v >>= 8;
            }
        }
        u[i] = std::uint8_t(v);

        stream.write(reinterpret_cast<char*>(u), sizeof(IntType));
    }
}


// Read integers in bulk from a little-endian stream.
// This reads N integers from stream s and puts them in array out.
template<typename IntType>
inline void read_little_endian(std::istream& stream, IntType* out, std::size_t count) {
    if (IsLittleEndian)
        stream.read(reinterpret_cast<char*>(out), sizeof(IntType) * count);
    else
        for (std::size_t i = 0; i < count; ++i)
            out[i] = read_little_endian<IntType>(stream);
}


// Write integers in bulk to a little-endian stream.
// This takes N integers from array values and writes them on stream s.
template<typename IntType>
inline void write_little_endian(std::ostream& stream, const IntType* values, std::size_t count) {
    if (IsLittleEndian)
        stream.write(reinterpret_cast<const char*>(values), sizeof(IntType) * count);
    else
        for (std::size_t i = 0; i < count; ++i)
            write_little_endian<IntType>(stream, values[i]);
}


// Read N signed integers from the stream s, putting them in the array out.
// The stream is assumed to be compressed using the signed LEB128 format.
// See https://en.wikipedia.org/wiki/LEB128 for a description of the compression scheme.
template<typename IntType>
inline void read_leb_128(std::istream& stream, IntType* out, std::size_t count) {

    // Check the presence of our LEB128 magic string
    char leb128MagicString[Leb128MagicStringSize];
    stream.read(leb128MagicString, Leb128MagicStringSize);
    assert(strncmp(Leb128MagicString, leb128MagicString, Leb128MagicStringSize) == 0);

    static_assert(std::is_signed_v<IntType>, "Not implemented for unsigned types");

    const std::uint32_t BUF_SIZE = 4096;
    std::uint8_t        buf[BUF_SIZE];

    auto bytes_left = read_little_endian<std::uint32_t>(stream);

    std::uint32_t buf_pos = BUF_SIZE;
    for (std::size_t i = 0; i < count; ++i)
    {
        IntType result = 0;
        size_t  shift  = 0;
        do
        {
            if (buf_pos == BUF_SIZE)
            {
                stream.read(reinterpret_cast<char*>(buf), std::min(bytes_left, BUF_SIZE));
                buf_pos = 0;
            }

            std::uint8_t byte = buf[buf_pos++];
            --bytes_left;
            result |= (byte & 0x7f) << shift;
            shift += 7;

            if ((byte & 0x80) == 0)
            {
                out[i] = (sizeof(IntType) * 8 <= shift || (byte & 0x40) == 0)
                         ? result
                         : result | ~((1 << shift) - 1);
                break;
            }
        } while (shift < sizeof(IntType) * 8);
    }

    assert(bytes_left == 0);
}


// Write signed integers to a stream with LEB128 compression.
// This takes N integers from array values, compresses them with
// the LEB128 algorithm and writes the result on the stream s.
// See https://en.wikipedia.org/wiki/LEB128 for a description of the compression scheme.
template<typename IntType>
inline void write_leb_128(std::ostream& stream, const IntType* values, std::size_t count) {

    // Write our LEB128 magic string
    stream.write(Leb128MagicString, Leb128MagicStringSize);

    static_assert(std::is_signed_v<IntType>, "Not implemented for unsigned types");

    std::uint32_t byte_count = 0;
    for (std::size_t i = 0; i < count; ++i)
    {
        IntType      value = values[i];
        std::uint8_t byte;
        do
        {
            byte = value & 0x7f;
            value >>= 7;
            ++byte_count;
        } while ((byte & 0x40) == 0 ? value != 0 : value != -1);
    }

    write_little_endian(stream, byte_count);

    const std::uint32_t BUF_SIZE = 4096;
    std::uint8_t        buf[BUF_SIZE];
    std::uint32_t       buf_pos = 0;

    auto flush = [&]() {
        if (buf_pos > 0)
        {
            stream.write(reinterpret_cast<char*>(buf), buf_pos);
            buf_pos = 0;
        }
    };

    auto write = [&](std::uint8_t byte) {
        buf[buf_pos++] = byte;
        if (buf_pos == BUF_SIZE)
            flush();
    };

    for (std::size_t i = 0; i < count; ++i)
    {
        IntType value = values[i];
        while (true)
        {
            std::uint8_t byte = value & 0x7f;
            value >>= 7;
            if ((byte & 0x40) == 0 ? value == 0 : value == -1)
            {
                write(byte);
                break;
            }
            write(byte | 0x80);
        }
    }

    flush();
}

enum IncUpdateDirection {
    FORWARD,
    BACKWARDS
};

}  // namespace Stockfish::Eval::NNUE

#endif  // #ifndef NNUE_COMMON_H_INCLUDED

// ===== /src/nnue/nnue_feature_transformer.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// A class that converts the input features of the NNUE evaluation function

#ifndef NNUE_FEATURE_TRANSFORMER_H_INCLUDED
#define NNUE_FEATURE_TRANSFORMER_H_INCLUDED

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <iosfwd>

#include "../position.h"
#include "../types.h"
#include "nnue_accumulator.h"
#include "nnue_architecture.h"
#include "nnue_common.h"

namespace Stockfish::Eval::NNUE {

using BiasType       = std::int16_t;
using WeightType     = std::int16_t;
using PSQTWeightType = std::int32_t;

// If vector instructions are enabled, we update and refresh the
// accumulator tile by tile such that each tile fits in the CPU's
// vector registers.
#define VECTOR

static_assert(PSQTBuckets % 8 == 0,
              "Per feature PSQT values cannot be processed at granularity lower than 8 at a time.");

#ifdef USE_AVX512
using vec_t      = __m512i;
using psqt_vec_t = __m256i;
    #define vec_load(a) _mm512_load_si512(a)
    #define vec_store(a, b) _mm512_store_si512(a, b)
    #define vec_add_16(a, b) _mm512_add_epi16(a, b)
    #define vec_sub_16(a, b) _mm512_sub_epi16(a, b)
    #define vec_mulhi_16(a, b) _mm512_mulhi_epi16(a, b)
    #define vec_zero() _mm512_setzero_epi32()
    #define vec_set_16(a) _mm512_set1_epi16(a)
    #define vec_max_16(a, b) _mm512_max_epi16(a, b)
    #define vec_min_16(a, b) _mm512_min_epi16(a, b)
    #define vec_slli_16(a, b) _mm512_slli_epi16(a, b)
    // Inverse permuted at load time
    #define vec_packus_16(a, b) _mm512_packus_epi16(a, b)
    #define vec_load_psqt(a) _mm256_load_si256(a)
    #define vec_store_psqt(a, b) _mm256_store_si256(a, b)
    #define vec_add_psqt_32(a, b) _mm256_add_epi32(a, b)
    #define vec_sub_psqt_32(a, b) _mm256_sub_epi32(a, b)
    #define vec_zero_psqt() _mm256_setzero_si256()
    #define NumRegistersSIMD 16
    #define MaxChunkSize 64

#elif USE_AVX2
using vec_t      = __m256i;
using psqt_vec_t = __m256i;
    #define vec_load(a) _mm256_load_si256(a)
    #define vec_store(a, b) _mm256_store_si256(a, b)
    #define vec_add_16(a, b) _mm256_add_epi16(a, b)
    #define vec_sub_16(a, b) _mm256_sub_epi16(a, b)
    #define vec_mulhi_16(a, b) _mm256_mulhi_epi16(a, b)
    #define vec_zero() _mm256_setzero_si256()
    #define vec_set_16(a) _mm256_set1_epi16(a)
    #define vec_max_16(a, b) _mm256_max_epi16(a, b)
    #define vec_min_16(a, b) _mm256_min_epi16(a, b)
    #define vec_slli_16(a, b) _mm256_slli_epi16(a, b)
    // Inverse permuted at load time
    #define vec_packus_16(a, b) _mm256_packus_epi16(a, b)
    #define vec_load_psqt(a) _mm256_load_si256(a)
    #define vec_store_psqt(a, b) _mm256_store_si256(a, b)
    #define vec_add_psqt_32(a, b) _mm256_add_epi32(a, b)
    #define vec_sub_psqt_32(a, b) _mm256_sub_epi32(a, b)
    #define vec_zero_psqt() _mm256_setzero_si256()
    #define NumRegistersSIMD 16
    #define MaxChunkSize 32

#elif USE_SSE2
using vec_t      = __m128i;
using psqt_vec_t = __m128i;
    #define vec_load(a) (*(a))
    #define vec_store(a, b) *(a) = (b)
    #define vec_add_16(a, b) _mm_add_epi16(a, b)
    #define vec_sub_16(a, b) _mm_sub_epi16(a, b)
    #define vec_mulhi_16(a, b) _mm_mulhi_epi16(a, b)
    #define vec_zero() _mm_setzero_si128()
    #define vec_set_16(a) _mm_set1_epi16(a)
    #define vec_max_16(a, b) _mm_max_epi16(a, b)
    #define vec_min_16(a, b) _mm_min_epi16(a, b)
    #define vec_slli_16(a, b) _mm_slli_epi16(a, b)
    #define vec_packus_16(a, b) _mm_packus_epi16(a, b)
    #define vec_load_psqt(a) (*(a))
    #define vec_store_psqt(a, b) *(a) = (b)
    #define vec_add_psqt_32(a, b) _mm_add_epi32(a, b)
    #define vec_sub_psqt_32(a, b) _mm_sub_epi32(a, b)
    #define vec_zero_psqt() _mm_setzero_si128()
    #define NumRegistersSIMD (Is64Bit ? 16 : 8)
    #define MaxChunkSize 16

#elif USE_NEON
using vec_t      = int16x8_t;
using psqt_vec_t = int32x4_t;
    #define vec_load(a) (*(a))
    #define vec_store(a, b) *(a) = (b)
    #define vec_add_16(a, b) vaddq_s16(a, b)
    #define vec_sub_16(a, b) vsubq_s16(a, b)
    #define vec_mulhi_16(a, b) vqdmulhq_s16(a, b)
    #define vec_zero() \
        vec_t { 0 }
    #define vec_set_16(a) vdupq_n_s16(a)
    #define vec_max_16(a, b) vmaxq_s16(a, b)
    #define vec_min_16(a, b) vminq_s16(a, b)
    #define vec_slli_16(a, b) vshlq_s16(a, vec_set_16(b))
    #define vec_packus_16(a, b) reinterpret_cast<vec_t>(vcombine_u8(vqmovun_s16(a), vqmovun_s16(b)))
    #define vec_load_psqt(a) (*(a))
    #define vec_store_psqt(a, b) *(a) = (b)
    #define vec_add_psqt_32(a, b) vaddq_s32(a, b)
    #define vec_sub_psqt_32(a, b) vsubq_s32(a, b)
    #define vec_zero_psqt() \
        psqt_vec_t { 0 }
    #define NumRegistersSIMD 16
    #define MaxChunkSize 16

#else
    #undef VECTOR

#endif

// Returns the inverse of a permutation
template<std::size_t Len>
constexpr std::array<std::size_t, Len>
invert_permutation(const std::array<std::size_t, Len>& order) {
    std::array<std::size_t, Len> inverse{};
    for (std::size_t i = 0; i < order.size(); i++)
        inverse[order[i]] = i;
    return inverse;
}

// Divide a byte region of size TotalSize to chunks of size
// BlockSize, and permute the blocks by a given order
template<std::size_t BlockSize, typename T, std::size_t N, std::size_t OrderSize>
void permute(T (&data)[N], const std::array<std::size_t, OrderSize>& order) {
    constexpr std::size_t TotalSize = N * sizeof(T);

    static_assert(TotalSize % (BlockSize * OrderSize) == 0,
                  "ChunkSize * OrderSize must perfectly divide TotalSize");

    constexpr std::size_t ProcessChunkSize = BlockSize * OrderSize;

    std::array<std::byte, ProcessChunkSize> buffer{};

    std::byte* const bytes = reinterpret_cast<std::byte*>(data);

    for (std::size_t i = 0; i < TotalSize; i += ProcessChunkSize)
    {
        std::byte* const values = &bytes[i];

        for (std::size_t j = 0; j < OrderSize; j++)
        {
            auto* const buffer_chunk = &buffer[j * BlockSize];
            auto* const value_chunk  = &values[order[j] * BlockSize];

            std::copy(value_chunk, value_chunk + BlockSize, buffer_chunk);
        }

        std::copy(std::begin(buffer), std::end(buffer), values);
    }
}

// Compute optimal SIMD register count for feature transformer accumulation.
template<IndexType TransformedFeatureWidth, IndexType HalfDimensions>
class SIMDTiling {
#ifdef VECTOR
    // We use __m* types as template arguments, which causes GCC to emit warnings
    // about losing some attribute information. This is irrelevant to us as we
    // only take their size, so the following pragma are harmless.
    #if defined(__GNUC__)
        #pragma GCC diagnostic push
        #pragma GCC diagnostic ignored "-Wignored-attributes"
    #endif

    template<typename SIMDRegisterType, typename LaneType, int NumLanes, int MaxRegisters>
    static constexpr int BestRegisterCount() {
        constexpr std::size_t RegisterSize = sizeof(SIMDRegisterType);
        constexpr std::size_t LaneSize     = sizeof(LaneType);

        static_assert(RegisterSize >= LaneSize);
        static_assert(MaxRegisters <= NumRegistersSIMD);
        static_assert(MaxRegisters > 0);
        static_assert(NumRegistersSIMD > 0);
        static_assert(RegisterSize % LaneSize == 0);
        static_assert((NumLanes * LaneSize) % RegisterSize == 0);

        const int ideal = (NumLanes * LaneSize) / RegisterSize;
        if (ideal <= MaxRegisters)
            return ideal;

        // Look for the largest divisor of the ideal register count that is smaller than MaxRegisters
        for (int divisor = MaxRegisters; divisor > 1; --divisor)
            if (ideal % divisor == 0)
                return divisor;

        return 1;
    }

    #if defined(__GNUC__)
        #pragma GCC diagnostic pop
    #endif

   public:
    static constexpr int NumRegs =
      BestRegisterCount<vec_t, WeightType, TransformedFeatureWidth, NumRegistersSIMD>();
    static constexpr int NumPsqtRegs =
      BestRegisterCount<psqt_vec_t, PSQTWeightType, PSQTBuckets, NumRegistersSIMD>();

    static constexpr IndexType TileHeight     = NumRegs * sizeof(vec_t) / 2;
    static constexpr IndexType PsqtTileHeight = NumPsqtRegs * sizeof(psqt_vec_t) / 4;

    static_assert(HalfDimensions % TileHeight == 0, "TileHeight must divide HalfDimensions");
    static_assert(PSQTBuckets % PsqtTileHeight == 0, "PsqtTileHeight must divide PSQTBuckets");
#endif
};


// Input feature converter
template<IndexType                                 TransformedFeatureDimensions,
         Accumulator<TransformedFeatureDimensions> AccumulatorState::*accPtr>
class FeatureTransformer {

    // Number of output dimensions for one side
    static constexpr IndexType HalfDimensions = TransformedFeatureDimensions;

   public:
    // Output type
    using OutputType = TransformedFeatureType;

    // Number of input/output dimensions
    static constexpr IndexType InputDimensions  = FeatureSet::Dimensions;
    static constexpr IndexType OutputDimensions = HalfDimensions;

    // Size of forward propagation buffer
    static constexpr std::size_t BufferSize = OutputDimensions * sizeof(OutputType);

    // Store the order by which 128-bit blocks of a 1024-bit data must
    // be permuted so that calling packus on adjacent vectors of 16-bit
    // integers loaded from the data results in the pre-permutation order
    static constexpr auto PackusEpi16Order = []() -> std::array<std::size_t, 8> {
#if defined(USE_AVX512)
        // _mm512_packus_epi16 after permutation:
        // |   0   |   2   |   4   |   6   | // Vector 0
        // |   1   |   3   |   5   |   7   | // Vector 1
        // | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | // Packed Result
        return {0, 2, 4, 6, 1, 3, 5, 7};
#elif defined(USE_AVX2)
        // _mm256_packus_epi16 after permutation:
        // |   0   |   2   |  |   4   |   6   | // Vector 0, 2
        // |   1   |   3   |  |   5   |   7   | // Vector 1, 3
        // | 0 | 1 | 2 | 3 |  | 4 | 5 | 6 | 7 | // Packed Result
        return {0, 2, 1, 3, 4, 6, 5, 7};
#else
        return {0, 1, 2, 3, 4, 5, 6, 7};
#endif
    }();

    static constexpr auto InversePackusEpi16Order = invert_permutation(PackusEpi16Order);

    // Hash value embedded in the evaluation file
    static constexpr std::uint32_t get_hash_value() {
        return FeatureSet::HashValue ^ (OutputDimensions * 2);
    }

    void permute_weights() {
        permute<16>(biases, PackusEpi16Order);
        permute<16>(weights, PackusEpi16Order);
    }

    void unpermute_weights() {
        permute<16>(biases, InversePackusEpi16Order);
        permute<16>(weights, InversePackusEpi16Order);
    }

    inline void scale_weights(bool read) {
        for (IndexType j = 0; j < InputDimensions; ++j)
        {
            WeightType* w = &weights[j * HalfDimensions];
            for (IndexType i = 0; i < HalfDimensions; ++i)
                w[i] = read ? w[i] * 2 : w[i] / 2;
        }

        for (IndexType i = 0; i < HalfDimensions; ++i)
            biases[i] = read ? biases[i] * 2 : biases[i] / 2;
    }

    // Read network parameters
    bool read_parameters(std::istream& stream) {

        read_leb_128<BiasType>(stream, biases, HalfDimensions);
        read_leb_128<WeightType>(stream, weights, HalfDimensions * InputDimensions);
        read_leb_128<PSQTWeightType>(stream, psqtWeights, PSQTBuckets * InputDimensions);

        permute_weights();
        scale_weights(true);
        return !stream.fail();
    }

    // Write network parameters
    bool write_parameters(std::ostream& stream) {

        unpermute_weights();
        scale_weights(false);

        write_leb_128<BiasType>(stream, biases, HalfDimensions);
        write_leb_128<WeightType>(stream, weights, HalfDimensions * InputDimensions);
        write_leb_128<PSQTWeightType>(stream, psqtWeights, PSQTBuckets * InputDimensions);

        permute_weights();
        scale_weights(true);
        return !stream.fail();
    }

    // Convert input features
    std::int32_t transform(const Position&                           pos,
                           AccumulatorStack&                         accumulatorStack,
                           AccumulatorCaches::Cache<HalfDimensions>* cache,
                           OutputType*                               output,
                           int                                       bucket) const {

        accumulatorStack.evaluate(pos, *this, *cache);
        const auto& accumulatorState = accumulatorStack.latest();

        const Color perspectives[2]  = {pos.side_to_move(), ~pos.side_to_move()};
        const auto& psqtAccumulation = (accumulatorState.*accPtr).psqtAccumulation;
        const auto  psqt =
          (psqtAccumulation[perspectives[0]][bucket] - psqtAccumulation[perspectives[1]][bucket])
          / 2;

        const auto& accumulation = (accumulatorState.*accPtr).accumulation;

        for (IndexType p = 0; p < 2; ++p)
        {
            const IndexType offset = (HalfDimensions / 2) * p;

#if defined(VECTOR)

            constexpr IndexType OutputChunkSize = MaxChunkSize;
            static_assert((HalfDimensions / 2) % OutputChunkSize == 0);
            constexpr IndexType NumOutputChunks = HalfDimensions / 2 / OutputChunkSize;

            const vec_t Zero = vec_zero();
            const vec_t One  = vec_set_16(127 * 2);

            const vec_t* in0 = reinterpret_cast<const vec_t*>(&(accumulation[perspectives[p]][0]));
            const vec_t* in1 =
              reinterpret_cast<const vec_t*>(&(accumulation[perspectives[p]][HalfDimensions / 2]));
            vec_t* out = reinterpret_cast<vec_t*>(output + offset);

            // Per the NNUE architecture, here we want to multiply pairs of
            // clipped elements and divide the product by 128. To do this,
            // we can naively perform min/max operation to clip each of the
            // four int16 vectors, mullo pairs together, then pack them into
            // one int8 vector. However, there exists a faster way.

            // The idea here is to use the implicit clipping from packus to
            // save us two vec_max_16 instructions. This clipping works due
            // to the fact that any int16 integer below zero will be zeroed
            // on packus.

            // Consider the case where the second element is negative.
            // If we do standard clipping, that element will be zero, which
            // means our pairwise product is zero. If we perform packus and
            // remove the lower-side clip for the second element, then our
            // product before packus will be negative, and is zeroed on pack.
            // The two operation produce equivalent results, but the second
            // one (using packus) saves one max operation per pair.

            // But here we run into a problem: mullo does not preserve the
            // sign of the multiplication. We can get around this by doing
            // mulhi, which keeps the sign. But that requires an additional
            // tweak.

            // mulhi cuts off the last 16 bits of the resulting product,
            // which is the same as performing a rightward shift of 16 bits.
            // We can use this to our advantage. Recall that we want to
            // divide the final product by 128, which is equivalent to a
            // 7-bit right shift. Intuitively, if we shift the clipped
            // value left by 9, and perform mulhi, which shifts the product
            // right by 16 bits, then we will net a right shift of 7 bits.
            // However, this won't work as intended. Since we clip the
            // values to have a maximum value of 127, shifting it by 9 bits
            // might occupy the signed bit, resulting in some positive
            // values being interpreted as negative after the shift.

            // There is a way, however, to get around this limitation. When
            // loading the network, scale accumulator weights and biases by
            // 2. To get the same pairwise multiplication result as before,
            // we need to divide the product by 128 * 2 * 2 = 512, which
            // amounts to a right shift of 9 bits. So now we only have to
            // shift left by 7 bits, perform mulhi (shifts right by 16 bits)
            // and net a 9 bit right shift. Since we scaled everything by
            // two, the values are clipped at 127 * 2 = 254, which occupies
            // 8 bits. Shifting it by 7 bits left will no longer occupy the
            // signed bit, so we are safe.

            // Note that on NEON processors, we shift left by 6 instead
            // because the instruction "vqdmulhq_s16" also doubles the
            // return value after the multiplication, adding an extra shift
            // to the left by 1, so we compensate by shifting less before
            // the multiplication.

            constexpr int shift =
    #if defined(USE_SSE2)
              7;
    #else
              6;
    #endif

            for (IndexType j = 0; j < NumOutputChunks; ++j)
            {
                const vec_t sum0a =
                  vec_slli_16(vec_max_16(vec_min_16(in0[j * 2 + 0], One), Zero), shift);
                const vec_t sum0b =
                  vec_slli_16(vec_max_16(vec_min_16(in0[j * 2 + 1], One), Zero), shift);
                const vec_t sum1a = vec_min_16(in1[j * 2 + 0], One);
                const vec_t sum1b = vec_min_16(in1[j * 2 + 1], One);

                const vec_t pa = vec_mulhi_16(sum0a, sum1a);
                const vec_t pb = vec_mulhi_16(sum0b, sum1b);

                out[j] = vec_packus_16(pa, pb);
            }

#else

            for (IndexType j = 0; j < HalfDimensions / 2; ++j)
            {
                BiasType sum0 = accumulation[static_cast<int>(perspectives[p])][j + 0];
                BiasType sum1 =
                  accumulation[static_cast<int>(perspectives[p])][j + HalfDimensions / 2];
                sum0               = std::clamp<BiasType>(sum0, 0, 127 * 2);
                sum1               = std::clamp<BiasType>(sum1, 0, 127 * 2);
                output[offset + j] = static_cast<OutputType>(unsigned(sum0 * sum1) / 512);
            }

#endif
        }

        return psqt;
    }  // end of function transform()

    alignas(CacheLineSize) BiasType biases[HalfDimensions];
    alignas(CacheLineSize) WeightType weights[HalfDimensions * InputDimensions];
    alignas(CacheLineSize) PSQTWeightType psqtWeights[InputDimensions * PSQTBuckets];
};

}  // namespace Stockfish::Eval::NNUE

#endif  // #ifndef NNUE_FEATURE_TRANSFORMER_H_INCLUDED

// ===== /src/nnue/nnue_misc.cpp =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

// Code for calculating NNUE evaluation function

#include "nnue_misc.h"

#include <cmath>
#include <cstdlib>
#include <cstring>
#include <iomanip>
#include <iosfwd>
#include <iostream>
#include <sstream>
#include <string_view>
#include <tuple>

#include "../position.h"
#include "../types.h"
#include "network.h"
#include "nnue_accumulator.h"

namespace Stockfish::Eval::NNUE {


constexpr std::string_view PieceToChar(" PNBRQK  pnbrqk");


WinRateParams win_rate_params(const Position& pos)
{
    int material =
        pos.count<PAWN>()
        + 3 * pos.count<KNIGHT>()
        + 3 * pos.count<BISHOP>()
        + 5 * pos.count<ROOK>()
        + 9 * pos.count<QUEEN>();

    double m = std::clamp(material, 17, 78) / 58.0;

    constexpr double as[] = {
        -13.50030198,
         40.92780883,
        -36.82753545,
        386.83004070
    };

    constexpr double bs[] = {
         96.53354896,
       -165.79058388,
         90.89679019,
         49.29561889
    };

    double a = ((as[0] * m + as[1]) * m + as[2]) * m + as[3];
    double b = ((bs[0] * m + bs[1]) * m + bs[2]) * m + bs[3];

    return {a, b};
}

int to_cp(Value v, const Position& pos)
{
    auto [a, b] = win_rate_params(pos);
    return std::round(100 * int(v) / a);
}

// Converts a Value into (centi)pawns and writes it in a buffer.
// The buffer must have capacity for at least 5 chars.
void format_cp_compact(Value v, char* buffer, const Position& pos) {

    buffer[0] = (v < 0 ? '-' : v > 0 ? '+' : ' ');

    int cp = std::abs(to_cp(v, pos));
    if (cp >= 10000)
    {
        buffer[1] = '0' + cp / 10000;
        cp %= 10000;
        buffer[2] = '0' + cp / 1000;
        cp %= 1000;
        buffer[3] = '0' + cp / 100;
        buffer[4] = ' ';
    }
    else if (cp >= 1000)
    {
        buffer[1] = '0' + cp / 1000;
        cp %= 1000;
        buffer[2] = '0' + cp / 100;
        cp %= 100;
        buffer[3] = '.';
        buffer[4] = '0' + cp / 10;
    }
    else
    {
        buffer[1] = '0' + cp / 100;
        cp %= 100;
        buffer[2] = '.';
        buffer[3] = '0' + cp / 10;
        cp %= 10;
        buffer[4] = '0' + cp / 1;
    }
}


// Converts a Value into pawns, always keeping two decimals
void format_cp_aligned_dot(Value v, std::stringstream& stream, const Position& pos) {

    const double pawns = std::abs(0.01 * to_cp(v, pos));

    stream << (v < 0   ? '-'
               : v > 0 ? '+'
                       : ' ')
           << std::setiosflags(std::ios::fixed) << std::setw(6) << std::setprecision(2) << pawns;
}


// Returns a string with the value of each piece on a board,
// and a table for (PSQT, Layers) values bucket by bucket.
std::string
trace(Position& pos, const Eval::NNUE::Networks& networks, Eval::NNUE::AccumulatorCaches& caches) {

    std::stringstream ss;

    char board[3 * 8 + 1][8 * 8 + 2];
    std::memset(board, ' ', sizeof(board));
    for (int row = 0; row < 3 * 8 + 1; ++row)
        board[row][8 * 8 + 1] = '\0';

    // A lambda to output one box of the board
    auto writeSquare = [&board, &pos](File file, Rank rank, Piece pc, Value value) {
        const int x = int(file) * 8;
        const int y = (7 - int(rank)) * 3;
        for (int i = 1; i < 8; ++i)
            board[y][x + i] = board[y + 3][x + i] = '-';
        for (int i = 1; i < 3; ++i)
            board[y + i][x] = board[y + i][x + 8] = '|';
        board[y][x] = board[y][x + 8] = board[y + 3][x + 8] = board[y + 3][x] = '+';
        if (pc != NO_PIECE)
            board[y + 1][x + 4] = PieceToChar[pc];
        if (is_valid(value))
            format_cp_compact(value, &board[y + 2][x + 2], pos);
    };

    AccumulatorStack accumulators;
    accumulators.reset(pos, networks, caches);

    // We estimate the value of each piece by doing a differential evaluation from
    // the current base eval, simulating the removal of the piece from its square.
    auto [psqt, positional] = networks.big.evaluate(pos, accumulators, &caches.big);
    Value base              = psqt + positional;
    base                    = pos.side_to_move() == WHITE ? base : -base;

    for (File f = FILE_A; f <= FILE_H; ++f)
        for (Rank r = RANK_1; r <= RANK_8; ++r)
        {
            Square sq = make_square(f, r);
            Piece  pc = pos.piece_on(sq);
            Value  v  = VALUE_NONE;

            if (pc != NO_PIECE && type_of(pc) != KING)
            {
                pos.remove_piece(sq);

                accumulators.reset(pos, networks, caches);
                std::tie(psqt, positional) = networks.big.evaluate(pos, accumulators, &caches.big);
                Value eval                 = psqt + positional;
                eval                       = pos.side_to_move() == WHITE ? eval : -eval;
                v                          = base - eval;

                pos.put_piece(pc, sq);
            }

            writeSquare(f, r, pc, v);
        }

    ss << " NNUE derived piece values:\n";
    for (int row = 0; row < 3 * 8 + 1; ++row)
        ss << board[row] << '\n';
    ss << '\n';

    accumulators.reset(pos, networks, caches);
    auto t = networks.big.trace_evaluate(pos, accumulators, &caches.big);

    ss << " NNUE network contributions "
       << (pos.side_to_move() == WHITE ? "(White to move)" : "(Black to move)") << std::endl
       << "+------------+------------+------------+------------+\n"
       << "|   Bucket   |  Material  | Positional |   Total    |\n"
       << "|            |   (PSQT)   |  (Layers)  |            |\n"
       << "+------------+------------+------------+------------+\n";

    for (std::size_t bucket = 0; bucket < LayerStacks; ++bucket)
    {
        ss << "|  " << bucket << "        "  //
           << " |  ";
        format_cp_aligned_dot(t.psqt[bucket], ss, pos);
        ss << "  "  //
           << " |  ";
        format_cp_aligned_dot(t.positional[bucket], ss, pos);
        ss << "  "  //
           << " |  ";
        format_cp_aligned_dot(t.psqt[bucket] + t.positional[bucket], ss, pos);
        ss << "  "  //
           << " |";
        if (bucket == t.correctBucket)
            ss << " <-- this bucket is used";
        ss << '\n';
    }

    ss << "+------------+------------+------------+------------+\n";

    return ss.str();
}


}  // namespace Stockfish::Eval::NNUE

// ===== /src/nnue/nnue_misc.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#ifndef NNUE_MISC_H_INCLUDED
#define NNUE_MISC_H_INCLUDED

#include <cstddef>
#include <string>

#include "../types.h"
#include "nnue_architecture.h"

namespace Stockfish {

class Position;

namespace Eval::NNUE {

struct EvalFile {
    // Default net name, will use one of the EvalFileDefaultName* macros defined
    // in evaluate.h
    std::string defaultName;
    // Selected net name, either via uci option or default
    std::string current;
    // Net description extracted from the net file
    std::string netDescription;
};


struct NnueEvalTrace {
    static_assert(LayerStacks == PSQTBuckets);

    Value       psqt[LayerStacks];
    Value       positional[LayerStacks];
    std::size_t correctBucket;
};

struct WinRateParams { 
    double a; 
    double b; 
}; 

WinRateParams win_rate_params(const Position& pos); 
int to_cp(Value v, const Position& pos);

struct Networks;
struct AccumulatorCaches;

std::string trace(Position& pos, const Networks& networks, AccumulatorCaches& caches);

}  // namespace Stockfish::Eval::NNUE
}  // namespace Stockfish

#endif  // #ifndef NNUE_MISC_H_INCLUDED

// ===== /src/position.h =====
#ifndef POSITION_H_INCLUDED
#define POSITION_H_INCLUDED

#include "core/defs.hpp"
#include "core/board.hpp"
#include "core/bitboard.hpp"
#include "core/move.hpp"

namespace Stockfish {

// SF Piece Encoding
// enum Piece {
//     NO_PIECE,
//     W_PAWN = PAWN,     W_KNIGHT, W_BISHOP, W_ROOK, W_QUEEN, W_KING,
//     B_PAWN = PAWN + 8, B_KNIGHT, B_BISHOP, B_ROOK, B_QUEEN, B_KING,
//     PIECE_NB = 16
// };

// Converters
constexpr Piece toSFPiece(int myPiece) {
    return (Piece)(myPiece <= 6 ? myPiece : myPiece + 2);
}
constexpr int fromSFPiece(Piece sfPiece) {
    return sfPiece <= 6 ? sfPiece : sfPiece - 2;
}

// Index into your bitboard->pieces[] for a given (color, piece type 1..6)
constexpr int myPieceIndex(Color c, PieceType pt) {
    return (int)pt + (c == BLACK ? 6 : 0);
}

class Position {
public:
    Color side_to_move() const {
        return (Color)board->side;
    }

    Piece piece_on(Square s) const {
        return toSFPiece(board->pieces[s]);
    }

    void put_piece(Piece pc, Square s) {
        move::addPiece(s, fromSFPiece(pc));
    }

    void remove_piece(Square s) {
        move::removePiece(s);
    }

    template<PieceType Pt>
    Square square(Color c) const {
        // Pt is always KING for every call in nnue/
        return (Square)__builtin_ctzll(bitboard->pieces[Kings[c]]);
    }

    Bitboard pieces() const {
        Bitboard bb = 0;
        for (int p = PIECE_WP; p <= PIECE_BK; p++) bb |= bitboard->pieces[p];
        return bb;
    }

    Bitboard pieces(Color c) const {
        Bitboard bb = 0;
        for (int pt = PAWN; pt <= KING; pt++) bb |= bitboard->pieces[myPieceIndex(c, (PieceType)pt)];
        return bb;
    }

    Bitboard pieces(PieceType pt) const {
        return bitboard->pieces[myPieceIndex(WHITE, pt)]
             | bitboard->pieces[myPieceIndex(BLACK, pt)];
    }

    Bitboard pieces(Color c, PieceType pt) const {
        return bitboard->pieces[myPieceIndex(c, pt)];
    }

    template<PieceType Pt>
    int count() const {
        if constexpr (Pt == ALL_PIECES) {
            int n = 0;
            for (int p = PIECE_WP; p <= PIECE_BK; p++) n += board->pieceCount[p];
            return n;
        } else {
            return board->pieceCount[myPieceIndex(WHITE, Pt)] + board->pieceCount[myPieceIndex(BLACK, Pt)];
        }
    }

    template<PieceType Pt>
    int count(Color c) const {
        return board->pieceCount[myPieceIndex(c, Pt)];
    }


    int non_pawn_material(Color c) const {
        int m = 0;

        for (PieceType pt = KNIGHT; pt <= QUEEN; ++pt)
            m += board->pieceCount[myPieceIndex(c, pt)]
            * PieceValue[pt];

        return m;
    }
    int non_pawn_material() const { return non_pawn_material(WHITE) + non_pawn_material(BLACK); }


    int rule50_count() const { return board->fiftyMove; }
};

}  // namespace Stockfish

#endif  // POSITION_H_INCLUDED
// ===== /src/search/perft.cpp =====
// perft.cpp
#include "core/defs.hpp"
#include "core/move.hpp"
#include "core/movegen.hpp"
#include "core/board.hpp"
#include <vector>
#include <iomanip>
#include <iostream>
#include <locale>

// Custom facet so integers/doubles print with comma thousands-separators
struct comma_numpunct : std::numpunct<char>
{
protected:
    char do_thousands_sep() const override { return ','; }
    std::string do_grouping() const override { return "\3"; }
};

U64 perft(int depth)
{
    if (depth <= 0) return 1;

    MoveList moves;
    generateMoves(moves);
    U64 count = 0;
    for (int i = 0; i < moves.count; ++i)
    {
        int move = moves.moves[i].move;
        if (makeMove(move) == false)
            continue;

        count += perft(depth - 1);
        takeMove();
    }
    return count;
}

void perftTest(int depth)
{
    // Imbue cout once with the comma locale for this function's output
    static std::locale commaLocale(std::locale(), new comma_numpunct());
    std::cout.imbue(commaLocale);

    int moveCount = 0;
    U64 totalNodeSeared = 0;
    MoveList moves;
    generateMoves(moves);
    long long startTime = getCurrTime();
    for (int i = 0; i < moves.count; ++i)
    {
        int move = moves.moves[i].move;
        if (makeMove(move) == false)
        {
            continue;
        }

        U64 count = perft(depth - 1);
        takeMove();

        totalNodeSeared += count;
        std::cout << std::setw(2)
                  << ++moveCount << " "
                  << moveStr(move) << " "
                  << count << "\t"
                  << getCurrTime() - startTime << " ms"
                  << std::endl;
    }

    long long totalTimeTaken = getCurrTime() - startTime;
    double nps = totalTimeTaken > 0
        ? (static_cast<double>(totalNodeSeared) / totalTimeTaken) * 1000.0
        : 0.0;

    std::cout << "\nNodes searched: " << totalNodeSeared << std::endl;
    std::cout << "Total time: " << totalTimeTaken << " ms" << std::endl;
    std::cout << "NPS: " << std::fixed << std::setprecision(2) << nps << std::endl;
    std::cout << std::endl;
}
// ===== /src/search/perft.hpp =====
// perft.hpp
#pragma once
#include "core/defs.hpp"

U64 perft(int depth);
void perftTest(int depth);

// ===== /src/search/search.cpp =====
// search.cpp
#include <iostream>
#include <iomanip>
#include "search/search.hpp"
#include "core/board.hpp"
#include "core/defs.hpp"
#include "core/move.hpp"
#include "core/movegen.hpp"
#include "core/utils.hpp"
#include "core/polyglot.hpp"
#include "eval/eval_nnue.hpp"
#include "search/transpositionTable.hpp"
#include "search/see.hpp"

SearchController *searchController = new SearchController;

SearchController::SearchController()
{
    this->clear();
}

void SearchController::clear()
{
    // clear killers
    for (int i = 0; i < MAX_DEPTH; ++i)
    {
        for (int j = 0; j < 2; ++j)
        {
            killers[i][j] = 0;
        }
    }
    // clear history
    for (int i = 0; i < 13; ++i)
    {
        for (int j = 0; j < 64; ++j)
        {
            history[i][j] = 0;
        }
    }
    // clear history
    for (int i = 0; i < 64; ++i)
    {
        for (int j = 0; j < 64; ++j)
        {
            counterMoves[i][j] = 0;
        }
    }
    
    ply = 0;
    nodes = 0;
    fh = 0;
    fhf = 0;
    stopped = false;
    useBook = false;
}

int searchPosition()
{
    int bestMove = 0;
    int bestScore = -AB_BOUND;
    int depth = 1;
    float ordering = 0;

    transpositionTable->newSearch();

    if (searchController->useBook)
    {
        bestMove = getRandBookMove();
        if (bestMove)
        {
            std::cout << "bestmove " << moveStr(bestMove) << std::endl;
            return bestMove;
        }
    }

    searchController->clear();
    for (depth = 1; depth <= searchController->depth; ++depth)
    {
        bestScore = alphaBeta(-AB_BOUND, AB_BOUND, depth, true);
        if (searchController->stopped)
            break;

        bestMove = transpositionTable->getMove();
        if (depth != 1 && searchController->fh)
        {
            ordering = (searchController->fhf / searchController->fh) * 100;
        }
        std::vector<int> line = transpositionTable->getLine(depth);
        std::string lineStr;
        for (auto move : line)
        {
            lineStr += moveStr(move) + ' ';
        }

        
        // Format the score - mate detection with 100 threshold
        std::string scoreStr;
        if (bestScore > AB_BOUND - MAX_DEPTH) {
            // Mate for current player: mate in N moves
            int mateIn = (AB_BOUND - bestScore + 1) / 2;
            scoreStr = "mate " + std::to_string(mateIn);
        }
        else if (bestScore < -AB_BOUND + MAX_DEPTH) {
            // Mate against current player: mate in -N moves
            int mateIn = (AB_BOUND + bestScore + 1) / 2;
            scoreStr = "mate -" + std::to_string(mateIn);
        }
        else {
            scoreStr = "cp " + std::to_string(bestScore);
        }

        std::cout
            << "info "
            << "score " << scoreStr
            << " depth " << depth
            << " ordering " << ordering
            << " nodes " << searchController->nodes
            << " time " << (getCurrTime() - searchController->startTime)
            << " pv " << lineStr
            << std::endl;
    }
    searchController->ageHistory();
    std::cout << "bestmove " << moveStr(bestMove) << std::endl;
    return bestMove;
}

int alphaBeta(int alpha, int beta, int depth, bool doNull)
{
    if (depth <= 0)
    {
        return quiescence(alpha, beta);
    }

    if ((searchController->nodes % 2048) == 0)
    {
        checkTimeUp();
    }
    searchController->nodes++;
    if ((isRepetition() || board->fiftyMove >= 100) && searchController->ply != 0)
    {
        return 0;
    }

    if (searchController->ply >= MAX_DEPTH)
    {
        return evalPositionNNUE();
    }

    bool inCheck = board->checkSq != SQ_NONE;
    if (inCheck)
    {
        ++depth;
    }
    // Reverse futility pruning
    if (!inCheck && depth <= 6 && abs(beta) < MATE)
    {
        int staticEval = evalPositionNNUE();
        int margin = 85 * depth;
        if (staticEval - margin >= beta)
            return staticEval - margin;
    }

    int score = -AB_BOUND;
    int bestScore = -AB_BOUND;
    TableData *ttEntry = transpositionTable->get(board->positionKey);
    int pvMove = 0;
    if (ttEntry)
    {
        pvMove = extract_move(ttEntry->smp_data);
        if (extract_depth(ttEntry->smp_data) >= depth)
        {
            score = extract_score(ttEntry->smp_data);
            if (score > MATE)       score -= searchController->ply;
            else if (score < -MATE) score += searchController->ply;

            if (extract_flag(ttEntry->smp_data) == AlphaFlag && score <= alpha)
                return alpha;
            if (extract_flag(ttEntry->smp_data) == BetaFlag && score >= beta)
                return beta;
            if (extract_flag(ttEntry->smp_data) == ExactFlag)
                return score;
        }
    }

    // NULL Move Pruning
    if (
        doNull &&
        !inCheck &&
        searchController->ply &&
        depth >= 4 &&
        bigPieceCount(board->side) > 1
    )
    {
        makeNullMove();
        score = -alphaBeta(-beta, -beta + 1, depth - 4, false);
        takeNullMove();
        if (searchController->stopped)
            return 0;
        if (score >= beta && abs(score) < MATE)
        {
            return beta;
        }
    }

    MoveList moveList;
    generateMoves(moveList);
    int legalMoves = 0;
    int prevAlpha = alpha;
    int bestMove = 0;

    if (pvMove)
    {
        for(int i = 0; i<moveList.count; ++i)
        {
            if (moveList.moves[i].move == pvMove)
            {
                moveList.moves[i].score = 2000000;
                break;
            }
        }
    }

    for (int i = 0; i < moveList.count; ++i)
    {
        swapWithBest(i, moveList);
        int move = moveList.moves[i].move;
        if (makeMove(move) == false) continue;
        legalMoves++;
        int nodePly = searchController->ply;   // capture ply BEFORE recursing
        searchController->ply++;

        // ===== LMR =====
        int reduction = 0;
        if (
            depth >= 3 && i >= 4 &&
            !(move::getCapturedPiece(move) != 0) &&
            !inCheck && !(move::getPromotionPiece(move) != 0)
        )
        {
            reduction = 1;
            if (i >= 8)
                reduction = 2;
            if (i >= 16)
                reduction = 3;
            // Don't reduce killer moves
            if (move == searchController->killers[nodePly][0] ||
                move == searchController->killers[nodePly][1])
            {
                reduction = 0;
            }
        }

        score = -alphaBeta(-beta, -alpha, depth - 1 - reduction, true);

        // Re-search if reduction failed
        if (reduction && score > alpha)
        {
            score = -alphaBeta(-beta, -alpha, depth - 1, true);
        }

        // ===== End LMR =====

        takeMove();
        searchController->ply--;

        if (searchController->stopped)
            return 0;

        bestScore = std::max(bestScore, score);
        if (score > alpha)
        {
            bestMove = move;

            if (score >= beta)
            {
                if (legalMoves == 1)
                    searchController->fhf++;
                searchController->fh++;

                // check killer moves
                if (!(move::getCapturedPiece(move) != 0))
                {
                    searchController->killers[searchController->ply][1] = searchController->killers[searchController->ply][0];
                    searchController->killers[searchController->ply][0] = move;

                    // ===== STORE COUNTERMOVE =====
                    // If there was a previous move, store this move as a countermove to it
                    int prevMove = board->history[board->ply - 1].move;
                    if (prevMove) {
                        int prevFrom = move::getFrom(prevMove);
                        int prevTo = move::getTo(prevMove);
                        searchController->counterMoves[prevFrom][prevTo] = move;
                    }
                }

                transpositionTable->add(board->positionKey, move, beta, BetaFlag, depth);
                return beta;
            }
            alpha = score;
            if (!(move::getCapturedPiece(move) != 0))
            {
                int piece = board->pieces[move::getFrom(move)];
                int toSq = move::getTo(move);
                searchController->history[piece][toSq] += depth * depth;
            }
        }
    }

    if (legalMoves == 0)
    {
        if (inCheck)
        {
            return -AB_BOUND + searchController->ply;
        }
        else
        {
            return 0;
        }
    }

    if (alpha != prevAlpha)
    {
        transpositionTable->add(board->positionKey, bestMove, bestScore, ExactFlag, depth);
    }
    else
    {
        transpositionTable->add(board->positionKey, bestMove, alpha, AlphaFlag, depth);
    }

    return alpha;
}

int quiescence(int alpha, int beta, int checkPly)
{
    if ((searchController->nodes % 2048) == 0)
        checkTimeUp();

    searchController->nodes++;

    if ((isRepetition() || board->fiftyMove >= 100) && searchController->ply != 0)
        return 0;

    if (searchController->ply >= MAX_DEPTH)
        return evalPositionNNUE();

    const int MAX_QCHECK_PLY = 8;
    bool inCheck = board->checkSq != SQ_NONE;
    bool expandFull = inCheck && checkPly < MAX_QCHECK_PLY;

    int score = -AB_BOUND;

    if (!expandFull)
    {
        score = evalPositionNNUE();
        if (score >= beta) return beta;

        // Delta pruning: even winning a queen can't save this node, skip captures
        const int DELTA_MARGIN = 200;
        if (!inCheck && score + QUEEN_VALUE + DELTA_MARGIN < alpha)
            return alpha;

        if (score > alpha) alpha = score;
    }

    int legalMove = 0;
    MoveList moveList;
    expandFull ? generateMoves(moveList) : generateCaptureMoves(moveList);

    for (auto i = 0u; i < moveList.count; ++i)
    {
        swapWithBest(i, moveList);
        const int move = moveList.moves[i].move;

        // Bad captures score below SCORE_CAPTURE (see addCaptureMove).
        // Skip them here except when evading check, where every legal
        // move counts.
        if (!expandFull && (move::getCapturedPiece(move) != 0) &&
            moveList.moves[i].score < SCORE_CAPTURE)
            continue;

        if (makeMove(move) == false)
            continue;
        legalMove++;
        searchController->ply++;

        score = -quiescence(-beta, -alpha, expandFull ? checkPly + 1 : 0);

        takeMove();
        searchController->ply--;

        if (searchController->stopped)
            return 0;

        if (score > alpha)
        {
            if (score >= beta)
            {
                if (legalMove == 1) searchController->fhf++;
                searchController->fh++;
                return beta;
            }
            alpha = score;
        }
    }

    if (legalMove == 0 && expandFull)
        return -AB_BOUND + searchController->ply;

    return alpha;
}

void checkTimeUp()
{
    if (searchController->timeSet && getCurrTime() > searchController->stopTime)
    {
        searchController->stopped = true;
    }
}

void swapWithBest(int start, MoveList& moveList)
{
    int best = start;

    for (int i = start + 1; i < moveList.count; i++)
    {
        if (moveList.moves[i].score >
            moveList.moves[best].score)
        {
            best = i;
        }
    }

    std::swap(moveList.moves[start],
              moveList.moves[best]);
}

bool isRepetition()
{
    int start = std::max(0, board->ply - board->fiftyMove);

    for (int i = start; i < board->ply; ++i)
    {
        if (board->positionKey == board->history[i].positionKey)
        {
            return true;
        }
    }

    return false;
}
// ===== /src/search/search.hpp =====
// search.hpp
#pragma once
#include "core/defs.hpp"
#include <atomic>

class SearchController
{
private:
public:
    long long startTime;
	long long stopTime;
	int depth;
	int timeSet;

	long long nodes;

	bool quit;
	std::atomic<bool> stopped;

	float fh;
	float fhf;
	bool useBook;
    int ply;
    int killers[MAX_DEPTH][2];   // killer[ply][0/1];
    int history[13][64]; // history[piece][toSq]
	int counterMoves[64][64]; // counterMoves[from_sq][to_sq]
	SearchController();
    void clear();

	// History Decay
	void ageHistory() {
		for (int i = 0; i < 13; i++) {
			for (int j = 0; j < 64; j++) {
				history[i][j] *= 0.8; // 20% deacy
			}
		}
	}
};

int searchPosition();
int alphaBeta(int alpha, int beta, int depth, bool doNull);
int quiescence(int alpha, int beta, int checkPly = 0);
void swapWithBest(int start, MoveList& moveList);
void checkTimeUp();
bool isRepetition();

extern SearchController *searchController;

// ===== /src/search/see.cpp =====
#include "search/see.hpp"
#include "core/board.hpp"
#include "core/bitboard.hpp"
#include "core/move.hpp"
#include <algorithm>

// ---- occupancy-parameterized slider attacks (SEE-local, doesn't touch bitboard.hpp) ----

static inline U64 seeRookAttacks(int sq, U64 occ)
{
    U64 blockers = occ & bitboard->rookAttacks[sq];
    int index = (blockers * rookMagics[sq]) >> (64 - 12);
    return Bitboard::rookLookupTable[sq][index];
}

static inline U64 seeBishopAttacks(int sq, U64 occ)
{
    U64 blockers = occ & bitboard->bishopAttacks[sq];
    int index = (blockers * bishopMagics[sq]) >> (64 - 12);
    return Bitboard::bishopLookupTable[sq][index];
}

// Pawn/knight/king attackers to `sq` never change as pieces are removed
// during the swap loop — their attack pattern doesn't depend on what's
// between the attacker and the target. Compute once, mask by shrinking
// `occ` on every iteration instead of recomputing from scratch.
static U64 nonSliderAttackersTo(int sq)
{
    U64 attackers = 0ULL;
    attackers |= bitboard->pawnAttacks[BLACK][sq] & bitboard->pieces[PIECE_WP];
    attackers |= bitboard->pawnAttacks[WHITE][sq] & bitboard->pieces[PIECE_BP];
    attackers |= bitboard->knightAttacks[sq] &
                 (bitboard->pieces[PIECE_WN] | bitboard->pieces[PIECE_BN]);
    attackers |= bitboard->kingAttacks[sq] &
                 (bitboard->pieces[PIECE_WK] | bitboard->pieces[PIECE_BK]);
    return attackers;
}

// Only sliders can reveal a *new* attacker when a piece is removed
// (x-ray) — so only these need recomputing against the shrinking `occ`.
static U64 sliderAttackersTo(int sq, U64 occ)
{
    U64 attackers = 0ULL;

    U64 rookLike = (bitboard->pieces[PIECE_WR] | bitboard->pieces[PIECE_WQ] |
                     bitboard->pieces[PIECE_BR] | bitboard->pieces[PIECE_BQ]) & occ;
    if (rookLike)
        attackers |= seeRookAttacks(sq, occ) & rookLike;

    U64 bishopLike = (bitboard->pieces[PIECE_WB] | bitboard->pieces[PIECE_WQ] |
                       bitboard->pieces[PIECE_BB] | bitboard->pieces[PIECE_BQ]) & occ;
    if (bishopLike)
        attackers |= seeBishopAttacks(sq, occ) & bishopLike;

    return attackers;
}

// Cheapest attacker for `attackingSide` among `attackers` (still-present per `occ`).
// Returns square of that attacker, or SQ_NONE if none.
static int leastValuableAttacker(U64 attackers, U64 occ, int attackingSide)
{
    static const int order[2][6] = {
        {PIECE_WP, PIECE_WN, PIECE_WB, PIECE_WR, PIECE_WQ, PIECE_WK},
        {PIECE_BP, PIECE_BN, PIECE_BB, PIECE_BR, PIECE_BQ, PIECE_BK}
    };

    for (int p : order[attackingSide])
    {
        U64 bb = attackers & occ & bitboard->pieces[p];
        if (bb)
            return __builtin_ctzll(bb);
    }
    return SQ_NONE;
}

// Classic "swap" algorithm (Fabien Letouzey). Non-destructive: only
// tracks a local `occ` bitmask, never touches the real board.
int see(int move)
{
    int from = move::getFrom(move);
    int to   = move::getTo(move);

    int attackerPiece = Board::pieces[from];
    int side           = PIECE_COLOR[attackerPiece];

    U64 occ = bitboard->getPieces(BOTH);

    // Handle en passant: captured pawn isn't on `to`.
    int capturedPiece;
    if (move::isEnPassant(move))
    {
        int capSq = (side == WHITE) ? to - 8 : to + 8;
        capturedPiece = Board::pieces[capSq];
        occ &= ~(1ULL << capSq);
    }
    else
    {
        capturedPiece = Board::pieces[to];
    }

    int gain[32];
    int d = 0;
    gain[0] = pieceValue[capturedPiece];

    occ &= ~(1ULL << from);

    // Computed once — pawn/knight/king attackers never change mid-exchange.
    U64 nonSliders = nonSliderAttackersTo(to);
    U64 attackers = (nonSliders & occ) | sliderAttackersTo(to, occ);

    int sideToMove = side ^ 1;

    while (true)
    {
        int sq = leastValuableAttacker(attackers, occ, sideToMove);
        if (sq == SQ_NONE)
            break;

        d++;
        gain[d] = pieceValue[attackerPiece] - gain[d - 1];

        // Early cutoff: if even a "free" recapture can't make this
        // worthwhile, the exchange is settled.
        if (std::max(-gain[d - 1], gain[d]) < 0)
            break;

        attackerPiece = Board::pieces[sq];
        occ &= ~(1ULL << sq);

        // Only sliders need recomputing after a removal — non-sliders
        // are re-masked by the shrunk occ, not recomputed.
        attackers = (nonSliders & occ) | sliderAttackersTo(to, occ);

        sideToMove ^= 1;
    }

    while (--d >= 0)
        gain[d] = -std::max(-gain[d], gain[d + 1]);

    return gain[0];
}

bool seeGe(int move, int threshold)
{
    return see(move) >= threshold;
}
// ===== /src/search/see.hpp =====
#pragma once
#include "core/defs.hpp"

// Static Exchange Evaluation.
// Simulates the full capture sequence on a move's target square and
// returns the net material result (positive = good for the side moving).
int see(int move);

// Fast reject: is this capture's SEE >= threshold? Avoids running the
// full swap loop when you only need a yes/no (e.g. quiescence pruning).
bool seeGe(int move, int threshold);
// ===== /src/search/transpositionTable.cpp =====
// transpositionTable.cpp
#include "search/transpositionTable.hpp"
#include "core/board.hpp"
#include "search/search.hpp"
#include "core/move.hpp"
#include "core/defs.hpp"
#include "core/movegen.hpp"

const int AlphaFlag = 0;
const int BetaFlag = 1;
const int ExactFlag = 2;

TranspositionTable *transpositionTable = new TranspositionTable;

TranspositionTable::TranspositionTable()
{
    currentAge = 0;
    resize(16); // default 16MB
}

TranspositionTable::~TranspositionTable()
{
    delete[] entries;
}

void TranspositionTable::resize(size_t mbSize)
{
    delete[] entries; // safe even if entries is nullptr

    size_t bytes = mbSize * 1024ULL * 1024ULL;
    size_t numEntries = bytes / sizeof(TableData);

    size_t pow2 = 1;
    while (pow2 * 2 <= numEntries)
        pow2 *= 2;
    if (pow2 == 0)
        pow2 = 1; // safety floor

    entries = new TableData[pow2];
    sizeMask = pow2 - 1;
    clear();
}

void TranspositionTable::clear()
{
    size_t numEntries = sizeMask + 1;
    for (size_t i = 0; i < numEntries; ++i)
    {
        entries[i].smp_data = 0ULL;
        entries[i].smp_key = 0ULL;
        entries[i].age = 0;
    }
}

void TranspositionTable::newSearch()
{
    currentAge++; // Increment age for each new search
    if (currentAge > 1000000)
    {
        // Prevent overflow, reset ages
        currentAge = 1;
        size_t numEntries = sizeMask + 1;
        for (size_t i = 0; i < numEntries; ++i)
        {
            if (entries[i].age > 0)
            {
                entries[i].age = 1;
            }
        }
    }
}

void TranspositionTable::add(U64 positionKey, int move, int score, int flag, int depth)
{
    if (score > MATE)       score += searchController->ply;
    else if (score < -MATE) score -= searchController->ply;

    size_t index = positionKey & sizeMask;
    TableData *entry = &this->entries[index];

    // Depth-preferred + Aging replacement policy
    bool replace = false;

    // Case 1: Empty entry - always replace
    if (entry->smp_key == 0 && entry->smp_data == 0)
    {
        replace = true;
    }
    // Case 2: Same position - always replace (update)
    else if ((entry->smp_key ^ entry->smp_data) == positionKey)
    {
        replace = true;
    }
    // Case 3: New entry is deeper - depth-preferred
    else if (depth > extract_depth(entry->smp_data))
    {
        replace = true;
    }
    // Case 4: Entry is old (aged out) - aging policy
    else if (currentAge - entry->age > 2)
    {
        replace = true;
    }
    // Case 5: Same depth but newer - prefer newer
    else if (depth == extract_depth(entry->smp_data) &&
             currentAge > entry->age)
    {
        replace = true;
    }

    if (replace)
    {
        U64 smp_data = pack_tableData(score, depth, flag, move);
        U64 smp_key = positionKey ^ smp_data;

        this->entries[index].smp_data = smp_data;
        this->entries[index].smp_key = smp_key;
        this->entries[index].age = currentAge;
    }
}

TableData *TranspositionTable::get(U64 positionKey)
{
    size_t index = positionKey & sizeMask;
    TableData *data = &this->entries[index];

    if ((data->smp_key ^ data->smp_data) != positionKey)
        return nullptr;

    return data;
}

int TranspositionTable::getMove()
{
    size_t index = board->positionKey & sizeMask;
    TableData *data = &this->entries[index];

    if ((data->smp_key ^ data->smp_data) == board->positionKey)
        return extract_move(data->smp_data);

    return 0;
}
std::vector<int> TranspositionTable::getLine(int depth)
{
    std::vector<int> pvLine;

    int move = this->getMove();
    int count = 0;

    std::vector<int> madeMoves;

    while (move && count < depth)
    {
        bool legal = false;

        MoveList generatedMoves;
        generateMoves(generatedMoves);

        for (int i = 0; i < generatedMoves.count; ++i)
        {
            if (generatedMoves.moves[i].move == move)
            {
                if (makeMove(move))
                {
                    legal = true;

                    madeMoves.push_back(move);
                    pvLine.push_back(move);

                    ++count;
                    break;
                }
            }
        }

        if (!legal)
            break;

        move = this->getMove();
    }

    while (!madeMoves.empty())
    {
        takeMove();
        madeMoves.pop_back();
    }

    return pvLine;
}
// ===== /src/search/transpositionTable.hpp =====
// transpositionTable.hpp
#pragma once

#include "core/defs.hpp"

extern const int AlphaFlag;
extern const int BetaFlag;
extern const int ExactFlag;

class TranspositionTable
{
private:
    TableData* entries = nullptr;
    size_t sizeMask = 0; // numEntries - 1 (numEntries is power of 2)
    int currentAge;    // increments each search

public:
    TranspositionTable();
    ~TranspositionTable();
    void resize(size_t mbSize);
    void clear();
    void newSearch();  // call at start of each search
    void add(U64 positionKey, int move, int score, int flag, int depth);
    TableData *get(U64 positionKey);
    std::vector<int> getLine(int depth);
    int getMove();
};

inline U64 pack_tableData(int score, int depth, int flag, U64 move)
{
    return (U64)(score + INFINITE)
         | ((U64)(depth & 0x3f) << 16)
         | ((U64)(flag & 0x3) << 22)
         | (move << 24);
}

inline int extract_score(U64 data) { return (int)(data & 0xffff) - INFINITE; }
inline int extract_move(U64 data) { return data >> 24; }
inline int extract_flag(U64 data) { return (data >> 22) & 3; }
inline int extract_depth(U64 data) { return (data >> 16) & 0x3f; }

extern TranspositionTable* transpositionTable;
// ===== /src/types.h =====
/*
  Stockfish, a UCI chess playing engine derived from Glaurung 2.1
  Copyright (C) 2004-2025 The Stockfish developers (see AUTHORS file)

  Stockfish is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  Stockfish is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <http://www.gnu.org/licenses/>.
*/

#ifndef TYPES_H_INCLUDED
    #define TYPES_H_INCLUDED

// When compiling with provided Makefile (e.g. for Linux and OSX), configuration
// is done automatically. To get started type 'make help'.
//
// When Makefile is not used (e.g. with Microsoft Visual Studio) some switches
// need to be set manually:
//
// -DNDEBUG      | Disable debugging mode. Always use this for release.
//
// -DNO_PREFETCH | Disable use of prefetch asm-instruction. You may need this to
//               | run on some very old machines.
//
// -DUSE_POPCNT  | Add runtime support for use of popcnt asm-instruction. Works
//               | only in 64-bit mode and requires hardware with popcnt support.
//
// -DUSE_PEXT    | Add runtime support for use of pext asm-instruction. Works
//               | only in 64-bit mode and requires hardware with pext support.

    #include <cassert>
    #include <cstdint>

    #if defined(_MSC_VER)
        // Disable some silly and noisy warnings from MSVC compiler
        #pragma warning(disable: 4127)  // Conditional expression is constant
        #pragma warning(disable: 4146)  // Unary minus operator applied to unsigned type
        #pragma warning(disable: 4800)  // Forcing value to bool 'true' or 'false'
    #endif

// Predefined macros hell:
//
// __GNUC__                Compiler is GCC, Clang or ICX
// __clang__               Compiler is Clang or ICX
// __INTEL_LLVM_COMPILER   Compiler is ICX
// _MSC_VER                Compiler is MSVC
// _WIN32                  Building on Windows (any)
// _WIN64                  Building on Windows 64 bit

    #if defined(__GNUC__) && (__GNUC__ < 9 || (__GNUC__ == 9 && __GNUC_MINOR__ <= 2)) \
      && defined(_WIN32) && !defined(__clang__)
        #define ALIGNAS_ON_STACK_VARIABLES_BROKEN
    #endif

    #define ASSERT_ALIGNED(ptr, alignment) assert(reinterpret_cast<uintptr_t>(ptr) % alignment == 0)

    #if defined(_WIN64) && defined(_MSC_VER)  // No Makefile used
        #include <intrin.h>                   // Microsoft header for _BitScanForward64()
        #define IS_64BIT
    #endif

    #if defined(USE_POPCNT) && defined(_MSC_VER)
        #include <nmmintrin.h>  // Microsoft header for _mm_popcnt_u64()
    #endif

    #if !defined(NO_PREFETCH) && defined(_MSC_VER)
        #include <xmmintrin.h>  // Microsoft header for _mm_prefetch()
    #endif

    #if defined(USE_PEXT)
        #include <immintrin.h>  // Header for _pext_u64() intrinsic
        #define pext(b, m) _pext_u64(b, m)
    #else
        #define pext(b, m) 0
    #endif

namespace Stockfish {

    #ifdef USE_POPCNT
constexpr bool HasPopCnt = true;
    #else
constexpr bool HasPopCnt = false;
    #endif

    #ifdef USE_PEXT
constexpr bool HasPext = true;
    #else
constexpr bool HasPext = false;
    #endif

    #ifdef IS_64BIT
constexpr bool Is64Bit = true;
    #else
constexpr bool Is64Bit = false;
    #endif

using Key      = uint64_t;
using Bitboard = uint64_t;

constexpr int MAX_MOVES = 256; //todo 256;
constexpr int MAX_PLY   = 246; //todo 246;

enum Color {
    WHITE,
    BLACK,
    COLOR_NB = 2
};

enum CastlingRights {
    NO_CASTLING,
    WHITE_OO,
    WHITE_OOO = WHITE_OO << 1,
    BLACK_OO  = WHITE_OO << 2,
    BLACK_OOO = WHITE_OO << 3,

    KING_SIDE      = WHITE_OO | BLACK_OO,
    QUEEN_SIDE     = WHITE_OOO | BLACK_OOO,
    WHITE_CASTLING = WHITE_OO | WHITE_OOO,
    BLACK_CASTLING = BLACK_OO | BLACK_OOO,
    ANY_CASTLING   = WHITE_CASTLING | BLACK_CASTLING,

    CASTLING_RIGHT_NB = 16
};

enum Bound {
    BOUND_NONE,
    BOUND_UPPER,
    BOUND_LOWER,
    BOUND_EXACT = BOUND_UPPER | BOUND_LOWER
};

// Value is used as an alias for int, this is done to differentiate between a search
// value and any other integer value. The values used in search are always supposed
// to be in the range (-VALUE_NONE, VALUE_NONE] and should not exceed this range.
using Value = int;

constexpr Value VALUE_ZERO     = 0;
constexpr Value VALUE_DRAW     = 0;
constexpr Value VALUE_NONE     = 32002;
constexpr Value VALUE_INFINITE = 32001;

constexpr Value VALUE_MATE             = 32000;
constexpr Value VALUE_MATE_IN_MAX_PLY  = VALUE_MATE - MAX_PLY;
constexpr Value VALUE_MATED_IN_MAX_PLY = -VALUE_MATE_IN_MAX_PLY;

constexpr Value VALUE_TB                 = VALUE_MATE_IN_MAX_PLY - 1;
constexpr Value VALUE_TB_WIN_IN_MAX_PLY  = VALUE_TB - MAX_PLY;
constexpr Value VALUE_TB_LOSS_IN_MAX_PLY = -VALUE_TB_WIN_IN_MAX_PLY;


constexpr bool is_valid(Value value) { return value != VALUE_NONE; }

constexpr bool is_win(Value value) {
    assert(is_valid(value));
    return value >= VALUE_TB_WIN_IN_MAX_PLY;
}

constexpr bool is_loss(Value value) {
    assert(is_valid(value));
    return value <= VALUE_TB_LOSS_IN_MAX_PLY;
}

constexpr bool is_decisive(Value value) { return is_win(value) || is_loss(value); }

// In the code, we make the assumption that these values
// are such that non_pawn_material() can be used to uniquely
// identify the material on the board.
constexpr Value PawnValue   = 208;
constexpr Value KnightValue = 781;
constexpr Value BishopValue = 825;
constexpr Value RookValue   = 1276;
constexpr Value QueenValue  = 2538;


// clang-format off
enum PieceType {
    NO_PIECE_TYPE, PAWN, KNIGHT, BISHOP, ROOK, QUEEN, KING,
    ALL_PIECES = 0,
    PIECE_TYPE_NB = 8
};

enum Piece {
    NO_PIECE,
    W_PAWN = PAWN,     W_KNIGHT, W_BISHOP, W_ROOK, W_QUEEN, W_KING,
    B_PAWN = PAWN + 8, B_KNIGHT, B_BISHOP, B_ROOK, B_QUEEN, B_KING,
    PIECE_NB = 16
};
// clang-format on

constexpr Value PieceValue[PIECE_NB] = {
  VALUE_ZERO, PawnValue, KnightValue, BishopValue, RookValue, QueenValue, VALUE_ZERO, VALUE_ZERO,
  VALUE_ZERO, PawnValue, KnightValue, BishopValue, RookValue, QueenValue, VALUE_ZERO, VALUE_ZERO};

using Depth = int;

enum : int {
    // The following DEPTH_ constants are used for transposition table entries
    // and quiescence search move generation stages. In regular search, the
    // depth stored in the transposition table is literal: the search depth
    // (effort) used to make the corresponding transposition table value. In
    // quiescence search, however, the transposition table entries only store
    // the current quiescence move generation stage (which should thus compare
    // lower than any regular search depth).
    DEPTH_QS = 0,
    // For transposition table entries where no searching at all was done
    // (whether regular or qsearch) we use DEPTH_UNSEARCHED, which should thus
    // compare lower than any quiescence or regular depth. DEPTH_ENTRY_OFFSET
    // is used only for the transposition table entry occupancy check (see tt.cpp),
    // and should thus be lower than DEPTH_UNSEARCHED.
    DEPTH_UNSEARCHED   = -2,
    DEPTH_ENTRY_OFFSET = -3
};

// clang-format off
enum Square : int {
    SQ_A1, SQ_B1, SQ_C1, SQ_D1, SQ_E1, SQ_F1, SQ_G1, SQ_H1,
    SQ_A2, SQ_B2, SQ_C2, SQ_D2, SQ_E2, SQ_F2, SQ_G2, SQ_H2,
    SQ_A3, SQ_B3, SQ_C3, SQ_D3, SQ_E3, SQ_F3, SQ_G3, SQ_H3,
    SQ_A4, SQ_B4, SQ_C4, SQ_D4, SQ_E4, SQ_F4, SQ_G4, SQ_H4,
    SQ_A5, SQ_B5, SQ_C5, SQ_D5, SQ_E5, SQ_F5, SQ_G5, SQ_H5,
    SQ_A6, SQ_B6, SQ_C6, SQ_D6, SQ_E6, SQ_F6, SQ_G6, SQ_H6,
    SQ_A7, SQ_B7, SQ_C7, SQ_D7, SQ_E7, SQ_F7, SQ_G7, SQ_H7,
    SQ_A8, SQ_B8, SQ_C8, SQ_D8, SQ_E8, SQ_F8, SQ_G8, SQ_H8,
    SQ_NONE,

    SQUARE_ZERO = 0,
    SQUARE_NB   = 64
};
// clang-format on

enum Direction : int {
    NORTH = 8,
    EAST  = 1,
    SOUTH = -NORTH,
    WEST  = -EAST,

    NORTH_EAST = NORTH + EAST,
    SOUTH_EAST = SOUTH + EAST,
    SOUTH_WEST = SOUTH + WEST,
    NORTH_WEST = NORTH + WEST
};

enum File : int {
    FILE_A,
    FILE_B,
    FILE_C,
    FILE_D,
    FILE_E,
    FILE_F,
    FILE_G,
    FILE_H,
    FILE_NB
};

enum Rank : int {
    RANK_1,
    RANK_2,
    RANK_3,
    RANK_4,
    RANK_5,
    RANK_6,
    RANK_7,
    RANK_8,
    RANK_NB
};

// Keep track of what a move changes on the board (used by NNUE)
struct DirtyPiece {

    // Number of changed pieces
    int dirty_num;

    // Max 3 pieces can change in one move. A promotion with capture moves
    // both the pawn and the captured piece to SQ_NONE and the piece promoted
    // to from SQ_NONE to the capture square.
    Piece piece[3];

    // From and to squares, which may be SQ_NONE
    Square from[3];
    Square to[3];
};

    #define ENABLE_INCR_OPERATORS_ON(T) \
        inline T& operator++(T& d) { return d = T(int(d) + 1); } \
        inline T& operator--(T& d) { return d = T(int(d) - 1); }

ENABLE_INCR_OPERATORS_ON(PieceType)
ENABLE_INCR_OPERATORS_ON(Square)
ENABLE_INCR_OPERATORS_ON(File)
ENABLE_INCR_OPERATORS_ON(Rank)

    #undef ENABLE_INCR_OPERATORS_ON

constexpr Direction operator+(Direction d1, Direction d2) { return Direction(int(d1) + int(d2)); }
constexpr Direction operator*(int i, Direction d) { return Direction(i * int(d)); }

// Additional operators to add a Direction to a Square
constexpr Square operator+(Square s, Direction d) { return Square(int(s) + int(d)); }
constexpr Square operator-(Square s, Direction d) { return Square(int(s) - int(d)); }
inline Square&   operator+=(Square& s, Direction d) { return s = s + d; }
inline Square&   operator-=(Square& s, Direction d) { return s = s - d; }

// Toggle color
constexpr Color operator~(Color c) { return Color(c ^ BLACK); }

// Swap A1 <-> A8
constexpr Square flip_rank(Square s) { return Square(s ^ SQ_A8); }

// Swap A1 <-> H1
constexpr Square flip_file(Square s) { return Square(s ^ SQ_H1); }

// Swap color of piece B_KNIGHT <-> W_KNIGHT
constexpr Piece operator~(Piece pc) { return Piece(pc ^ 8); }

constexpr CastlingRights operator&(Color c, CastlingRights cr) {
    return CastlingRights((c == WHITE ? WHITE_CASTLING : BLACK_CASTLING) & cr);
}

constexpr Value mate_in(int ply) { return VALUE_MATE - ply; }

constexpr Value mated_in(int ply) { return -VALUE_MATE + ply; }

constexpr Square make_square(File f, Rank r) { return Square((r << 3) + f); }

constexpr Piece make_piece(Color c, PieceType pt) { return Piece((c << 3) + pt); }

constexpr PieceType type_of(Piece pc) { return PieceType(pc & 7); }

inline Color color_of(Piece pc) {
    assert(pc != NO_PIECE);
    return Color(pc >> 3);
}

constexpr bool is_ok(Square s) { return s >= SQ_A1 && s <= SQ_H8; }

constexpr File file_of(Square s) { return File(s & 7); }

constexpr Rank rank_of(Square s) { return Rank(s >> 3); }

constexpr Square relative_square(Color c, Square s) { return Square(s ^ (c * 56)); }

constexpr Rank relative_rank(Color c, Rank r) { return Rank(r ^ (c * 7)); }

constexpr Rank relative_rank(Color c, Square s) { return relative_rank(c, rank_of(s)); }

constexpr Direction pawn_push(Color c) { return c == WHITE ? NORTH : SOUTH; }


// Based on a congruential pseudo-random number generator
constexpr Key make_key(uint64_t seed) {
    return seed * 6364136223846793005ULL + 1442695040888963407ULL;
}


enum MoveType {
    NORMAL,
    PROMOTION  = 1 << 14,
    EN_PASSANT = 2 << 14,
    CASTLING   = 3 << 14
};

// A move needs 16 bits to be stored
//
// bit  0- 5: destination square (from 0 to 63)
// bit  6-11: origin square (from 0 to 63)
// bit 12-13: promotion piece type - 2 (from KNIGHT-2 to QUEEN-2)
// bit 14-15: special move flag: promotion (1), en passant (2), castling (3)
// NOTE: en passant bit is set only when a pawn can be captured
//
// Special cases are Move::none() and Move::null(). We can sneak these in because
// in any normal move the destination square and origin square are always different,
// but Move::none() and Move::null() have the same origin and destination square.

class Move {
   public:
    Move() = default;
    constexpr explicit Move(std::uint16_t d) :
        data(d) {}

    constexpr Move(Square from, Square to) :
        data((from << 6) + to) {}

    template<MoveType T>
    static constexpr Move make(Square from, Square to, PieceType pt = KNIGHT) {
        return Move(T + ((pt - KNIGHT) << 12) + (from << 6) + to);
    }

    constexpr Square from_sq() const {
        assert(is_ok());
        return Square((data >> 6) & 0x3F);
    }

    constexpr Square to_sq() const {
        assert(is_ok());
        return Square(data & 0x3F);
    }

    constexpr int from_to() const { return data & 0xFFF; }

    constexpr MoveType type_of() const { return MoveType(data & (3 << 14)); }

    constexpr PieceType promotion_type() const { return PieceType(((data >> 12) & 3) + KNIGHT); }

    constexpr bool is_ok() const { return none().data != data && null().data != data; }

    static constexpr Move null() { return Move(65); }
    static constexpr Move none() { return Move(0); }

    constexpr bool operator==(const Move& m) const { return data == m.data; }
    constexpr bool operator!=(const Move& m) const { return data != m.data; }

    constexpr explicit operator bool() const { return data != 0; }

    constexpr std::uint16_t raw() const { return data; }

    struct MoveHash {
        std::size_t operator()(const Move& m) const { return make_key(m.data); }
    };

   protected:
    std::uint16_t data;
};

}  // namespace Stockfish

#endif  // #ifndef TYPES_H_INCLUDED

// ===== /test/mirrorFen.cpp =====
#include <iostream>
#include <sstream>
#include <vector>
#include <algorithm>
#include <cctype>

using namespace std;

char swapPieceColor(char c)
{
    if (isupper(c))
        return tolower(c);
    if (islower(c))
        return toupper(c);
    return c;
}

string mirrorBoard(const string &board)
{
    vector<string> ranks;
    string temp;

    stringstream ss(board);
    while (getline(ss, temp, '/'))
        ranks.push_back(temp);

    reverse(ranks.begin(), ranks.end());

    for (string &rank : ranks)
        for (char &c : rank)
            if (isalpha(c))
                c = swapPieceColor(c);

    string result;
    for (int i = 0; i < 8; i++)
    {
        if (i)
            result += '/';
        result += ranks[i];
    }

    return result;
}

string mirrorCastling(const string &castling)
{
    if (castling == "-")
        return "-";

    string out;

    for (char c : castling)
    {
        switch (c)
        {
        case 'K':
            out += 'k';
            break;
        case 'Q':
            out += 'q';
            break;
        case 'k':
            out += 'K';
            break;
        case 'q':
            out += 'Q';
            break;
        }
    }

    string ordered;
    if (out.find('K') != string::npos)
        ordered += 'K';
    if (out.find('Q') != string::npos)
        ordered += 'Q';
    if (out.find('k') != string::npos)
        ordered += 'k';
    if (out.find('q') != string::npos)
        ordered += 'q';

    return ordered.empty() ? "-" : ordered;
}

string mirrorEnPassant(const string &ep)
{
    if (ep == "-")
        return "-";

    char file = ep[0];
    char rank = ep[1];

    rank = '9' - rank; // 1<->8, 2<->7, ...

    return string() + file + rank;
}

int main()
{
    string fen;
    while (true)
    {

        getline(cin, fen);

        stringstream ss(fen);

        string board, stm, castling, ep, halfmove, fullmove;

        ss >> board >> stm >> castling >> ep >> halfmove >> fullmove;

        cout << mirrorBoard(board) << ' '
             << (stm == "w" ? "b" : "w") << ' '
             << mirrorCastling(castling) << ' '
             << mirrorEnPassant(ep) << ' '
             << halfmove << ' '
             << fullmove << '\n';
    }
    return 0;
}
