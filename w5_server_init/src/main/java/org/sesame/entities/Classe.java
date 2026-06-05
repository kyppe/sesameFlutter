package org.sesame.entities;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.*;

import com.fasterxml.jackson.annotation.JsonIgnore;

import java.util.Collection;

@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
public class Classe {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long codClass;

	@Column(unique = true, length = 100)
	private String nomClass;

	private int nbreEtud; //nbreEtud -- Should be inferred from array below

	@OneToMany(mappedBy = "classe", cascade = CascadeType.ALL)
	@JsonIgnore
	private Collection<Etudiant> etudiants;
}
