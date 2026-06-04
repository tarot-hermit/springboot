package com.spring.demo4.dto;

import lombok.*;

//@Data
@Getter
@Setter
@ToString
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserDto {
  private String name;
  private int age;

  //public UserDto() {}

  //public UserDto(String name , int age) {
  //  this.name = name;
  //  this.age = age;
  //}

  //public UserDto(String name , int age) {
  //  this.name = name;
  //  this.age = age;
  //}
}
