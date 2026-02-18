# frozen_string_literal: true

require_relative "../lib/models/dog"
require_relative "../lib/models/cat"
require_relative "../lib/services/shelter"
require_relative "../lib/services/adoption_service"

module Tests
  class TestShelter
    def self.run
      test_add_animal
      test_find_by_name
      test_capacity
      test_adoption
      puts "All shelter tests passed!"
    end

    def self.test_add_animal
      shelter = Services::Shelter.new("Happy Paws", 10)
      dog = Models::Dog.new("Rex", 3, "Labrador")
      shelter.add_animal(dog)
      assert_equal(1, shelter.animals.size, "animal count after add")
    end

    def self.test_find_by_name
      shelter = Services::Shelter.new("Happy Paws", 10)
      dog = Models::Dog.new("Rex", 3, "Labrador")
      cat = Models::Cat.new("Whiskers", 5)
      shelter.add_animal(dog)
      shelter.add_animal(cat)

      found = shelter.find_by_name("Whiskers")
      assert_equal("Whiskers", found.name, "find by name")
    end

    def self.test_capacity
      shelter = Services::Shelter.new("Tiny Shelter", 2)
      shelter.add_animal(Models::Dog.new("A", 1, "Mix"))
      shelter.add_animal(Models::Cat.new("B", 2))
      assert_equal(true, shelter.full?, "shelter full")
      assert_equal(0, shelter.available_spots, "available spots")
    end

    def self.test_adoption
      shelter = Services::Shelter.new("Happy Paws", 10)
      dog = Models::Dog.new("Rex", 3, "Labrador")
      shelter.add_animal(dog)

      service = Services::AdoptionService.new(shelter)
      record = service.adopt("Rex", "Alice")

      assert_equal("Alice", record.adopter_name, "adopter name")
      assert_equal("Rex", record.animal.name, "adopted animal")
      assert_equal(0, shelter.animals.size, "shelter empty after adoption")
      assert_equal(1, service.adoption_count, "adoption count")
    end

    def self.assert_equal(expected, actual, label)
      unless expected == actual
        raise "FAIL [#{label}]: expected #{expected.inspect}, got #{actual.inspect}"
      end
    end
  end
end

Tests::TestShelter.run
