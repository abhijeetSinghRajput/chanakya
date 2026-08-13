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