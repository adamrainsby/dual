require "./spec_helper"

describe Dual::Number do
  describe "+" do
    it "adds two dual numbers" do
      a = Dual::Number.new(1.0, 2.0)
      b = Dual::Number.new(3.0, 4.0)
      result = a + b
      result.real.should eq(4.0)
      result.dual.should eq(6.0)
    end

    it "supports Int32 + Dual::Number" do
      a = Dual::Number.new(3.0, 1.0)
      result = 2 + a
      result.real.should eq(5.0)
      result.dual.should eq(1.0)
    end
  end

  describe "-" do
    it "subtracts two dual numbers" do
      a = Dual::Number.new(5.0, 6.0)
      b = Dual::Number.new(3.0, 2.0)
      result = a - b
      result.real.should eq(2.0)
      result.dual.should eq(4.0)
    end
  end

  describe "*" do
    it "multiplies two dual numbers" do
      a = Dual::Number.new(2.0, 3.0)
      b = Dual::Number.new(4.0, 5.0)
      result = a * b
      result.real.should eq(8.0)
      result.dual.should eq(22.0)
    end

    it "supports Int32 * Dual::Number" do
      a = Dual::Number.new(3.0, 1.0)
      result = 2 * a
      result.real.should eq(6.0)
      result.dual.should eq(2.0)
    end
  end

  describe "/" do
    it "divides two dual numbers" do
      a = Dual::Number.new(4.0, 6.0)
      b = Dual::Number.new(2.0, 1.0)
      result = a / b
      result.real.should eq(2.0)
      result.dual.should eq(2.0)
    end

    it "computes derivative of 1/x at x=2" do
      x = Dual::Number.new(2.0, 1.0)
      one = Dual::Number.new(1.0, 0.0)
      result = one / x
      result.real.should eq(0.5)
      result.dual.should eq(-0.25)
    end
  end

  describe "**" do
    it "raises a dual number to a power" do
      a = Dual::Number.new(3.0, 1.0)
      result = a ** 2.0
      result.real.should eq(9.0)
      result.dual.should eq(6.0)
    end

    it "propagates the dual component correctly" do
      a = Dual::Number.new(2.0, 3.0)
      result = a ** 2.0
      result.real.should eq(4.0)
      result.dual.should eq(12.0)
    end
  end

  describe "automatic differentiation" do
    it "computes derivative of x^2 at x=3" do
      x = Dual::Number.new(3.0, 1.0)
      result = x * x
      result.real.should eq(9.0)
      result.dual.should eq(6.0)
    end

    it "computes derivative of x^3 at x=2 using **" do
      x = Dual::Number.new(2.0, 1.0)
      result = x ** 3.0
      result.real.should eq(8.0)
      result.dual.should eq(12.0)
    end

    it "computes derivative of 2x^2 + 3x + 1 at x=4" do
      x = Dual::Number.new(4.0, 1.0)
      two = Dual::Number.new(2.0, 0.0)
      three = Dual::Number.new(3.0, 0.0)
      one = Dual::Number.new(1.0, 0.0)
      result = two * (x ** 2.0) + three * x + one
      result.real.should eq(45.0)
      result.dual.should eq(19.0)
    end
  end
end
