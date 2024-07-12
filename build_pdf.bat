::git pull

pandoc --from=gfm -s .\export_notice._hidden .\Home.md .\Quick-Start.md .\FAQ.md .\Code-Reference.md --pdf-engine=lualatex  -V "mainfont:Segoe UI" -V "monofont:Consolas" -V "geometry:margin=1in" -o Manual.pdf

.\Manual.pdf 

pause > nul