package com.designBlue.model.dto;

import java.sql.Date;

import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
public class BoardLinkDTO {
	private Long boardNo;
	private String title;
	private String linkUrl;
	private Date regDate;
	
}
