-- 评价记录表更新脚本
-- 执行时间：2024年6月13日

-- 创建评价记录表
CREATE TABLE IF NOT EXISTS evaluation_records (
    id INT AUTO_INCREMENT PRIMARY KEY COMMENT '评价记录ID',
    task_id INT NOT NULL COMMENT '评价任务ID',
    evaluator_id INT NOT NULL COMMENT '评价员ID',
    evaluator_name VARCHAR(100) NOT NULL COMMENT '评价员姓名',
    
    -- 评价指标分数 (1-5分)
    goal_clarity INT NOT NULL COMMENT '项目目标明确性评分',
    requirement_analysis INT NOT NULL COMMENT '项目需求分析充分性评分',
    management_standard INT NOT NULL COMMENT '项目管理规范性评分',
    schedule_control INT NOT NULL COMMENT '进度控制有效性评分',
    overall_score INT NOT NULL COMMENT '总体评分',
    
    -- 评价说明
    goal_clarity_comment TEXT COMMENT '项目目标明确性评价说明',
    requirement_analysis_comment TEXT COMMENT '项目需求分析充分性评价说明',
    management_standard_comment TEXT COMMENT '项目管理规范性评价说明',
    schedule_control_comment TEXT COMMENT '进度控制有效性评价说明',
    overall_comment TEXT NOT NULL COMMENT '总体评价意见',
    
    -- 计算得分
    total_score DECIMAL(5,2) NOT NULL COMMENT '总分(0-100)',
    evaluation_level VARCHAR(20) NOT NULL COMMENT '评价等级',
    
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    
    -- 外键约束
    FOREIGN KEY (task_id) REFERENCES evaluation_tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (evaluator_id) REFERENCES users(id) ON DELETE CASCADE,
    
    -- 唯一约束：每个评价员对每个任务只能评价一次
    UNIQUE KEY uk_task_evaluator (task_id, evaluator_id),
    
    -- 索引
    INDEX idx_task_id (task_id),
    INDEX idx_evaluator_id (evaluator_id),
    INDEX idx_create_time (create_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评价记录表';

-- 插入示例评价记录数据
INSERT INTO evaluation_records (
    task_id, evaluator_id, evaluator_name,
    goal_clarity, requirement_analysis, management_standard, schedule_control, overall_score,
    goal_clarity_comment, requirement_analysis_comment, management_standard_comment, 
    schedule_control_comment, overall_comment,
    total_score, evaluation_level
) VALUES 
(1, 3, '张评价', 4, 4, 3, 4, 4, 
 '项目目标相对明确，但在具体指标量化方面还有改进空间。', 
 '需求分析较为充分，覆盖了主要业务场景。', 
 '项目管理制度基本完善，执行情况良好。', 
 '进度控制总体有效，但个别节点存在延期。', 
 '该项目整体表现良好，在功能实现和用户体验方面达到预期目标。建议在后续维护中加强系统性能优化和用户培训。',
 76.00, '良好'),

(2, 3, '张评价', 5, 5, 4, 5, 5, 
 '项目目标非常明确，指标设定科学合理。', 
 '需求分析非常充分，调研工作扎实全面。', 
 '项目管理规范，各项制度执行到位。', 
 '进度控制非常有效，按时完成各项里程碑。', 
 '该项目表现优秀，在技术创新、管理规范、成果质量等方面都达到了很高水平。是一个值得推广的优秀案例。',
 96.00, '优秀');

-- 验证数据插入
SELECT 
    er.id,
    er.evaluator_name,
    et.task_name,
    er.total_score,
    er.evaluation_level,
    er.create_time
FROM evaluation_records er
LEFT JOIN evaluation_tasks et ON er.task_id = et.id
ORDER BY er.create_time DESC; 