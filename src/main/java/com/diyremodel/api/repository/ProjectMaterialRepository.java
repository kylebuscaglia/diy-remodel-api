package com.diyremodel.api.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.diyremodel.api.model.ProjectMaterial;

public interface ProjectMaterialRepository extends JpaRepository<ProjectMaterial, Long> {
    List<ProjectMaterial> findByProjectTypeId(Long projectTypeId);
}
