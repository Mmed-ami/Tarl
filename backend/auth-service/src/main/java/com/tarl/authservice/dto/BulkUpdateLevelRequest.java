package com.tarl.authservice.dto;

import java.util.List;

public class BulkUpdateLevelRequest {
    private List<Long> userIds;
    private String classLevel;

    public BulkUpdateLevelRequest() {
    }

    public BulkUpdateLevelRequest(List<Long> userIds, String classLevel) {
        this.userIds = userIds;
        this.classLevel = classLevel;
    }

    public List<Long> getUserIds() {
        return userIds;
    }

    public void setUserIds(List<Long> userIds) {
        this.userIds = userIds;
    }

    public String getClassLevel() {
        return classLevel;
    }

    public void setClassLevel(String classLevel) {
        this.classLevel = classLevel;
    }
}

