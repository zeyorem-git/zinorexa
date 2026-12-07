<script lang="ts">
  import { strings } from '$lib/strings/en';
</script>

<main class="skeleton-shell">
  <h1>{strings.skeletonHeading}</h1>
  <p>{strings.skeletonSubtitle}</p>
</main>

<style>
  :global(html, body) {
    margin: 0;
    padding: 0;
    height: 100%;
    font-family: system-ui, sans-serif;
    background: #131318;
    color: #fafafa;
  }

  .skeleton-shell {
    min-height: 100%;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 0.5rem;
    padding: 2rem;
    box-sizing: border-box;
  }

  h1 {
    margin: 0;
    font-size: 1.75rem;
    font-weight: 600;
  }

  p {
    margin: 0;
    color: #a1a1aa;
  }
</style>
