README.md: guessinggame.sh
	echo "# The Guessing Game Project" > README.md
	echo "" >> README.md
	echo "## Date and Time" >> README.md
	date >> README.md
	echo "" >> README.md
	echo "## Number of lines in guessinggame.sh" >> README.md
	wc -l < guessinggame.sh >> README.md
	echo "" >> README.md
	echo "This README.md was generated automatically by running 'make'." >> README.md

.PHONY: clean
clean:
	rm -f README.md