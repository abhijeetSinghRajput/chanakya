#pragma once
#include "types.h"     // Stockfish::DirtyPiece
#include "position.h"  // Stockfish::Position, toSFPiece()

// Shared with core/move.cpp's makeMove/takeMove DirtyPiece hook
extern Stockfish::DirtyPiece pendingDP;
extern bool recordingDirty;

struct EvalTrace {
    bool inCheck;
    int  simpleEval;  // classical material-only static eval (Stockfish's simple_eval), side-to-move relative, cp
    int  nnueCp;      // raw NNUE evaluation, white-relative, cp
    int  finalCp;     // final evaluation after 17.1 scaling + rule50, white-relative, cp
    int finalValue;
};

void initNNUE();              // call once at startup, before any position is set
void resetNNUEAccumulator();  // call after every parseFen (full refresh, not incremental)
int  evalPositionNNUE();      // replacement for evalPosition()
EvalTrace computeEvalTrace();
int eval_trace();      // replacement for evalPosition()

// eval_nnue.hpp
void nnuePush();
void nnuePop();

void revertNNUE();
void updateNNUE(
    int  side,              
    int  piece,
    int  from,
    int  to,
    int  capture_piece,
    int  promotion_piece,
    bool is_castling,
    bool is_enpassant
);