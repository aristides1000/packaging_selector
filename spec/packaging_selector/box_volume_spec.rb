# frozen_string_literal: true

require 'spec_helper'

RSpec.describe PackagingSelector, '.box_volume' do
  it 'calculates cubic centimeters with BigDecimal' do
    expect(described_class.box_volume(length_cm: 10, width_cm: 20, height_cm: 5)).to eq(BigDecimal('1000'))
  end
end
