<#include "common/header.ftlh">

  <main class="form-main">
    <form class="character-form" method="post" action="/characters">
      <label for="char-name">Name</label>
      <input type="text" id="char-name" name="name" placeholder="e.g. Itachi Uchiha" required>

      <label for="char-universe">Universe</label>
      <input type="text" id="char-universe" name="universe" placeholder="e.g. Naruto" required>

      <label for="char-role">Role</label>
      <input type="text" id="char-role" name="role" placeholder="e.g. Shinobi / Akatsuki Member">

      <label for="char-species">Species</label>
      <input type="text" id="char-species" name="species" placeholder="e.g. Human">

      <label for="char-power-level">Power Level</label>
      <input type="number" id="char-power-level" name="powerLevel" placeholder="e.g. 9000">

      <label for="char-image-url">Image URL</label>
      <input type="text" id="char-image-url" name="imageUrl" placeholder="/images/example.jpg">

      <label for="char-description">Description</label>
      <textarea id="char-description" name="description" rows="4" placeholder="A brief summary of the character..." required></textarea>

      <button type="submit" class="search-button">Add Character</button>
    </form>
  </main>

<#include "common/footer.ftlh">
