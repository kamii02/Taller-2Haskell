doubleMe x = x + x

doubleUs x y = doubleMe x + doubleMe y

doubleSmallNumber x = if x > 100
    then x {- 'si la condicion anterior se cumple, entonces:  -}
    else x * 2