git pull

pandoc --from=gfm -s .\export_notice._hidden .\Home.md ".\1.-Quick-Start.md" ".\2.-Advanced-Topics.md" ".\3.-FAQ.md" ".\4.-Benchmarks.md" ".\5.-Code-Reference.md" --pdf-engine=lualatex  -V "mainfont:Segoe UI" -V "monofont:Consolas" -V "geometry:margin=1in" -o Manual.pdf

.\Manual.pdf 
