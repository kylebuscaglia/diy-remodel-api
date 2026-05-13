package com.diyremodel.api.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.diyremodel.api.model.ProjectTypeQuestion;

public interface ProjectTypeQuestionRepository extends JpaRepository<ProjectTypeQuestion, Long> {
    List<ProjectTypeQuestion> findByProjectTypeIdOrderByDisplayOrderAsc(Long projectTypeId);
}
