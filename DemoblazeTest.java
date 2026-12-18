package demoblaze;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class DemoblazeTest {

    @Test
    void ejecutarPruebasApi() {
        Results results = Runner.path("classpath:demoblaze").parallel(1);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
