package org.sesame.repos;

import org.sesame.entities.Classe;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.rest.core.annotation.RepositoryRestResource;
import org.springframework.web.bind.annotation.CrossOrigin;

@RepositoryRestResource

@CrossOrigin(origins = "http://localhost:4200")
public interface ClasseRepository extends JpaRepository<Classe, Long> {
}
