#!/usr/bin/bash
if [ ! -d "./build" ]; then
    mkdir build
fi

if [ ! -f "./generated/.done" ]; then
    cd generated
    ./generate_wl.sh
    touch .done
    cd -
fi

cd build
cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON ..
make
./GuiApp
