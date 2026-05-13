package com.diyremodel.api.model;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

@Entity
@Table(name = "project_material")
public class ProjectMaterial {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "project_type_id", nullable = false)
    private ProjectType projectType;

    @Column(name = "product_name", nullable = false)
    private String productName;

    @Column(nullable = false, length = 50)
    private String unit;

    @Enumerated(EnumType.STRING)
    @Column(name = "calculation_strategy", nullable = false, length = 50)
    private CalculationStrategyType calculationStrategy;

    @Column(precision = 10, scale = 4)
    private BigDecimal coefficient;

    @Column(name = "hd_unit_cost", nullable = false, precision = 10, scale = 2)
    private BigDecimal hdUnitCost;

    @Column(name = "hd_url", length = 500)
    private String hdUrl;

    @Column(name = "lowes_unit_cost", nullable = false, precision = 10, scale = 2)
    private BigDecimal lowesUnitCost;

    @Column(name = "lowes_url", length = 500)
    private String lowesUrl;

    @OneToMany(mappedBy = "projectMaterial", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<ProjectMaterialInclusionCondition> conditions = new ArrayList<>();

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public ProjectType getProjectType() { return projectType; }
    public void setProjectType(ProjectType projectType) { this.projectType = projectType; }

    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public CalculationStrategyType getCalculationStrategy() { return calculationStrategy; }
    public void setCalculationStrategy(CalculationStrategyType calculationStrategy) { this.calculationStrategy = calculationStrategy; }

    public BigDecimal getCoefficient() { return coefficient; }
    public void setCoefficient(BigDecimal coefficient) { this.coefficient = coefficient; }

    public BigDecimal getHdUnitCost() { return hdUnitCost; }
    public void setHdUnitCost(BigDecimal hdUnitCost) { this.hdUnitCost = hdUnitCost; }

    public String getHdUrl() { return hdUrl; }
    public void setHdUrl(String hdUrl) { this.hdUrl = hdUrl; }

    public BigDecimal getLowesUnitCost() { return lowesUnitCost; }
    public void setLowesUnitCost(BigDecimal lowesUnitCost) { this.lowesUnitCost = lowesUnitCost; }

    public String getLowesUrl() { return lowesUrl; }
    public void setLowesUrl(String lowesUrl) { this.lowesUrl = lowesUrl; }

    public List<ProjectMaterialInclusionCondition> getConditions() { return conditions; }
    public void setConditions(List<ProjectMaterialInclusionCondition> conditions) { this.conditions = conditions; }
}
