package com.hr.model;

import javax.persistence.*;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "DEPARTMENT")
public class Department {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "DEPT_ID")
    private Long deptId;

    @Column(name = "DEPT_NAME", length = 100, nullable = false)
    private String deptName;

    @Column(name = "DESCRIPTION", length = 200)
    private String description;

    @ManyToMany(mappedBy = "departments", fetch = FetchType.LAZY)
    private Set<Personal> personals = new HashSet<>();

    public Department() {}

    public Long getDeptId() { return deptId; }
    public void setDeptId(Long deptId) { this.deptId = deptId; }

    public String getDeptName() { return deptName; }
    public void setDeptName(String deptName) { this.deptName = deptName; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Set<Personal> getPersonals() { return personals; }
    public void setPersonals(Set<Personal> personals) { this.personals = personals; }
}
