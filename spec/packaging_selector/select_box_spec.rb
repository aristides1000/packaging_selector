# frozen_string_literal: true

require 'spec_helper'

RSpec.describe PackagingSelector, '.select_box' do
  include_context 'with shipping box catalog'

  it 'picks the smallest box that fits all item dimensions' do
    chosen = described_class.select_box(boxes: boxes, item: { length_cm: 20, width_cm: 15, height_cm: 10 })

    expect(chosen[:code]).to eq('SMALL')
  end

  it 'returns nil when no box can contain the item' do
    expect(described_class.select_box(boxes: boxes, item: { length_cm: 90, width_cm: 10, height_cm: 10 })).to be_nil
  end
end
