package dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import model.Progress;
import util.HibernateUtil;

public class ProgressDao {


    public void addProgress(Progress p) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        session.save(p);
        tx.commit();
        session.close();
    }

    public List<Progress> getProgressByUserSkill(int userId, int skillId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Query<Progress> q = session.createQuery(
                "from Progress where user.id = :uid and skill.id = :sid order by date desc", Progress.class);
        q.setParameter("uid", userId);
        q.setParameter("sid", skillId);
        List<Progress> list = q.list();
        session.close();
        return list;
    }

    public List<Progress> getAllProgressByUser(int userId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Query<Progress> q = session.createQuery(
                "from Progress where user.id = :uid order by date desc", Progress.class);
        q.setParameter("uid", userId);
        List<Progress> list = q.list();
        session.close();
        return list;
    }
}
