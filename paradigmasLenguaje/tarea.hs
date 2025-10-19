isPalindrome word = word == reverse word 

GetPalindromeWords list = [ word | word <- [list], isPalindrome word]
