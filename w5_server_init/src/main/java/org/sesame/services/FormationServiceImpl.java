package org.sesame.services;

import java.util.List;
import org.sesame.entities.Formation;
import org.sesame.repos.FormationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class FormationServiceImpl implements FormationService {

    @Autowired
    FormationRepository formationRepository;

    @Override
    public Formation saveFormation(Formation formation) {
        return formationRepository.save(formation);
    }

    @Override
    public Formation updateFormation(Formation formation) {
        return formationRepository.save(formation);
    }

    @Override
    public void deleteFormation(Formation formation) {
        formationRepository.delete(formation);
    }

    @Override
    public void deleteFormationById(Long id) {
        formationRepository.deleteById(id);
    }

    @Override
    public Formation getFormation(Long id) {
        return formationRepository.findById(id).get();
    }

    @Override
    public List<Formation> getAllFormations() {
        return formationRepository.findAll();
    }
}
