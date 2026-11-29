# Facts of record (one place per fact)

Copy this file into your repository and point your agent's rule file at it. One line per key fact.

- A customer's plan comes from subscriptions, rows with status = 'active'.
  users.plan and crm_accounts.plan are copies that can be stale; never use them for plan counts.
- If the copies disagree with the record, say how many disagree.

Owner of this list: <name>. A change to this file goes through a pull request the owner approves.
