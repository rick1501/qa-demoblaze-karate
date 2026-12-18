package demoblaze;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class DemoblazeRunner {

    @Test
    void ejecutarPruebasApi() {
        // Un solo hilo: los escenarios comparten el usuario creado en el primero.
        Results results = Runner.path("classpath:demoblaze").parallel(1);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
