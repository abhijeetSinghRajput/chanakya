CXX = g++

# Only apply the x86-64-v3 baseline on x86 targets; ARM (Apple Silicon, etc.)
# doesn't use -march=x86-64-v3 and doesn't need it — Clang/GCC already
# target the correct native ISA on ARM without this flag.
#
# IMPORTANT: -march=x86-64-v3 enables AVX2 at the ISA level, but the NNUE
# code under src/nnue/ gates its SIMD code paths on the Stockfish-style
# USE_AVX2 / USE_AVX512 / USE_SSE2 / USE_NEON macros, which are NOT set
# automatically by -march. Without one of these defined, nnue_feature_transformer.h
# and nnue_accumulator.cpp silently fall back to scalar loops (~10-20x slower
# eval), even though the binary is built for an AVX2-capable CPU.
ARCH := $(shell uname -m)
ifeq ($(filter $(ARCH),x86_64 amd64),$(ARCH))
    MARCH_FLAG = -march=x86-64-v3
    SIMD_FLAG  = -DUSE_SSE2 -DUSE_SSSE3 -DUSE_SSE41 -DUSE_AVX2
else
    MARCH_FLAG =
    SIMD_FLAG  = -DUSE_NEON
endif

CXXFLAGS = -std=c++17 -Wall -Wextra -O3 $(MARCH_FLAG) $(SIMD_FLAG) -flto=auto -DNDEBUG -Isrc -pthread
EXEC = chanakya
BUILD_DIR = build

SRCS = $(shell find src -name '*.cpp')
OBJS = $(patsubst src/%.cpp,$(BUILD_DIR)/%.o,$(SRCS))
DEPS = $(OBJS:.o=.d)

all: $(EXEC)

$(EXEC): $(OBJS)
	$(CXX) $(CXXFLAGS) -static -o $@ $^

$(BUILD_DIR)/%.o: src/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -MMD -MP -c $< -o $@

-include $(DEPS)

clean:
	rm -rf $(BUILD_DIR) $(EXEC)

.PHONY: all clean

# make -j8 CXXFLAGS="-std=c++17 -O3 -DNDEBUG -DUSE_AVX2 -flto -march=x86-64-v3 -mtune=native -ffunction-sections -fdata-sections -Isrc -pthread -Wall -Wextra" LDFLAGS="-flto -Wl,--gc-sections -Wl,--no-keep-memory -Wl,--reduce-memory-overheads"
# make -j8 CXXFLAGS="-std=c++17 -O3 -flto -march=x86-64-v3 -mtune=native -ffunction-sections -fdata-sections -Isrc -pthread -Wall -Wextra" LDFLAGS="-flto -Wl,--gc-sections -Wl,--no-keep-memory -Wl,--reduce-memory-overheads"