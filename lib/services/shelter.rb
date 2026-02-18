# frozen_string_literal: true

require_relative "../concerns/serializable"

module Services
  class Shelter
    include Concerns::Serializable

    attr_reader :name, :capacity, :animals

    def initialize(name, capacity)
      @name = name
      @capacity = capacity
      @animals = []
    end

    def add_animal(animal)
      if full?
        raise "Shelter is at capacity (#{capacity})"
      end

      @animals << animal
      animal
    end

    def remove_animal(animal_name)
      index = @animals.index { |a| a.name == animal_name }
      raise "Animal '#{animal_name}' not found" unless index

      @animals.delete_at(index)
    end

    def find_by_name(name)
      @animals.find { |a| a.name == name }
    end

    def find_by_species(species)
      @animals.select { |a| a.species == species }
    end

    def full?
      @animals.size >= @capacity
    end

    def available_spots
      @capacity - @animals.size
    end

    def oldest_animal
      @animals.max_by(&:age)
    end

    def youngest_animal
      @animals.min_by(&:age)
    end

    def summary
      "#{name}: #{@animals.size}/#{capacity} animals"
    end
  end
end
