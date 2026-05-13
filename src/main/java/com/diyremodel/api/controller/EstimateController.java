package com.diyremodel.api.controller;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

import com.diyremodel.api.dto.EstimateRequest;
import com.diyremodel.api.dto.EstimateResponse;
import com.diyremodel.api.service.EstimateService;
import com.diyremodel.api.service.ProjectTypeService;

@RestController
@RequestMapping("/api/estimates")
public class EstimateController {

    private final EstimateService estimateService;

    public EstimateController(EstimateService estimateService) {
        this.estimateService = estimateService;
    }

    @PostMapping
    public EstimateResponse generateEstimate(@RequestBody EstimateRequest request) {
        if (request.projectTypeId() == null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "projectTypeId is required");
        }
        try {
            return estimateService.generateEstimate(request.projectTypeId(), request.answers());
        } catch (ProjectTypeService.ProjectTypeNotFoundException e) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, e.getMessage());
        } catch (EstimateService.InvalidEstimateRequestException e) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, e.getMessage());
        }
    }
}
