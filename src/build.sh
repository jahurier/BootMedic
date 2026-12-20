#!/bin/bash
# Start in an empty workspace containing the src/ folder. Docker with amd64 support required.
set -euo pipefail
test -e src/medic.py
if [ -e BootMedic.iso ]; then echo 'Move BootMedic.iso aside before rebuilding.'; exit 1; fi
curl -fLsS --retry 2 https://codeload.github.com/ggml-org/llama.cpp/tar.gz/refs/tags/b5046 -o llama.tar.gz
curl -fLsS --retry 2 https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf -o model.gguf
echo '694c69e7975a5950797e068d896c1fbafc45269c03164a64ae49754273eb5e4d  llama.tar.gz
6a1a2eb6d15622bf3c96857206351ba97e1af16c30d7a74ee38970e434e9407e  model.gguf' | shasum -a 256 -c -
docker run --rm -v "$PWD:/work" python:3.12-slim-trixie sh -ec 'sh /work/src/cross.sh; sh /work/src/engine.sh; sh /work/src/portable.sh'
docker run --rm --platform linux/amd64 -v "$PWD:/work" debian:trixie-slim bash -ec 'bash /work/src/prepare.sh; bash /work/src/base.sh; bash /work/src/pack.sh full'
shasum -a 256 BootMedic.iso >BootMedic.iso.sha256
