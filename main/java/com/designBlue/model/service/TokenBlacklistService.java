package com.designBlue.model.service;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

@Service
public class TokenBlacklistService {

    // Key: AccessToken, Value: 만료 시각(epoch millis)
    private final Map<String, Long> blacklist = new ConcurrentHashMap<>();

    // 블랙리스트 등록
    public void addBlacklist(String token, long remainingMillis) {
        if (remainingMillis > 0) {
            blacklist.put(token, System.currentTimeMillis() + remainingMillis);
        }
    }

    // 블랙리스트 조회
    public boolean isBlacklisted(String token) {
        Long expireAt = blacklist.get(token);
        if (expireAt == null) {
            return false;
        }
        // 이미 만료 시각이 지났다면 맵에서 지우고 false 반환
        if (System.currentTimeMillis() > expireAt) {
            blacklist.remove(token);
            return false;
        }
        return true;
    }

    // 10분마다 만료된 토큰을 메모리에서 정리 (메모리 누수 방지)
    @Scheduled(fixedRate = 600_000)
    public void cleanExpiredTokens() {
        long now = System.currentTimeMillis();
        blacklist.entrySet().removeIf(entry -> entry.getValue() < now);
    }
}

