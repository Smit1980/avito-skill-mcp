# Start With One Test Listing

Use this reference when the goal is to start working on one real Avito test listing from the user's account.

## What Must Be Ready

Before the first live run, prepare:

- `Client_id`
- `Client_secret`
- `Profile_id`
- local Node.js and `npx`
- local `pnpm`
- local Chrome path for `mcp-avito`

Without the three Avito API values, the account MCP cannot read the user's real listing.

## Minimal Start Path

1. Connect both MCP servers in Claude Desktop.
2. Verify:
   - `avito-mcp` can read balance or listing info;
   - `mcp-avito` can search public listings.
3. Pick one test listing from the user's account.
4. Run the full optimization process on that one listing only.
5. Review the proposed title, description, keywords, price note, and promotion note.
6. Apply only the approved changes.

## Exact First Prompt

Use this in Claude Desktop after both MCP servers are connected:

```text
Use $avito to run the full optimization process for my test Avito listing in the niche of AI training and AI implementation for business.

Tasks:
1. Read my current test listing from my account.
2. Find stronger market wording and repeated competitor phrases on Avito.
3. Build a high-signal keyword set for demand capture.
4. Rewrite my title and the first block of description for business buyers.
5. Check whether my current price and promotion setup make sense.
6. Show me the final proposed changes before applying anything.
```

## If The User Knows The Listing ID

Use this more precise prompt:

```text
Use $avito to optimize my Avito test listing with item_id PLACEHOLDER_ITEM_ID.
Audit the current listing, compare competitors, collect stronger keywords, rewrite the title and description, and tell me whether promotion is worth testing after the text is fixed.
Do not apply changes until I approve them.
```

## Expected First Output

The first useful answer should contain:

1. current listing diagnosis;
2. market wording patterns;
3. recommended keywords;
4. new title;
5. new opening block;
6. price note;
7. promotion note;
8. question whether to prepare live changes.
