package com.wonbywon.paycore;

import org.springframework.boot.SpringApplication;

public class TestPayCoreApplication {

	public static void main(String[] args) {
		SpringApplication.from(PayCoreApplication::main).with(TestcontainersConfiguration.class).run(args);
	}

}
