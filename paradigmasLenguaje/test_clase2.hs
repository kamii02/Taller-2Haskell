clasificar x =
    if x > 100
        then "Grande"
        else
            if x > 50
                then "Mediano"
                else "Pequeño"

main :: IO ()

main = do
    print (clasificar  10) 
    