package dao;

import org.hibernate.Session;
import org.hibernate.Transaction;

import model.ContactMessage;
import util.HibernateUtil;

public class ContactDao {

    public boolean saveMessage(String fname, String lname,
                               String email, String message) {

        boolean status = false;
        Transaction tx = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            tx = session.beginTransaction();

            ContactMessage cm = new ContactMessage();
            cm.setFirstName(fname);
            cm.setLastName(lname);
            cm.setEmail(email);
            cm.setMessage(message);

            session.save(cm);
            tx.commit();

            status = true;

        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
        return status;
    }
}
