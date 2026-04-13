package com.hr.model;

import javax.persistence.*;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "PERSONAL")
public class Personal {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "PERSONAL_ID")
    private Long personalId;

    @Column(name = "FIRST_NAME", length = 20, nullable = false)
    private String firstName;

    @Column(name = "LAST_NAME", length = 20, nullable = false)
    private String lastName;

    @Column(name = "MOBILE", length = 11)
    private String mobile;

    @Column(name = "EMAIL", length = 50)
    private String email;

    @Column(name = "GENDER", length = 10)
    private String gender;

    @Column(name = "HOBBIES", length = 200)
    private String hobbies;

    @Column(name = "DESCRIPTION", length = 200)
    private String description;

    @Column(name = "YOU_ARE_IN", length = 50)
    private String youAreIn;

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
        name = "DEPT_PERSONAL",
        joinColumns = @JoinColumn(name = "PERSONAL_ID"),
        inverseJoinColumns = @JoinColumn(name = "DEPT_ID")
    )
    private Set<Department> departments = new HashSet<>();

    public Personal() {}

    // Getters and Setters
    public Long getPersonalId() { return personalId; }
    public void setPersonalId(Long personalId) { this.personalId = personalId; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getMobile() { return mobile; }
    public void setMobile(String mobile) { this.mobile = mobile; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getHobbies() { return hobbies; }
    public void setHobbies(String hobbies) { this.hobbies = hobbies; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getYouAreIn() { return youAreIn; }
    public void setYouAreIn(String youAreIn) { this.youAreIn = youAreIn; }

    public Set<Department> getDepartments() { return departments; }
    public void setDepartments(Set<Department> departments) { this.departments = departments; }
}
