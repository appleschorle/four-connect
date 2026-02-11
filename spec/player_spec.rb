# frozen_string_literal: true

require './lib/player'

describe Player do
  describe '#get_move' do
    it 'Converts the players move into a column' do
      player_id = 1
      player = Player.new(player_id)
      input_column = 0
      input = StringIO.new("#{input_column}\n")
      output = StringIO.new

      column = player.get_move(input: input, output: output)

      expect(column).to eql(input_column)
    end

    it 'Queries for a new input until an input in the right range is submitted' do
      player_id = 1
      player = Player.new(player_id)
      input_column = 3
      too_low = - 1
      too_high = BOARD_COLUMN_SIZE + 1
      input = StringIO.new("#{too_low}\n#{too_high}\n#{input_column}\n")
      output = StringIO.new

      column = player.get_move(input: input, output: output)

      expect(column).to eql(input_column)
    end

    it 'Checks for input to be a valid number' do
      player_id = 1
      player = Player.new(player_id)
      input_column = 3
      wrong_input = 'a'
      input = StringIO.new("#{wrong_input}\n#{input_column}\n")
      output = StringIO.new

      column = player.get_move(input: input, output: output)

      expect(column).to eql(input_column)
    end
  end
end
