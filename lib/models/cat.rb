# frozen_string_literal: true

require_relative "animal"

module Models
  class Cat < Animal
    attr_reader :indoor

    def initialize(name, age, indoor: true)
      super(name, age, "Felis catus")
      @indoor = indoor
    end

    def speak
      "Meow!"
    end

    def indoor?
      @indoor
    end

    def to_s
      status = indoor? ? "indoor" : "outdoor"
      "#{super} (#{status})"
    end
  end
end
