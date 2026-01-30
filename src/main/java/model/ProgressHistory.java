package model;

import java.util.Date;

import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

@Entity
@Table(name = "progress_history")
public class ProgressHistory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "skill_id")
    private Skill skill;

    private int progress;

    private String note;

    @Temporal(TemporalType.DATE)
    private Date progress_date;

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public Date getProgress_date() { return progress_date; }
	public void setProgress_date(Date progress_date) { this.progress_date = progress_date; }

	public Skill getSkill() { return skill; }
	public void setSkill(Skill skill) { this.skill = skill; }

	public int getProgressValue() { return progress; }
	public void setProgressValue(int progressValue) { this.progress = progressValue; }

	public String getNotes() { return note; }
	public void setNotes(String notes) { this.note = notes; }
    
}
