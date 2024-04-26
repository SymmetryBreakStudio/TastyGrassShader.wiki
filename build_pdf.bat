::git pull

pandoc --from=gfm -s .\export_notice._hidden .\main.md .\Quick-Start.md .\reference.md --pdf-engine=lualatex  -V "mainfont:Segoe UI" -V "monofont:Consolas" -V "geometry:margin=1in" -o Manual.pdf

.\Manual.pdf 

pause > nul