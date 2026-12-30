package com.designBlue.model.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Getter
public class DesignMemberDTO {
	private Long memberId;
	private String memberName;
	private String memberEmail;
	private String memberPwd;
	private char memberExp;
	private String portfolio;
	
	public void DesignMemberDTO(String memberEmail, String memberPwd) {
		this.memberEmail = memberEmail;
		this.memberPwd = memberPwd;
	}
	
	public void DesignMemberDTO(Long memberId, String memberEmail, String memberName) {
		this.memberId = memberId;
		this.memberEmail = memberEmail;
		this.memberName = memberName;
	}
}
