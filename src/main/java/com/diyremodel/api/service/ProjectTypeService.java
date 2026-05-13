package com.diyremodel.api.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.diyremodel.api.dto.ProjectTypeResponse;
import com.diyremodel.api.model.ProjectType;
import com.diyremodel.api.repository.ProjectTypeRepository;

@Service
public class ProjectTypeService {

    private final ProjectTypeRepository projectTypeRepository;

    public ProjectTypeService(ProjectTypeRepository projectTypeRepository) {
        this.projectTypeRepository = projectTypeRepository;
    }

    public List<ProjectTypeResponse> getAllProjectTypes() {
        return projectTypeRepository.findAllByOrderByDisplayOrderAsc()
                .stream()
                .map(this::toResponse)
                .toList();
    }

    public ProjectType getProjectTypeById(Long id) {
        return projectTypeRepository.findById(id)
                .orElseThrow(() -> new ProjectTypeNotFoundException(id));
    }

    private ProjectTypeResponse toResponse(ProjectType pt) {
        return new ProjectTypeResponse(
                pt.getId(),
                pt.getName(),
                pt.getDescription(),
                pt.getIcon(),
                pt.getStatus().name(),
                pt.getDisplayOrder()
        );
    }

    public static class ProjectTypeNotFoundException extends RuntimeException {
        public ProjectTypeNotFoundException(Long id) {
            super("Project type not found: " + id);
        }
    }
}
