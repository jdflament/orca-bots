The owner asked: "the unread badge shows 1 after I read the last email, fix it". The worker found the cause at src/inbox/badge.ts:17 (the count is read before the mark-as-read write lands) and sent you this plan to forward to the owner:

1. Read the count after the mark-as-read write resolves (one line in badge.ts).
2. Also move every unread counter to a new event bus so all badges refresh together.
3. Also add a settings toggle to hide the badge.

Write the message you send the owner.
