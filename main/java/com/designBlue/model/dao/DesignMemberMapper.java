package com.designBlue.model.dao;

import org.apache.ibatis.annotations.Mapper;

import com.designBlue.model.dto.DesignMemberDTO;

@Mapper
public interface DesignMemberMapper {

	DesignMemberDTO findByEmail(String memberEmail);
	
	Long findIdForToken(String memberEmail);

	int joinDB(DesignMemberDTO newMember);

	void deleteRefreshToken(String memberId);

}
