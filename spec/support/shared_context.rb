# frozen_string_literal: true

RSpec.shared_context 'with shipping box catalog' do
  let(:boxes) do
    [
      { code: 'LARGE', length_cm: 60, width_cm: 50, height_cm: 40 },
      { code: 'SMALL', length_cm: 25, width_cm: 20, height_cm: 15 }
    ]
  end
end
