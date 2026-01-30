package dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import model.ProgressHistory;
import util.HibernateUtil;

public class ProgressHistoryDao {
	

    public List<ProgressHistory> getHistoryByUser(int userId) {

        Session session = HibernateUtil.getSessionFactory().openSession();

        Query<ProgressHistory> q = session.createQuery(
        	    "select ph from ProgressHistory ph " +
        	    	    "join fetch ph.skill " +
        	    	    "where ph.user.id = :uid " +
        	    	    "order by ph.progress_date desc",
        	    	    ProgressHistory.class
        	    	);


        q.setParameter("uid", userId);

        List<ProgressHistory> list = q.list();
        session.close();

        return list;
    }
}
