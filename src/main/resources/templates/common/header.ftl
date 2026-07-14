<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${pageTitle!"Character Gallery"}</title>
  <link rel="stylesheet" href="/css/style.css">
</head>
<body>

  <header class="site-header">
    <h1>${headerTitle!"Character Gallery"}</h1>
    <#if tagline??>
    <p class="tagline">${tagline}</p>
    </#if>
    <nav class="site-nav">
      <a href="/">Home</a>
      <a href="/about">About</a>
      <a href="/new">Add a Character</a>
    </nav>
  </header>
