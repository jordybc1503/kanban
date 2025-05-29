class Card < ApplicationRecord
  belongs_to :list
  delegate :board, to: :list

  after_create_commit  -> { broadcast_append_to board_stream,
                             target:  "list_#{list_id}_cards",
                             partial: "cards/card", locals: { card: self } }

  after_update_commit :broadcast_changes
  after_destroy_commit -> { broadcast_remove_to board_stream, target:  "card_#{id}" }

  private

  def board_stream = "board_#{board.id}"

  # cuando cambia de lista actualiza DOS destinos:
  def broadcast_changes
    if saved_change_to_list_id?
      old_list, new_list = saved_change_to_list_id

      # 💨 quitar de la lista antigua
      broadcast_remove_to board_stream, target: "card_#{id}", previous_changes: nil

      # 🚀 añadir a la nueva
      broadcast_append_to board_stream,
        target:  "list_#{new_list}_cards",
        partial: "cards/card",
        locals:  { card: self }
    else
      # título/descripción cambiados → reemplazar tarjeta
      broadcast_replace_to board_stream, target: "card_#{id}", partial: "cards/card", locals: { card: self }
    end
  end
end
