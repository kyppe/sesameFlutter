package org.sesame.services;

import java.util.List;

import org.sesame.entities.User;

public interface UserService {
    User saveUser(User user);

    User getByEmailAndPassword(String email, String password);

    List<User> getAllUsers();
}
