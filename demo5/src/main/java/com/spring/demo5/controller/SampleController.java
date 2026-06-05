package com.spring.demo5.controller;

import com.spring.demo5.dto.UserDto;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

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
  public String sample2Get(Model model, String name, int age) {
    log.info("name ============================> " + name);
    model.addAttribute("name", "성명 : " + name);
    model.addAttribute("age", age);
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

  @GetMapping("/sample4")
  public String sample4Get(Model model, UserDto dto) {
    log.info("dto ================>>  " + dto);
    if(dto.getName() != null) dto.setAge(dto.getAge()+1);
    model.addAttribute("dto", dto);
    return "sample/sample4";
  }
  @GetMapping("/sample5")
  public String sample5Get(Model model){
    UserDto vo = new UserDto("홍길동", 25, "남자", "서울");
    List<UserDto> vos = new ArrayList<>();

    for(int i=0; i<10; i++) {
      UserDto dto = new UserDto();
      dto.setName("user" + (i+1));
      dto.setAge((int)(Math.random() * (99-10+1) + 10));
      dto.setGender(i % 2 == 0 ? "남자" : "여자");
      dto.setAddress("서울 " + (i+1));

      vos.add(dto);
    }

    model.addAttribute("vo", vo);
    model.addAttribute("vos", vos);

    Map<String, Object> map = new HashMap<>();
    map.put("name", "강감찬");
    map.put("age", 35);
    map.put("gender", "남자");
    map.put("address", "개성");
    map.put("user", new UserDto("유관순", 19, "여자", "천안"));
    model.addAttribute("map", map);

    Map<String, UserDto> userMap = new HashMap<>();
    userMap.put("user1", new UserDto("홍길동", 25, "남자", "서울"));
    userMap.put("user2", new UserDto("김말숙", 33, "여자", "청주"));
    userMap.put("user3", new UserDto("이기자", 22, "남자", "부산"));
    model.addAttribute("userMap", userMap);

    return "sample/sample5";
  }
  @GetMapping("/sample6")
  public String sample6Get(Model model) {
    model.addAttribute("message", "이곳은 sample1메소드");

    List<UserDto> vos = new ArrayList<>();
    UserDto dto = null;
    for(int i=0; i<10; i++) {
      dto = new UserDto();
      dto.setName("user" + (i+1));
      dto.setAge((int)(Math.random()*(99-10+1) + 10));
      vos.add(dto);
    }
    model.addAttribute("vos", vos);
    return "sample/sample6";
  }
}
