-- Supabase (PostgreSQL) 스키마: 사용자별 오답/패턴/행동강령 격리
-- Supabase SQL Editor에서 그대로 실행하세요.

CREATE TABLE IF NOT EXISTS wrong_answers (
    id BIGSERIAL PRIMARY KEY,
    user_id TEXT NOT NULL,
    created_at TEXT NOT NULL,
    title TEXT NOT NULL,
    question TEXT NOT NULL,
    student_solution TEXT NOT NULL,
    correct_answer TEXT NOT NULL,
    ideal_solution TEXT,
    error_type TEXT,
    error_step TEXT,
    ai_analysis TEXT,
    ai_recommended_type TEXT,
    ai_recommended_step TEXT,
    review_note TEXT,
    problem_type TEXT,
    exam_year TEXT,
    exam_type TEXT,
    question_number TEXT,
    ebs_solution TEXT,
    subject TEXT,
    exam_format TEXT,
    solution_source TEXT,
    correction_method TEXT,
    linked_pattern TEXT,
    self_why_wrong TEXT,
    diagram_spec TEXT
);

CREATE INDEX IF NOT EXISTS idx_wrong_answers_user_id ON wrong_answers (user_id, id DESC);

CREATE TABLE IF NOT EXISTS error_patterns (
    id BIGSERIAL PRIMARY KEY,
    user_id TEXT NOT NULL,
    pattern_key TEXT NOT NULL,
    display_text TEXT NOT NULL,
    category_group TEXT NOT NULL DEFAULT '',
    examples_json TEXT NOT NULL DEFAULT '[]',
    occurrence_count INTEGER NOT NULL DEFAULT 1,
    last_seen_at TEXT NOT NULL,
    alert_triggered INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT uq_error_patterns_user_key UNIQUE (user_id, pattern_key)
);

CREATE INDEX IF NOT EXISTS idx_error_patterns_user_id ON error_patterns (user_id, occurrence_count DESC);

CREATE TABLE IF NOT EXISTS pattern_checklist (
    id BIGSERIAL PRIMARY KEY,
    user_id TEXT NOT NULL,
    pattern_text TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active',
    relapse_count INTEGER NOT NULL DEFAULT 0,
    updated_at TEXT NOT NULL,
    related_pattern TEXT DEFAULT '',
    examples_json TEXT DEFAULT '[]',
    CONSTRAINT uq_pattern_checklist_user_text UNIQUE (user_id, pattern_text)
);

CREATE INDEX IF NOT EXISTS idx_pattern_checklist_user_id ON pattern_checklist (user_id, id DESC);
