package model;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name="progress")
public class Progress {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    // Instead of int, use ManyToOne relationship
    @ManyToOne
    @JoinColumn(name = "skillId",nullable=false) // make sure DB column matches
    private Skill skill;

    @ManyToOne
    @JoinColumn(name = "userId",nullable = false) // make sure DB column matches
    private User user;

    private int progressValue;  // % progress
    private String notes;

    @Temporal(TemporalType.DATE)
    private Date date;

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public Skill getSkill() { return skill; }
    public void setSkill(Skill skill) { this.skill = skill; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public int getProgressValue() { return progressValue; }
    public void setProgressValue(int progressValue) { this.progressValue = progressValue; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }
}
