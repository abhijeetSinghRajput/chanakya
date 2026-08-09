// evaluation.cpp
#include "eval/evaluation.hpp"
#include "core/defs.hpp"
#include "core/board.hpp"
#include "core/bitboard.hpp"
#include "core/utils.hpp"
#include <iostream>

const int PawnTable[] = {
     0,  0,  0,  0,  0,  0,  0,  0,
    10, 10,  0,-10,-10,  0, 10, 10,
     5,  0,  0,  5,  5,  0,  0,  5,
     0,  0, 10, 20, 20, 10,  0,  0,
     5,  5,  5, 10, 10,  5,  5,  5,
    10, 10, 10, 20, 20, 10, 10, 10,
    20, 20, 20, 30, 30, 20, 20, 20,
     0,  0,  0,  0,  0,  0,  0,  0
};

const int KnightTable[] = {
     0,-10,  0,  0,  0,  0,-10,  0,
     0,  0,  0,  5,  5,  0,  0,  0,
     0,  0, 10, 10, 10, 10,  0,  0,
     0,  0, 10, 20, 20, 10,  5,  0,
     5, 10, 15, 20, 20, 15, 10,  5,
     5, 10, 10, 20, 20, 10, 10,  5,
     0,  0,  5, 10, 10,  5,  0,  0,
     0,  0,  0,  0,  0,  0,  0,  0
};

const int BishopTable[] = {
     0,  0,-10,  0,  0,-10,  0,  0,
     0,  0,  0, 10, 10,  0,  0,  0,
     0,  0, 10, 15, 15, 10,  0,  0,
     0, 10, 15, 20, 20, 15, 10,  0,
     0, 10, 15, 20, 20, 15, 10,  0,
     0,  0, 10, 15, 15, 10,  0,  0,
     0,  0,  0, 10, 10,  0,  0,  0,
     0,  0,  0,  0,  0,  0,  0,  0
};

const int RookTable[] = {
     0,  0,  5, 10, 10,  5,  0,  0,
     0,  0,  5, 10, 10,  5,  0,  0,
     0,  0,  5, 10, 10,  5,  0,  0,
     0,  0,  5, 10, 10,  5,  0,  0,
     0,  0,  5, 10, 10,  5,  0,  0,
     0,  0,  5, 10, 10,  5,  0,  0,
    25, 25, 25, 25, 25, 25, 25, 25,
     0,  0,  5, 10, 10,  5,  0,  0
};

const int KingO[] = {
      0,   5,   5,-10,-10,   0,  10,   5,
    -30, -30, -30,-30,-30, -30, -30, -30,
    -50, -50, -50,-50,-50, -50, -50, -50,
    -70, -70, -70,-70,-70, -70, -70, -70,
    -70, -70, -70,-70,-70, -70, -70, -70,
    -70, -70, -70,-70,-70, -70, -70, -70,
    -70, -70, -70,-70,-70, -70, -70, -70,
    -70, -70, -70,-70,-70, -70, -70, -70
};

const int KingE[] = {
    -50,-10,  0,  0,  0,  0,-10,-50,
    -10,  0, 10, 10, 10, 10,  0,-10,
      0, 10, 20, 20, 20, 20, 10,  0,
      0, 10, 20, 40, 40, 20, 10,  0,
      0, 10, 20, 40, 40, 20, 10,  0,
      0, 10, 20, 20, 20, 20, 10,  0,
    -10,  0, 10, 10, 10, 10,  0,-10,
    -50,-10,  0,  0,  0,  0,-10,-50
};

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
constexpr int TEMPO = 0; // 15; cp bonus for side to move;
const int pawnStormPenalty[2][8] = {
    {0, 65, 35, 20, 10, 5, 0, 0}, // [0] = white
    {0, 0, 5, 10, 20, 35, 65, 0}, // [1] = black
};
struct PawnEntry
{
    U64 key = 0; // sentinel: no real pawnKey should collide with this in practice, but see note below
    int score = 0;
};

constexpr size_t PAWN_HASH_SIZE = 1 << 16; // 64K entries * 16 bytes ≈ 1MB
PawnEntry pawnHashTable[PAWN_HASH_SIZE];

const int EndGame_Material = (1 * PIECE_VALUE[PIECE_WR]) + (2 * PIECE_VALUE[PIECE_WN]) + (2 * PIECE_VALUE[PIECE_WP]) + (PIECE_VALUE[PIECE_WK]);

