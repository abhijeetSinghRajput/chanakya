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
        // Promotion is never a king move. If there's no capture, dirty_num
        // is currently 1 (just the bogus reserved slot-0 "pawn moved"
        // entry from the top of this function) — discard it entirely. If
        // there IS a capture, dirty_num is currently 2 (reserved slot 0,
        // plus the capture removal appended just above) — keep the capture
        // entry but discard the bogus slot 0 by shifting it down.
        if (move::getCapturedPiece(move) != 0)
        {
            // Overwrite the bogus reserved slot[0] with the capture entry
            // that's currently sitting in slot[1], then continue appending
            // from slot[1] onward.
            pendingDP.piece[0] = pendingDP.piece[1];
            pendingDP.from[0]  = pendingDP.from[1];
            pendingDP.to[0]    = pendingDP.to[1];
            pendingDP.dirty_num = 1;
        }
        else
        {
            pendingDP.dirty_num = 0;
        }

        move::removePiece(from);
        move::addPiece(to, move::getPromotionPiece(move));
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