package org.sesame.services;

import java.util.List;
import org.sesame.entities.Formation;

public interface FormationService {
    Formation saveFormation(Formation formation);
    Formation updateFormation(Formation formation);
    void deleteFormation(Formation formation);
    void deleteFormationById(Long id);
    Formation getFormation(Long id);
    List<Formation> getAllFormations();
}
