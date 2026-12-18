// Se ejecuta una sola vez por feature (callonce): genera un usuario unico
// y codifica los passwords en Base64, como hace la web de Demoblaze.
function fn() {
  var Base64 = Java.type('java.util.Base64');
  var JString = Java.type('java.lang.String');
  var encode = function (s) {
    return Base64.getEncoder().encodeToString(new JString(s).getBytes('UTF-8'));
  };
  var System = Java.type('java.lang.System');
  var ts = System.currentTimeMillis();
  return {
    username: 'qa_ricardo_' + ts,
    unknownUser: 'no_existe_' + ts,
    password: encode('Passw0rd!2026'),
    wrongPassword: encode('incorrecta')
  };
}
