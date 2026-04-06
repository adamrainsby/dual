require "./spec_helper"

describe Dual do
  describe ".hello_world" do
    it "returns the hello world string" do
      Dual.hello_world.should eq("Hello, World!")
    end
  end
end
