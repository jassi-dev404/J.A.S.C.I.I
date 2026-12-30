#!/bin/bash
set -e

mkdir -p C_stuff/external frontend/scripts

curl -fsSL https://raw.githubusercontent.com/nothings/stb/master/stb_image.h -o C_stuff/external/stb_image.h
curl -fsSL https://raw.githubusercontent.com/nothings/stb/5c205738c191bcb0abc65c4febfa9bd25ff35234/stb_image_resize2.h -o C_stuff/external/stb_image_resize2.h

git submodule update --init --recursive

cd emsdk
./emsdk install latest
./emsdk activate latest
source ./emsdk_env.sh
cd ../C_stuff

emmake make -j

mv a.out.js ../frontend/scripts
mv a.out.wasm ../frontend/scripts
rm main.c.js.o
rm stb_impl.c.js.o
make clean
cd ..

npm install
cd frontend
npm install ejs
npm install
curl -L https://unpkg.com/@tailwindcss/browser@4 -o scripts/tailwind-browser.js
cd ..
npm install
