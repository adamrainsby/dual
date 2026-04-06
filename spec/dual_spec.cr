require "./spec_helper"

describe Dual do
  describe "+" do
    it "adds two dual numbers" do
      a = Dual::Number.new(1.0, 2.0)
      b = Dual::Number.new(3.0, 4.0)
      result = a + b
      result.real.should eq(4.0)
      result.dual.should eq(6.0)
    end

    it "adds an Int32 and a dual number" do
      a = Dual::Number.new(3.0, 4.0)
      result = 1 + a
      result.real.should eq(4.0)
      result.dual.should eq(4.0)
    end
  end

  describe "-" do
    it "subtracts two dual numbers" do
      a = Dual::Number.new(3.0, 4.0)
      b = Dual::Number.new(1.0, 2.0)
      result = a - b
      result.real.should eq(2.0)
      result.dual.should eq(2.0)
    end
  end

  describe "*" do
    it "multiplies two dual numbers" do
      a = Dual::Number.new(1.0, 2.0)
      b = Dual::Number.new(3.0, 4.0)
      result = a * b
      result.real.should eq(3.0)
      result.dual.should eq(10.0)
    end

    it "multiplies an Int32 and a dual number" do
      a = Dual::Number.new(3.0, 4.0)
      result = 2 * a
      result.real.should eq(6.0)
      result.dual.should eq(8.0)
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

    it "computes the derivative of 1/x at x=2" do
      # d/dx(1/x) = -1/x^2; at x=2: -1/4 = -0.25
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

    it "computes the derivative of x^3 at x=2" do
      # d/dx(x^3) = 3x^2; at x=2: 12
      x = Dual::Number.new(2.0, 1.0)
      result = x ** 3.0
      result.real.should eq(8.0)
      result.dual.should eq(12.0)
    end

    it "computes the derivative of x^2 at x=5" do
      # d/dx(x^2) = 2x; at x=5: 10
      x = Dual::Number.new(5.0, 1.0)
      result = x ** 2.0
      result.real.should eq(25.0)
      result.dual.should eq(10.0)
    end
  end
end
