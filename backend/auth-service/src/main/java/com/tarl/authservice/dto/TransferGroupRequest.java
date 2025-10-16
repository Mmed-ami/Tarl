package com.tarl.authservice.dto;

/**
 * DTO pour la requête de transfert d'un élève vers un autre groupe
 */
public class TransferGroupRequest {
    private Long groupId; // ID du nouveau groupe
    private String reason; // Raison du transfert
    private String transferredBy; // Qui fait le transfert (teacher, admin)

    // Constructeurs
    public TransferGroupRequest() {}

    public TransferGroupRequest(Long groupId, String reason, String transferredBy) {
        this.groupId = groupId;
        this.reason = reason;
        this.transferredBy = transferredBy;
    }

    // Getters et Setters
    public Long getGroupId() {
        return groupId;
    }

    public void setGroupId(Long groupId) {
        this.groupId = groupId;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public String getTransferredBy() {
        return transferredBy;
    }

    public void setTransferredBy(String transferredBy) {
        this.transferredBy = transferredBy;
    }
}

