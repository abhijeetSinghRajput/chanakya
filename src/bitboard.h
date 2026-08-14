// src/bitboard.h  (the stub, NOT your core/bitboard.hpp)
#pragma once
#include <cstdint>
#include "types.h"

namespace Stockfish {
using Bitboard = uint64_t;

inline int popcount(Bitboard b) {
    return __builtin_popcountll(b);
}

inline Square pop_lsb(Bitboard& b) {
    Square s = (Square)__builtin_ctzll(b);
    b &= b - 1;
    return s;
}
}