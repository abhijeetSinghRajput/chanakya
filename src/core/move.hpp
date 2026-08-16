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

bool makeMove(int move, bool trackNNUE = false);
int  takeMove(bool trackNNUE = false);
void makeNullMove();
int takeNullMove();