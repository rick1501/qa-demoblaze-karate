EJERCICIO 2 - PRUEBAS API DEMOBLAZE CON KARATE
==============================================
Servicios: https://api.demoblaze.com/signup  y  https://api.demoblaze.com/login
Casos: signup nuevo, signup duplicado, login correcto, login con password incorrecto
(adicional: usuario inexistente).

REQUISITOS
- Java JDK 11 o superior   (verificar con: java -version)
- Maven 3.6 o superior     (verificar con: mvn -version)
- Git

PASOS DE EJECUCION
1. Clonar el repositorio:
     git clone <URL_DEL_REPOSITORIO>
     cd <carpeta_del_repositorio>
2. Ejecutar las pruebas (Maven descarga las dependencias la primera vez):
     mvn clean test
   En consola se imprime cada caso con su ENTRADA y su SALIDA.
3. Ver el reporte HTML de Karate:
     abrir target/karate-reports/karate-summary.html en el navegador
   (cada escenario muestra el request y response completos)

ESTRUCTURA
- src/test/java/demoblaze/demoblaze.feature  -> escenarios de prueba (Gherkin)
- src/test/java/demoblaze/creds.js           -> genera usuario unico y codifica passwords en Base64
- src/test/java/demoblaze/DemoblazeRunner.java -> runner JUnit 5
- pom.xml                                    -> dependencias (karate-junit5 1.4.1)
- conclusiones.txt                           -> hallazgos y conclusiones

NOTAS
- Cada ejecucion crea un usuario unico (qa_ricardo_<timestamp>), por lo que es repetible.
- Los escenarios corren en orden y comparten el usuario creado.
