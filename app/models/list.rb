class List < ApplicationRecord
  belongs_to :board
  has_many :cards, -> { order(:position)}, dependent: :destroy

  def previous
    board.lists.where("position < ?", position).order(:position).last
  end

  def next
    board.lists.where("position > ?", position).order(:position).first
  end
end
