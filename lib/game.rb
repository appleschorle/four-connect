# frozen_string_literal: true

require './lib/player'
require './lib/connect_four'

# Class representing the game
class Game
  attr_reader :player_index

  def initialize(input: $stdin, output: $stdout)
    @players = [Player.new(1), Player.new(2)]
    @connect_four = ConnectFour.new
    @player_index = 0
    @input = input
    @output = output
  end

  def change_turn
    @player_index ^= 1
  end

  def start
    round_number = 1
    until @connect_four.game_ended?
      @output.puts "### Round #{round_number} ###"
      @output.puts
      @connect_four.print_board(output: @output)
      @output.puts

      current_player = @players[@player_index]
      @connect_four.play(current_player.get_move(input: @input, output: @output), current_player.player_id)
      change_turn
      round_number += 1
    end

    @output.puts 'The game has ended!'

    :end
  end
end
