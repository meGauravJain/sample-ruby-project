# frozen_string_literal: true

module Concerns
  module Serializable
    def to_hash
      instance_variables.each_with_object({}) do |var, hash|
        key = var.to_s.delete("@").to_sym
        hash[key] = instance_variable_get(var)
      end
    end

    def to_json_string
      pairs = to_hash.map { |k, v| "\"#{k}\": \"#{v}\"" }
      "{ #{pairs.join(', ')} }"
    end
  end
end
