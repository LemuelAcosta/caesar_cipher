def cipher(message, keyValue = 0)
  alphabet = {
    "a" => 1,
    "b" => 2,
    "c" => 3,
    "d" => 4,
    "e" => 5,
    "f" => 6,
    "g" => 7,
    "h" => 8,
    "i" => 9,
    "j" => 10,
    "k" => 11,
    "l" => 12,
    "m" => 13,
    "n" => 14,
    "o" => 15,
    "p" => 16,
    "q" => 17,
    "r" => 18,
    "s" => 19,
    "t" => 20,
    "u" => 21,
    "w" => 22,
    "x" => 23,
    "y" => 24,
    "z" => 25
  }

  messageArr = []
  counter = 0
  cipher = ""

  message.each_char do |c|
    counter = counter + 1
    if c == " "
      messageArr << -1
      cipher += " "
      next
    else
      next unless alphabet.key?(c)
      shifted_value = (alphabet[c] + keyValue - 1) % 26 + 1
      messageArr << shifted_value
      cipher += alphabet.key(shifted_value)
    end
  end

  puts messageArr
  puts "caounter: " + counter.to_s
  puts cipher

end

cipher("hola este es mi msg abc", 2)