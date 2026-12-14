# frozen_string_literal: true

require 'bigdecimal'

# Selects the smallest shipping box that fits item dimensions.
module PackagingSelector
  def self.box_volume(box)
    BigDecimal(box.fetch(:length_cm).to_s) *
      BigDecimal(box.fetch(:width_cm).to_s) *
      BigDecimal(box.fetch(:height_cm).to_s)
  end

  def self.select_box(boxes:, item:)
    fitting = boxes.select do |box|
      box.fetch(:length_cm) >= item.fetch(:length_cm) &&
        box.fetch(:width_cm) >= item.fetch(:width_cm) &&
        box.fetch(:height_cm) >= item.fetch(:height_cm)
    end
    fitting.min_by { |box| box_volume(box) }
  end
end
