<#include "common/header.ftlh">

  <section class="search-section">
    <form class="search-form" role="search" method="get" action="/characters">
      <input
        type="text"
        id="search-input"
        name="q"
        class="search-input"
        placeholder="Search by name or category..."
        value="${query!""}"
        aria-label="Search characters by name or category"
      >
      <button type="submit" class="search-button">Search</button>
    </form>
  </section>

  <main class="character-grid" id="character-grid">
    <#if characterList?size == 0>
      <p>No characters found.</p>
    </#if>
    <#list characterList as character>
    <a href="/characters/${character.characterId?c}" class="card-link">
      <article class="character-card">
        <img src="${character.imageUrl!""}" alt="${character.name}" class="character-image">
        <h2 class="character-name">${character.name}</h2>
        <ul class="character-details">
          <li><strong>Universe:</strong> ${character.universe!""}</li>
          <li><strong>Role:</strong> ${character.role!""}</li>
          <li><strong>Species:</strong> ${character.species!""}</li>
          <li><strong>Power Level:</strong> <#if character.powerLevel??>${character.powerLevel?c}</#if></li>
        </ul>
      </article>
    </a>
    </#list>
  </main>

<#include "common/footer.ftlh">
