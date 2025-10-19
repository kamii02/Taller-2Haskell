type Nombre = String
type Nota = Int 

data Resultado = Resultado Nombre Nota deriving  Show

evaluar :: Resultado -> String

evaluar (Resultado nombre nota) =
    if nota >= 60
        then "El Estudiante "++ show nombre ++" Aprobo con una nota de "++ show nota 
        else "El Estudiante "++ show nombre ++" Reprobo con una nota de "++ show nota 

main  :: IO ()
main = do
    let r1 :: Resultado
        r1 = Resultado "kAmii" 100
    print(evaluar r1)

    let r2 :: Resultado
        r2 = Resultado "Simon" 10
    print(evaluar r2)

    let r3 :: Resultado
        r3 = Resultado "Juan" 59
    print(evaluar r3)    