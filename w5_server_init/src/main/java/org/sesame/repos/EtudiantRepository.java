package org.sesame.repos;

import org.springframework.data.domain.Pageable;
import java.util.List;

import org.sesame.entities.Etudiant;
import org.springframework.data.domain.Page;
import org.springframework.data.jpa.repository.JpaRepository;
// import org.springframework.data.jpa.repository.Query;
// import org.springframework.data.repository.query.Param;
import org.springframework.data.rest.core.annotation.RepositoryRestResource;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestParam;

@RepositoryRestResource
@CrossOrigin(origins = "http://localhost:4200")
public interface EtudiantRepository extends JpaRepository<Etudiant, Long> {
	// @Query("select p from Etudiant e where e.nom like :x")
	// public List<Etudiant> Chercher(@Param("x")String nom);
	//
	// -- OR
	Page<Etudiant> findByClasseCodClass(@RequestParam("codClass") Long codClass, Pageable pageable);
	Page<Etudiant> findByNomContains(@RequestParam("nom") String nom, Pageable pageable); 
	
	//public List<Etudiant> findByNomContains(String nom);
	
}
