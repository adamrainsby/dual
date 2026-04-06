require "./spec_helper"

describe Dual do
  describe "addition" do
    it "adds two dual numbers" do
      result = Dual::Number.new(1.0, 2.0) + Dual::Number.new(3.0, 4.0)
      result.real.should eq(4.0)
      result.dual.should eq(6.0)
    end

    it "adds an Int32 to a dual number" do
      result = 1 + Dual::Number.new(3.0, 4.0)
      result.real.should eq(4.0)
      result.dual.should eq(4.0)
    end
  end

  describe "subtraction" do
    it "subtracts two dual numbers" do
      result = Dual::Number.new(3.0, 4.0) - Dual::Number.new(1.0, 2.0)
      result.real.should eq(2.0)
      result.dual.should eq(2.0)
    end
  end

  describe "multiplication" do
    it "multiplies two dual numbers" do
      result = Dual::Number.new(1.0, 2.0) * Dual::Number.new(3.0, 4.0)
      result.real.should eq(3.0)
      result.dual.should eq(10.0)
    end

    it "multiplies an Int32 by a dual number" do
      result = 3 * Dual::Number.new(2.0, 1.0)
      result.real.should eq(6.0)
      result.dual.should eq(3.0)
    end
  end

  describe "division" do
    it "divides two dual numbers" do
      result = Dual::Number.new(4.0, 2.0) / Dual::Number.new(2.0, 1.0)
      result.real.should eq(2.0)
      result.dual.should eq(0.0)
    end

    it "computes the derivative of 1/x at x=2" do
      # f(x) = 1/x => f'(x) = -1/x^2 => f'(2) = -0.25
      result = Dual::Number.new(1.0, 0.0) / Dual::Number.new(2.0, 1.0)
      result.real.should eq(0.5)
      result.dual.should eq(-0.25)
    end
  end

  describe "exponentiation" do
    it "raises a dual number to a power" do
      result = Dual::Number.new(3.0, 1.0) ** 2.0
      result.real.should eq(9.0)
      result.dual.should eq(6.0)
    end

    it "applies the chain rule correctly" do
      # f(x) = x^2 with dual=2 => dual part = 2 * x * 2 = 12 at x=3
      result = Dual::Number.new(3.0, 2.0) ** 2.0
      result.real.should eq(9.0)
      result.dual.should eq(12.0)
    end
  end

  describe "automatic differentiation" do
    it "computes the derivative of x^2 at x=3" do
      # f(x) = x^2 => f'(x) = 2x => f'(3) = 6
      x = Dual::Number.new(3.0, 1.0)
      result = x ** 2.0
      result.real.should eq(9.0)
      result.dual.should eq(6.0)
    end

    it "computes the derivative of x^3 at x=2" do
      # f(x) = x^3 => f'(x) = 3x^2 => f'(2) = 12
      x = Dual::Number.new(2.0, 1.0)
      result = x ** 3.0
      result.real.should eq(8.0)
      result.dual.should eq(12.0)
    end

    it "computes the derivative of 2x^2 + 3x + 1 at x=4" do
      # f(x) = 2x^2 + 3x + 1 => f'(x) = 4x + 3 => f'(4) = 19
      x = Dual::Number.new(4.0, 1.0)
      result = 2 * (x ** 2.0) + 3 * x + Dual::Number.new(1.0, 0.0)
      result.real.should eq(45.0)
      result.dual.should eq(19.0)
    end
  end
end
