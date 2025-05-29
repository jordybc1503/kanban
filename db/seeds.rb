# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Seeding database with initial data..."

Board.destroy_all
puts "Creating boards and lists..."

board_data = [
  { name: "Personal", category: "Personal", lists: [
      { name: "To Do", position: 1 },
      { name: "In Progress", position: 2 },
      { name: "Completed", position: 3 },
      { name: "Archived", position: 4 }
    ]
  },
  { name: "Work", category: "Professional", lists: [
      { name: "Backlog", position: 1 },
      { name: "Sprint", position: 2 },
      { name: "Review", position: 3 },
      { name: "Done", position: 4 }
    ]
  },
  { name: "School", category: "Education", lists: [
      { name: "Assignments", position: 1 },
      { name: "In Progress", position: 2 },
      { name: "Submitted", position: 3 },
      { name: "Graded", position: 4 }
    ]
  },
  { name: "Fitness", category: "Health", lists: [
      { name: "Goals", position: 1 },
      { name: "Workouts", position: 2 },
      { name: "Progress", position: 3 },
      { name: "Completed", position: 4 }
    ]
  },
  { name: "Travel", category: "Leisure", lists: [
      { name: "Destinations", position: 1 },
      { name: "Planning", position: 2 },
      { name: "Booked", position: 3 },
      { name: "Visited", position: 4 }
    ]
  }
]

board_data.each do |b|
  board = Board.find_or_create_by!(name: b[:name], category: b[:category])
  b[:lists].each do |list_data|
    board.lists.find_or_create_by!(name: list_data[:name], position: list_data[:position])
  end
end

puts "Seeding complete!"
