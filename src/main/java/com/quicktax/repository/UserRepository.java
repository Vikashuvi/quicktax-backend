package com.quicktax.repository;


import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.quicktax.model.User;

@Repository
public interface UserRepository extends JpaRepository <User, Long> {
	
}
