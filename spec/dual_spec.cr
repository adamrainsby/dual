require "./spec_helper"

describe Dual do
  describe Dual::Number do
    describe "addition" do
      it "adds two dual numbers" do
        a = Dual::Number.new(3.0, 1.0)
        b = Dual::Number.new(2.0, 4.0)
        result = a + b
        result.real.should eq(5.0)
        result.dual.should eq(5.0)
      end

      it "supports Int32 + Dual::Number" do
        a = Dual::Number.new(2.0, 1.0)
        result = 3 + a
        result.real.should eq(5.0)
        result.dual.should eq(1.0)
      end
    end

    describe "subtraction" do
      it "subtracts two dual numbers" do
        a = Dual::Number.new(5.0, 3.0)
        b = Dual::Number.new(2.0, 1.0)
        result = a - b
        result.real.should eq(3.0)
        result.dual.should eq(2.0)
      end
    end

    describe "multiplication" do
      it "multiplies two dual numbers" do
        a = Dual::Number.new(3.0, 1.0)
        b = Dual::Number.new(2.0, 4.0)
        result = a * b
        result.real.should eq(6.0)
        result.dual.should eq(14.0)
      end

      it "supports Int32 * Dual::Number" do
        a = Dual::Number.new(2.0, 1.0)
        result = 3 * a
        result.real.should eq(6.0)
        result.dual.should eq(3.0)
      end
    end

    describe "division" do
      it "divides two dual numbers" do
        a = Dual::Number.new(6.0, 2.0)
        b = Dual::Number.new(3.0, 1.0)
        result = a / b
        result.real.should eq(2.0)
        result.dual.should be_close((2.0 * 3.0 - 6.0 * 1.0) / 9.0, 1e-10)
      end

      it "computes derivative of f(x) = 1/x at x=2" do
        # f(x) = 1/x, f'(x) = -1/x^2, f'(2) = -0.25
        one = Dual::Number.new(1.0, 0.0)
        x = Dual::Number.new(2.0, 1.0)
        result = one / x
        result.real.should eq(0.5)
        result.dual.should eq(-0.25)
      end
    end

    describe "exponentiation" do
      it "raises a dual number to a power" do
        a = Dual::Number.new(3.0, 1.0)
        result = a ** 2.0
        result.real.should eq(9.0)
        result.dual.should eq(6.0)
      end

      it "computes derivative of f(x) = x^3 at x=2" do
        # f(x) = x^3, f'(x) = 3x^2, f'(2) = 12
        x = Dual::Number.new(2.0, 1.0)
        result = x ** 3.0
        result.real.should eq(8.0)
        result.dual.should eq(12.0)
      end

      it "respects the dual component via chain rule" do
        # (a + 2ε)^2 = a^2 + 4aε  (dual part = 2 * a^(2-1) * 2)
        a = Dual::Number.new(3.0, 2.0)
        result = a ** 2.0
        result.real.should eq(9.0)
        result.dual.should eq(12.0)
      end
    end
  end
end
