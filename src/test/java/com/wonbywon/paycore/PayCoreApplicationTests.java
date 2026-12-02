package com.wonbywon.paycore;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;

@Import(TestcontainersConfiguration.class)
@SpringBootTest
class PayCoreApplicationTests {

	@Test
	void contextLoads() {
	}

}
