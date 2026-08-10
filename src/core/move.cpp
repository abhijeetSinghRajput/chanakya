#include "core/move.hpp"
#include "core/utils.hpp"
#include "core/bitboard.hpp"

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

void movePiece(int from, int to)
{
    int piece = board->pieces[from];

    hashPiece(from, piece);
    board->pieces[from] = PIECE_EMPTY;

    hashPiece(to, piece);
    board->pieces[to] = piece;

    bitboard->movePiece(piece, from, to);   
}

void addPiece(int sq, int piece)
{
    // Removed the "if already occupied" defensive check: it was a dead
    // branch (empty body) that still cost a compare on every single
    // addPiece call - millions of times per second in make/unmake.
    // Callers already guarantee sq is empty before calling this.
    hashPiece(sq, piece);
    board->pieces[sq] = piece;
    board->material[PIECE_COLOR[piece]] += pieceValue[piece];
    board->pieceCount[piece]++;

    bitboard->setBit(piece, sq);
}

void removePiece(int sq)
{
    int piece = board->pieces[sq];
    hashPiece(sq, piece);
    board->pieces[sq] = PIECE_EMPTY;
    board->material[PIECE_COLOR[piece]] -= pieceValue[piece];
    board->pieceCount[piece]--;

    bitboard->clearBit(piece, sq);
}


int takeMove() {
    if (board->ply == 0) {
        return 0;
    }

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
            addPiece(to - 8, PIECE_BP);
        }
        else {
            addPiece(to + 8, PIECE_WP);
        }
    }
    else if (move::isCastle(move)) {
        switch (to) {
            case SQ_G1: movePiece(SQ_F1, SQ_H1); break;
            case SQ_C1: movePiece(SQ_D1, SQ_A1); break;

            case SQ_G8: movePiece(SQ_F8, SQ_H8); break;
            case SQ_C8: movePiece(SQ_D8, SQ_A8); break;

            default: break;
        }
    }


    movePiece(to, from);
    if (move::getCapturedPiece(move) != 0) {
        addPiece(to, move::getCapturedPiece(move));
    }
    if (move::getPromotionPiece(move) != 0) {
        removePiece(from);
        addPiece(from, PIECE_COLOR[move::getPromotionPiece(move)] == WHITE ? PIECE_WP : PIECE_BP);
    }

    return move;
}



bool makeMove(int move)
{
    if (!move)
    {
        // error
        return false;
    }
    const int from = move::getFrom(move);
    const int to = move::getTo(move);
    const int piece = move::getPiece(move);
    const int side = board->side;

    board->pushMoveToHistory(move);

    if (move::isEnPassant(move))
    {
        if (side == WHITE)
        {
            removePiece(to - 8);
        }
        else
        {
            removePiece(to + 8);
        }
    }
    else if (move::isCastle(move))
    {
        switch (to)
        {
            case SQ_G1: movePiece(SQ_H1, SQ_F1); break;
            case SQ_C1: movePiece(SQ_A1, SQ_D1); break;

            case SQ_G8: movePiece(SQ_H8, SQ_F8); break;
            case SQ_C8: movePiece(SQ_A8, SQ_D8); break;

            default: break;
        }
    }
    // hash out
    if (board->enPassantSq != SQ_NONE)
    {
        hashEnPassant();
    }
    hashCastle();

    board->castlePermission &= CASTLE_PERMISSION[from];
    board->castlePermission &= CASTLE_PERMISSION[to];
    board->enPassantSq = SQ_NONE;

    // hash in
    hashCastle();

    board->fiftyMove++;

    if (piece == PIECE_WP || piece == PIECE_BP)
    {
        board->fiftyMove = 0;
        if (move::isPawnStart(move))
        {
            if (side == WHITE)
            {
                board->enPassantSq = from + 8;
            }
            else
            {
                board->enPassantSq = from - 8;
            }
            hashEnPassant();
        }
    }

    if (move::getCapturedPiece(move) != 0)
    {
        board->fiftyMove = 0;
        removePiece(to);
    }
    movePiece(from, to);

    if (move::getPromotionPiece(move) != 0)
    {
        removePiece(to);
        addPiece(to, move::getPromotionPiece(move));
    }

    board->side ^= 1;
    hashSide();

    int kingOnSq = __builtin_ctzll(bitboard->pieces[Kings[side]]);

    if (isUnderAttack(kingOnSq, board->side))
    {
        takeMove();
        return false;
    }

    int enemyKingOnSq = __builtin_ctzll(bitboard->pieces[Kings[board->side]]);
    if (isUnderAttack(enemyKingOnSq, side))
    {
        board->checkSq = enemyKingOnSq;
    }
    else
    {
        board->checkSq = SQ_NONE;
    }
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