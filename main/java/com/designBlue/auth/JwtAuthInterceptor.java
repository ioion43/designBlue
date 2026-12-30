package com.designBlue.auth;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import com.designBlue.model.service.TokenBlacklistService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Component
public class JwtAuthInterceptor implements HandlerInterceptor {

    private final JwtProvider jwtProvider;
    private final TokenBlacklistService blacklistService;

    public JwtAuthInterceptor(JwtProvider jwtTokenProvider,
                              TokenBlacklistService blacklistService) {
        this.jwtProvider = jwtTokenProvider;
        this.blacklistService = blacklistService;
    }

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        String authHeader = request.getHeader("Authorization");

        // 1. 헤더 확인
        if (authHeader == null || !authHeader.startsWith("Bearer ")) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "토큰이 없습니다.");
            return false;
        }

        String token = authHeader.substring(7);

        // 2. 블랙리스트(로그아웃된 토큰) 여부 먼저 확인
        if (blacklistService.isBlacklisted(token)) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "로그아웃된 토큰입니다.");
            return false;
        }

        // 3. 토큰 서명 및 만료시간 검증
        if (!jwtProvider.validateToken(token)) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "유효하지 않은 토큰입니다.");
            return false;
        }

        // 4. 컨트롤러에서 회원 ID를 바로 꺼내 쓸 수 있도록 request에 저장
        String memberId = jwtProvider.getMemberId(token);
        request.setAttribute("loginMemberId", memberId);

        return true; // 통과 -> 컨트롤러 실행
    }
}