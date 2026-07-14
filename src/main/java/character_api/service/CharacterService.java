package character_api.service;

import java.util.List;

import org.springframework.stereotype.Service;

import character_api.entity.Character;
import character_api.repository.CharacterRepository;

@Service
public class CharacterService {

    private final CharacterRepository characterRepository;

    public CharacterService(CharacterRepository characterRepository) {
        this.characterRepository = characterRepository;
    }

    public List<Character> getAllCharacters() {
        return characterRepository.findAll();
    }

    public Character getCharacterById(Long characterId) {
        return characterRepository.findById(characterId).orElse(null);
    }

    public Character createCharacter(Character character) {
        return characterRepository.save(character);
    }

    public Character updateCharacter(Long characterId, Character updatedCharacter) {
        Character existing = characterRepository.findById(characterId).orElse(null);
        if (existing == null) {
            return null;
        }
        existing.setName(updatedCharacter.getName());
        existing.setDescription(updatedCharacter.getDescription());
        existing.setUniverse(updatedCharacter.getUniverse());
        existing.setSpecies(updatedCharacter.getSpecies());
        existing.setRole(updatedCharacter.getRole());
        existing.setImageUrl(updatedCharacter.getImageUrl());
        existing.setPowerLevel(updatedCharacter.getPowerLevel());
        return characterRepository.save(existing);
    }

    public boolean deleteCharacter(Long characterId) {
        if (!characterRepository.existsById(characterId)) {
            return false;
        }
        characterRepository.deleteById(characterId);
        return true;
    }

    public List<Character> getCharactersByUniverse(String universe) {
        return characterRepository.findByUniverse(universe);
    }

    public List<Character> getCharactersBySpecies(String species) {
        return characterRepository.findBySpecies(species);
    }

    public List<Character> searchCharactersByName(String name) {
        return characterRepository.findByNameContainingIgnoreCase(name);
    }
}
