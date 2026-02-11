# frozen_string_literal: true

require './lib/game'

describe Game do
  describe '#change_turn' do
    it 'alternates the player after a move' do
      game = Game.new
      game.change_turn

      expect(game.player_index).to eql(1)
    end
  end

  describe '#start' do
    it 'plays a normal game' do
      input = StringIO.new("0\n1\n0\n1\n0\n1\n0\n")
      output = StringIO.new

      game = Game.new(input: input, output: output)
      game_exit = game.start

      expect(game_exit).to eql(:end)
    end
  end
end
