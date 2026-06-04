package com.spring.demo4;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;


//@SpringBootApplication(exclude = {DataSourceAutoConfiguration.class})
@SpringBootApplication()
public class Demo4Application {

  public static void main(String[] args) {

    SpringApplication.run(Demo4Application.class, args);
  }

}
