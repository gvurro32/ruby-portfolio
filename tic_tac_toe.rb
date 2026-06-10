
class Board
  def initialize
    @grid = [["1", "2", "3"],
             ["4", "5", "6"],
             ["7", "8", "9"]]
  end

  def display
    @grid.each do |row|
      puts row.join(" | ")
      puts "---------"
    end
  end

  def make_move(position, marker)
    row = (position - 1) / 3
    col = (position - 1) % 3
    if @grid[row][col] == marker || !["1","2","3","4","5","6","7","8","9"].include?(@grid[row][col])
      puts "That spot is already taken, try again!"
      return false
    end
    @grid[row][col] = marker
    true
  end

  def full?
    @grid.all? { |row| row.all? { |cell| cell == "X" || cell == "O" } }
  end

  def winner?(marker)
    @grid.any? { |row| row.all? { |cell| cell == marker } } ||
    (0..2).any? { |col| @grid.all? { |row| row[col] == marker } } ||
    (@grid[0][0] == marker && @grid[1][1] == marker && @grid[2][2] == marker) ||
    (@grid[0][2] == marker && @grid[1][1] == marker && @grid[2][0] == marker)
  end
end

class Player
  attr_reader :name, :marker

  def initialize(name, marker)
    @name = name
    @marker = marker
  end
end

class Game
  def initialize
    @board = Board.new
    @player1 = Player.new("Player 1", "X")
    @player2 = Player.new("Player 2", "O")
    @current_player = @player1
  end

  def switch_player
    @current_player = @current_player == @player1 ? @player2 : @player1
  end

  def take_turn
    @board.display
    loop do
      puts "#{@current_player.name}, enter a position (1-9):"
      position = gets.chomp.to_i
      break if @board.make_move(position, @current_player.marker)
    end
  end

  def play
    loop do
      take_turn
      if @board.winner?(@current_player.marker)
        @board.display
        puts "#{@current_player.name} wins!"
        break
      elsif @board.full?
        @board.display
        puts "It's a draw!"
        break
      end
      switch_player
    end
  end
end

Game.new.play