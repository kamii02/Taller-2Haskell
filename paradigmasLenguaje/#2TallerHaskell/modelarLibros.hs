type Titulo = String
type Autor = String

data Libro = Libro Titulo Autor Int deriving Show

descripcion :: Libro -> String

descripcion (Libro titulo autor anio) = 
    if anio < 2000
        then "El libro "++ show titulo ++" de autor " ++ show autor ++" es una obra clasica."
        else 
            "El libro "++ show titulo ++" de autor " ++ show autor ++" es una obra moderna."


main :: IO ()
main = do

    let listaLibros = [
            Libro "La princesa y el sapo" "E.D. Baker" 2009,
            Libro "Culpa nuestra" "Mercedes Ron" 2018,
            Libro "Cars 1" "John Lasseter" 2013,
            Libro "Tinker Bell" "J. M. Barrie" 1904
            ]

    putStrLn(descripcion (listaLibros !! 0))
    putStrLn(descripcion (listaLibros !! 1))
    putStrLn(descripcion (listaLibros !! 2))
    putStrLn(descripcion (listaLibros !! 3))
    
