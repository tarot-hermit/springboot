package com.spring.demo2.dao;

import java.util.List;

import org.apache.ibatis.annotations.Param;

import com.spring.demo2.vo.UserVO;

public interface UserDao {

	List<UserVO> getUserList();

	void setUserInput(UserVO vo);

	UserVO getUserSearch(@Param("mid") String mid);

	void setUserUpdate(UserVO vo);

	void setUserDelete(@Param("mid") String mid);

}
