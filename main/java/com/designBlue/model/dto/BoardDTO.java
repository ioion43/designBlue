package com.designBlue.model.dto;

import java.sql.Date;

import com.designBlue.model.dto.EstimateRequestDTO.VoidBuilder;

import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
public class BoardDTO {
	private Long boardNo;
	private String title;
	private Object content;
	private String memberName;
	private Date regDate;
	private int viewCount;
	
}
