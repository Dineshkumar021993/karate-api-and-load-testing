package entries.ledgers;

import com.intuit.karate.junit5.Karate;

class LedgersRunner {
    
    @Karate.Test
    Karate testUsers() {
        return Karate.run("ledgers").relativeTo(getClass());
    }    
}
