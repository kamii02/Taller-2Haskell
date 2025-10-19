data Semaforo = Rojo | Amarillo | Verde deriving Show 
type Mensaje = String

obtenerValor :: Semaforo -> String
obtenerValor Rojo = "Rojo"
obtenerValor Amarillo = "Amarillo"
obtenerValor Verde = "Verde"
accion :: Semaforo -> Mensaje 
accion semaforo = 
  if (obtenerValor semaforo) == (obtenerValor Rojo)
    then "Detente"
    else if (obtenerValor semaforo) == (obtenerValor Amarillo)
      then "Precaucion"
      else 
        "Avanza"
        
cambiar :: Semaforo -> Semaforo
cambiar semaforo = 
  if (obtenerValor semaforo) == (obtenerValor Rojo) then Verde
    else if (obtenerValor semaforo) == (obtenerValor Verde)
      then Amarillo
      else
        Rojo
main :: IO ()
main = do
  let s1 = Amarillo
  putStrLn("Semaforo "++ show s1) 
  putStrLn("Accion "++ accion s1)
  let s2 = cambiar s1
  putStrLn("Cambia a: "++ show s2)
  putStrLn("Accion "++ accion s2)