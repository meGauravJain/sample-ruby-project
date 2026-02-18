# frozen_string_literal: true

require_relative "lib/models/dog"
require_relative "lib/models/cat"
require_relative "lib/services/shelter"
require_relative "lib/services/adoption_service"
require_relative "lib/utils/formatter"

# Create a shelter
shelter = Services::Shelter.new("Happy Paws Shelter", 20)

# Add animals
dogs = [
  Models::Dog.new("Rex", 3, "Labrador"),
  Models::Dog.new("Buddy", 5, "Golden Retriever"),
  Models::Dog.new("Max", 1, "Beagle")
]

cats = [
  Models::Cat.new("Whiskers", 4, indoor: true),
  Models::Cat.new("Luna", 2),
  Models::Cat.new("Tiger", 7, indoor: false)
]

(dogs + cats).each { |animal| shelter.add_animal(animal) }

# Display shelter info
puts Utils::Formatter.banner("Shelter Report")
puts
puts shelter.summary
puts

# Build a table of animals
headers = %w[Name Species Age Details]
rows = shelter.animals.map do |a|
  extra = case a
          when Models::Dog then "Breed: #{a.breed}"
          when Models::Cat then a.indoor? ? "Indoor" : "Outdoor"
          else "-"
          end
  [a.name, a.species, a.age, extra]
end

puts Utils::Formatter.table(headers, rows)
puts

# Process adoptions
service = Services::AdoptionService.new(shelter)
service.adopt("Rex", "Alice")
service.adopt("Luna", "Bob")

puts "After adoptions:"
puts shelter.summary
puts
service.adoptions.each { |record| puts record }
