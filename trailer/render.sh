#!/bin/sh
# Renders the trailer to out/trailer.mp4 and the graphic to out/poster.png and .jpg.
#   ./render.sh          every frame
#   ./render.sh 6        every 6th frame, for a quick look
set -e
cd "$(dirname "$0")"
step=${1:-1}
last=2520
for f in data app view library; do cp "../$f.blood" .; done
blood build --release -o out/trailer
rm -rf out/title-*.png out/app out/film
mkdir -p out/app out/film
pass() { seq 0 60 $((last - 1)) | xargs -P 12 -I{} sh -c './out/trailer '"$1"' out {} $(({} + 60)) '"$step"; }
pass app
pass film
if [ "$step" = 1 ]; then
    ./out/trailer sound out/sound.wav
    ./out/trailer poster out
    ffmpeg -v error -y -i out/poster.png -q:v 2 out/poster.jpg
    ffmpeg -v error -y -framerate 60 -i out/film/%05d.png -i out/sound.wav \
        -c:v libx264 -preset slow -crf 17 -pix_fmt yuv420p -colorspace bt709 -color_primaries bt709 -color_trc bt709 -vf scale=out_color_matrix=bt709:out_range=tv \
        -c:a aac -b:a 256k -shortest -movflags +faststart out/trailer.mp4
fi
