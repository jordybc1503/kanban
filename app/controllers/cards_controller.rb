class CardsController < ApplicationController
  before_action :set_card, only: [:destroy, :move]
  def create
    @list = List.find(params[:list_id])
    @card = @list.cards.new(card_params)
    if @card.save
      render json: @card, status: :created
    else
      render json: @card.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @board = @card.list.board
    if @card.destroy
     redirect_to board_path(@board), notice: 'Card was successfully deleted.'
    else
      redirect_to board_path(@board), alert: 'Error deleting card.'
    end
  end

  def move
    @card.update(list_id: params[:to])   # disparará el callback
    head :ok
  end

  private

  def set_card
    @card = Card.find(params[:id])
  end

  def card_params
    params.require(:card).permit(:title, :description, :position)
  end
end
