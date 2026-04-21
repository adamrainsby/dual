require "./spec_helper"

describe Dual do
  describe Dual::Number do
    it "adds two dual numbers" do
      result = Dual::Number.new(2.0, 3.0) + Dual::Number.new(5.0, 7.0)

      result.real.should eq(7.0)
      result.dual.should eq(10.0)
    end

    it "subtracts two dual numbers" do
      result = Dual::Number.new(5.0, 7.0) - Dual::Number.new(2.0, 3.0)

      result.real.should eq(3.0)
      result.dual.should eq(4.0)
    end

    it "multiplies two dual numbers" do
      result = Dual::Number.new(3.0, 4.0) * Dual::Number.new(2.0, 5.0)

      result.real.should eq(6.0)
      result.dual.should eq(23.0)
    end

    it "supports integer addition on the left-hand side" do
      result = 2 + Dual::Number.new(5.0, 7.0)

      result.real.should eq(7.0)
      result.dual.should eq(7.0)
    end

    it "supports integer multiplication on the left-hand side" do
      result = 2 * Dual::Number.new(5.0, 7.0)

      result.real.should eq(10.0)
      result.dual.should eq(14.0)
    end

    it "applies the power rule to the dual component" do
      result = Dual::Number.new(3.0, 4.0) ** 2.0

      result.real.should eq(9.0)
      result.dual.should eq(24.0)
    end
  end
end
