package com.designBlue.model.dto;

import java.sql.Date;

import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
public class EstimateRequestDTO {
	private Long estimateId;
	private Long memberId;
	private String projectName;
	private String clientName;
	private String managerName;
	private String writerName;
	private String contact;
	private Date validUntil;
	private String workPeriod;
	private char taxType;
	private int supplyAmount;
	private int taxAmount;
	private int totalAmount;
	private Date createdAt;
	
	private String revisionTerms;
	private String paymentTerms;
	private String deliveryFiles;
	private String licenseScope;
	private String memo;
	
	@Builder
	public void EstimateDTO(Long estimateId,	Long memberId,	String projectName,	String clientName,
						String managerName,	String writerName,	String contact,	Date validUntil, String workPeriod,	
						char taxType,	int supplyAmount,	int taxAmount,	int totalAmount,	Date createdAt) {
		
		this.estimateId = estimateId;
		this.memberId = memberId;
		this.projectName = projectName;
		this.clientName = clientName;
		this.managerName = managerName;
		this.writerName = writerName;
		this.contact = contact;
		this.validUntil = validUntil;
		this.workPeriod = workPeriod;
		this.taxType = taxType;
		this.supplyAmount = supplyAmount;
		this.taxAmount = taxAmount;
		this.totalAmount = totalAmount;
		this.createdAt = createdAt;
	}
}
