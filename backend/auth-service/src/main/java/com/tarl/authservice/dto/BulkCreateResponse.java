package com.tarl.authservice.dto;

import java.util.List;
import java.util.ArrayList;

public class BulkCreateResponse {
    private boolean success;
    private int created;
    private int failed;
    private List<ErrorDetail> errors;

    public BulkCreateResponse() {
        this.errors = new ArrayList<>();
    }

    public BulkCreateResponse(boolean success, int created, int failed, List<ErrorDetail> errors) {
        this.success = success;
        this.created = created;
        this.failed = failed;
        this.errors = errors != null ? errors : new ArrayList<>();
    }

    public boolean isSuccess() {
        return success;
    }

    public void setSuccess(boolean success) {
        this.success = success;
    }

    public int getCreated() {
        return created;
    }

    public void setCreated(int created) {
        this.created = created;
    }

    public int getFailed() {
        return failed;
    }

    public void setFailed(int failed) {
        this.failed = failed;
    }

    public List<ErrorDetail> getErrors() {
        return errors;
    }

    public void setErrors(List<ErrorDetail> errors) {
        this.errors = errors;
    }

    // Inner class for error details
    public static class ErrorDetail {
        private int index;
        private String email;
        private String reason;

        public ErrorDetail() {
        }

        public ErrorDetail(int index, String email, String reason) {
            this.index = index;
            this.email = email;
            this.reason = reason;
        }

        public int getIndex() {
            return index;
        }

        public void setIndex(int index) {
            this.index = index;
        }

        public String getEmail() {
            return email;
        }

        public void setEmail(String email) {
            this.email = email;
        }

        public String getReason() {
            return reason;
        }

        public void setReason(String reason) {
            this.reason = reason;
        }
    }
}

