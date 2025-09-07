package com.gov.procurement.entity;

import java.math.BigDecimal;
import java.sql.Timestamp;

/**
 * 一级指标实体类
 */
public class FirstIndicator {
    private Integer id;
    private String indicatorCode;
    private String indicatorName;
    private String description;
    private BigDecimal weight;
    private Integer sortOrder;
    private Integer status;
    private Timestamp createTime;
    private Timestamp updateTime;

    // 构造方法
    public FirstIndicator() {}

    public FirstIndicator(String indicatorCode, String indicatorName) {
        this.indicatorCode = indicatorCode;
        this.indicatorName = indicatorName;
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
        return "FirstIndicator{" +
                "id=" + id +
                ", indicatorCode='" + indicatorCode + '\'' +
                ", indicatorName='" + indicatorName + '\'' +
                ", description='" + description + '\'' +
                ", weight=" + weight +
                ", sortOrder=" + sortOrder +
                ", status=" + status +
                '}';
    }
} 