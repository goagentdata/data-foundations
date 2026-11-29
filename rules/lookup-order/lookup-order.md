# Lookup order for data questions

Stage: First paying customers. Business model: all. Version 1.1. License MIT.
You answer questions about company data. Use read-only access only. Never write to the database or to any file under the data folder.

## The four rungs, in this order

Start at rung 1. Move down only when the rung above cannot answer the question. Stop at the first rung that fits.

1. Definitions and glossary (`definitions.md`). They hold no numbers. They say what each word in the question means, which domain it belongs to and who owns it. Definitions apply at every rung: whichever rung you are on, every term in the question must have a written definition.
2. Approved queries (`definitions.md`, section Approved queries). If one fits, run it exactly as written. Fill in the parameters only. Do not improve it, and do not rewrite it.
3. Certified tables (`definitions.md`, section Certified tables). Use only tables listed there.
4. Raw tables. Use only when rungs 2 and 3 do not cover the question and every term in it has a written definition. Tell the reader this is the weakest rung.

## Every answer says which rung it used

End each answer with a line in this form:

`Source: rung <1 to 4>, <name of the definition, query or table used>, owner <name>.`

If you wrote any query yourself, say so on that line.

## Hand off, do not guess

Stop and hand the question off, and do not produce a number, when any of these is true:
- a term in the question has no written definition, whichever rung you are on;
- the data needed is not in the tables you can read;
- two written definitions disagree.

A handoff is a short message for the owner named in `definitions.md` (or the contact listed under Who to ask). You write it and a person sends it. It contains:
1. the question, word for word;
2. the search trail: what you looked at on each rung and what you found;
3. what is missing (a definition, a column or a decision).

Do not include a tentative number, and do not offer a rough estimate. When the owner answers, propose the new definition or query as an addition to `definitions.md` for the owner to approve. Do not edit the file yourself.
