class Exercise

  # Replace words longer than four characters, preserving capitalization
  # and punctuation at the end of each word.
  def self.marklar(str)
    str.gsub(/\S+/) do |token|
      word = token.sub(/[[:punct:]]+\z/, '')
      punctuation = token[word.length..-1]

      if word.length > 4
        replacement = word.match?(/\A[[:upper:]]/) ? 'Marklar' : 'marklar'
        replacement + punctuation
      else
        token
      end
    end
  end

  # Add the even values among the first nth Fibonacci terms (1, 1, 2, ...).
  def self.even_fibonacci(nth)
    current, following = 1, 1
    total = 0

    nth.times do
      total += current if current.even?
      current, following = following, current + following
    end

    total
  end

end
