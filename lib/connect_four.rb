# frozen_string_literal: true

BOARD_ROW_SIZE = 6
BOARD_COLUMN_SIZE = 7

def consecutive?(array, count = 4)
  array.chunk(&:itself).any? { |value, group| !value.zero? and group.size >= count }
end

# Class representing the connect four board
class ConnectFour
  attr_reader :board

  def initialize
    @board = Array.new(BOARD_ROW_SIZE) { Array.new(BOARD_COLUMN_SIZE, 0) }
  end

  def unplayable?(column)
    return :full_board if @board[0].all?(&:nonzero?)

    :full_column unless @board[0][column].zero?
  end

  def play(column, player_id)
    reason = unplayable?(column)
    return reason unless reason.nil?

    row = BOARD_ROW_SIZE - 1

    until row.negative?
      if @board[row][column].zero?
        @board[row][column] = player_id
        return :valid
      end

      row -= 1
    end
  end

  def game_ended?
    check_horizontal || check_vertical || check_diagonals
  end

  def check_horizontal
    @board.any? { |row| consecutive?(row) }
  end

  def check_vertical
    @board.transpose.any? { |column| consecutive?(column) }
  end

  def check_diagonals
    check_diagonal_up || check_diagonal_down
  end

  def check_diagonal_up
    (3...BOARD_ROW_SIZE).any? do |row|
      (0...BOARD_COLUMN_SIZE - 3).any? do |col|
        diagonal = 4.times.map { |i| @board[row - i][col + i] }
        consecutive?(diagonal)
      end
    end
  end

  def check_diagonal_down
    (0...BOARD_ROW_SIZE - 3).any? do |row|
      (0...BOARD_COLUMN_SIZE - 3).any? do |col|
        diagonal = 4.times.map { |i| @board[row + i][col + i] }
        consecutive?(diagonal)
      end
    end
  end

  # rubocop:disable Metrics/MethodLength
  def print_board(output: $stdout)
    output.puts "\n 0 1 2 3 4 5 6"
    output.puts '---------------'

    @board.each do |row|
      output.print '|'
      row.each do |cell|
        symbol = case cell
                 when 0 then ' '
                 when 1 then "\e[31mX\e[0m"  # Red
                 when 2 then "\e[33mO\e[0m"  # Yellow
                 end
        output.print "#{symbol}|"
      end
      output.puts
    end

    output.puts '---------------'
  end
  # rubocop:enable Metrics/MethodLength
end
