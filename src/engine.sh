set -eu
cd /tmp/llama
sed -i '/\/\/ print the prompt token-by-token/,/\/\/ prepare a batch for the prompt/d; /ctx_params.no_perf = false;/a\    ctx_params.n_threads = 4; ctx_params.n_threads_batch = 4;' examples/simple/simple.cpp
cmake --build build --target llama-simple -j4
x86_64-linux-gnu-strip build/bin/llama-simple -o /work/llama-simple
