package com.spring.demo4.controller;

import com.spring.demo4.dto.UserDto;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.awt.*;

@RestController
public class Homecontroller {

  @GetMapping("/")
  public String indexGet() {
    return "index";
  }

  @GetMapping("/test1")
  public Point test1Get() {
    Point p = new Point(10, 20);
    return p;
  }

  @GetMapping("/test2")
  public String test2Get() {
    Point p = new Point(10, 20);
    return ("x: " +p.x + "y: " +p.y);
  }

  @GetMapping("/test3")
  public UserDto test3Get(UserDto dto) {
    return dto;
  }
    @GetMapping("/test4")
  public UserDto test4Get(UserDto dto) {
//    UserDto dto = new UserDto();
    dto.setName("이기자");
    dto.setAge(23);
    return dto;
  }

  @GetMapping("/test5")
  public UserDto test5Get(String name , int age) {
    UserDto dto2 = new UserDto(name , age);

    return dto2;
  }
  @GetMapping("/test6")
  public UserDto test6Get(String name  ) {

    return UserDto
            .builder()
            .name(name)
            .age(33)
            .build();
  }
}
