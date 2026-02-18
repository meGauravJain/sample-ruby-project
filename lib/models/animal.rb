# frozen_string_literal: true

module Models
  class Animal
    attr_reader :name, :age, :species

    def initialize(name, age, species)
      @name = name
      @age = age
      @species = species
    end

    def speak
      raise NotImplementedError, "#{self.class} must implement #speak"
    end

    def to_s
      "#{name} (#{species}, age: #{age})"
    end

    def <=>(other)
      age <=> other.age
    end
  end
end
