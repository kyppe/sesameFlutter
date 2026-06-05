package org.sesame;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import org.springframework.stereotype.Component;
import org.sesame.entities.Classe;
import org.sesame.entities.Etudiant;
import org.sesame.entities.Formation;
import org.sesame.entities.User;
import org.sesame.repos.ClasseRepository;
import org.sesame.repos.EtudiantRepository;
import org.sesame.repos.FormationRepository;
import org.sesame.repos.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class ScolariteApplication implements CommandLineRunner {
	 
	public static void main(String[] args) {
		SpringApplication.run(ScolariteApplication.class, args);
	}

	// ------------ Test only, remove in prod ------------ //

	@Override
	public void run(String... args) throws Exception {
		this.saveMockData();
	}

	@Autowired
	private FormationRepository formationRepository;

	@Autowired
	private ClasseRepository classeRepository;

	@Autowired
	private EtudiantRepository etudiantRepository;

	@Autowired
	private UserRepository userRepository;

	private void saveMockData() throws ParseException {
		SimpleDateFormat fdate = new SimpleDateFormat("dd-MM-yyyy");
		Formation f1 = formationRepository.save(new Formation(null, "Oracle", 100, null));
		Formation f2 = formationRepository.save(new Formation(null, "J2EE", 10, null));
		Formation f3 = formationRepository.save(new Formation(null, "Angular", 120, null));

		Classe c1 = classeRepository.save(new Classe(null, "IngTA2-B", 27, null));
		Classe c2 = classeRepository.save(new Classe(null, "IngTA2-C", 25, null));
		Classe c3 = classeRepository.save(new Classe(null, "IngTA2-D", 20, null));

		userRepository.save(new User(null, "admin@gmail.com", "admin"));
		
		etudiantRepository.save(new Etudiant(null, "Ali", "Ben Ali", fdate.parse("10-03-2015"),f1,c1));

		etudiantRepository.save(new Etudiant(null, "Mohamed", "Ben Mohamed", new Date(), f1, c1));
		etudiantRepository.save(new Etudiant(null, "Amin", "Ben Mahmoud", new Date(), f2, c1));
		etudiantRepository.save(new Etudiant(null, "Samia", "Ben Ahmed", new Date(), f3, c1));
		etudiantRepository.save(new Etudiant(null, "Foulen", "Ben Foulen1", new Date(), f3, c2));
		etudiantRepository.save(new Etudiant(null, "Foulen", "Ben Foulen2", new Date(), f3, c3));
	}
}
