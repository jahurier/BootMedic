set -eu
cd /tmp/llama
sed -i '/list(APPEND ARCH_FLAGS -msse4.2)/d; /list(APPEND ARCH_DEFINITIONS GGML_SSE42)/d' ggml/src/ggml-cpu/CMakeLists.txt
cmake --build build --target llama-simple -j4
x86_64-linux-gnu-strip build/bin/llama-simple -o /work/portable
