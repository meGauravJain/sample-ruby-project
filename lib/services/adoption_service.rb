# frozen_string_literal: true

require_relative "shelter"

module Services
  class AdoptionService
    attr_reader :shelter, :adoptions

    def initialize(shelter)
      @shelter = shelter
      @adoptions = []
    end

    def adopt(animal_name, adopter_name)
      animal = shelter.find_by_name(animal_name)
      raise "Animal '#{animal_name}' not found in shelter" unless animal

      shelter.remove_animal(animal_name)
      record = AdoptionRecord.new(animal, adopter_name)
      @adoptions << record
      record
    end

    def adoption_count
      @adoptions.size
    end

    def adoptions_by(adopter_name)
      @adoptions.select { |a| a.adopter_name == adopter_name }
    end

    def adopted_animals
      @adoptions.map(&:animal)
    end
  end

  class AdoptionRecord
    attr_reader :animal, :adopter_name, :adopted_at

    def initialize(animal, adopter_name)
      @animal = animal
      @adopter_name = adopter_name
      @adopted_at = Time.now
    end

    def to_s
      "#{adopter_name} adopted #{animal.name} on #{adopted_at.strftime('%Y-%m-%d')}"
    end
  end
end
