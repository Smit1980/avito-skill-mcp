# Avito Chat Workflows

Use this reference when the user wants to work with their Avito listings in chat.

If the niche is AI training or AI implementation services, also read [ai-services.md](ai-services.md).

## 1. Audit One Listing

Goal: understand why a listing underperforms and what to fix.

Sequence:

1. Read the current listing from `avito-mcp`.
2. Pull listing stats or analytics if available.
3. Search the same niche through `mcp-avito`.
4. Read 5-10 strong competitor cards.
5. Compare title, first lines, proof points, delivery terms, bundle, and pricing.
6. Return a rewritten version plus rationale.

Suggested user prompt:

```text
Use $avito to audit my Avito listing, compare it to competitors, and rewrite the title and description so it is clearer and stronger in search.
```

## 2. Find Better Keywords

Goal: infer stronger wording from live search results.

Sequence:

1. Search 3-5 query variants through `avito_search` or `avito_search_all`.
2. Extract repeated nouns, modifiers, brand terms, compatibility markers, and trust signals.
3. Remove noisy or spammy repetitions.
4. Group the surviving terms into:
   - exact product words;
   - buyer-intent words;
   - condition words;
   - delivery or trust words.
5. Propose a final title and opening paragraph.

Suggested user prompt:

```text
Use $avito to find better keywords for my Avito niche, based on live competitor listings, and build a stronger title and description draft.
```

## 3. Improve Several Listings

Goal: batch optimization across a product line.

Sequence:

1. Pull the user's active listings from `items_get_items_info`.
2. Split by product cluster.
3. For each cluster, research the public market once.
4. Create a reusable wording pattern.
5. Rewrite each listing with its own specifics.
6. Ask for approval before any live updates.

Suggested user prompt:

```text
Use $avito to analyze my active listings, group them by product type, and prepare stronger rewritten versions for each group.
```

## 4. Price and Promotion Decision

Goal: decide whether to change price or use paid promotion.

Sequence:

1. Read the current listing and current price.
2. Compare public price bands from search results.
3. Pull VAS prices and Avito promotion suggestions from `avito-mcp`.
4. Estimate whether price correction is more justified than paid promotion.
5. Recommend:
   - no action;
   - title and description fix only;
   - price change;
   - selective paid promotion.

Suggested user prompt:

```text
Use $avito to check whether my listing needs a price correction, a text rewrite, or paid promotion first.
```

## 5. Apply Approved Changes

Goal: make controlled edits to the live account.

Sequence:

1. Show the proposed final text or price.
2. If available, use `dryRun` first.
3. Warn if the action may require confirmation or spend money.
4. Apply only after the user explicitly approves.

Suggested user prompt:

```text
Use $avito to prepare the final changes for my listing, show me the exact updated text, and only then apply the approved edits.
```

## 6. Good Operating Constraints

- Do not promise exact search volume when only public listing frequency is observed.
- Do not fire paid tools automatically.
- Prefer readable titles over stuffed titles.
- Keep one explicit recommendation per listing: what to change first and why.

## 7. AI Service Listing Workflow

Goal: improve Avito listings for services such as neural-network training, ChatGPT workshops, and AI implementation in business.

Sequence:

1. Identify the buyer:
   - business owner;
   - department head;
   - HR or L&D;
   - operational team lead.
2. Identify the service type:
   - consultation;
   - corporate training;
   - workshop;
   - implementation project;
   - audit plus roadmap.
3. Research live competitor wording through `mcp-avito` with queries such as:
   - `обучение нейросетям для бизнеса`
   - `chatgpt для бизнеса`
   - `внедрение ии в бизнес`
   - `корпоративное обучение нейросетям`
4. Extract repeated patterns:
   - audience markers;
   - result markers;
   - delivery format;
   - trust signals.
5. Rewrite the listing around:
   - buyer;
   - business result;
   - concrete deliverables;
   - call to action.

Suggested user prompt:

```text
Use $avito to improve my Avito listing for AI training and business implementation services. Find stronger market wording, rewrite the offer, and make it more attractive for companies.
```
