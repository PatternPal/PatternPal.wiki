rm -rf output
mkdir output
mkdir output/temp

find ./ -maxdepth 1 -iname "[!_]*.md" -type f -exec sh -c 'pandoc -f gfm -t gfm "${0}" --lua-filter ./pandoc/include_filename.lua -o "./output/temp/$(basename ${0%.html})"' {} \;

cd output/temp/ || exit

pandoc *.md -f gfm -t pdf -o ../wiki.pdf --toc --lua-filter ../../pandoc/filter.lua