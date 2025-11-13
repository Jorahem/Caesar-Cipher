def caesar_cipher(str, shift)
  shift = shift % 26  
  result = ""

  str.each_char do |char|
    if char >= 'a' && char <= 'z'
      result += ((char.ord - 'a'.ord - shift) % 26 + 'a'.ord).chr
    elsif char >= 'A' && char <= 'Z'
      result += ((char.ord - 'A'.ord - shift) % 26 + 'A'.ord).chr
    else
      result += char
    end
  end

  result
end

puts caesar_cipher("Hello World!", 3)
