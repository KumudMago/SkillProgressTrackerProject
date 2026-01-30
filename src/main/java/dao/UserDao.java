package dao;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.mindrot.jbcrypt.BCrypt;

import model.PasswordResetToken;
import model.User;
import model.UserActivity;
import util.HibernateUtil;

public class UserDao {

	private User user;

	public boolean saveUser(User user) {
        Session session = null;
        Transaction tr = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession(); // Open session manually
            tr = session.beginTransaction(); // Start transaction

            session.save(user); // Save the user

            tr.commit(); // Commit transaction
            return true;

        } catch (Exception e) {
            e.printStackTrace();

            // Rollback safely
            if (tr != null && tr.isActive()) {
                try {
                    tr.rollback();
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
            return false;

        } finally {
            // Close session safely
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }

	public User login(String email, String password) {

	    try (Session session = HibernateUtil.getSessionFactory().openSession()) {

	        User user = session.createQuery(
	                "from User where email = :email", User.class)
	                .setParameter("email", email)
	                .uniqueResult();

	        if (user != null) {
	            // BCrypt password check
	            if (BCrypt.checkpw(password, user.getPassword())) {
	                return user;
	            }
	        }
	        return null;
	    }
	}




    public boolean updateUser(User user) {
        Transaction tr = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tr = session.beginTransaction();
            session.update(user);
            tr.commit();
            return true;
        } catch (Exception e) {
            if (tr != null) tr.rollback();
            e.printStackTrace();
            return false;
        }
    }

	public  SessionFactory getSessionFactory() {
		// TODO Auto-generated method stub
		return HibernateUtil.getSessionFactory();
	}
	
	public long getTotalUsers() {
	    Session s = HibernateUtil.getSessionFactory().openSession();
	    Long count = (Long) s.createQuery("select count(*) from User").uniqueResult();
	    s.close();
	    return count;
	}

	public static boolean emailExists(String email) {
	    Session session = HibernateUtil.getSessionFactory().openSession();

	    Long count = session.createQuery(
	            "select count(*) from User where email = :email", Long.class)
	            .setParameter("email", email)
	            .uniqueResult();

	    session.close();
	    return count > 0;
	}

	public static User getUserByEmail(String email) {
	    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
	        List<User> list = session.createQuery(
	                "from User where email = :email", User.class)
	                .setParameter("email", email)
	                .list();

	        return list.isEmpty() ? null : list.get(0);
	    }
	}


	public void savePasswordResetToken(User user, String token) {
	    Session session = null;
	    Transaction tx = null;

	    try {
	        session = HibernateUtil.getSessionFactory().openSession();
	        tx = session.beginTransaction();

	        PasswordResetToken prt = new PasswordResetToken();
	        prt.setToken(token);
	        prt.setUser(user); // now user is passed correctly
	        prt.setExpiry(new Timestamp(System.currentTimeMillis() + 15 * 60 * 1000)); // 15 min expiry

	        session.save(prt);

	        tx.commit();

	    } catch (Exception e) {
	        if (tx != null && tx.isActive()) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        if (session != null) session.close();
	    }
	}



	public PasswordResetToken getToken(String token) {

	    Session session = HibernateUtil.getSessionFactory().openSession();

	    PasswordResetToken prt = session.createQuery(
	        "FROM PasswordResetToken WHERE token = :token",
	        PasswordResetToken.class
	    ).setParameter("token", token)
	     .uniqueResult();

	    session.close();
	    return prt;
	}


	public void updatePassword(int id, String newPassword) {
	    Session session = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = session.beginTransaction();

	    User user = session.get(User.class, id);
	    user.setPassword(BCrypt.hashpw(newPassword, BCrypt.gensalt()));

	    session.update(user);
	    tx.commit();
	    session.close();
	}

	public void deleteToken(String token) {

	    Session session = null;
	    Transaction tx = null;

	    try {
	        session = HibernateUtil.getSessionFactory().openSession();
	        tx = session.beginTransaction();

	        PasswordResetToken prt = session.createQuery(
	                "from PasswordResetToken where token = :token", PasswordResetToken.class)
	                .setParameter("token", token)
	                .uniqueResult();

	        if (prt != null) {
	            session.delete(prt);
	        }

	        tx.commit();

	    } catch (Exception e) {
	        if (tx != null && tx.isActive()) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        if (session != null) session.close();
	    }
	}

	public List<UserActivity> getUserActivities(int userId) {
	    Session session = HibernateUtil.getSessionFactory().openSession();
	    List<UserActivity> activities = session.createQuery(
	        "FROM UserActivity WHERE user.id = :userId ORDER BY timestamp DESC", 
	        UserActivity.class
	    ).setParameter("userId", userId)
	     .getResultList();
	    session.close();
	    return activities;
	}

	public User getUserById(int id) {
	    Session session = HibernateUtil.getSessionFactory().openSession();
	    try {
	        return session.get(User.class, id); // Hibernate fetch by primary key
	    } finally {
	        session.close();
	    }
	}

	public static List<User> getAllUsers() {
		List<User> users = new ArrayList<>();
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            users = session.createQuery("from User", User.class).list();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
	}

	public void deleteUser(int userId) {
	    Session session = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = session.beginTransaction();

	    try {
	        // 1️⃣ delete user activities
	        session.createQuery(
	            "DELETE FROM UserActivity WHERE user.id = :uid"
	        ).setParameter("uid", userId).executeUpdate();

	        // 2️⃣ delete password reset tokens
	        session.createQuery(
	            "DELETE FROM PasswordResetToken WHERE user.id = :uid"
	        ).setParameter("uid", userId).executeUpdate();

	        // 3️⃣ delete user
	        User user = session.get(User.class, userId);
	        if (user != null) {
	            session.remove(user);
	        }

	        tx.commit();
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	        throw e;
	    } finally {
	        session.close();
	    }
	}
}
