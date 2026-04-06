require "log"

module Dual
  Log = ::Log.for(self)

  def self.hello_world
    Log.info { "Hello, World!" }
    "Hello, World!"
  end
end
