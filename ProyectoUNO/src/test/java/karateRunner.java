import com.intuit.karate.Results;
import com.intuit.karate.junit5.Karate;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;


public class karateRunner {

    protected static final Logger LOGGER = LoggerFactory.getLogger(karateRunner.class);
    private static Results resultsCucumber;

    @Karate.Test
    Karate testTags() {
        return Karate.run("classpath:CRUDUsers.feature").tags("@EliminarUsuario");

    }
}
