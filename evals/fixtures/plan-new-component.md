Worker plan for "add paging to the drafts list" in mail-app, waiting for your go:

BEFORE: src/drafts/DraftsList.tsx renders every draft at once.
AFTER: a new src/drafts/DraftsPager.tsx component with its own page buttons and page-size select; DraftsList renders 25 drafts per page through it.
New pieces: DraftsPager (paging controls for the drafts list).
Entry point: DraftsList.
Legacy: none.

The paging fits the direction the owner agreed.
