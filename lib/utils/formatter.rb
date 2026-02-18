# frozen_string_literal: true

module Utils
  module Formatter
    def self.table(headers, rows)
      widths = headers.map.with_index do |h, i|
        values = rows.map { |r| r[i].to_s.length }
        [h.to_s.length, *values].max
      end

      separator = widths.map { |w| "-" * (w + 2) }.join("+")
      header_line = headers.map.with_index { |h, i| " %-#{widths[i]}s " % h }.join("|")

      lines = [header_line, separator]
      rows.each do |row|
        lines << row.map.with_index { |c, i| " %-#{widths[i]}s " % c }.join("|")
      end

      lines.join("\n")
    end

    def self.banner(text, char: "=")
      border = char * (text.length + 4)
      "#{border}\n#{char} #{text} #{char}\n#{border}"
    end
  end
end
