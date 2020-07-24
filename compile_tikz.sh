#!/bin/bash

pdflatex cube.tex
convert -density 300 cube.pdf -quality 90 cube.png

pdflatex cube_part2.tex
convert -density 300 cube_part2.pdf -quality 90 cube_part2.png

pdflatex cube_part4.tex
convert -density 300 cube_part4.pdf -quality 90 cube_part4.png

