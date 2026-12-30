package com.designBlue.model.dto;

import java.sql.Date;

import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
public class BoardCommentDTO {
	private Long commentNo;
	private Long boardNo;
	private String memberName;
	private String content;
	private Date regDate;

}
