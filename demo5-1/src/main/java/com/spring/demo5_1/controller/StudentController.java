package com.spring.demo5_1.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/student")
public class StudentController {

  @GetMapping("/list")
  public String listGet(Model model) {
    List<Student> students = List.of(
        new Student("홍길동", 25, "i"),
        new Student("김말숙", 19, "j"),
        new Student("이기자", 21, "s"),
        new Student("강감찬", 18, "c")
    );

    model.addAttribute("name", "홍길동");
    model.addAttribute("age", 25);
    model.addAttribute("deptCode", "i");
    model.addAttribute("students", students);

    return "student/list";
  }

  @GetMapping("/detail")
  public String detailGet(
      @RequestParam String name,
      @RequestParam int age,
      Model model
  ) {
    model.addAttribute("name", name);
    model.addAttribute("age", age);

    return "student/detail";
  }

  public record Student(String name, int age, String deptCode) {
  }
}
