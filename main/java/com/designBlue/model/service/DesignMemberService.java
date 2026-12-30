package com.designBlue.model.service;

import java.util.regex.Pattern;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.designBlue.auth.JwtProvider;
import com.designBlue.exception.EmailNotFoundException;
import com.designBlue.model.dao.DesignMemberMapper;
import com.designBlue.model.dto.DesignMemberDTO;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@RequiredArgsConstructor      // final이 붙은 필드의 생성자를 자동으로 만들어 줍니다.
public class DesignMemberService {

	private final DesignMemberMapper designMemberMapper;
	private final PasswordEncoder passwordEncoder;
	private final JwtProvider jwtProvider;
	private final TokenBlacklistService blacklistService;
	
	
	
	// 매개변수에는 화면에서 넘어온 데이터(DTO)만 받습니다!
	public static String authenticate(DesignMemberMapper designMemberMapper, 
			                          String memberEmail, String memberPwd, 
			                          PasswordEncoder passwordEncoder, JwtProvider jwtProvider) {
		
		// 아이디로 회원 조회
		DesignMemberDTO memberFindByEmail = new DesignMemberDTO();
		
		try {
			memberFindByEmail = designMemberMapper.findByEmail(memberEmail);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		// 이메일 미입력시
		if(memberFindByEmail == null) {
			throw new EmailNotFoundException("회원정보를 찾지 못했습니다.");
		}
        
		// 비밀번호 검증
		boolean pwdIO = passwordEncoder.matches(memberPwd, memberFindByEmail.getMemberPwd());
		
		if ( !pwdIO ) {			
		    throw new RuntimeException("비밀번호가 일치하지 않습니다.");
		}
			
		
        //토큰용 dto 제작을 위한 디비작업
        Long memberId = designMemberMapper.findIdForToken(memberEmail);
        
        //토큰용 dto에 자료 넣기
        DesignMemberDTO member = DesignMemberDTO.builder()
        										.memberId(memberId)
								                .memberEmail(memberEmail)
								                .memberName(memberFindByEmail.getMemberName())
								                .build();
        
        
        //토큰 서빙
		String token = jwtProvider.createToken(member);
		
		return token;
	}
	

	public boolean joinConfirm(DesignMemberDTO newMember) {
		
		String name = newMember.getMemberName();
		Pattern namePatt = Pattern.compile("^[가-힣]{2,6}$");
		boolean validName = namePatt.matcher(name).matches();
		
		String pwd = newMember.getMemberPwd();
		Pattern pwdPatt = Pattern.compile("^[a-z0-9_]{4,20}$");
		boolean validPwd = pwdPatt.matcher(pwd).matches();
				
		if(validName && validPwd) {
			return true;
		}
	
		
		return false;		
		
	}

	@Transactional
    public void logout(String accessToken) {
        // 1. 이미 만료되었거나 위조된 토큰인지 먼저 검증
        if (!jwtProvider.validateToken(accessToken)) {
            return; // 이미 만료된 토큰은 블랙리스트에 넣을 필요가 없음
        }

        // 2. 토큰에서 회원 ID와 남은 유효시간 추출
        String memberId = jwtProvider.getMemberId(accessToken);
        long remainingMillis = jwtProvider.getRemainingExpiration(accessToken);

        // 3. DB에서 해당 회원의 Refresh Token 삭제 (재발급 원천 차단)
        designMemberMapper.deleteRefreshToken(memberId);

        // 4. Access Token을 남은 유효시간만큼 블랙리스트에 등록
        blacklistService.addBlacklist(accessToken, remainingMillis);
    }
	
	
	
	

}
