module Test
  def calling_included_method
  end
end

class Abcd
  extend Test

  def self.test
    calling_included_method
  end
end



abcd.test

