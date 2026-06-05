package com.spring.demo5.dto;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@ToString
@NoArgsConstructor
@Builder
public class UserDto {
  private String name;
  private int age;
  private String gender;
  private String address;
}
