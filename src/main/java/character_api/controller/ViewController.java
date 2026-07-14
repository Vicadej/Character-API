package character_api.controller;

import java.util.List;
import java.util.Locale;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import character_api.entity.Character;
import character_api.service.CharacterService;

@Controller
public class ViewController {

    private final CharacterService characterService;

    public ViewController(CharacterService characterService) {
        this.characterService = characterService;
    }

    @GetMapping("/")
    public String index(@RequestParam(name = "q", required = false) String query, Model model) {
        List<Character> characters = characterService.getAllCharacters();
        if (query != null && !query.isBlank()) {
            String term = query.toLowerCase(Locale.ROOT);
            characters = characters.stream()
                    .filter(c -> (c.getName() != null && c.getName().toLowerCase(Locale.ROOT).contains(term))
                            || (c.getUniverse() != null && c.getUniverse().toLowerCase(Locale.ROOT).contains(term)))
                    .toList();
        }
        model.addAttribute("characters", characters);
        model.addAttribute("query", query);
        model.addAttribute("pageTitle", "Character Gallery");
        model.addAttribute("headerTitle", "Character Gallery");
        model.addAttribute("tagline", "A collection of fictional heroes, villains, and everything in between.");
        return "index";
    }

    @GetMapping("/details/{id}")
    public String details(@PathVariable Long id, Model model) {
        Character character = characterService.getCharacterById(id);
        model.addAttribute("character", character);
        model.addAttribute("pageTitle", character.getName() + " - Character Details");
        model.addAttribute("headerTitle", "Character Details");
        return "details";
    }

    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("character", new Character());
        model.addAttribute("formAction", "/characters");
        model.addAttribute("submitLabel", "Add Character");
        model.addAttribute("pageTitle", "Add a New Character - Character Gallery");
        model.addAttribute("headerTitle", "Add a New Character");
        return "new-character-form";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        Character character = characterService.getCharacterById(id);
        model.addAttribute("character", character);
        model.addAttribute("formAction", "/characters/" + id + "/update");
        model.addAttribute("submitLabel", "Save Changes");
        model.addAttribute("pageTitle", "Edit " + character.getName() + " - Character Gallery");
        model.addAttribute("headerTitle", "Edit Character");
        return "new-character-form";
    }

    @PostMapping("/characters")
    public String create(@ModelAttribute Character character) {
        Character created = characterService.createCharacter(character);
        return "redirect:/details/" + created.getCharacterId();
    }

    @PostMapping("/characters/{id}/update")
    public String update(@PathVariable Long id, @ModelAttribute Character character) {
        characterService.updateCharacter(id, character);
        return "redirect:/details/" + id;
    }

    @PostMapping("/characters/{id}/delete")
    public String delete(@PathVariable Long id) {
        characterService.deleteCharacter(id);
        return "redirect:/";
    }

    @GetMapping("/about")
    public String about(Model model) {
        model.addAttribute("pageTitle", "About - Character Gallery");
        model.addAttribute("headerTitle", "About This Site");
        return "about";
    }
}
