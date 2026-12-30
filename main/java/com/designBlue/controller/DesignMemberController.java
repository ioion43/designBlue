package com.designBlue.controller;

import java.util.Map;

import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.designBlue.auth.JwtProvider;
import com.designBlue.exception.AuthenticateNotException;
import com.designBlue.exception.EmailNotFoundException;
import com.designBlue.exception.JoinErrorException;
import com.designBlue.model.dao.DesignMemberMapper;
import com.designBlue.model.dto.DesignMemberDTO;
import com.designBlue.model.dto.TokenResponseDTO;
import com.designBlue.model.service.DesignMemberService;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/api/members")
@RequiredArgsConstructor
public class DesignMemberController {
	
	private final DesignMemberMapper designMemberMapper;
	private final DesignMemberService designMemberService;
	private final PasswordEncoder passwordEncoder;
	private final JwtProvider jwtProvider;
	
	
	@PostMapping("/login")
	public ResponseEntity<TokenResponseDTO> login(@RequestBody Map<String, String> body) {
		
		String memberEmail = body.get("memberEmail");
	    String memberPwd = body.get("memberPwd");
		
		if (memberEmail == null || memberEmail.isBlank()) {
	        throw new EmailNotFoundException("이메일을 입력하세요.");
	    }
		
		String token = designMemberService.authenticate(designMemberMapper, memberEmail, memberPwd, 
				                                        passwordEncoder, jwtProvider);
		
	    if (token == null) {
	    	throw new AuthenticateNotException("인증에 실패하였습니다.");
	    }
	    
	    return ResponseEntity.ok(new TokenResponseDTO(token, "bearer "));
	}
	
	
	@PostMapping("/join")
	public ResponseEntity<?> join(@RequestBody DesignMemberDTO newMember) {
		System.out.println("\njoin 도착");
		
		if(!designMemberService.joinConfirm(newMember)) {
			throw new JoinErrorException("입력정보가 적절하지 않습니다. 확인 바랍니다.");
		}
		
		String encodedPassword = encodePwd(newMember.getMemberPwd());
		newMember.setMemberPwd(encodedPassword);

		int result = designMemberMapper.joinDB(newMember);
		
		if(result < 1) {
			throw new JoinErrorException("가입에 실패하였습니다. 잠시 후 다시 시도해 주세요.");
		}
		
		return ResponseEntity.status(201).build();
	}
	
	public String encodePwd(String rawPassword) {
        String encodedPassword = passwordEncoder.encode(rawPassword);
        return encodedPassword;
    }
	
	@PostMapping("/logout")
    public ResponseEntity<Map<String, String>> logout(
            @RequestHeader(value = "Authorization", required = false) String authHeader) {

        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            String accessToken = authHeader.substring(7);
            designMemberService.logout(accessToken);
        }

        return ResponseEntity.ok(Map.of("message", "로그아웃 되었습니다."));
    }
	
	
}
