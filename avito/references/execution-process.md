# Avito Execution Process

Use this reference when the user wants a repeatable process for improving Avito listings with stronger market wording, better conversion, and promotion analysis.

## Trigger

Run this process when the user asks for any of the following:

- improve my Avito listings;
- find high-demand words;
- analyze which wording competitors use;
- check whether promotion is worth it;
- prepare stronger titles and descriptions;
- optimize my AI-training or AI-implementation offer for business buyers.

## Process Goal

Turn one or more Avito listings into stronger offers by combining:

- public-market language from the browser MCP;
- account data and listing analytics from the API MCP;
- a controlled rewrite and promotion decision.

## Execution Steps

### Step 1. Define the target

Clarify or infer:

- service type;
- target buyer;
- city or geography;
- online or offline;
- main business result promised by the offer.

### Step 2. Research public wording

Use `mcp-avito` first.

For AI services, search 3-5 variants such as:

- `обучение нейросетям`
- `обучение нейросетям для бизнеса`
- `корпоративное обучение chatgpt`
- `внедрение ии в бизнес`
- `chatgpt для бизнеса`

Collect:

- repeated title patterns;
- repeated business-result phrases;
- price ranges;
- trust markers;
- weak spammy wording to avoid.

### Step 3. Audit the user's listing

Use `avito-mcp` for the user's real account data.

Pull when available:

- current listing text;
- current title;
- current price;
- views, contacts, or analytics;
- VAS or promotion suggestions;
- promotion prices.

### Step 4. Build the optimization package

Produce:

- primary keywords;
- secondary support keywords;
- a new title;
- a rewritten first block of description;
- a full rewritten description if needed;
- price advice;
- promotion advice.

### Step 5. Evaluate promotion

Do not recommend paid promotion by default.

Use this logic:

- if the offer wording is weak, fix the wording first;
- if the price is misaligned with the market, fix the price first;
- if wording and price are already strong, then compare paid-promotion options;
- if promotion is suggested, explain expected reason, not hype.

### Step 6. Present changes for approval

Show:

- old vs new title;
- old vs new opening block;
- recommended keywords;
- whether to change price;
- whether to test promotion now or later.

### Step 7. Apply safely

Only after explicit user approval:

- prepare the final edit;
- use `dryRun` when supported;
- execute only the approved changes.

## Output Template

Use this answer structure:

1. Listing diagnosis
2. Market wording patterns
3. Recommended high-signal keywords
4. New title
5. New first block of description
6. Full rewrite if needed
7. Price note
8. Promotion note
9. Next action

## Suggested Prompt For The User

```text
Use $avito to run the full Avito optimization process for my AI service listings: find stronger high-demand wording from competitors, analyze my current ads and promotion options, and prepare better titles and descriptions for approval.
```
