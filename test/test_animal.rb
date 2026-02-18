# frozen_string_literal: true

require_relative "../lib/models/dog"
require_relative "../lib/models/cat"

module Tests
  class TestAnimal
    def self.run
      test_dog_creation
      test_cat_creation
      test_dog_speak
      test_cat_speak
      test_dog_fetch
      test_cat_indoor
      puts "All animal tests passed!"
    end

    def self.test_dog_creation
      dog = Models::Dog.new("Rex", 3, "Labrador")
      assert_equal("Rex", dog.name, "dog name")
      assert_equal(3, dog.age, "dog age")
      assert_equal("Labrador", dog.breed, "dog breed")
    end

    def self.test_cat_creation
      cat = Models::Cat.new("Whiskers", 5, indoor: false)
      assert_equal("Whiskers", cat.name, "cat name")
      assert_equal(5, cat.age, "cat age")
      assert_equal(false, cat.indoor?, "cat indoor")
    end

    def self.test_dog_speak
      dog = Models::Dog.new("Buddy", 2, "Poodle")
      assert_equal("Woof!", dog.speak, "dog speak")
    end

    def self.test_cat_speak
      cat = Models::Cat.new("Luna", 4)
      assert_equal("Meow!", cat.speak, "cat speak")
    end

    def self.test_dog_fetch
      dog = Models::Dog.new("Max", 1, "Beagle")
      assert_equal("Max fetches the ball!", dog.fetch("ball"), "dog fetch")
    end

    def self.test_cat_indoor
      indoor_cat = Models::Cat.new("Milo", 3)
      outdoor_cat = Models::Cat.new("Tiger", 6, indoor: false)
      assert_equal(true, indoor_cat.indoor?, "indoor cat")
      assert_equal(false, outdoor_cat.indoor?, "outdoor cat")
    end

    def self.assert_equal(expected, actual, label)
      unless expected == actual
        raise "FAIL [#{label}]: expected #{expected.inspect}, got #{actual.inspect}"
      end
    end
  end
end

Tests::TestAnimal.run
