class Player
  attr_reader :name, :marker

  def initialize(name, marker)
    @name = name
    @marker = marker
  end
end

class Board
  WINNING_COMBOS = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8], # Rows
    [0, 3, 6], [1, 4, 7], [2, 5, 8], # Columns
    [0, 4, 8], [2, 4, 6]             # Diagonals
  ]

  def initialize
    # Create an array [1, 2, 3, ..., 9] to make selection easy for users
    @grid = (1..9).to_a
  end

  def display
    puts ""
    puts " #{@grid[0]} | #{@grid[1]} | #{@grid[2]} "
    puts "---+---+---"
    puts " #{@grid[3]} | #{@grid[4]} | #{@grid[5]} "
    puts "---+---+---"
    puts " #{@grid[6]} | #{@grid[7]} | #{@grid[8]} "
    puts ""
  end

  def update_cell(position, marker)
    # Subtract 1 because array index starts at 0, but users type 1-9
    @grid[position - 1] = marker
  end

  def valid_move?(position)
    # Check if the number is between 1-9 AND the cell hasn't been taken by X or O
    position.between?(1, 9) && @grid[position - 1].is_a?(Integer)
  end

  def full?
    @grid.all? { |cell| cell.is_a?(String) }
  end

  def check_winner
    WINNING_COMBOS.each do |combo|
      # combo is usually something like [0, 1, 2]
      # We check if grid[0] == grid[1] AND grid[1] == grid[2]
      if @grid[combo[0]] == @grid[combo[1]] && @grid[combo[1]] == @grid[combo[2]]
        return @grid[combo[0]] # Returns "X" or "O"
      end
    end
    nil
  end
end

class Game
  def initialize
    @board = Board.new
    @player1 = Player.new("Player 1", "X")
    @player2 = Player.new("Player 2", "O")
    @current_player = @player1
  end

  def play
    puts "Welcome to Tic-Tac-Toe!"
    @board.display

    loop do
      take_turn
      break if game_over?
      switch_player
    end
  end

  private

  def take_turn
    puts "#{@current_player.name} (#{@current_player.marker}), choose a position (1-9):"
    selection = gets.chomp.to_i

    if @board.valid_move?(selection)
      @board.update_cell(selection, @current_player.marker)
      @board.display
    else
      puts "Invalid move! Please try again."
      take_turn # Recursive call until valid input is given
    end
  end

  def switch_player
    @current_player = @current_player == @player1 ? @player2 : @player1
  end

  def game_over?
    winner = @board.check_winner
    if winner
      puts "Congratulations! #{@current_player.name} wins!"
      return true
    elsif @board.full?
      puts "It's a draw!"
      return true
    end
    false
  end
end

# --- Start the Game ---
game = Game.new
game.play
