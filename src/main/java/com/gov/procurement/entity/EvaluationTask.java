package com.gov.procurement.entity;

import java.sql.Timestamp;

/**
 * 评价任务实体类
 */
public class EvaluationTask {
    private Integer id;
    private String taskName;
    private Integer projectId;
    private String projectName; // 关联查询时使用
    private String description;
    private Timestamp startTime;
    private Timestamp endTime;
    private String status; // NOT_STARTED, IN_PROGRESS, COMPLETED
    private Integer creatorId;
    private String creatorName; // 关联查询时使用
    private Timestamp createTime;
    private Timestamp updateTime;

    // 构造方法
    public EvaluationTask() {}

    public EvaluationTask(String taskName, Integer projectId, Integer creatorId) {
        this.taskName = taskName;
        this.projectId = projectId;
        this.creatorId = creatorId;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTaskName() {
        return taskName;
    }

    public void setTaskName(String taskName) {
        this.taskName = taskName;
    }

    public Integer getProjectId() {
        return projectId;
    }

    public void setProjectId(Integer projectId) {
        this.projectId = projectId;
    }

    public String getProjectName() {
        return projectName;
    }

    public void setProjectName(String projectName) {
        this.projectName = projectName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Timestamp getStartTime() {
        return startTime;
    }

    public void setStartTime(Timestamp startTime) {
        this.startTime = startTime;
    }

    public Timestamp getEndTime() {
        return endTime;
    }

    public void setEndTime(Timestamp endTime) {
        this.endTime = endTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Integer getCreatorId() {
        return creatorId;
    }

    public void setCreatorId(Integer creatorId) {
        this.creatorId = creatorId;
    }

    public String getCreatorName() {
        return creatorName;
    }

    public void setCreatorName(String creatorName) {
        this.creatorName = creatorName;
    }

    public Timestamp getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Timestamp createTime) {
        this.createTime = createTime;
    }

    public Timestamp getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Timestamp updateTime) {
        this.updateTime = updateTime;
    }

    @Override
    public String toString() {
        return "EvaluationTask{" +
                "id=" + id +
                ", taskName='" + taskName + '\'' +
                ", projectId=" + projectId +
                ", description='" + description + '\'' +
                ", startTime=" + startTime +
                ", endTime=" + endTime +
                ", status='" + status + '\'' +
                ", creatorId=" + creatorId +
                '}';
    }
} 