# frozen_string_literal: true

# Class representing the player actions
class Player
  attr_reader :player_id

  def initialize(player_id)
    @player_id = player_id
  end

  def get_move(input: $stdin, output: $stdout)
    loop do
      output.print "Player #{@player_id}, please select a column to play: "
      player_input = input.gets.chomp
      if player_input.match?(/\A\d+\z/)
        column = player_input.to_i
        return column if column.between?(0, BOARD_COLUMN_SIZE - 1)
      end

      output.puts 'Your input is invalid please try again!'
    end
  end
end
