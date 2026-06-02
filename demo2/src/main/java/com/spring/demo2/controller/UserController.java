package com.spring.demo2.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.spring.demo2.service.UserService;
import com.spring.demo2.vo.UserVO;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/user")
public class UserController {

	@Autowired
	UserService userService;

	@GetMapping("/userList")
	public String userListGet(Model model) {
		List<UserVO> vos = userService.getUserList();
		System.out.println("vos :" + vos);

		model.addAttribute("vos", vos);

		return "user/userList";
	}

	@GetMapping("/userInput")
	public String userInputGet() {
		return "user/userInput";
	}

	@PostMapping("/userInput")
	public String userInputPost(UserVO vo) {
		userService.setUserInput(vo);
		return "redirect:/user/userList";
	}

	@GetMapping("/userSearch")
	public String userSearchGet(@RequestParam(name = "mid", required = false) String mid, Model model) {
		if (mid != null && !mid.isBlank()) {
			UserVO vo = userService.getUserSearch(mid);
			model.addAttribute("vo", vo);
			model.addAttribute("mid", mid);
		}
		return "user/userSearch";
	}

	@GetMapping("/userUpdate")
	public String userUpdateGet(@RequestParam(name = "mid", required = false) String mid, Model model) {
		if (mid != null && !mid.isBlank()) {
			UserVO vo = userService.getUserSearch(mid);
			model.addAttribute("vo", vo);
			model.addAttribute("mid", mid);
		}
		return "user/userUpdate";
	}

	@PostMapping("/userUpdate")
	public String userUpdatePost(UserVO vo) {
		userService.setUserUpdate(vo);
		return "redirect:/user/userList";
	}

	@GetMapping("/userDelete")
	public String userDeleteGet(@RequestParam(name = "mid", required = false) String mid, Model model) {
		if (mid != null && !mid.isBlank()) {
			UserVO vo = userService.getUserSearch(mid);
			model.addAttribute("vo", vo);
			model.addAttribute("mid", mid);
		}
		return "user/userDelete";
	}

	@PostMapping("/userDelete")
	public String userDeletePost(@RequestParam("mid") String mid) {
		userService.setUserDelete(mid);
		return "redirect:/user/userList";
	}
}
