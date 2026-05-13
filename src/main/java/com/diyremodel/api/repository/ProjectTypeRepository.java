package com.diyremodel.api.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.diyremodel.api.model.ProjectType;

public interface ProjectTypeRepository extends JpaRepository<ProjectType, Long> {
    List<ProjectType> findAllByOrderByDisplayOrderAsc();
}