// MobilityBonus[phase][piece][mobility];
const int MobilityBonus[2][6][32] = {
    // midgame
    {
        /* Empty  */ {0},
        /* Pawns  */ {0},
        /* Rooks  */ {-20, -14, -8, -2, 4, 10, 14, 19, 23, 26, 27, 28, 29, 30, 31, 32},
        /* Knights*/ {-38, -25, -12, 0, 12, 25, 31, 38, 38},
        /* Bishops*/ {-25, -11, 3, 17, 31, 45, 57, 65, 71, 74, 76, 78, 79, 80, 81, 81},
        /* Queens */ {-10, -8, -6, -3, -1, 1, 3, 5, 8, 10, 12, 15, 16, 17, 18, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20}},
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


int evalPosition()
{
    int score = board->material[WHITE] - board->material[BLACK];
    int mobility = 0, sq;
    U64 allWhitePieces = bitboard->getPieces(WHITE);
    U64 allBlackPieces = bitboard->getPieces(BLACK);

    bool isEndgame = (board->material[BLACK] <= EndGame_Material && board->material[WHITE] <= EndGame_Material) ||
                     (board->material[BLACK] + board->material[WHITE] <= EndGame_Material * 2) ||
                     (board->pieceCount[PIECE_WP] <= 4 && board->pieceCount[PIECE_BP] <= 4);

    // =================================================================
    // ===================== CACHED, COMPUTED ONCE ======================
    // =================================================================
    // (1) piece bitboards - read from bitboard->pieces[] exactly once,
    // reused everywhere below instead of re-touching the array/re-ORing
    U64 whitePawns = bitboard->pieces[PIECE_WP];
    U64 blackPawns = bitboard->pieces[PIECE_BP];
    U64 allPawns = whitePawns | blackPawns; // was recomputed via | for EVERY rook/queen before

    U64 allWhiteRooks = bitboard->pieces[PIECE_WR];
    U64 allBlackRooks = bitboard->pieces[PIECE_BR];

    // (2) king squares + files - computed once, reused by knight/bishop
    // king-zone terms, by rook 7th/2nd-rank-vs-king terms, and by the
    // KING section at the bottom. Previously ctzll'd 1x per king in KING
    // section AND separately inside every rank-7/2 rook iteration.
    int whiteKingSq = (bitboard->pieces[PIECE_WK]) ? __builtin_ctzll(bitboard->pieces[PIECE_WK]) : 64;
    int blackKingSq = (bitboard->pieces[PIECE_BK]) ? __builtin_ctzll(bitboard->pieces[PIECE_BK]) : 64;
    int whiteKingFile = (whiteKingSq < 64) ? fileOf(whiteKingSq) : -1;
    int blackKingFile = (blackKingSq < 64) ? fileOf(blackKingSq) : -1;
    U64 whiteKingZone = (whiteKingSq < 64) ? bitboard->kingAttacks[whiteKingSq] : 0ULL;
    U64 blackKingZone = (blackKingSq < 64) ? bitboard->kingAttacks[blackKingSq] : 0ULL;

    // (4) per-file pawn occupancy as 8-bit masks - O(1) bit test instead
    // of a 64-bit AND+compare against fileMasks[f] every time a rook/
    // queen asks "is my file open/semi-open". Built once via 8 cheap
    // AND+ne-zero checks rather than walking pawn bitboards.
    int allPawnFileMask = 0, whitePawnFileMask = 0, blackPawnFileMask = 0;
    for (int f = 0; f < 8; f++)
    {
        if (allPawns & bitboard->fileMasks[f])
            allPawnFileMask |= (1 << f);
        if (whitePawns & bitboard->fileMasks[f])
            whitePawnFileMask |= (1 << f);
        if (blackPawns & bitboard->fileMasks[f])
            blackPawnFileMask |= (1 << f);
    }

    // =================================================================
    // ============================= PAWN ==============================
    // =================================================================
    score += evalPawns();

    // =================================================================
    // ============================ KNIGHT =============================
    // =================================================================

    U64 pieceBitboard = bitboard->pieces[PIECE_WN];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score += KnightTable[sq];

        U64 knightAttack = bitboard->knightAttacks[sq];

        mobility = __builtin_popcountll(knightAttack & ~allWhitePieces);
        score += MobilityBonus[isEndgame][Knight][mobility];

        if (blackKingZone)
        {
            score += (-kingZoneAttackPenalty) * __builtin_popcountll(blackKingZone & knightAttack);
        }
    }

    pieceBitboard = bitboard->pieces[PIECE_BN];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= KnightTable[MIRROR_64[sq]];

        U64 knightAttack = bitboard->knightAttacks[sq];

        mobility = __builtin_popcountll(knightAttack & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][Knight][mobility];

        if (whiteKingZone)
        {
            score -= (-kingZoneAttackPenalty) * __builtin_popcountll(whiteKingZone & knightAttack);
        }
    }
    // =================================================================
    // ============================ BISHOP =============================
    // =================================================================
    pieceBitboard = bitboard->pieces[PIECE_WB];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score += BishopTable[sq];

        U64 bishopAttack = getBishopAttacks(sq); // (3) computed once, reused for mobility + king-zone

        mobility = __builtin_popcountll(bishopAttack & ~allWhitePieces);
        score += MobilityBonus[isEndgame][Bishop][mobility];

        if (blackKingZone & bishopAttack)
        {
            score += (-kingZoneAttackPenalty);
        }
    }

    pieceBitboard = bitboard->pieces[PIECE_BB];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= BishopTable[MIRROR_64[sq]];

        U64 bishopAttack = getBishopAttacks(sq);

        mobility = __builtin_popcountll(bishopAttack & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][Bishop][mobility];

        if (whiteKingZone & bishopAttack)
        {
            score -= (-kingZoneAttackPenalty);
        }
    }

    // =================================================================
    // ============================= ROOK ==============================
    // =================================================================

    U64 rookAttack = 0ULL;
    pieceBitboard = allWhiteRooks;
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        rookAttack = getRookAttacks(sq); // (3) computed once, reused for brothers+mobility+7th-rank
        score += RookTable[sq];

        U64 otherRooks = allWhiteRooks & ~(1ULL << sq);

        if (rookAttack & bitboard->fileMasks[fileOf(sq)] & otherRooks)
        {
            score += rookSupportSameFile;
        }
        if (rookAttack & bitboard->rankMasks[rankOf(sq)] & otherRooks)
        {
            score += rookSupportSameRank;
        }

        mobility = __builtin_popcountll(rookAttack & ~allWhitePieces);
        score += MobilityBonus[isEndgame][Rook][mobility];

        if (rankOf(sq) == RANK_7)
        {
            U64 attackedPawns = rookAttack & blackPawns & bitboard->rankMasks[RANK_7];
            if (attackedPawns)
            {
                score += 20 * __builtin_popcountll(attackedPawns);
            }
            // (2) reuse cached blackKingFile instead of re-scanning bitboard->pieces[PIECE_BK]
            if (blackKingFile >= 0 && abs(fileOf(sq) - blackKingFile) <= 1)
            {
                score += 40;
            }
        }

        // (4) O(1) bit tests instead of 64-bit AND against fileMasks
        int f = fileOf(sq);
        if (!((allPawnFileMask >> f) & 1))
        {
            score += RookOpenFile;
        }
        else if (!((whitePawnFileMask >> f) & 1))
        {
            score += RookSemiOpenFile;
        }
    }

    pieceBitboard = allBlackRooks;
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= RookTable[MIRROR_64[sq]];
        rookAttack = getRookAttacks(sq);

        U64 otherRooks = allBlackRooks & ~(1ULL << sq);

        if (rookAttack & bitboard->fileMasks[fileOf(sq)] & otherRooks)
        {
            score -= rookSupportSameFile;
        }
        if (rookAttack & bitboard->rankMasks[rankOf(sq)] & otherRooks)
        {
            score -= rookSupportSameRank;
        }

        mobility = __builtin_popcountll(rookAttack & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][Rook][mobility];

        if (rankOf(sq) == RANK_2)
        {
            U64 attackedPawns = rookAttack & whitePawns & bitboard->rankMasks[RANK_2];
            if (attackedPawns)
            {
                score -= 20 * __builtin_popcountll(attackedPawns);
            }
            if (whiteKingFile >= 0 && abs(fileOf(sq) - whiteKingFile) <= 1)
            {
                score -= 40;
            }
        }

        int f = fileOf(sq);
        if (!((allPawnFileMask >> f) & 1))
        {
            score -= RookOpenFile;
        }
        else if (!((blackPawnFileMask >> f) & 1))
        {
            score -= RookSemiOpenFile;
        }
    }

    // =================================================================
    // ============================= QUEEN =============================
    // =================================================================

    pieceBitboard = bitboard->pieces[PIECE_WQ];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;

        // (3) each computed exactly once now (was: getRookAttacks called
        // twice, getBishopAttacks once, per queen)
        U64 qRookAttack = getRookAttacks(sq);
        U64 qBishopAttack = getBishopAttacks(sq);

        if (qRookAttack & allWhiteRooks)
        {
            score += rookSupportSameFile;
        }

        mobility = __builtin_popcountll((qRookAttack | qBishopAttack) & ~allWhitePieces);
        score += MobilityBonus[isEndgame][Queen][mobility];

        int f = fileOf(sq);
        if (!((allPawnFileMask >> f) & 1))
        {
            score += QueenOpenFile;
        }
        else if (!((whitePawnFileMask >> f) & 1))
        {
            score += QueenSemiOpenFile;
        }
    }

    pieceBitboard = bitboard->pieces[PIECE_BQ];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;

        U64 qRookAttack = getRookAttacks(sq);
        U64 qBishopAttack = getBishopAttacks(sq);

        if (qRookAttack & allBlackRooks)
        {
            score -= rookSupportSameFile;
        }

        mobility = __builtin_popcountll((qRookAttack | qBishopAttack) & ~allBlackPieces);
        score -= MobilityBonus[isEndgame][Queen][mobility];

        int f = fileOf(sq);
        if (!((allPawnFileMask >> f) & 1))
        {
            score -= QueenOpenFile;
        }
        else if (!((blackPawnFileMask >> f) & 1))
        {
            score -= QueenSemiOpenFile;
        }
    }

    // =================================================================
    // ======================= WHITE KING ==============================
    // =================================================================

    if (whiteKingSq < 64 && board->material[BLACK] <= EndGame_Material)
    {
        score += KingE[whiteKingSq];
    }
    else if (whiteKingSq < 64)
    {
        score += KingO[whiteKingSq];
    }
    score += kingSafety(whiteKingSq, WHITE);

    // =================================================================
    // ======================= BLACK KING ==============================
    // =================================================================

    if (blackKingSq < 64 && board->material[WHITE] <= EndGame_Material)
    {
        score -= KingE[MIRROR_64[blackKingSq]];
    }
    else if (blackKingSq < 64)
    {
        score -= KingO[MIRROR_64[blackKingSq]];
    }
    score -= kingSafety(blackKingSq, BLACK);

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

    score += (board->side == WHITE) ? TEMPO : -TEMPO;

    int finalScore = (board->side == WHITE) ? score : -score;
    return finalScore;
}

