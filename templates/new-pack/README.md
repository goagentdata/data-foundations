# pack-name

```
name: pack-name
summary: One sentence. For a rule: the mistake it prevents. For a check: the question it answers.
ask: What a person would be asking about when an agent should pick this pack
runs_on: PostgreSQL
stage: Before launch, First paying customers, Growing with a first data person
start_at: Before launch
evidence: file:some-folder/*.yaml | text:a phrase that shows this is in place
business_model: all
version: 0.1.0
last_reviewed: 2026-01-01
license: MIT
post: https://goagentdata.com/posts/the-post-behind-this-pack
check: the exact command that runs the sample
       what it prints, in a few words
```

## What is it, in plain words?

Two short paragraphs a founder with no data background can follow. Start from the mistake, not from the tool.

## What the sample shows

What the made-up data contains and the result, with the actual numbers. Say how small the test is.

## How to use it

1. Run it on the sample first, with the exact command, and compare with `sample/expected-output.txt`.
2. What to change for your own data.
3. Who runs it, and where (a replica, an export or a test database).

## What it does not do

- The limits, plainly.

Background: https://goagentdata.com/posts/the-post-behind-this-pack
