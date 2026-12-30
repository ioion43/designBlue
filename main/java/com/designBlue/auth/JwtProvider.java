package com.designBlue.auth;

import java.time.Instant;
import java.util.Date;

import javax.crypto.SecretKey;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.designBlue.model.dto.DesignMemberDTO;

import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.MalformedJwtException;
import io.jsonwebtoken.UnsupportedJwtException;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class JwtProvider {
	
	
    private final PasswordEncoder passwordEncoder = null;
    SecretKey secretKey = Jwts.SIG.HS256.key().build();
    
    public String createToken(DesignMemberDTO dmdto) {
		
    	Instant now = Instant.now();
    	String MemberEmail = dmdto.getMemberEmail();
    	String MemberName = dmdto.getMemberName();
    	
    	String stringed = String.valueOf(dmdto.getMemberId());
    	
    	
    	
    	Date issuedNow = new Date();
        Date expirationDate = new Date(issuedNow.getTime() + 150000); // 현재 시간 + 유효 기간(ms)
    	
        return Jwts.builder().subject(stringed).issuedAt(issuedNow).expiration(expirationDate).signWith(secretKey).compact();
	}
    
    public boolean validateToken(String token) {
        if (token == null || token.isBlank()) {
            return false;
        }

        try {
            Jwts.parser()
                    .verifyWith(secretKey)
                    .build()
                    .parseSignedClaims(token);
            return true;
        } catch (SecurityException | MalformedJwtException e) {
            log.warn("잘못된 JWT 서명입니다.");
        } catch (ExpiredJwtException e) {
            log.warn("만료된 JWT 토큰입니다.");
        } catch (UnsupportedJwtException e) {
            log.warn("지원되지 않는 JWT 토큰입니다.");
        } catch (IllegalArgumentException e) {
            log.warn("JWT 토큰이 잘못되었습니다.");
        } catch (JwtException e) {
            log.warn("기타 JWT 검증 오류: {}", e.getMessage());
        }
        return false;
    }

    public String getMemberId(String token) {
        return Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload()
                .getSubject();
    }

    public long getRemainingExpiration(String token) {
        Date expiration = Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload()
                .getExpiration();

        return expiration.getTime() - System.currentTimeMillis();
    }
}