<#include "common/header.ftlh">

  <main class="details-main">
    <img src="${character.imageUrl!""}" alt="${character.name}" class="details-image">

    <div class="details-info">
      <h2 class="details-name">${character.name}</h2>
      <p class="details-universe">${character.universe!""}</p>

      <section class="details-section">
        <h3>Role</h3>
        <p>${character.role!""}</p>
      </section>

      <section class="details-section">
        <h3>Species</h3>
        <p>${character.species!""}</p>
      </section>

      <section class="details-section">
        <h3>Power Level</h3>
        <p><#if character.powerLevel??>${character.powerLevel?c}</#if></p>
      </section>

      <section class="details-section">
        <h3>Description</h3>
        <p>${character.description!""}</p>
      </section>

      <div class="details-actions">
        <a href="/updateForm/${character.characterId?c}" class="search-button">Edit</a>
        <a href="/characters/${character.characterId?c}/delete" class="search-button delete-button">Delete</a>
      </div>
    </div>
  </main>

<#include "common/footer.ftlh">
