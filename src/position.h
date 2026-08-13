#ifndef POSITION_H_INCLUDED
#define POSITION_H_INCLUDED

#include "core/defs.hpp"
#include "core/board.hpp"
#include "core/bitboard.hpp"
#include "core/move.hpp"

#include <iostream>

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

    // debug
    void printMoves(){
        for(int i = 0; i<board->ply; ++i){
            std::cout << moveStr(board->history[i].move) << std::endl;
        }
    }
};

}  // namespace Stockfish

#endif  // POSITION_H_INCLUDED