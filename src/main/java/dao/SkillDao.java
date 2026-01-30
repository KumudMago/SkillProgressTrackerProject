package dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

import model.Skill;
import model.User;
import util.HibernateUtil;

public class SkillDao {

    SessionFactory factory;

    Session session = HibernateUtil.getSessionFactory().openSession();


    // ADD SKILL
    public void addSkill(Skill skill) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        session.beginTransaction();
        session.save(skill);
        session.getTransaction().commit();
        session.close();
    }

    // GET ALL SKILLS OF USER
    public List<Skill> getSkillsByUser(int userId) {
    	Session session = HibernateUtil.getSessionFactory().openSession();

    	Query<Skill> q = session.createQuery("from Skill where user.id = :uid", Skill.class);
    	q.setParameter("uid", userId);
    	List<Skill> list = q.list();
        session.close();
        return list;
    }

    // COUNT TOTAL SKILLS
    public long totalSkillsAllUsers() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        long count = session.createQuery(
            "select count(*) from Skill", Long.class
        ).uniqueResult();
        session.close();
        return count;
    }


    // COMPLETED SKILLS
    public long completedSkills(int userId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        long count = session.createQuery(
            "select count(*) from Skill where user.id=:uid and progress=100", Long.class)
            .setParameter("uid", userId)
            .uniqueResult();
        session.close();
        return count;
    }

    // AVERAGE PROGRESS
    public Double avgProgress(int userId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Double avg = session.createQuery(
            "select avg(progress) from Skill where user.id=:uid", Double.class)
            .setParameter("uid", userId)
            .uniqueResult();
        session.close();
        return avg == null ? 0 : avg;
    }

	// GET SKILL BY ID
		public Skill getSkillById(int skillId) {
		    Session session = HibernateUtil.getSessionFactory().openSession();
		    Skill skill = session.get(Skill.class, skillId);
		    session.close();
		    return skill;
		}
		
		// UPDATE SKILL
		public void updateSkill(Skill skill) {
		    Session session = HibernateUtil.getSessionFactory().openSession();
		    session.beginTransaction();
		    session.update(skill);   // <-- this actually persists changes
		    session.getTransaction().commit();
		    session.close();
		}
		
		public void deleteSkill(int id) {
		    Session session = HibernateUtil.getSessionFactory().openSession();
		    session.beginTransaction();

		    Skill skill = session.get(Skill.class, id);
		    if(skill != null){
		        session.delete(skill);
		        System.out.println("Deleted skill: " + skill.getSkillName());
		    } else {
		        System.out.println("Skill not found for id: " + id);
		    }


		    session.getTransaction().commit();
		    session.close();
		}
		
		public List<Skill> getSkillsByUserPaginated(int userId, int page, int pageSize) {
		    Session session = HibernateUtil.getSessionFactory().openSession();
		    Query<Skill> q = session.createQuery("from Skill where user.id=:uid", Skill.class);
		    q.setParameter("uid", userId);
		    
		    // Pagination
		    q.setFirstResult((page - 1) * pageSize); // OFFSET
		    q.setMaxResults(pageSize);               // LIMIT
		    
		    List<Skill> list = q.list();
		    session.close();
		    return list;
		}
		
		public long totalSkillsForUser(int userId) {
		    Session session = HibernateUtil.getSessionFactory().openSession();
		    Long count = session.createQuery("select count(*) from Skill where user.id=:uid", Long.class)
		                        .setParameter("uid", userId)
		                        .uniqueResult();
		    session.close();
		    return count == null ? 0 : count;
		}
		
		public void assignBadge(Skill skill) {
	        int progress = skill.getProgress();
	        if (progress <= 40) skill.setBadge("Beginner");
	        else if (progress <= 70) skill.setBadge("Pro");
	        else skill.setBadge("Master");
	    }

		public List<Skill> getFilteredSkills(
		        int userId,
		        String search,
		        String status,
		        String sort,
		        int page,
		        int pageSize
		) {

		    Session session = HibernateUtil.getSessionFactory().openSession();

		    String hql = "FROM Skill s WHERE s.user.id = :uid";

		    if (search != null && !search.trim().isEmpty()) {
		        hql += " AND lower(s.skillName) LIKE :search";
		    }

		    if ("completed".equals(status)) {
		        hql += " AND s.progress = 100";
		    } else if ("pending".equals(status)) {
		        hql += " AND s.progress < 100";
		    }

		    if ("name".equals(sort)) {
		        hql += " ORDER BY s.skillName ASC";
		    } else if ("progress".equals(sort)) {
		        hql += " ORDER BY s.progress DESC";
		    } else if ("deadline".equals(sort)) {
		        hql += " ORDER BY s.targetDate ASC";
		    } else {
		        hql += " ORDER BY s.id DESC";
		    }

		    Query<Skill> query = session.createQuery(hql, Skill.class);
		    query.setParameter("uid", userId);

		    if (search != null && !search.trim().isEmpty()) {
		        query.setParameter("search", "%" + search.toLowerCase() + "%");
		    }

		    query.setFirstResult((page - 1) * pageSize);
		    query.setMaxResults(pageSize);

		    List<Skill> list = query.list();
		    session.close();
		    return list;
		}

		public long countFilteredSkills(
		        int userId,
		        String search,
		        String status
		) {

		    Session session = HibernateUtil.getSessionFactory().openSession();

		    String hql = "SELECT count(*) FROM Skill s WHERE s.user.id = :uid";

		    if (search != null && !search.trim().isEmpty()) {
		        hql += " AND lower(s.skillName) LIKE :search";
		    }

		    if ("completed".equals(status)) {
		        hql += " AND s.progress = 100";
		    } else if ("pending".equals(status)) {
		        hql += " AND s.progress < 100";
		    }

		    Query<Long> query = session.createQuery(hql, Long.class);
		    query.setParameter("uid", userId);

		    if (search != null && !search.trim().isEmpty()) {
		        query.setParameter("search", "%" + search.toLowerCase() + "%");
		    }

		    long count = query.uniqueResult();
		    session.close();
		    return count;
		}


}
