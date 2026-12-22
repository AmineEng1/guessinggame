README.md: FORCE guessinggame.sh makefile
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project information" >> README.md
	@echo "" >> README.md
	@echo "- **Date and time make was run:** $$(date)" >> README.md
	@echo "- **Lines of code in guessinggame.sh:** $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "" >> README.md
	@echo "A Bash program that asks the user to guess the number of files in the current directory." >> README.md
	@echo "It provides hints when the guess is too high or too low and congratulates the user when the guess is correct." >> README.md

.PHONY: FORCE clean
FORCE:

clean:
	rm -f README.md
