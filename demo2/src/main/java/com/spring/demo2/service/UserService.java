package com.spring.demo2.service;

import java.util.List;

import com.spring.demo2.vo.UserVO;

public interface UserService {

	List<UserVO> getUserList();

	void setUserInput(UserVO vo);

	UserVO getUserSearch(String mid);

	void setUserUpdate(UserVO vo);

	void setUserDelete(String mid);

}