int evalPawns()
{
    PawnEntry &entry = pawnHashTable[board->pawnKey & (PAWN_HASH_SIZE - 1)];
    if (entry.key == board->pawnKey)
        return entry.score;

    int score = 0;
    int sq;

    U64 pieceBitboard = bitboard->pieces[PIECE_WP];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score += PawnTable[sq];

        if (bitboard->pawnAttacks[WHITE][sq] & bitboard->pieces[PIECE_WP])
            score += PawnSupport;
        if ((bitboard->isolatedPawnMask[sq] & bitboard->pieces[PIECE_WP]) == 0)
            score += PawnIsolated;
        if ((bitboard->passedPawnMask[WHITE][sq] & bitboard->pieces[PIECE_BP]) == 0)
            score += PawnPassed[rankOf(sq)];
    }
    pieceBitboard = bitboard->pieces[PIECE_BP];
    while (pieceBitboard)
    {
        sq = __builtin_ctzll(pieceBitboard);
        pieceBitboard &= pieceBitboard - 1;
        score -= PawnTable[MIRROR_64[sq]];

        if (bitboard->pawnAttacks[BLACK][sq] & bitboard->pieces[PIECE_BP])
            score -= PawnSupport;
        if ((bitboard->isolatedPawnMask[sq] & bitboard->pieces[PIECE_BP]) == 0)
            score -= PawnIsolated;
        if ((bitboard->passedPawnMask[BLACK][sq] & bitboard->pieces[PIECE_WP]) == 0)
            score -= PawnPassed[7 - rankOf(sq)];
    }

    U64 whitePawns = bitboard->pieces[PIECE_WP];
    U64 blackPawns = bitboard->pieces[PIECE_BP];
    for (int file = 0; file < 8; file++)
    {
        int whiteCount = __builtin_popcountll(whitePawns & bitboard->fileMasks[file]);
        int blackCount = __builtin_popcountll(blackPawns & bitboard->fileMasks[file]);
        if (whiteCount > 1) score += whiteCount * DoublePawnPenality;
        if (blackCount > 1) score -= blackCount * DoublePawnPenality;
    }

    entry.key = board->pawnKey;
    entry.score = score;
    return score;
}


int kingSafety(int kingSq, int color)
{
    // UNCHANGED from your current file EXCEPT the minor-piece section
    // at the bottom is deleted entirely — that logic now lives inline
    // in the knight/bishop loops above (see evalPosition()).
    if (kingSq >= 64)
        return 0;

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

    if (pawnShieldMask)
    {
        missingPawn = (~pawnBitboard) & pawnShieldMask;

        score += __builtin_popcountll(missingPawn) * brokenPawnShieldPenalty;
        while (missingPawn)
        {
            sq = __builtin_ctzll(missingPawn);
            if ((pawnBitboard & bitboard->fileMasks[fileOf(sq)]) == 0)
            {
                score += exposedKingPenalty;
            }
            missingPawn &= missingPawn - 1;
        }

        while (pawnStorm)
        {
            sq = __builtin_ctzll(pawnStorm);
            score += pawnStormPenalty[color][rankOf(sq)];
            pawnStorm &= pawnStorm - 1;
        }
    }

    return score;
}
