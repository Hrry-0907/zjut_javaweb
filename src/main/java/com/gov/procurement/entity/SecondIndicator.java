package com.gov.procurement.entity;

import java.math.BigDecimal;
import java.sql.Timestamp;

/**
 * 二级指标实体类
 */
public class SecondIndicator {
    private Integer id;
    private String indicatorCode;
    private String indicatorName;
    private Integer firstIndicatorId;
    private String firstIndicatorName; // 关联查询时使用
    private String description;
    private BigDecimal weight;
    private BigDecimal maxScore;
    private Integer sortOrder;
    private Integer status;
    private Timestamp createTime;
    private Timestamp updateTime;

    // 构造方法
    public SecondIndicator() {}

    public SecondIndicator(String indicatorCode, String indicatorName, Integer firstIndicatorId) {
        this.indicatorCode = indicatorCode;
        this.indicatorName = indicatorName;
        this.firstIndicatorId = firstIndicatorId;
    }

    // Getter和Setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getIndicatorCode() {
        return indicatorCode;
    }

    public void setIndicatorCode(String indicatorCode) {
        this.indicatorCode = indicatorCode;
    }

    public String getIndicatorName() {
        return indicatorName;
    }

    public void setIndicatorName(String indicatorName) {
        this.indicatorName = indicatorName;
    }

    public Integer getFirstIndicatorId() {
        return firstIndicatorId;
    }

    public void setFirstIndicatorId(Integer firstIndicatorId) {
        this.firstIndicatorId = firstIndicatorId;
    }

    public String getFirstIndicatorName() {
        return firstIndicatorName;
    }

    public void setFirstIndicatorName(String firstIndicatorName) {
        this.firstIndicatorName = firstIndicatorName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public BigDecimal getWeight() {
        return weight;
    }

    public void setWeight(BigDecimal weight) {
        this.weight = weight;
    }

    public BigDecimal getMaxScore() {
        return maxScore;
    }

    public void setMaxScore(BigDecimal maxScore) {
        this.maxScore = maxScore;
    }

    public Integer getSortOrder() {
        return sortOrder;
    }

    public void setSortOrder(Integer sortOrder) {
        this.sortOrder = sortOrder;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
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
        return "SecondIndicator{" +
                "id=" + id +
                ", indicatorCode='" + indicatorCode + '\'' +
                ", indicatorName='" + indicatorName + '\'' +
                ", firstIndicatorId=" + firstIndicatorId +
                ", description='" + description + '\'' +
                ", weight=" + weight +
                ", maxScore=" + maxScore +
                ", sortOrder=" + sortOrder +
                ", status=" + status +
                '}';
    }
}