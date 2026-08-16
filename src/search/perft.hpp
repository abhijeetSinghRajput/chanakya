// perft.hpp
#pragma once
#include "core/defs.hpp"

U64 perft(int depth);
void perftEvalToCSV(int depth, const std::string& filename);
void perftTest(int depth);
