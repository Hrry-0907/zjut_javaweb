package com.gov.procurement.entity;

import java.util.Date;

/**
 * 评价记录实体类
 */
public class EvaluationRecord {
    private Integer id;
    private Integer taskId;
    private Integer evaluatorId;
    private String evaluatorName;
    
    // 评价指标分数
    private Integer goalClarity;           // 项目目标明确性
    private Integer requirementAnalysis;   // 项目需求分析充分性
    private Integer managementStandard;    // 项目管理规范性
    private Integer scheduleControl;       // 进度控制有效性
    private Integer overallScore;          // 总体评分
    
    // 评价说明
    private String goalClarityComment;
    private String requirementAnalysisComment;
    private String managementStandardComment;
    private String scheduleControlComment;
    private String overallComment;
    
    // 计算得分
    private Double totalScore;             // 总分
    private String evaluationLevel;        // 评价等级
    
    private Date createTime;
    private Date updateTime;
    
    public EvaluationRecord() {}
    
    public EvaluationRecord(Integer taskId, Integer evaluatorId) {
        this.taskId = taskId;
        this.evaluatorId = evaluatorId;
        this.createTime = new Date();
        this.updateTime = new Date();
    }
    
    // 计算总分和评价等级
    public void calculateScore() {
        if (goalClarity != null && requirementAnalysis != null && 
            managementStandard != null && scheduleControl != null && overallScore != null) {
            
            // 计算加权总分（各项指标权重相等）
            this.totalScore = (goalClarity + requirementAnalysis + managementStandard + 
                              scheduleControl + overallScore) * 20.0 / 5.0;
            
            // 确定评价等级
            if (totalScore >= 90) {
                this.evaluationLevel = "优秀";
            } else if (totalScore >= 80) {
                this.evaluationLevel = "良好";
            } else if (totalScore >= 70) {
                this.evaluationLevel = "一般";
            } else if (totalScore >= 60) {
                this.evaluationLevel = "较差";
            } else {
                this.evaluationLevel = "差";
            }
        }
    }
    
    // Getters and Setters
    public Integer getId() {
        return id;
    }
    
    public void setId(Integer id) {
        this.id = id;
    }
    
    public Integer getTaskId() {
        return taskId;
    }
    
    public void setTaskId(Integer taskId) {
        this.taskId = taskId;
    }
    
    public Integer getEvaluatorId() {
        return evaluatorId;
    }
    
    public void setEvaluatorId(Integer evaluatorId) {
        this.evaluatorId = evaluatorId;
    }
    
    public String getEvaluatorName() {
        return evaluatorName;
    }
    
    public void setEvaluatorName(String evaluatorName) {
        this.evaluatorName = evaluatorName;
    }
    
    public Integer getGoalClarity() {
        return goalClarity;
    }
    
    public void setGoalClarity(Integer goalClarity) {
        this.goalClarity = goalClarity;
    }
    
    public Integer getRequirementAnalysis() {
        return requirementAnalysis;
    }
    
    public void setRequirementAnalysis(Integer requirementAnalysis) {
        this.requirementAnalysis = requirementAnalysis;
    }
    
    public Integer getManagementStandard() {
        return managementStandard;
    }
    
    public void setManagementStandard(Integer managementStandard) {
        this.managementStandard = managementStandard;
    }
    
    public Integer getScheduleControl() {
        return scheduleControl;
    }
    
    public void setScheduleControl(Integer scheduleControl) {
        this.scheduleControl = scheduleControl;
    }
    
    public Integer getOverallScore() {
        return overallScore;
    }
    
    public void setOverallScore(Integer overallScore) {
        this.overallScore = overallScore;
    }
    
    public String getGoalClarityComment() {
        return goalClarityComment;
    }
    
    public void setGoalClarityComment(String goalClarityComment) {
        this.goalClarityComment = goalClarityComment;
    }
    
    public String getRequirementAnalysisComment() {
        return requirementAnalysisComment;
    }
    
    public void setRequirementAnalysisComment(String requirementAnalysisComment) {
        this.requirementAnalysisComment = requirementAnalysisComment;
    }
    
    public String getManagementStandardComment() {
        return managementStandardComment;
    }
    
    public void setManagementStandardComment(String managementStandardComment) {
        this.managementStandardComment = managementStandardComment;
    }
    
    public String getScheduleControlComment() {
        return scheduleControlComment;
    }
    
    public void setScheduleControlComment(String scheduleControlComment) {
        this.scheduleControlComment = scheduleControlComment;
    }
    
    public String getOverallComment() {
        return overallComment;
    }
    
    public void setOverallComment(String overallComment) {
        this.overallComment = overallComment;
    }
    
    public Double getTotalScore() {
        return totalScore;
    }
    
    public void setTotalScore(Double totalScore) {
        this.totalScore = totalScore;
    }
    
    public String getEvaluationLevel() {
        return evaluationLevel;
    }
    
    public void setEvaluationLevel(String evaluationLevel) {
        this.evaluationLevel = evaluationLevel;
    }
    
    public Date getCreateTime() {
        return createTime;
    }
    
    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }
    
    public Date getUpdateTime() {
        return updateTime;
    }
    
    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }
    
    @Override
    public String toString() {
        return "EvaluationRecord{" +
                "id=" + id +
                ", taskId=" + taskId +
                ", evaluatorId=" + evaluatorId +
                ", evaluatorName='" + evaluatorName + '\'' +
                ", totalScore=" + totalScore +
                ", evaluationLevel='" + evaluationLevel + '\'' +
                ", createTime=" + createTime +
                '}';
    }
} 