package com.spring.demo5.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Slf4j
@Controller
@RequestMapping("/sample")
public class SampleController {

//  @GetMapping("/sample/sample1")
  @GetMapping("/sample1")
  public String sample1Get(Model model) {
    model.addAttribute("message", "이곳은 sample1메소드");
    return "sample/sample1";
  }

  @GetMapping("/sample2")
  public String sample2Get(Model model, String name) {
    log.info("name ============================> " + name);
    model.addAttribute("name", "성명 : " + name);
    return "sample/sample2";
  }

  @GetMapping("/sample2_2")
  public String sample2_2Get(Model model, String name, int age) {
    log.info("name ============================> " + name);
    log.info("age ============================> " + age);
    model.addAttribute("name", "성명 : " + name);
    model.addAttribute("age", "나이 : " + age);
    return "sample/sample2";
  }

  @GetMapping("/sample3")
  public String sample3Get(Model model, String buseo) {
//    model.addAttribute("flag", true);
    model.addAttribute("flag", false);
    model.addAttribute("buseo", buseo);
    return "sample/sample3";
  }

}
