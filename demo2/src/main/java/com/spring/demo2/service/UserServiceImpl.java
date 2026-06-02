package com.spring.demo2.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.demo2.dao.UserDao;
import com.spring.demo2.vo.UserVO;

@Service
public class UserServiceImpl implements UserService {

	@Autowired
	UserDao userDao;

	@Override
	public List<UserVO> getUserList() {
		return userDao.getUserList();
	}

	@Override
	public void setUserInput(UserVO vo) {
		userDao.setUserInput(vo);
	}

	@Override
	public UserVO getUserSearch(String mid) {
		return userDao.getUserSearch(mid);
	}

	@Override
	public void setUserUpdate(UserVO vo) {
		userDao.setUserUpdate(vo);
	}

	@Override
	public void setUserDelete(String mid) {
		userDao.setUserDelete(mid);
	}

}
