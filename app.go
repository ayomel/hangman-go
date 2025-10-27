package main

import (
	"fmt"
	"math/rand"
	"strings"
)

func main() {
	words := []string{
		"apple", "banana", "cherry", "mango", "grape", "peach", "orange", "kiwi", "plum", "pear",
		"strawberry", "blueberry", "raspberry", "melon", "papaya", "pineapple", "fig", "apricot",
		"coconut", "lime", "lemon", "pomegranate", "dragonfruit", "guava", "lychee", "blackberry",
		"cranberry", "passionfruit", "tangerine", "nectarine", "cantaloupe", "watermelon", "persimmon",
		"date", "olive", "currant", "kumquat", "starfruit", "jackfruit", "mulberry", "avocado",
	}

	word := words[rand.Intn(len(words))]
	lives := 2 * len(word)

	blanks := []string{}

	for range word {
		blanks = append(blanks, "_")
	}

	fmt.Println(word)

	for {
		fmt.Println("Lives: %d, word: %s, letter", lives, strings.Join(blanks, ""))

		var input string
		fmt.Scanln(&input)
		input = strings.ToLower(input)

		for _, inputLetter := range input {
			correctGuess := false
			for i, wordLetter := range word {
				if inputLetter == wordLetter {
					blanks[i] = string(inputLetter)
					correctGuess = true
				}
			}
			if !correctGuess {
				lives--
			}
		}

		if lives <= 0 {
			fmt.Println("You have 0 lives left, Word: %s - sorry, you lost! \n", word)
			break
		}

		if word == strings.Join(blanks, "") {
			fmt.Println("You have %d lives left, Word: %s, you won, congrats! \n", lives, word)
			break
		}
	}

	fmt.Println(blanks, lives)
}
