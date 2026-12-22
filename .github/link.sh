#!/bin/bash
# puts the built @volar/* packages of a volar.js checkout ($2) into node_modules of a language-tools checkout ($1), as published: .js, .d.ts, package.json
for d in $1/node_modules/.pnpm/@volar+*; do for p in $d/node_modules/@volar/*; do n=$(basename $p); case $d in */@volar+$n@*)
[ -d $2/packages/$n ] && { rm -rf $p; mkdir $p; (cd $2/packages/$n && find . -path ./node_modules -prune -o -path ./tests -prune -o \( -name '*.js' -o -name '*.d.ts' -o -name package.json -o -name '*.json' \) -type f -print | tar cf - -T -) | tar xf - -C $p; }
;; esac; done; done
