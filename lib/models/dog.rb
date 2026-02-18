# frozen_string_literal: true

require_relative "animal"

module Models
  class Dog < Animal
    attr_reader :breed

    def initialize(name, age, breed)
      super(name, age, "Canis familiaris")
      @breed = breed
    end

    def speak
      "Woof!"
    end

    def fetch(item)
      "#{name} fetches the #{item}!"
    end

    def to_s
      "#{super} [#{breed}]"
    end
  end
end
