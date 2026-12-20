set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends g++-x86-64-linux-gnu cmake ninja-build make git qemu-system-x86 ovmf seabios cpio zstd
cd /tmp
mkdir -p llama
tar xzf /work/llama.tar.gz -C llama --strip-components=1
cd llama
cmake -S . -B build -G Ninja -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=x86_64 -DCMAKE_CXX_COMPILER=x86_64-linux-gnu-g++ -DCMAKE_C_COMPILER=x86_64-linux-gnu-gcc -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=OFF -DGGML_SSE42=OFF -DGGML_AVX=OFF -DGGML_AVX2=OFF -DGGML_BMI2=OFF -DGGML_FMA=OFF -DGGML_F16C=OFF -DGGML_OPENMP=OFF -DGGML_CCACHE=OFF -DGGML_LLAMAFILE=OFF -DBUILD_SHARED_LIBS=OFF -DLLAMA_CURL=OFF -DLLAMA_BUILD_TESTS=OFF -DLLAMA_BUILD_EXAMPLES=ON
cmake --build build --target llama-simple -j5
x86_64-linux-gnu-strip build/bin/llama-simple -o /work/llama-simple
cp LICENSE /work/src/llama-LICENSE
