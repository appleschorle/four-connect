# frozen_string_literal: true

require './lib/connect_four'

describe ConnectFour do
  describe '#play' do
    it 'inserts a chip in an empty board' do
      connect_four = ConnectFour.new
      player_id = 1
      connect_four.play(0, player_id)
      board_state = connect_four.board

      expect(board_state[BOARD_ROW_SIZE - 1][0]).to eql(player_id)
    end

    it 'stacks chips on top of each other' do
      connect_four = ConnectFour.new
      player_one = 1
      player_two = 2
      connect_four.play(0, player_one)
      connect_four.play(0, player_two)
      board_state = connect_four.board

      expect(board_state[BOARD_ROW_SIZE - 2][0]).to eql(player_two)
    end

    it 'indicates if the column is full' do
      connect_four = ConnectFour.new
      player_id = 1
      BOARD_ROW_SIZE.times { connect_four.play(0, player_id) }
      move_state = connect_four.play(0, player_id)

      expect(move_state).to eql(:full_column)
    end

    it 'indicates if the board is full' do
      connect_four = ConnectFour.new
      player_id = 1
      (0...BOARD_COLUMN_SIZE).each { |column| BOARD_ROW_SIZE.times { connect_four.play(column, player_id) } }
      move_state = connect_four.play(0, player_id)

      expect(move_state).to eql(:full_board)
    end
  end

  describe '#check_win' do
    it 'recognizes if no one has won' do
      connect_four = ConnectFour.new
      player_one = 1
      player_two = 2

      connect_four.play(0, player_two)
      3.times { connect_four.play(0, player_one) }

      connect_four.play(1, player_one)
      connect_four.play(1, player_two)

      2.times { connect_four.play(2, player_one) }
      connect_four.play(2, player_two)

      game_ended = connect_four.game_ended?

      expect(game_ended).to eql(false)
    end

    it 'returns the winning player in a diagonal' do
      connect_four = ConnectFour.new
      player_one = 1
      player_two = 2

      (0...4).each do |index|
        index.times { connect_four.play(index, player_two) }
        connect_four.play(index, player_one)
      end

      game_ended = connect_four.game_ended?

      expect(game_ended).to eql(true)
    end

    it 'returns the winning player in a column' do
      connect_four = ConnectFour.new
      player_one = 1

      4.times { connect_four.play(0, player_one) }

      game_ended = connect_four.game_ended?

      expect(game_ended).to eql(true)
    end

    it 'returns the winning player in a row' do
      connect_four = ConnectFour.new
      player_one = 1

      (0...4).each do |column|
        connect_four.play(column, player_one)
      end

      game_ended = connect_four.game_ended?

      expect(game_ended).to eql(true)
    end
  end
end
