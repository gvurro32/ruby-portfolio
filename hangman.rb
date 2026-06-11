
require "yaml"

class Game
  def initialize
    @secret_word = load_word
    @guessed_letters = []
    @incorrect_guesses = 0
    @max_guesses = 6
  end

  def load_word
    dictionary = File.readlines("google-10000-english-no-swears.txt").map(&:chomp)
    dictionary.select { |word| word.length.between?(5, 12) && word.match?(/^[a-z]+$/) }.sample
  end

  def display
    puts "Word: #{@secret_word.chars.map { |letter| @guessed_letters.include?(letter) ? letter : "_" }.join(" ")}"
    puts "Incorrect guesses left: #{@max_guesses - @incorrect_guesses}"
    puts "Guessed letters: #{@guessed_letters.join(", ")}"
  end

  def take_turn
    puts "Enter a letter (or 'save' to save the game):"
    input = gets.chomp.downcase
    if input == "save"
      save_game
    elsif @guessed_letters.include?(input)
      puts "You already guessed that letter!"
    elsif @secret_word.include?(input)
      @guessed_letters << input
      puts "Correct!"
    else
      @guessed_letters << input
      @incorrect_guesses += 1
      puts "Wrong!"
    end
  end

  def win?
    @secret_word.chars.all? { |letter| @guessed_letters.include?(letter) }
  end

  def loss?
    @incorrect_guesses >= @max_guesses
  end

  def save_game
    File.open("saved_game.yaml", "w") { |file| file.write(YAML.dump(self)) }
    puts "Game saved!"
  end

  def self.load_game
    YAML.load(File.read("saved_game.yaml"))
  end

  def play
    loop do
      display
      take_turn
      if win?
        display
        puts "You won! The word was #{@secret_word}!"
        break
      elsif loss?
        display
        puts "You lost! The word was #{@secret_word}!"
        break
      end
    end
  end
end

puts "Enter 'new' to start a new game or 'load' to load a saved game:"
input = gets.chomp.downcase
if input == "load"
  game = Game.load_game
else
  game = Game.new
end
game.play