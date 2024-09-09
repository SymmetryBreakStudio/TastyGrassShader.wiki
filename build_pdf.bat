::git pull

pandoc --from=gfm -s .\export_notice._hidden .\Home.md ".\1.-Quick-Start.md" ".\2.-FAQ.md" ".\3.-Code-Reference.md" --pdf-engine=lualatex  -V "mainfont:Segoe UI" -V "monofont:Consolas" -V "geometry:margin=1in" -o Manual.pdf

.\Manual.pdf 

pause > nul