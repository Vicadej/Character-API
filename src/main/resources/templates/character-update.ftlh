<#include "common/header.ftlh">

  <main class="form-main">
    <form class="character-form" method="post" action="/characters/${character.characterId?c}/update">
      <label for="char-name">Name</label>
      <input type="text" id="char-name" name="name" value="${character.name!""}" placeholder="e.g. Itachi Uchiha" required>

      <label for="char-universe">Universe</label>
      <input type="text" id="char-universe" name="universe" value="${character.universe!""}" placeholder="e.g. Naruto" required>

      <label for="char-role">Role</label>
      <input type="text" id="char-role" name="role" value="${character.role!""}" placeholder="e.g. Shinobi / Akatsuki Member">

      <label for="char-species">Species</label>
      <input type="text" id="char-species" name="species" value="${character.species!""}" placeholder="e.g. Human">

      <label for="char-power-level">Power Level</label>
      <input type="number" id="char-power-level" name="powerLevel" value="<#if character.powerLevel??>${character.powerLevel?c}</#if>" placeholder="e.g. 9000">

      <label for="char-image-url">Image URL</label>
      <input type="text" id="char-image-url" name="imageUrl" value="${character.imageUrl!""}" placeholder="/images/example.jpg">

      <label for="char-description">Description</label>
      <textarea id="char-description" name="description" rows="4" placeholder="A brief summary of the character..." required>${character.description!""}</textarea>

      <button type="submit" class="search-button">Save Changes</button>
    </form>
  </main>

<#include "common/footer.ftlh">
