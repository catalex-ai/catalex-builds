# `catalex` command reference

<!-- Generated from the command tree by TestCLIReferenceIsCurrent; run
`make -C catalex cli-reference` after changing a command. Do not edit. -->

Get started on a computer with nothing set up:

Rules for the whole setup:
  - Setup and onboarding are what the person asked for: run them without
    asking, with --preset cloud unless they ask for something else. Their
    only steps are the sign-ins in their browser.
  - Ask before changing what the agent may do or who can reach it (file
    access, connected tools, web, channels, message caps): suggest, then
    stop and wait.
  - Open the app once the agent is ready, not before:
    pass --no-launch to setup. Run catalex open as soon as the agent
    answers in its native chat, or, when the person asked for Slack,
    WhatsApp or Google Chat, as soon as that channel is connected, unless
    they asked for the app to stay closed. Report the setup in chat (write
    no summary document).
  - Test only in the agent's native chat; never message a real person or
    number.
  - Talk to the person in plain words; never show them commands or IDs.

  1. Set CatalEx up and sign in. An AI agent runs this itself, in the
     background or with a long timeout; the person only finishes the Google
     sign-in in their browser at the link it prints (it waits up to 10 minutes).
     Use --native-providers codex for Codex. An account that already has a
     trusted device (the CatalEx app) first needs this device trusted:
     setup then says so, and you rerun it:
       catalex setup --preset cloud --native-providers claude --start --no-launch

  2. Put an existing Claude Code or Codex agent folder on CatalEx. It adapts
     the folder's instructions and prints what the agent can use:
       catalex agents onboard --folder DIR --name NAME --agent claude --apply

  3. Check that it answers. Step 2 prints the channel ID (CHANNEL), and the
     first command prints the chat ID (CHAT):
       catalex chats create --channel CHANNEL --name "Setup check"
       echo "Say hello" | catalex chats send CHAT --wait

  Then, as needed:
       catalex agents tools --agent ID       what the agent can use, and change it
       catalex channels add                  let people reach it (Slack, WhatsApp, ...)
       catalex agents limits set             cap how much people can use it
       catalex agents delete                 remove it

CatalEx command-line client: the terminal equivalent of the CatalEx app.
It manages CatalEx on this computer or on other computers directly, and saved connections to messaging services. Select a computer
with --connection or catalex connections use; with one CatalEx running here,
it is used.

Every command accepts the global flags below. With `--json` it prints one
`catalex.result.v1` object: `ok`, `command`, `state`, `data` and, on failure,
`error.code` and `error.message`. Branch on `error.code`, never on message text.

```text
      --computer string                Run agents and chats commands on another computer of your account, by name or ID
      --confirm-signing[=true|false]   Confirm signing a sensitive change on another computer without asking
      --connection string              Select a saved connection name or ID for this invocation
      --json[=true|false]              Print a structured JSON result
```

## Index

| Command | Purpose |
| --- | --- |
| [`catalex account`](#catalex-account) | Show your CatalEx account sign-in, print an access token or move the account |
| [`catalex account delete`](#catalex-account-delete) | Delete your CatalEx account and its chat history |
| [`catalex account move`](#catalex-account-move) | Move your account to another messaging service |
| [`catalex account status`](#catalex-account-status) | Show the sign-in state and the features that require login |
| [`catalex account token`](#catalex-account-token) | Print a short-lived access token for your account |
| [`catalex accounts`](#catalex-accounts) | Manage named Slack, WhatsApp and Google Chat accounts |
| [`catalex accounts access`](#catalex-accounts-access) | Show or change who may message an account |
| [`catalex accounts access answers`](#catalex-accounts-access-answers) | Choose who the agent answers in one chat of a shared account |
| [`catalex accounts access set`](#catalex-accounts-access-set) | Replace an account's allowlist or blocklist |
| [`catalex accounts access show`](#catalex-accounts-access-show) | Show an account's allowlist, blocklist, refusal counts and who its agents answer |
| [`catalex accounts add`](#catalex-accounts-add) | Add a messaging app agent or admin account |
| [`catalex accounts admins`](#catalex-accounts-admins) | Show or change who may use an admin account |
| [`catalex accounts admins add`](#catalex-accounts-admins-add) | Add people to an admin account's list |
| [`catalex accounts admins list`](#catalex-accounts-admins-list) | List the people an admin account admits |
| [`catalex accounts admins remove`](#catalex-accounts-admins-remove) | Remove people from an admin account's list |
| [`catalex accounts agents`](#catalex-accounts-agents) | Remove an agent from a shared account or set its reply style there |
| [`catalex accounts agents engagement`](#catalex-accounts-agents-engagement) | Show or set an agent's reply style on a shared account |
| [`catalex accounts agents engagement set`](#catalex-accounts-agents-engagement-set) | Set how often an agent joins conversations on a shared account |
| [`catalex accounts agents engagement show`](#catalex-accounts-agents-engagement-show) | Show how often an agent joins conversations on a shared account |
| [`catalex accounts agents remove`](#catalex-accounts-agents-remove) | Remove an agent from a shared account |
| [`catalex accounts agents settings`](#catalex-accounts-agents-settings) | Show or set an agent's own settings on a shared account |
| [`catalex accounts agents settings set`](#catalex-accounts-agents-settings-set) | Change an agent's settings on a shared account |
| [`catalex accounts agents settings show`](#catalex-accounts-agents-settings-show) | Show an agent's settings on a shared account |
| [`catalex accounts agents switches`](#catalex-accounts-agents-switches) | Show or set an agent's slash commands and system messages on a channel |
| [`catalex accounts agents switches set`](#catalex-accounts-agents-switches-set) | Change an agent's switches on a channel |
| [`catalex accounts agents switches show`](#catalex-accounts-agents-switches-show) | Show an agent's switches on a channel |
| [`catalex accounts candidates`](#catalex-accounts-candidates) | List the people and groups that can reach an account |
| [`catalex accounts chats`](#catalex-accounts-chats) | List an account's chats and read a chat's messages |
| [`catalex accounts chats activity`](#catalex-accounts-chats-activity) | Show whether the agent works on a chat on this computer |
| [`catalex accounts chats answer`](#catalex-accounts-chats-answer) | Answer a messaging chat's question |
| [`catalex accounts chats approve`](#catalex-accounts-chats-approve) | Approve or deny a messaging chat's permission request |
| [`catalex accounts chats delete`](#catalex-accounts-chats-delete) | Start a messaging chat fresh and stop its agent |
| [`catalex accounts chats list`](#catalex-accounts-chats-list) | List an account's chats, newest first, one page at a time |
| [`catalex accounts chats requests`](#catalex-accounts-chats-requests) | List the requests the account's agent is waiting on, across its chats |
| [`catalex accounts chats running`](#catalex-accounts-chats-running) | Show whether a turn is running in a messaging chat |
| [`catalex accounts chats send`](#catalex-accounts-chats-send) | Write in a messaging chat as its owner |
| [`catalex accounts chats show`](#catalex-accounts-chats-show) | Read one page of a chat's messages, oldest first |
| [`catalex accounts chats stop`](#catalex-accounts-chats-stop) | Stop the turn running in a messaging chat |
| [`catalex accounts clear-setups`](#catalex-accounts-clear-setups) | Remove every account whose setup was started and not finished |
| [`catalex accounts entries`](#catalex-accounts-entries) | Show or change the entries each agent answers on a shared account |
| [`catalex accounts entries add`](#catalex-accounts-entries-add) | Add entries to an agent, joining the account when it is not on it yet |
| [`catalex accounts entries move`](#catalex-accounts-entries-move) | Move entries from one agent to another |
| [`catalex accounts entries remove`](#catalex-accounts-entries-remove) | Remove entries from an agent |
| [`catalex accounts entries show`](#catalex-accounts-entries-show) | Show the agents of an account with their entries |
| [`catalex accounts health`](#catalex-accounts-health) | Show each account's health and how to fix it |
| [`catalex accounts limits`](#catalex-accounts-limits) | Show or change an account's rate limits and throttled messages |
| [`catalex accounts limits set`](#catalex-accounts-limits-set) | Change an account's rate limits |
| [`catalex accounts limits show`](#catalex-accounts-limits-show) | Show an account's limits with this window's use |
| [`catalex accounts limits throttled`](#catalex-accounts-limits-throttled) | List an account's most recent throttled messages |
| [`catalex accounts list`](#catalex-accounts-list) | List accounts with their kind, state, agent and rules |
| [`catalex accounts local-direct`](#catalex-accounts-local-direct) | Connect a messaging account's bot from this computer, so CatalEx Cloud never holds its token |
| [`catalex accounts local-direct list`](#catalex-accounts-local-direct-list) | List the accounts that connect from this computer |
| [`catalex accounts local-direct remove`](#catalex-accounts-local-direct-remove) | Stop connecting an account from this computer and delete its token here |
| [`catalex accounts local-direct setup`](#catalex-accounts-local-direct-setup) | Check a bot token on this computer and keep it here for the account |
| [`catalex accounts manager`](#catalex-accounts-manager) | Manage a number's CatalEx Manager group |
| [`catalex accounts manager recreate`](#catalex-accounts-manager-recreate) | Create the CatalEx Manager group of a number again |
| [`catalex accounts remove`](#catalex-accounts-remove) | Remove a saved account |
| [`catalex accounts remove-link`](#catalex-accounts-remove-link) | Remove a shared number that no agent uses |
| [`catalex accounts routes`](#catalex-accounts-routes) | List or remove the channels of agents whose computer is offline or removed |
| [`catalex accounts routes remove`](#catalex-accounts-routes-remove) | Remove a channel from an agent on an offline computer |
| [`catalex accounts routes show`](#catalex-accounts-routes-show) | List the channels of agents on offline computers |
| [`catalex accounts template`](#catalex-accounts-template) | Show or change the template an account uses to start conversations |
| [`catalex accounts template clear`](#catalex-accounts-template-clear) | Remove an account's proactive template |
| [`catalex accounts template set`](#catalex-accounts-template-set) | Register an account's proactive template |
| [`catalex accounts template show`](#catalex-accounts-template-show) | Show an account's proactive template |
| [`catalex agents`](#catalex-agents) | Manage the selected computer's saved agents |
| [`catalex agents activity`](#catalex-agents-activity) | List settings changes made to an agent |
| [`catalex agents add`](#catalex-agents-add) | Add an agent with its folder and AI settings |
| [`catalex agents audit`](#catalex-agents-audit) | Show who can reach your agents and what other people's chats may make them do |
| [`catalex agents behavior`](#catalex-agents-behavior) | Show or change saved engagement and writing preferences |
| [`catalex agents credentials`](#catalex-agents-credentials) | Make credentials of an agent's own instead of yours |
| [`catalex agents credentials create`](#catalex-agents-credentials-create) | Make a key or token file in the agent's home and show what to add on the provider's side |
| [`catalex agents delete`](#catalex-agents-delete) | Delete a saved agent and everything CatalEx keeps for it |
| [`catalex agents discover`](#catalex-agents-discover) | List agent folders where Claude Code or Codex ran lately |
| [`catalex agents edit`](#catalex-agents-edit) | Rename an agent or change its AI, model and effort |
| [`catalex agents grants`](#catalex-agents-grants) | List, add or revoke what a person or group may always make an agent do |
| [`catalex agents grants add`](#catalex-agents-grants-add) | Always allow one action for one person or group |
| [`catalex agents grants list`](#catalex-agents-grants-list) | List the grants, with their last use |
| [`catalex agents grants revoke`](#catalex-agents-grants-revoke) | Revoke a grant; the next such request asks you again |
| [`catalex agents limits`](#catalex-agents-limits) | Show or change an agent's rate limits across all its accounts |
| [`catalex agents limits set`](#catalex-agents-limits-set) | Change an agent's rate limits |
| [`catalex agents limits show`](#catalex-agents-limits-show) | Show an agent's limits with this window's use |
| [`catalex agents list`](#catalex-agents-list) | List saved agents, then the account's agents on other computers |
| [`catalex agents onboard`](#catalex-agents-onboard) | Check an existing agent folder, repair it for CatalEx and register it |
| [`catalex agents picture`](#catalex-agents-picture) | Set, show or remove an agent's picture |
| [`catalex agents picture remove`](#catalex-agents-picture-remove) | Remove an agent's picture so its robot shows again |
| [`catalex agents picture set`](#catalex-agents-picture-set) | Set an agent's picture from an image file |
| [`catalex agents picture show`](#catalex-agents-picture-show) | Show an agent's picture, or save its image to a file |
| [`catalex agents review`](#catalex-agents-review) | Show or change how CatalEx reviews an agent's replies to other people |
| [`catalex agents review held`](#catalex-agents-review-held) | List an agent's replies waiting for you, read one, and send or drop it |
| [`catalex agents review held allow`](#catalex-agents-review-held-allow) | Send a held reply and save a rule allowing replies like it |
| [`catalex agents review held drop`](#catalex-agents-review-held-drop) | Drop a held reply; the agent is told you declined it |
| [`catalex agents review held list`](#catalex-agents-review-held-list) | List the replies waiting for you, of one agent or of every agent, without their text |
| [`catalex agents review held rule`](#catalex-agents-review-held-rule) | Show the rule Always allow would save for a held reply, worded from the reply |
| [`catalex agents review held send`](#catalex-agents-review-held-send) | Send a held reply exactly as it was held |
| [`catalex agents review held show`](#catalex-agents-review-held-show) | Show a reply waiting for you, exactly as it would be sent |
| [`catalex agents review held trust`](#catalex-agents-review-held-trust) | Trust the person or group a held reply is for; the reply still waits for you |
| [`catalex agents review off`](#catalex-agents-review-off) | Set review of the agent's replies to other people to off |
| [`catalex agents review on`](#catalex-agents-review-on) | Set review of the agent's replies to other people to on |
| [`catalex agents review people`](#catalex-agents-review-people) | List the people and groups who have messaged an agent, to trust or name in a rule |
| [`catalex agents review refused`](#catalex-agents-review-refused) | Allow once a request review refused in another person's chat |
| [`catalex agents review refused allow`](#catalex-agents-review-refused-allow) | Allow a refused request once: the agent's next identical request in that chat runs |
| [`catalex agents review rules`](#catalex-agents-review-rules) | List, add, edit or remove the sharing rules review checks replies against |
| [`catalex agents review rules add`](#catalex-agents-review-rules-add) | Add a sharing rule, for every shared chat or for one person or group |
| [`catalex agents review rules edit`](#catalex-agents-review-rules-edit) | Change a sharing rule's name, text or who it covers |
| [`catalex agents review rules list`](#catalex-agents-review-rules-list) | List the sharing rules |
| [`catalex agents review rules remove`](#catalex-agents-review-rules-remove) | Remove a sharing rule |
| [`catalex agents review show`](#catalex-agents-review-show) | Show an agent's reply review: on or off, who is trusted and the sharing rules |
| [`catalex agents review stats`](#catalex-agents-review-stats) | Show how many of an agent's replies to other people were sent, held or blocked |
| [`catalex agents review suggest`](#catalex-agents-review-suggest) | Suggest a sharing rule from the held replies you sent |
| [`catalex agents review trusted`](#catalex-agents-review-trusted) | List, add or remove the people, groups and numbers whose replies skip review |
| [`catalex agents review trusted add`](#catalex-agents-review-trusted-add) | Let one person, group or number on one app skip review |
| [`catalex agents review trusted list`](#catalex-agents-review-trusted-list) | List who skips review |
| [`catalex agents review trusted remove`](#catalex-agents-review-trusted-remove) | Review one person's, group's or number's replies again |
| [`catalex agents shared-profile`](#catalex-agents-shared-profile) | Show or change what other people's chats may make an agent do |
| [`catalex agents shared-profile set`](#catalex-agents-shared-profile-set) | Set lines of an agent's shared profile, or Isolate |
| [`catalex agents shared-profile show`](#catalex-agents-shared-profile-show) | Show an agent's shared profile |
| [`catalex agents shared-profile suggest`](#catalex-agents-shared-profile-suggest) | Suggest a shared profile from what the agent used in its earlier sessions |
| [`catalex agents show`](#catalex-agents-show) | Show what an agent can use and who can reach it |
| [`catalex agents sync`](#catalex-agents-sync) | Show whether earlier conversations are synced to the server |
| [`catalex agents tools`](#catalex-agents-tools) | Inspect, discover or save an agent's tools and permissions |
| [`catalex analytics`](#catalex-analytics) | Show every conversation and its distribution |
| [`catalex analytics attention`](#catalex-analytics-attention) | List the problems that need attention, and ignore or restore them |
| [`catalex analytics attention ignore`](#catalex-analytics-attention-ignore) | Hide an item until the problem happens again |
| [`catalex analytics attention ignored`](#catalex-analytics-attention-ignored) | List the ignored items |
| [`catalex analytics attention restore`](#catalex-analytics-attention-restore) | Show an ignored item again |
| [`catalex analytics budget`](#catalex-analytics-budget) | Show, set or clear the monthly spending budget |
| [`catalex analytics budget clear`](#catalex-analytics-budget-clear) | Remove the monthly spending budget |
| [`catalex analytics budget set`](#catalex-analytics-budget-set) | Set the monthly spending budget in US dollars |
| [`catalex analytics budget show`](#catalex-analytics-budget-show) | Show the monthly spending budget |
| [`catalex analytics checks`](#catalex-analytics-checks) | List the analytics checks and turn each on or off |
| [`catalex analytics checks off`](#catalex-analytics-checks-off) | Turn a check off |
| [`catalex analytics checks on`](#catalex-analytics-checks-on) | Turn a check on |
| [`catalex analytics rules`](#catalex-analytics-rules) | List the custom analytics rules and add, rename or remove them |
| [`catalex analytics rules add`](#catalex-analytics-rules-add) | Add a custom rule |
| [`catalex analytics rules remove`](#catalex-analytics-rules-remove) | Remove a custom rule |
| [`catalex analytics rules rename`](#catalex-analytics-rules-rename) | Rename a custom rule |
| [`catalex analytics summary`](#catalex-analytics-summary) | Show message activity and cost: totals, each day, and who and where |
| [`catalex app`](#catalex-app) | Act on the CatalEx app on this computer |
| [`catalex app login`](#catalex-app-login) | Turn opening the CatalEx app at login on or off |
| [`catalex app login off`](#catalex-app-login-off) | Stop opening the CatalEx app at login |
| [`catalex app login on`](#catalex-app-login-on) | Open the CatalEx app when you log in to this computer |
| [`catalex app open`](#catalex-app-open) | Launch or focus the CatalEx app |
| [`catalex app quit`](#catalex-app-quit) | Quit the CatalEx app; agents and chats keep running |
| [`catalex app status`](#catalex-app-status) | Show whether the CatalEx app runs, its version and login registration |
| [`catalex app updating`](#catalex-app-updating) | Show the CatalEx app's updating screen |
| [`catalex channel-settings`](#catalex-channel-settings) | Show or change who may act and what an account's conversations post |
| [`catalex channel-settings discard`](#catalex-channel-settings-discard) | Discard an account's settings draft |
| [`catalex channel-settings set`](#catalex-channel-settings-set) | Change an account's channel settings, or save them as a draft |
| [`catalex channel-settings show`](#catalex-channel-settings-show) | Show an account's channel settings, draft and next action |
| [`catalex channels`](#catalex-channels) | Manage agents' native chat, shared link, Slack, WhatsApp and Google Chat channels |
| [`catalex channels add`](#catalex-channels-add) | Add a native chat or messaging app channel to an agent |
| [`catalex channels behavior`](#catalex-channels-behavior) | Show or change a channel's saved engagement frequency |
| [`catalex channels list`](#catalex-channels-list) | List channels with their readiness |
| [`catalex channels remove`](#catalex-channels-remove) | Remove a saved channel. Its conversations are kept, except on a bound account |
| [`catalex chats`](#catalex-chats) | List, create and manage native chats |
| [`catalex chats activity`](#catalex-chats-activity) | Read a native chat's full activity: tool calls, thoughts and results |
| [`catalex chats answer`](#catalex-chats-answer) | Answer an agent's question or AI provider form |
| [`catalex chats approve`](#catalex-chats-approve) | Grant or deny an AI provider permission request |
| [`catalex chats archive`](#catalex-chats-archive) | List or restore archived native chats |
| [`catalex chats archive list`](#catalex-chats-archive-list) | List archived chats with whether they are restorable |
| [`catalex chats archive restore`](#catalex-chats-archive-restore) | Restore every archived chat missing on this computer |
| [`catalex chats attachments`](#catalex-chats-attachments) | Upload, download or revoke a native chat's files |
| [`catalex chats attachments download`](#catalex-chats-attachments-download) | Download a chat file's verified bytes to a file |
| [`catalex chats attachments revoke`](#catalex-chats-attachments-revoke) | Revoke a chat file so no new message can use it |
| [`catalex chats attachments show`](#catalex-chats-attachments-show) | Show a chat file and, for a voice message or video, its transcript |
| [`catalex chats attachments upload`](#catalex-chats-attachments-upload) | Upload a file to a chat for a later message |
| [`catalex chats cancel`](#catalex-chats-cancel) | Stop the chat's current turn |
| [`catalex chats create`](#catalex-chats-create) | Create a native chat in an agent's native chat channel |
| [`catalex chats history`](#catalex-chats-history) | Read bounded pages of a native chat's history |
| [`catalex chats import`](#catalex-chats-import) | Import a known Codex or Claude Code session as a native chat |
| [`catalex chats link`](#catalex-chats-link) | Open a native chat of another computer over standard input and output |
| [`catalex chats list`](#catalex-chats-list) | List native chats with their live activity |
| [`catalex chats react`](#catalex-chats-react) | Add, replace or remove your reaction to a message |
| [`catalex chats remove`](#catalex-chats-remove) | Remove a saved chat. Its saved history is kept |
| [`catalex chats replace`](#catalex-chats-replace) | Start a new AI session for a chat whose session failed |
| [`catalex chats resume`](#catalex-chats-resume) | Resume a chat's original AI session |
| [`catalex chats retry`](#catalex-chats-retry) | Retry creating a chat that failed to start |
| [`catalex chats send`](#catalex-chats-send) | Send a message to a native chat |
| [`catalex chats settings`](#catalex-chats-settings) | Show a native chat's model settings |
| [`catalex chats settings show`](#catalex-chats-settings-show) | Show the model settings a chat started with |
| [`catalex chats show`](#catalex-chats-show) | Show a native chat's state, settings and session |
| [`catalex chats usage`](#catalex-chats-usage) | Show a native chat's turns, tokens, cache use and cost |
| [`catalex chats watch`](#catalex-chats-watch) | Stream a native chat's events for a bounded time |
| [`catalex claim`](#catalex-claim) | Move your WhatsApp trial's agents and their chats to this computer |
| [`catalex computers`](#catalex-computers) | List, add and manage the computers of this CatalEx account |
| [`catalex computers add`](#catalex-computers-add) | Create a one-time code that joins another computer to the account |
| [`catalex computers delete`](#catalex-computers-delete) | Delete a disconnected computer and erase its agents and data |
| [`catalex computers disconnect`](#catalex-computers-disconnect) | Disconnect a computer from the account; it stops its agents at once |
| [`catalex computers keep`](#catalex-computers-keep) | Keep a stale computer so it can connect again |
| [`catalex computers leave`](#catalex-computers-leave) | Stop serving agents from this computer; your sign-in stays |
| [`catalex computers list`](#catalex-computers-list) | List the account's computers with their activity, last connection or removal time |
| [`catalex computers rename`](#catalex-computers-rename) | Rename a computer of the account |
| [`catalex computers settings`](#catalex-computers-settings) | Show or change this computer's own settings |
| [`catalex computers this`](#catalex-computers-this) | Show this computer's key and the device keys it trusts |
| [`catalex connections`](#catalex-connections) | Manage saved connections to computers and messaging services |
| [`catalex connections add`](#catalex-connections-add) | Save an authenticated connection reference |
| [`catalex connections edit`](#catalex-connections-edit) | Update a reference while preserving its bound server identity |
| [`catalex connections hosting`](#catalex-connections-hosting) | Show or change the selected computer's cloud hosting |
| [`catalex connections hosting off`](#catalex-connections-hosting-off) | Disconnect the selected computer from its messaging service |
| [`catalex connections hosting on`](#catalex-connections-hosting-on) | Reconnect the selected computer to the cloud hosting it last used |
| [`catalex connections hosting set`](#catalex-connections-hosting-set) | Connect the selected computer to a messaging service |
| [`catalex connections hosting show`](#catalex-connections-hosting-show) | Show and verify the cloud hosting connection |
| [`catalex connections list`](#catalex-connections-list) | List saved references without credentials |
| [`catalex connections remove`](#catalex-connections-remove) | Remove a client reference while keeping server data |
| [`catalex connections rescan`](#catalex-connections-rescan) | Refresh the CatalEx installations found on this computer |
| [`catalex connections use`](#catalex-connections-use) | Select a saved connection without changing its server |
| [`catalex credentials`](#catalex-credentials) | Enter, replace, check or remove a messaging account's credentials |
| [`catalex credentials bind`](#catalex-credentials-bind) | Use a provider installation for an account |
| [`catalex credentials check`](#catalex-credentials-check) | Check an account's saved token with the provider without replacing it |
| [`catalex credentials installations`](#catalex-credentials-installations) | List the provider installations an account can use |
| [`catalex credentials operation`](#catalex-credentials-operation) | Show the outcome of an earlier set or check without sending it again |
| [`catalex credentials set`](#catalex-credentials-set) | Replace an account's token, key or OAuth client after checking it with the provider |
| [`catalex credentials status`](#catalex-credentials-status) | Show an account's credential state and next action |
| [`catalex credentials unbind`](#catalex-credentials-unbind) | Stop an account using its installation; provider credentials are kept |
| [`catalex debug`](#catalex-debug) | Read what CatalEx holds, to troubleshoot it |
| [`catalex debug agents`](#catalex-debug-agents) | Print one page of CatalEx's agents |
| [`catalex debug operations`](#catalex-debug-operations) | Read operations |
| [`catalex debug operations inspect`](#catalex-debug-operations-inspect) | Print one operation |
| [`catalex debug projects`](#catalex-debug-projects) | Print one page of CatalEx's projects |
| [`catalex debug sessions`](#catalex-debug-sessions) | Print one page of sessions; inspect one or read its events |
| [`catalex debug sessions events`](#catalex-debug-sessions-events) | Print one page of a session's retained events |
| [`catalex debug sessions inspect`](#catalex-debug-sessions-inspect) | Print one session |
| [`catalex debug sessions list`](#catalex-debug-sessions-list) | Print one page of sessions |
| [`catalex defaults`](#catalex-defaults) | Show or set the AI settings for new agents |
| [`catalex defaults set`](#catalex-defaults-set) | Set the defaults for new agents (and agents with nothing saved) |
| [`catalex defaults show`](#catalex-defaults-show) | Show the defaults and every verified model and effort |
| [`catalex delegations`](#catalex-delegations) | Send a message to another agent on an agent's behalf; read what it sent |
| [`catalex delegations list`](#catalex-delegations-list) | List one page of the messages the agent sent to other agents, newest first |
| [`catalex delegations open-chat`](#catalex-delegations-open-chat) | Get the ID of another agent's chat with someone, who may be new to it |
| [`catalex delegations send`](#catalex-delegations-send) | Send a message to the agent a person's ID belongs to |
| [`catalex delegations status`](#catalex-delegations-status) | Show one message the agent sent to another agent, with its counts |
| [`catalex destinations`](#catalex-destinations) | Set up a messaging app's first installation for an account |
| [`catalex destinations setup`](#catalex-destinations-setup) | Inspect or resume the account's provider setup checkpoints |
| [`catalex devices`](#catalex-devices) | List the devices signed in to your CatalEx account, sign one out or trust it |
| [`catalex devices approval-email`](#catalex-devices-approval-email) | Email your account a link that approves this device |
| [`catalex devices approve-computers`](#catalex-devices-approve-computers) | Approve your computers to read private messages |
| [`catalex devices keys`](#catalex-devices-keys) | List the encryption keys of the devices approved for private messages |
| [`catalex devices list`](#catalex-devices-list) | List the devices signed in to the account |
| [`catalex devices remove`](#catalex-devices-remove) | Sign another device out of the account |
| [`catalex devices trust`](#catalex-devices-trust) | Trust another device for changes on your computers |
| [`catalex devices trust-new`](#catalex-devices-trust-new) | Add devices signed in with your sign-in codes to your computers' trust lists |
| [`catalex devices trust-this`](#catalex-devices-trust-this) | Trust this device for changes through CatalEx on this computer |
| [`catalex doctor`](#catalex-doctor) | Check that CatalEx is ready; exits 1 when a part is not ready |
| [`catalex hosting`](#catalex-hosting) | Read the messaging service's agents and conversations |
| [`catalex hosting agents`](#catalex-hosting-agents) | List the agents your messaging service holds with channel and session counts |
| [`catalex hosting routes`](#catalex-hosting-routes) | List this computer's app routes and whether each route's agent is offered |
| [`catalex hosting sessions`](#catalex-hosting-sessions) | List one messaging service agent's Slack and WhatsApp conversations |
| [`catalex install`](#catalex-install) | Install CatalEx on this computer from a verified release |
| [`catalex install status`](#catalex-install-status) | Show the installed components, their release and integrity |
| [`catalex join`](#catalex-join) | Join CatalEx on this computer to an account with a one-time code |
| [`catalex local-setup`](#catalex-local-setup) | Turn the complete setup on this computer on or off |
| [`catalex local-setup off`](#catalex-local-setup-off) | Turn the complete local setup off |
| [`catalex local-setup on`](#catalex-local-setup-on) | Turn the complete local setup on |
| [`catalex login`](#catalex-login) | Sign in to your CatalEx account from this terminal |
| [`catalex login-codes`](#catalex-login-codes) | Create one-time codes that sign in another device |
| [`catalex login-codes create`](#catalex-login-codes-create) | Create a one-time code that signs in another device as you |
| [`catalex logout`](#catalex-logout) | Sign out of your CatalEx account on this computer |
| [`catalex marketplace`](#catalex-marketplace) | Browse, add, import and update agents on the CatalEx Marketplace |
| [`catalex marketplace add`](#catalex-marketplace-add) | Add a public GitHub repo to the Marketplace, then import it |
| [`catalex marketplace import`](#catalex-marketplace-import) | Import a Marketplace agent onto the selected computer |
| [`catalex marketplace issues`](#catalex-marketplace-issues) | Show the setup file issues CatalEx found in your repo |
| [`catalex marketplace list`](#catalex-marketplace-list) | List the Marketplace's agents and whether this computer has them |
| [`catalex marketplace remove`](#catalex-marketplace-remove) | Remove one of your repos from the Marketplace |
| [`catalex marketplace update`](#catalex-marketplace-update) | Update an imported Marketplace agent to the offered commit |
| [`catalex message-store`](#catalex-message-store) | Show or change where CatalEx keeps your messages and for how long |
| [`catalex message-store overrides`](#catalex-message-store-overrides) | List the chats, agents and shared links with their own message store |
| [`catalex message-store private`](#catalex-message-store-private) | Turn private messages on or off |
| [`catalex message-store reset`](#catalex-message-store-reset) | Let a chat, agent or shared link use the account's message store again |
| [`catalex message-store retention`](#catalex-message-store-retention) | Set how long the message store keeps messages |
| [`catalex message-store show`](#catalex-message-store-show) | Show the message store and how long it keeps messages |
| [`catalex message-store switch`](#catalex-message-store-switch) | Erase message history, then switch the message store |
| [`catalex messages`](#catalex-messages) | Send a message for an agent without waiting for the person to write |
| [`catalex messages people`](#catalex-messages-people) | List who an agent can message, with each person's reference |
| [`catalex messages send`](#catalex-messages-send) | Send a message to one of an agent's people now |
| [`catalex messages status`](#catalex-messages-status) | Show the outcome of a message an agent sent |
| [`catalex open`](#catalex-open) | Launch or focus the CatalEx app at a view |
| [`catalex path`](#catalex-path) | Put the commands' folder on your login shell's PATH, or take it off |
| [`catalex path add`](#catalex-path-add) | Add the commands' folder to your login shell's profile once |
| [`catalex path remove`](#catalex-path-remove) | Remove the marked block from every login profile; other lines are kept |
| [`catalex path status`](#catalex-path-status) | Show whether new terminals find the commands |
| [`catalex prepare`](#catalex-prepare) | Make sure CatalEx's management service is ready on this computer |
| [`catalex projects`](#catalex-projects) | Manage the folders native chats work in |
| [`catalex projects add`](#catalex-projects-add) | Register a folder on the selected computer |
| [`catalex projects edit`](#catalex-projects-edit) | Change a folder's label, topic or rich-card choice |
| [`catalex projects list`](#catalex-projects-list) | List registered folders with their labels and rich-card choice |
| [`catalex providers`](#catalex-providers) | Show every AI provider, its version, state and whether it is connected |
| [`catalex providers connect`](#catalex-providers-connect) | Use an installed, signed-in provider (codex or claude) in this setup |
| [`catalex providers disconnect`](#catalex-providers-disconnect) | Stop using a provider (codex or claude) in this setup |
| [`catalex providers discover`](#catalex-providers-discover) | Detect every AI provider again and list it |
| [`catalex providers login`](#catalex-providers-login) | Sign in to Codex or Claude Code with its own sign-in on this computer |
| [`catalex refresh`](#catalex-refresh) | Re-verify installed agents and their model inventory |
| [`catalex restart`](#catalex-restart) | Restart CatalEx on the selected computer |
| [`catalex service`](#catalex-service) | Manage how CatalEx's service starts on this computer |
| [`catalex service autostart`](#catalex-service-autostart) | Start CatalEx's service at login, without opening the app |
| [`catalex service autostart off`](#catalex-service-autostart-off) | Stop starting CatalEx at login; it stays off across updates |
| [`catalex service autostart on`](#catalex-service-autostart-on) | Start CatalEx at login |
| [`catalex service autostart status`](#catalex-service-autostart-status) | Show whether CatalEx starts at login |
| [`catalex settings`](#catalex-settings) | Show the Developer settings catalog with defaults and ranges |
| [`catalex settings advanced`](#catalex-settings-advanced) | Show the Advanced settings in people's units |
| [`catalex settings advanced set`](#catalex-settings-advanced-set) | Change Advanced settings; unnamed values are kept |
| [`catalex settings endpoints`](#catalex-settings-endpoints) | Inspect or safely move this computer's control listener |
| [`catalex settings endpoints deployments`](#catalex-settings-endpoints-deployments) | Inspect or migrate positively owned deployment listeners |
| [`catalex settings endpoints deployments operation`](#catalex-settings-endpoints-deployments-operation) | Inspect an original deployment operation without another mutation |
| [`catalex settings endpoints deployments recover`](#catalex-settings-endpoints-deployments-recover) | Explicitly reconcile the original fenced deployment operation |
| [`catalex settings endpoints deployments set`](#catalex-settings-endpoints-deployments-set) | Move one advertised active listener without changing its owner |
| [`catalex settings endpoints deployments show`](#catalex-settings-endpoints-deployments-show) | Read active fields, supported handoffs and their original operation |
| [`catalex settings endpoints operation`](#catalex-settings-endpoints-operation) | Inspect the original endpoint transition without resending it |
| [`catalex settings endpoints recover`](#catalex-settings-endpoints-recover) | Reconcile the original fenced endpoint operation |
| [`catalex settings endpoints set`](#catalex-settings-endpoints-set) | Reserve and hand off a positively owned control endpoint |
| [`catalex settings endpoints show`](#catalex-settings-endpoints-show) | Read the owned control endpoint and its nonsecret revision |
| [`catalex settings set`](#catalex-settings-set) | Change settings; null restores a default |
| [`catalex setup`](#catalex-setup) | Set up CatalEx: CatalEx Cloud, everything on this computer or a CatalEx service URL |
| [`catalex start`](#catalex-start) | Start CatalEx on the selected computer |
| [`catalex status`](#catalex-status) | Show CatalEx's setup, operation and component states on the selected computer |
| [`catalex status metrics`](#catalex-status-metrics) | Show how many calls CatalEx makes and receives |
| [`catalex stop`](#catalex-stop) | Stop CatalEx on the selected computer |
| [`catalex transcript`](#catalex-transcript) | Show a Slack or WhatsApp conversation's read-only snapshot |
| [`catalex uninstall`](#catalex-uninstall) | Remove installed components; saved data is kept |
| [`catalex update`](#catalex-update) | Update the installed components to the newest release |
| [`catalex update auto`](#catalex-update-auto) | Stage the newest release and switch to it when the computer is quiet |
| [`catalex update status`](#catalex-update-status) | Show whether a switch runs and whether an app update waits |
| [`catalex usage`](#catalex-usage) | Show CPU, memory, disk and token usage per chat and service |
| [`catalex version`](#catalex-version) | Show the installed client version |

## catalex account

Show your CatalEx account sign-in, print an access token or move the account.

```text
catalex account
```

Examples:

```sh
  catalex account status
  catalex account token --json
  catalex account move --to https://catalex.example.com
```

## catalex account delete

Delete your CatalEx account and its chat history.

Delete your CatalEx account for good: its computers, signed-in devices,
messaging accounts, routes and the chat history of every conversation are
erased from the account service, and nothing can bring them back. Other
computers leave the account and remove its chat history and native chats.
This computer then removes everything CatalEx keeps here (its agents list,
native chats, history, logs, settings, the sign-in and the app's setup) but never your
agent folders. Slack, WhatsApp and Google Chat apps stay at their
providers; the result lists what to remove there. It shows the impact
and asks you to type the account email, or pass --yes with --confirm-email
without a terminal. Needs a device trusted for changes. A deletion whose
answer was lost finishes when you run the same command again.

With --uninstall, once the deletion is accepted and this computer's data
is gone, CatalEx itself is removed from this computer too, as
catalex uninstall --purge does. If the deletion is refused or its answer
is unknown, nothing is removed or uninstalled. A running CatalEx app is
left for you to quit; then run catalex uninstall --purge.

```text
catalex account delete [flags]
```

Examples:

```sh
  catalex account delete
  catalex account delete --uninstall
  catalex account delete --yes --confirm-email me@example.com --json
```

Flags:

```text
      --confirm-email string     The account email, typed in advance: confirms the deletion without a terminal
      --impact[=true|false]      Only show what deleting the account would erase; nothing is deleted
      --uninstall[=true|false]   Also remove CatalEx from this computer after the deletion, as catalex uninstall --purge does
      --yes[=true|false]         Delete without asking; needs --confirm-email
```

## catalex account move

Move your account to another messaging service.

Move your CatalEx account to another messaging service (CatalEx Cloud or
another CatalEx service), in either direction. It shows what the move
changes, asks you to type the account email, signs you in on the new
service and verifies that sign-in before anything changes on the old one,
then asks before signing the move with this device's key. Every computer
leaves the account and rejoins with a join code from the new service;
chat history stays on the old service and Slack and WhatsApp connect
again there. Needs a recent sign-in that a device you use trusts. A move
whose answer was lost finishes when you run the same command again.

```text
catalex account move [flags]
```

Examples:

```sh
  catalex account move --to https://catalex.example.com
  catalex account move --to https://catalex.example.com --google
```

Flags:

```text
      --confirm-email string   The account email, typed in advance: confirms the move without a terminal
      --google[=true|false]    Sign in on the new service with Google in the system browser (the only way; implied)
      --to string              The new messaging service origin: HTTPS, or HTTP on a loopback address
```

## catalex account status

Show the sign-in state and the features that require login.

Show whether you are signed in to a CatalEx account and, while you are
not, the features that require login. The sign-in from catalex login is
shown; without one, you are signed out. Signing in is
optional: agents, native chats and your own server work without it.
Read-only.

```text
catalex account status
```

Examples:

```sh
  catalex account status
  catalex account status --json
```

## catalex account token

Print a short-lived access token for your account.

Print a short-lived access token for the signed-in account on stdout, for
the CatalEx app. --json adds its lifetime. A sign-in
removed from the account is signed out here too.

```text
catalex account token
```

Examples:

```sh
  catalex account token
  catalex account token --json
```

## catalex accounts

Manage named Slack, WhatsApp and Google Chat accounts.

```text
catalex accounts
```

Examples:

```sh
  catalex accounts list
  catalex accounts add --platform slack --name Work
```

## catalex accounts access

Show or change who may message an account.

Show or change an account's allowlist and blocklist, which the messaging
service applies to every message before any work starts. Slack entries are
email addresses; WhatsApp entries are phone numbers with their country code. A phone entry may end in * to cover every number that starts with it, such as +44*.
The blocklist wins over the allowlist. A refused person gets no reply.
Where an account can allow groups (WhatsApp Personal), --groups takes the group:<id> entries from catalex accounts candidates; --allow and --block take people only, and a group can't be blocked.

```text
catalex accounts access
```

Examples:

```sh
  catalex accounts access show ACCOUNT_ID
  catalex accounts access set ACCOUNT_ID --allow owner@example.com
  catalex accounts access answers ACCOUNT_ID --chat group:120363001 owner
```

## catalex accounts access answers

Choose who the agent answers in one chat of a shared account.

Choose who starts the agent that serves one chat: everyone the access
rules let in, owner for only you, or, in a group, people for you and the
numbers --people names. default follows the agent's own default again,
which catalex accounts agents settings set changes with answers=. A message
from someone left out is kept as context only; the blocklist still wins.
In a direct chat answered only for you, start your message with the
agent's group marker to send it to the agent. It applies from the chat's
next message.

```text
catalex accounts access answers ACCOUNT_ID --chat CHAT everyone|owner|people|default [flags]
```

Examples:

```sh
  catalex accounts access answers ACCOUNT_ID --chat group:120363001 owner
  catalex accounts access answers ACCOUNT_ID --chat group:120363001 people --people +14155550123,+447700900123
  catalex accounts access answers ACCOUNT_ID --chat +14155550123 owner
  catalex accounts access answers ACCOUNT_ID --chat +14155550123 default
```

Flags:

```text
      --chat string      The chat: a person's number, or a group:<id> entry from accounts candidates
      --people strings   With people: the group members' numbers the agent answers, comma-separated
```

## catalex accounts access set

Replace an account's allowlist or blocklist.

Replace the lists named by flags and keep the other. Each flag takes the
entries, comma-separated or repeated, or none to empty the list. An
allowlist admits only the people on it; an empty one admits everyone. The
rules revision is read first unless --revision names it.

```text
catalex accounts access set ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts access set ACCOUNT_ID --allow owner@example.com,colleague@example.com
  catalex accounts access set ACCOUNT_ID --groups group:120363001
  catalex accounts access set ACCOUNT_ID --block +15551234567
  catalex accounts access set ACCOUNT_ID --allow none
```

Flags:

```text
      --allow strings    Emails (Slack) or phone numbers (WhatsApp) to admit only, or none
      --block strings    Emails (Slack) or phone numbers (WhatsApp) to refuse, or none
      --groups strings   Groups to admit, as group:<id> entries from accounts candidates, or none
      --revision int     Rules revision from catalex accounts access show; omitted reads it first
```

## catalex accounts access show

Show an account's allowlist, blocklist, refusal counts and who its agents answer.

```text
catalex accounts access show ACCOUNT_ID
```

Examples:

```sh
  catalex accounts access show ACCOUNT_ID
```

## catalex accounts add

Add a messaging app agent or admin account.

Add a messaging app account. An agent account, the
default, is available to agents once its setup finishes; an admin account
(--admin) reaches every agent and is never a channel; admin Slack bots aren't
available yet. The kind cannot change later: remove the account and add it
again. This saves only a reference: provider credentials stay with the
messaging service and are never sent here.

```text
catalex accounts add [flags]
```

Examples:

```sh
  catalex accounts add --platform slack --name Work
  catalex accounts add --platform whatsapp --name "Admin WhatsApp" --admin
```

Flags:

```text
      --admin[=true|false]   Add an admin account, which reaches every agent and is never a channel
      --name string          Display name of the account
      --platform string      Messaging platform: slack, whatsapp, googlechat, whatsapp_personal, teams, discord or telegram
```

## catalex accounts admins

Show or change who may use an admin account.

An admin account admits only the people on its admin list: email addresses
for a Slack account and phone numbers with their country code for a
WhatsApp account. An empty list admits no one. Being on an agent account's
allowlist never puts a person on an admin list.

```text
catalex accounts admins
```

Examples:

```sh
  catalex accounts admins list ACCOUNT_ID
  catalex accounts admins add ACCOUNT_ID --email owner@example.com
```

## catalex accounts admins add

Add people to an admin account's list.

Add email addresses (Slack) or phone numbers with their country code
(WhatsApp) to an admin account's list; repeat a flag for each. People
already on the list stay. The change applies to their next message.

```text
catalex accounts admins add ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts admins add ACCOUNT_ID --email owner@example.com
  catalex accounts admins add ACCOUNT_ID --phone +447700900123
```

Flags:

```text
      --email strings   A Slack person's email address; repeat for each
      --phone strings   A WhatsApp phone number with its country code, such as +447700900123; repeat for each
```

## catalex accounts admins list

List the people an admin account admits.

```text
catalex accounts admins list ACCOUNT_ID
```

Examples:

```sh
  catalex accounts admins list ACCOUNT_ID
  catalex accounts admins list ACCOUNT_ID --json
```

## catalex accounts admins remove

Remove people from an admin account's list.

Remove email addresses or phone numbers from an admin account's list;
repeat a flag for each. A removed person is refused at their next message.

```text
catalex accounts admins remove ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts admins remove ACCOUNT_ID --email colleague@example.com
```

Flags:

```text
      --email strings   A Slack person's email address; repeat for each
      --phone strings   A WhatsApp phone number with its country code, such as +447700900123; repeat for each
```

## catalex accounts agents

Remove an agent from a shared account or set its reply style there.

```text
catalex accounts agents
```

Examples:

```sh
  catalex accounts agents remove ACCOUNT_ID --agent AGENT_ID
  catalex accounts agents engagement show ACCOUNT_ID --agent AGENT_ID
```

## catalex accounts agents engagement

Show or set an agent's reply style on a shared account.

```text
catalex accounts agents engagement
```

Examples:

```sh
  catalex accounts agents engagement show ACCOUNT_ID --agent AGENT_ID
  catalex accounts agents engagement set ACCOUNT_ID --agent AGENT_ID quiet
```

## catalex accounts agents engagement set

Set how often an agent joins conversations on a shared account.

Set the agent's reply style on this account to quiet, natural or chatty
(low, medium and high also work), or default to use the agent's own setting.
It applies to the agent's next message on the account and changes nothing on
its other channels.

```text
catalex accounts agents engagement set ACCOUNT_ID --agent AGENT_ID VALUE [flags]
```

Examples:

```sh
  catalex accounts agents engagement set ACCOUNT_ID --agent AGENT_ID chatty
  catalex accounts agents engagement set ACCOUNT_ID --agent AGENT_ID default
```

Flags:

```text
      --agent string   Agent ID
```

## catalex accounts agents engagement show

Show how often an agent joins conversations on a shared account.

Show the agent's reply style on the account: Quiet, Natural or Chatty, or
its own default (set on the agent) when the account has no override. --json
keeps the service's value: low, medium or high.

```text
catalex accounts agents engagement show ACCOUNT_ID --agent AGENT_ID [flags]
```

Examples:

```sh
  catalex accounts agents engagement show ACCOUNT_ID --agent AGENT_ID
```

Flags:

```text
      --agent string   Agent ID
```

## catalex accounts agents remove

Remove an agent from a shared account.

Remove one agent from an account several agents share. The account stays
linked while other agents use it; removing the last agent disconnects it.
The command asks first (default No), or --yes confirms. Without a terminal
it refuses unless --yes is given.

```text
catalex accounts agents remove ACCOUNT_ID --agent AGENT_ID [flags]
```

Examples:

```sh
  catalex accounts agents remove ACCOUNT_ID --agent AGENT_ID
  catalex accounts agents remove ACCOUNT_ID --agent AGENT_ID --yes
```

Flags:

```text
      --agent string       Agent ID to remove
      --yes[=true|false]   Confirm without asking
```

## catalex accounts agents settings

Show or set an agent's own settings on a shared account.

Show or set what is the agent's own on a shared account: Pause after you
reply (how long it stays quiet in a chat after you reply there yourself), Your
prefix in groups (what starts a group message of yours for the agent) and Who
it replies to in the chats it serves. Another agent on the same number keeps
its own.

```text
catalex accounts agents settings
```

Examples:

```sh
  catalex accounts agents settings show ACCOUNT_ID --agent AGENT_ID
  catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID owner_pause_minutes=30
  catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID owner_trigger=!
  catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID answers=owner
```

## catalex accounts agents settings set

Change an agent's settings on a shared account.

Change the named settings of the agent and keep the others. A minutes
setting takes a whole number in its range, or off. A marker setting, such
as owner_trigger, takes the text that starts a group message of yours for
the agent: 1 to its maximum characters, with no spaces. A choice setting,
such as answers, takes one of its options: everyone for anyone in the chat, or owner for only you.
It applies from the agent's next message and changes nothing for the number's other agents.

```text
catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID NAME=VALUE... [flags]
```

Examples:

```sh
  catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID owner_pause_minutes=30
  catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID owner_pause_minutes=off
  catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID owner_trigger=!
  catalex accounts agents settings set ACCOUNT_ID --agent AGENT_ID answers=owner
```

Flags:

```text
      --agent string   Agent ID
```

## catalex accounts agents settings show

Show an agent's settings on a shared account.

```text
catalex accounts agents settings show ACCOUNT_ID --agent AGENT_ID [flags]
```

Examples:

```sh
  catalex accounts agents settings show ACCOUNT_ID --agent AGENT_ID
```

Flags:

```text
      --agent string   Agent ID
```

## catalex accounts agents switches

Show or set an agent's slash commands and system messages on a channel.

Show or set two switches of an agent on one channel. Slash commands decides
whether messages such as /help, /status and /new work in the channel's chats;
off, a message starting with / reaches the agent as ordinary text. System
messages decides whether CatalEx's own notices reach the people in the channel;
off, the notices still show in the app. Another channel of the agent, and
another agent on the channel, keep their own.

```text
catalex accounts agents switches
```

Examples:

```sh
  catalex accounts agents switches show ACCOUNT_ID --agent AGENT_ID
  catalex accounts agents switches set ACCOUNT_ID --agent AGENT_ID --chat-commands off
```

## catalex accounts agents switches set

Change an agent's switches on a channel.

Change the switches you name and keep the other. It applies from the agent's next message.

```text
catalex accounts agents switches set ACCOUNT_ID --agent AGENT_ID [--chat-commands on|off] [--system-messages on|off] [flags]
```

Examples:

```sh
  catalex accounts agents switches set ACCOUNT_ID --agent AGENT_ID --chat-commands off
  catalex accounts agents switches set ACCOUNT_ID --agent AGENT_ID --chat-commands on --system-messages on
```

Flags:

```text
      --agent string             Agent ID
      --chat-commands string     Slash commands: whether /help, /status and the others work in this channel: on or off
      --system-messages string   Whether CatalEx's own notices reach the people in this channel: on or off
```

## catalex accounts agents switches show

Show an agent's switches on a channel.

```text
catalex accounts agents switches show ACCOUNT_ID --agent AGENT_ID [flags]
```

Examples:

```sh
  catalex accounts agents switches show ACCOUNT_ID --agent AGENT_ID
```

Flags:

```text
      --agent string   Agent ID
```

## catalex accounts candidates

List the people and groups that can reach an account.

List the people and groups an account's owner can let reach the agent, each with
the entry to give catalex accounts access set: person entries to --allow,
group entries to --groups. With no flags it lists the top 100: the most recent
chats first, then saved contacts by name. --search looks for the people and
groups whose name or number matches. On a number shared by agents, a HELD BY
column names every agent that holds a row.
--groups lists the groups the account is in instead, the 100 most recent unless
--limit asks for more, with the agents that hold each; a cut list ends with a
note to narrow it with --search.

```text
catalex accounts candidates ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts candidates ACCOUNT_ID
  catalex accounts candidates ACCOUNT_ID --search family --limit 10
  catalex accounts candidates ACCOUNT_ID --agent AGENT_ID
  catalex accounts candidates ACCOUNT_ID --groups --search family
```

Flags:

```text
      --agent string          Agent ID whose entries on a shared account mark who is already added
      --groups[=true|false]   List the groups the account is in, with who holds each (the newest 100 unless --limit)
      --limit int             Show at most this many; the service bounds the list (default 100)
      --search string         Search the people and groups by name or number
```

## catalex accounts chats

List an account's chats and read a chat's messages.

List an account's chats, newest first, each titled by its person, and read
a chat's messages. By default the list is this computer's chats; with
controller.show_other_computers_chats set (catalex settings set
controller.show_other_computers_chats=true) it also lists the chats the
messaging service holds for the account on your other computers and those
whose messages were all over a rate limit.

```text
catalex accounts chats
```

Examples:

```sh
  catalex accounts chats list ACCOUNT_ID
  catalex accounts chats show ACCOUNT_ID CHAT
```

## catalex accounts chats activity

Show whether the agent works on a chat on this computer.

Show whether this computer's agent is working a turn of a chat, as the app's
Working mark does, wherever the chat is in the list. CatalEx reads it from
this computer's own session of the chat, never from the messaging service.
--json carries it as data.activity: running, idle, or absent when this
computer holds no session of the chat.

```text
catalex accounts chats activity ACCOUNT_ID CHAT
```

Examples:

```sh
  catalex accounts chats activity ACCOUNT_ID CHAT
  catalex accounts chats activity ACCOUNT_ID CHAT --json
```

## catalex accounts chats answer

Answer a messaging chat's question.

Answer a question the agent asked in a Slack, WhatsApp or Google Chat
conversation, with a choice ID from accounts chats show (--option) or a
typed answer (standard input or --text-file).

```text
catalex accounts chats answer ACCOUNT_ID CHAT [flags]
```

Examples:

```sh
  catalex accounts chats answer ACCOUNT_ID CHAT --operation OPERATION_ID --option yes
  echo "Use staging" | catalex accounts chats answer ACCOUNT_ID CHAT --operation OPERATION_ID
```

Flags:

```text
      --operation string   Operation ID of the open request, from accounts chats show
      --option string      Option ID the request lists, such as allow or deny
      --text-file string   Read a typed answer from this file instead of standard input
```

## catalex accounts chats approve

Approve or deny a messaging chat's permission request.

Decide a permission request the agent raised in a Slack, WhatsApp or Google
Chat conversation, with one of its option IDs from accounts chats show,
denial included. The decision is signed with this device's key after you
confirm (--confirm-signing confirms without asking), so the agent's computer
can check it came from a device you trust; a device that is not trusted is
refused. The person at this computer is recorded as the decider, the agent
continues, and the provider's card shows who decided.

```text
catalex accounts chats approve ACCOUNT_ID CHAT [flags]
```

Examples:

```sh
  catalex accounts chats approve ACCOUNT_ID CHAT --operation OPERATION_ID --option allow
  catalex accounts chats approve ACCOUNT_ID CHAT --operation OPERATION_ID --option deny
```

Flags:

```text
      --operation string   Operation ID of the open request, from accounts chats show
      --option string      Option ID the request lists, such as allow or deny
```

## catalex accounts chats delete

Start a messaging chat fresh and stop its agent.

Start one chat of a messaging account fresh: the agent's context for it is
reset on CatalEx and on this computer, and its running agent stops, even in
the middle of a turn. The message history is kept and the agent can still
read it; messages in the messaging app stay. The person's next message
starts a new session.
Name the chat by its reference (CHAT, with --expected-session set to its
service_session_id from accounts chats list --json), or a throttled-only
conversation with --conversation. Without --yes a terminal is asked first.
After an uncertain result repeat the command with the same --operation-id.

```text
catalex accounts chats delete ACCOUNT_ID [CHAT] [flags]
```

Examples:

```sh
  catalex accounts chats delete ACCOUNT_ID CHAT --expected-session SESSION_ID
  catalex accounts chats delete ACCOUNT_ID --conversation KEY --yes
  catalex accounts chats delete ACCOUNT_ID CHAT --expected-session SESSION_ID --operation-id ORIGINAL_ID --yes --json
```

Flags:

```text
      --conversation string       Delete the throttled-only messages of this provider conversation instead of a chat
      --expected-session string   The chat's service_session_id from accounts chats list --json
      --operation-id string       Repeat a delete using its original operation ID
      --yes[=true|false]          Start fresh without asking; the agent session is reset and the message history is kept
```

## catalex accounts chats list

List an account's chats, newest first, one page at a time.

```text
catalex accounts chats list ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts chats list ACCOUNT_ID
  catalex accounts chats list ACCOUNT_ID --limit 10 --cursor CURSOR --json
```

Flags:

```text
      --cursor string   Continue from the cursor a previous page printed
      --limit int       Read at most this many chats; CatalEx bounds a page
```

## catalex accounts chats requests

List the requests the account's agent is waiting on, across its chats.

List every open permission request and question the agent raised in any
chat of a Slack, WhatsApp or Google Chat account, with the chat it came
from. Decide one with accounts chats approve or accounts chats answer;
the CatalEx app shows the same requests.

```text
catalex accounts chats requests ACCOUNT_ID
```

Examples:

```sh
  catalex accounts chats requests ACCOUNT_ID
  catalex accounts chats requests ACCOUNT_ID --json
```

## catalex accounts chats running

Show whether a turn is running in a messaging chat.

Show whether the chat's agent is running a turn, which is the only time
the app offers Stop. --json carries it as data.running.

```text
catalex accounts chats running ACCOUNT_ID CHAT
```

Examples:

```sh
  catalex accounts chats running ACCOUNT_ID CHAT
  catalex accounts chats running ACCOUNT_ID CHAT --json
```

## catalex accounts chats send

Write in a messaging chat as its owner.

Write a message in a chat of a messaging account, as the app's message box
does: text, files or both. Each --file is stored on this computer's own
session of the chat first, so a chat this computer holds no session of takes
text only. The message enters the chat as your input and is never posted to the
messaging app; the agent's reply to the turn it starts is shown only to you,
where accounts chats show reads it. Name the chat by its reference from
catalex accounts chats list. The chat's agent must be viewable on the web
(catalex agents edit AGENT --web-view on). A private chat takes no message
here, since CatalEx Cloud would hold its text. The same --operation-id sends a
message once, so repeat it with the original ID after an uncertain result.

```text
catalex accounts chats send ACCOUNT_ID CHAT [flags]
```

Examples:

```sh
  catalex accounts chats send ACCOUNT_ID CHAT --text "Please summarise today's requests"
  catalex accounts chats send ACCOUNT_ID CHAT --file report.pdf --file chart.png
  catalex accounts chats send ACCOUNT_ID CHAT --text "Retry" --operation-id ORIGINAL_ID --json
```

Flags:

```text
      --file stringArray      A file to send with the message; repeat for each. Without --text the message is the files alone
      --operation-id string   Repeat a send using its original operation ID; it sends the message once
      --text string           The message to write in the chat
```

## catalex accounts chats show

Read one page of a chat's messages, oldest first.

Read one page of a chat's messages, oldest first, by the chat that
catalex accounts chats list names. CatalEx reads them from the
messaging service and keeps a copy; when the service does not answer, it
shows its copy.

```text
catalex accounts chats show ACCOUNT_ID CHAT [flags]
```

Examples:

```sh
  catalex accounts chats show ACCOUNT_ID CHAT
  catalex accounts chats show ACCOUNT_ID CHAT --cursor CURSOR --json
```

Flags:

```text
      --cursor string   Continue from the cursor a previous page printed
      --limit int       Read at most this many messages; CatalEx bounds a page
```

## catalex accounts chats stop

Stop the turn running in a messaging chat.

Stop the turn the chat's agent is running, as the app's Stop button does.
Stopping a chat with no running turn changes nothing. Read whether a turn
runs with catalex accounts chats running.

```text
catalex accounts chats stop ACCOUNT_ID CHAT
```

Examples:

```sh
  catalex accounts chats stop ACCOUNT_ID CHAT
  catalex accounts chats stop ACCOUNT_ID CHAT --json
```

## catalex accounts clear-setups

Remove every account whose setup was started and not finished.

Remove each agent account added for an agent whose setup was started and
not finished, so no agent has a channel on it yet. A channel setup is either
finished or cleared; CatalEx keeps nothing to finish later. An app whose
setup CatalEx holds also ends that setup at the service. Accounts with a
channel, available accounts and admin accounts are never touched. Run it
again after a failure; it asks nothing.

```text
catalex accounts clear-setups [flags]
```

Examples:

```sh
  catalex accounts clear-setups
  catalex accounts clear-setups --agent AGENT_ID
```

Flags:

```text
      --agent string   Clear only the setups started for this agent ID
```

## catalex accounts entries

Show or change the entries each agent answers on a shared account.

Several agents can share one linked number. Each answers the entries it
holds: a phone number, a prefix ending in * such as +44*, or a group:<id>
from catalex accounts candidates. The most specific entry answers: one agent
can hold five numbers and another +91* for the rest. Two agents can't hold the
same entry; an entry another agent holds is not added, is listed with that
agent, and the command exits with status 5. An add or move that takes senders
from another agent's prefix asks first (default No), or --yes confirms;
without a terminal or --yes it saves nothing and exits 5 (ENTRY_COVERED).
A CatalEx service without this rule refuses every overlapping entry.

```text
catalex accounts entries
```

Examples:

```sh
  catalex accounts entries show ACCOUNT_ID
  catalex accounts entries add ACCOUNT_ID --agent AGENT_ID +44*
```

## catalex accounts entries add

Add entries to an agent, joining the account when it is not on it yet.

```text
catalex accounts entries add ACCOUNT_ID --agent AGENT_ID [ENTRY...] [--group NAME_OR_ID]... [flags]
```

Examples:

```sh
  catalex accounts entries add ACCOUNT_ID --agent AGENT_ID +44* +919820041712
  catalex accounts entries add ACCOUNT_ID --agent AGENT_ID --group Family
  catalex accounts entries add ACCOUNT_ID --agent AGENT_ID +919820041712 --yes
```

Flags:

```text
      --agent string        Agent ID
      --group stringArray   A group: group:<id>, its id or its exact name; repeat for more
      --yes[=true|false]    Confirm taking entries from another agent's prefix without asking
```

## catalex accounts entries move

Move entries from one agent to another.

```text
catalex accounts entries move ACCOUNT_ID --from AGENT_ID --to AGENT_ID ENTRY... [flags]
```

Examples:

```sh
  catalex accounts entries move ACCOUNT_ID --from AGENT_ID --to AGENT_ID +44*
  catalex accounts entries move ACCOUNT_ID --from AGENT_ID --to AGENT_ID +919820041712 --yes
```

Flags:

```text
      --from string        Agent ID that holds the entries now
      --to string          Agent ID that takes the entries
      --yes[=true|false]   Confirm taking entries from another agent's prefix without asking
```

## catalex accounts entries remove

Remove entries from an agent.

```text
catalex accounts entries remove ACCOUNT_ID --agent AGENT_ID [ENTRY...] [--group NAME_OR_ID]... [flags]
```

Examples:

```sh
  catalex accounts entries remove ACCOUNT_ID --agent AGENT_ID +44* +919820041712
  catalex accounts entries remove ACCOUNT_ID --agent AGENT_ID --group Family
```

Flags:

```text
      --agent string        Agent ID
      --group stringArray   A group: group:<id>, its id or its exact name; repeat for more
```

## catalex accounts entries show

Show the agents of an account with their entries.

```text
catalex accounts entries show ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts entries show ACCOUNT_ID
  catalex accounts entries show ACCOUNT_ID --agent AGENT_ID
```

Flags:

```text
      --agent string   Show only this agent ID
```

## catalex accounts health

Show each account's health and how to fix it.

Show each Slack, WhatsApp and Google Chat account's own health from the
messaging service you are signed in to: Healthy, Needs attention, Check
incomplete, or Not checked when the service has not checked it yet. It needs
you to be signed in. Fixes
for an account that needs attention are printed after the list. --json
carries each account's codes, remedy actions and counts.

```text
catalex accounts health [ACCOUNT_ID]
```

Examples:

```sh
  catalex accounts health
  catalex accounts health ACCOUNT_ID --json
```

## catalex accounts limits

Show or change an account's rate limits and throttled messages.

Show or change an account's rate limits, with this window's use. Messages
over a limit start no work and get no reply, reaction or read receipt; the
messaging service keeps them for you to review with throttled. CatalEx
commands and answers to questions never count. Every limit is off until set.

```text
catalex accounts limits
```

Examples:

```sh
  catalex accounts limits show ACCOUNT_ID
  catalex accounts limits set ACCOUNT_ID --per-person-hour 20
```

## catalex accounts limits set

Change an account's rate limits.

Change the limits named by flags and keep the others. Each takes a whole
number of at least 1, or none to remove the limit. An hour is the last 60
minutes and a day the last 24 hours. A value above the messaging
service's ceiling is refused with RATE_LIMIT_ABOVE_CEILING.

```text
catalex accounts limits set ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts limits set ACCOUNT_ID --per-person-hour 20 --total-day 500
  catalex accounts limits set ACCOUNT_ID --new-people-day 5
  catalex accounts limits set ACCOUNT_ID --turns none
```

Flags:

```text
      --agent string             Agent ID whose limits on a shared account to use; a shared account needs it
      --new-people-day string    New people, per day: a whole number, or none
      --people-day string        People, per day: a whole number, or none
      --people-hour string       People, per hour: a whole number, or none
      --per-person-day string    Messages per person, per day: a whole number, or none
      --per-person-hour string   Messages per person, per hour: a whole number, or none
      --revision int             Rules revision from catalex accounts limits show; omitted reads it first
      --total-day string         Messages in total, per day: a whole number, or none
      --total-hour string        Messages in total, per hour: a whole number, or none
      --turns string             Turns at once: a whole number, or none
```

## catalex accounts limits show

Show an account's limits with this window's use.

```text
catalex accounts limits show ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts limits show ACCOUNT_ID
```

Flags:

```text
      --agent string   Agent ID whose limits on a shared account to use; a shared account needs it
```

## catalex accounts limits throttled

List an account's most recent throttled messages.

```text
catalex accounts limits throttled ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts limits throttled ACCOUNT_ID
  catalex accounts limits throttled ACCOUNT_ID --limit 10 --json
```

Flags:

```text
      --limit int   Show at most this many, newest first; the service bounds the list
```

## catalex accounts list

List accounts with their kind, state, agent and rules.

List the Slack, WhatsApp and Google Chat accounts with their kind (agent or
admin), state (Setup not finished, Available, Used by an agent, or Ready for
an admin account) and rules: how many people are allowed and blocked and how
many limits are set. An account the messaging service reports as degraded adds
· Needs attention to its state, and its fixes are printed after the list.
--json carries the same fields, the rules as "rules" and the account's
health as "health" (as accounts health shows it) when you are signed in.

```text
catalex accounts list
```

Examples:

```sh
  catalex accounts list
  catalex accounts list --json
```

## catalex accounts local-direct

Connect a messaging account's bot from this computer, so CatalEx Cloud never holds its token.

Connect a messaging account's bot from this computer instead of through
CatalEx Cloud. The bot's token is entered here, checked with the messaging
app from this computer and kept sealed on it; CatalEx Cloud never receives
it. These commands work on the selected
computer only, never with --computer.

```text
catalex accounts local-direct
```

Examples:

```sh
  catalex accounts local-direct list
  catalex accounts local-direct setup ACCOUNT_ID --platform telegram
  catalex accounts local-direct remove ACCOUNT_ID
```

## catalex accounts local-direct list

List the accounts that connect from this computer.

List the accounts whose bot connects from this computer, the bot each
token signs in as and when it was saved, and the messaging apps this
computer can connect itself. No token is shown. Read-only.

```text
catalex accounts local-direct list
```

Examples:

```sh
  catalex accounts local-direct list
  catalex accounts local-direct list --json
```

## catalex accounts local-direct remove

Stop connecting an account from this computer and delete its token here.

Delete the account's bot token from this computer, so it no longer connects
the account. The bot itself, and the account at CatalEx Cloud, stay as they
are. Removing an account that does not connect from this computer changes
nothing.

```text
catalex accounts local-direct remove ACCOUNT_ID
```

Examples:

```sh
  catalex accounts local-direct remove ACCOUNT_ID
  catalex accounts local-direct remove ACCOUNT_ID --json
```

## catalex accounts local-direct setup

Check a bot token on this computer and keep it here for the account.

Give the account's bot token to this computer: it checks the token with the
messaging app from here and keeps it sealed on this computer, replacing a
token kept before; CatalEx Cloud never receives it. A token the app refuses
keeps nothing. Read the token from an owned private --token-file or piped
--token-stdin; on a terminal without either, it is asked for hidden. Never
pass a token as an argument.

This computer does not receive or answer the account's messages yet: a
later CatalEx update starts the connection with the token kept here.

```text
catalex accounts local-direct setup ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts local-direct setup ACCOUNT_ID --platform telegram
  catalex accounts local-direct setup ACCOUNT_ID --platform telegram --token-file /private/bot.token
  catalex accounts local-direct setup ACCOUNT_ID --platform telegram --token-stdin < /private/bot.token --json
```

Flags:

```text
      --platform string            The account's messaging app, by its catalogue ID, such as telegram
      --token-file string          Read the bot token from an owned private file
      --token-stdin[=true|false]   Read the bot token from piped standard input
```

## catalex accounts manager

Manage a number's CatalEx Manager group.

```text
catalex accounts manager
```

Examples:

```sh
  catalex accounts manager recreate ACCOUNT_ID
```

## catalex accounts manager recreate

Create the CatalEx Manager group of a number again.

Create the CatalEx Manager group of a connected number again. The group is the
chat where you list and manage your agents; the old one, if any, stops being
the manager channel. A number that is not connected is refused.

```text
catalex accounts manager recreate ACCOUNT_ID
```

Examples:

```sh
  catalex accounts manager recreate ACCOUNT_ID
```

## catalex accounts remove

Remove a saved account.

Remove a saved account after confirmation (default No). Provider
credentials are not touched, except that an app whose setup CatalEx holds
stops answering and its conversations are kept (removed for a linked
number). A Slack app is also uninstalled from its workspace. A Google Chat
app that CatalEx's automatic setup built on this computer is deleted with
its Google Cloud project, which Google keeps restorable for 30 days
(gcloud projects undelete PROJECT). Other apps and their keys stay in the
provider's console until you delete them there. An app that cannot be
removed does not stop the removal: the result names it and how to delete
it yourself. Without a terminal, use --yes to confirm.

```text
catalex accounts remove ID [flags]
```

Examples:

```sh
  catalex accounts remove ACCOUNT_ID
  catalex accounts remove ACCOUNT_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm removing the saved account without asking
```

## catalex accounts remove-link

Remove a shared number that no agent uses.

Remove a shared number that has no agents left and disconnect its device.
The command asks first (default No), or --yes confirms. Without a terminal
it refuses unless --yes is given. A number that still has agents is refused
(exit 5): remove its agents first.

```text
catalex accounts remove-link ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts remove-link ACCOUNT_ID
  catalex accounts remove-link ACCOUNT_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm without asking
```

## catalex accounts routes

List or remove the channels of agents whose computer is offline or removed.

A Slack bot, WhatsApp Business number or Google Chat app routes to one agent. When that
agent's computer is offline or was removed, the channel stays routed to it. show lists
them; remove leaves the channel without an agent so it can connect to another one. A
channel whose computer is connected is refused (exit 5): remove it from that computer.

```text
catalex accounts routes
```

Examples:

```sh
  catalex accounts routes show
  catalex accounts routes remove ACCOUNT_ID --yes
```

## catalex accounts routes remove

Remove a channel from an agent on an offline computer.

```text
catalex accounts routes remove ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts routes remove ACCOUNT_ID
  catalex accounts routes remove ACCOUNT_ID --yes
```

Flags:

```text
      --provider string    Only look among this provider's channels
      --yes[=true|false]   Confirm without asking
```

## catalex accounts routes show

List the channels of agents on offline computers.

```text
catalex accounts routes show [flags]
```

Examples:

```sh
  catalex accounts routes show
  catalex accounts routes show --provider slack
```

Flags:

```text
      --provider string   Only this provider's channels
```

## catalex accounts template

Show or change the template an account uses to start conversations.

Show or change the approved template an account sends when an agent starts a
conversation outside the app's delivery window. The template needs exactly one
body parameter, which carries the agent's text. Only an account whose app sends
templates has one. Without a template, such a message is held until the person
next writes.

```text
catalex accounts template
```

Examples:

```sh
  catalex accounts template show ACCOUNT_ID
  catalex accounts template set ACCOUNT_ID --name agent_message --language en
```

## catalex accounts template clear

Remove an account's proactive template.

Remove the account's proactive template. A message an agent starts outside the
app's delivery window is then held until the person next writes.

```text
catalex accounts template clear ACCOUNT_ID
```

Examples:

```sh
  catalex accounts template clear ACCOUNT_ID
```

## catalex accounts template set

Register an account's proactive template.

Register the template an account sends to start a conversation, by the name
and language your app approved. It replaces the account's earlier template.
The app must approve a template with exactly one body parameter; a template of
another shape is refused with TEMPLATE_PARAMETERS_INVALID when the app lets
CatalEx read it, and otherwise fails at its first send.

```text
catalex accounts template set ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex accounts template set ACCOUNT_ID --name agent_message --language en
```

Flags:

```text
      --language string   Language code of the approved template, such as en
      --name string       Name of the template your app approved
```

## catalex accounts template show

Show an account's proactive template.

```text
catalex accounts template show ACCOUNT_ID
```

Examples:

```sh
  catalex accounts template show ACCOUNT_ID
```

## catalex agents

Manage the selected computer's saved agents.

```text
catalex agents
```

Examples:

```sh
  catalex agents list
  catalex agents add --name Helper --folder /path/on/computer
```

## catalex agents activity

List settings changes made to an agent.

List the settings changes made to an agent, newest first, with the time and
where each was made: an admin Slack app or WhatsApp number, with the
account and the person, or catalex or the CatalEx app on its computer.

```text
catalex agents activity AGENT_ID
```

Examples:

```sh
  catalex agents activity AGENT_ID
  catalex agents activity AGENT_ID --json
```

## catalex agents add

Add an agent with its folder and AI settings.

Add an agent that works in a folder on the selected computer.
The folder is resolved there, never against this terminal's directory.
Without --agent, --model or --effort the defaults for new agents apply.
This registers a bare folder. To bring an existing Claude Code or Codex agent
folder to CatalEx, use catalex agents onboard: it adapts the folder's
instructions and settings so they still apply when CatalEx runs the agent.

```text
catalex agents add [flags]
```

Examples:

```sh
  catalex agents add --name Helper --folder /Users/me/project
  catalex agents add --name Helper --folder /Users/me/project --agent claude --model haiku
  catalex agents add --name Doctor --folder /Users/me/doctor-agent --agent claude --isolation folder
```

Flags:

```text
      --agent string                AI provider the agent runs on: codex or claude (from catalex providers)
      --effort string               Reasoning effort the model supports, such as low, medium or high
      --folder string               Absolute existing folder on the selected computer
      --isolation string            folder: start the Claude Code agent with only its folder's settings and MCP servers; none: the default
      --model string                Verified model ID from catalex defaults show; empty uses the provider's own default
      --name string                 Display name of the agent
      --person-arg string           SERVER=FLAG[,DETAILS_FLAG]: the folder's MCP server and the flag that picks its person; CatalEx starts that server with the flag set to each chat's person ID, and with DETAILS_FLAG, when given, set to the person's details as JSON, such as their name and phone number, left out when CatalEx has none (Claude Code only; the folder's files stay as they are)
      --use-defaults[=true|false]   Use the defaults for new agents instead of --agent, --model and --effort
```

## catalex agents audit

Show who can reach your agents and what other people's chats may make them do.

Show, for each agent on the selected computer or the one --agent names: each
chat that can reach it with its audience and why, what other people's chats
may do (the shared profile, Isolate and the suggestions from the agent's
earlier sessions), the grants with their last use, the Never allowed list,
the recent decisions, and the credentials the agent could own. The chats,
grants and decisions come from CatalEx Cloud and need you signed in; without
them the rest is still shown.

```text
catalex agents audit [flags]
```

Examples:

```sh
  catalex agents audit
  catalex agents audit --agent AGENT_ID
  catalex agents audit --agent AGENT_ID --json
```

Flags:

```text
      --agent string   Show only this agent ID
```

## catalex agents behavior

Show or change saved engagement and writing preferences.

Show saved preferences and the server's application state. Supply only the
preferences to change; omitted flags keep their saved values. The revision
is read first unless --revision names it. A save does not prove native
application. Frequency is loose send guidance; complete long replies remain
valid.
Removing managed Humanizer guidance keeps existing chat history.
Rich formats are the formats CatalEx shows in replies besides text: charts and
graphs, and interactive cards. Each is allowed unless set to not_allowed;
with both not_allowed, replies are text only. While charts are allowed,
CatalEx also suggests a chart where one helps. Media sharing decides whether the
agent shares files, images and audio through CatalEx; when not_allowed, it
answers in text instead.

```text
catalex agents behavior [flags]
```

Examples:

```sh
  catalex agents behavior --agent ID
  catalex agents behavior --agent ID --engagement-frequency quiet
  catalex agents behavior --agent ID --tone professional --humanize-outputs=false
  catalex agents behavior --agent ID --charts not_allowed --interactive-cards allowed
  catalex agents behavior --agent ID --share-media not_allowed
```

Flags:

```text
      --agent string                    Saved agent ID
      --charts string                   Show charts and graphs in replies: allowed or not_allowed
      --engagement-frequency string     Reply style, a loose send cadence: quiet, natural or chatty (low, medium and high also work)
      --humanize-outputs[=true|false]   Use managed Humanizer writing guidance; =false removes future managed selection, keeping history
      --interactive-cards string        Show interactive cards in replies: allowed or not_allowed
      --revision int                    Expected behavior revision; a stale revision is refused without retrying
      --share-media string              Share files, images and audio through CatalEx: allowed or not_allowed
      --tone string                     Writing tone: default, professional or friendly
```

## catalex agents credentials

Make credentials of an agent's own instead of yours.

```text
catalex agents credentials
```

Examples:

```sh
  catalex agents credentials create AGENT_ID --kind repository_key --name acme/site
```

## catalex agents credentials create

Make a key or token file in the agent's home and show what to add on the provider's side.

Make a credential the agent uses instead of yours, in its private agent home
on its computer:

  repository_key  an SSH key for one repository (--name owner/name); add its
                  public key as the repository's deploy key
  scoped_token    a file for a token limited to one repository
  registry_token  a file for a read-only package registry token (--name is the
                  registry's host)

Asking again for one that exists shows it and changes nothing.

```text
catalex agents credentials create AGENT_ID --kind KIND --name NAME [flags]
```

Examples:

```sh
  catalex agents credentials create AGENT_ID --kind repository_key --name acme/site
  catalex agents credentials create AGENT_ID --kind registry_token --name registry.npmjs.org
```

Flags:

```text
      --kind string   repository_key, scoped_token or registry_token
      --name string   The repository as owner/name, or the registry's host
```

## catalex agents delete

Delete a saved agent and everything CatalEx keeps for it.

Delete a saved agent and everything CatalEx keeps for it: its conversations,
files and the connected accounts only it uses and its unfinished channel setups, on this
computer and in CatalEx Cloud. This can't be undone. Its folder and your files stay.
The command names the accounts and setups it removes and asks first (default No), or
--yes confirms. Without a terminal it refuses unless --yes is given.
For a shared number where other agents stay, it also says who will answer the
agent's numbers, and afterwards who answers each one now.
If the cloud cannot be reached, the data there is erased when this computer
reconnects. After an uncertain result repeat the command with the same
--operation-id.
With --computer NAME_OR_ID the agent is one of another computer of the account,
online or offline: CatalEx Cloud erases it now and that computer erases it when it
next connects. Its confirmation names the computer. Needs a CatalEx sign-in on this
device; this computer's own agent is deleted without --computer.

```text
catalex agents delete AGENT_ID [flags]
```

Examples:

```sh
  catalex agents delete AGENT_ID
  catalex agents delete AGENT_ID --computer "Office VM"
  catalex agents delete AGENT_ID --yes
  catalex agents delete AGENT_ID --operation-id ORIGINAL_ID --yes --json
```

Flags:

```text
      --operation-id string   Repeat a delete using its original operation ID
      --yes[=true|false]      Confirm without asking; the agent, its conversations, files and the accounts only it uses are deleted, and a WhatsApp Personal number is disconnected
```

## catalex agents discover

List agent folders where Claude Code or Codex ran lately.

List up to 12 folders on this computer where Claude Code or Codex ran
lately and that are set up as an agent, newest first, one per folder,
as candidates to connect with agents onboard. A folder is set up as an
agent when it holds SOUL.md or IDENTITY.md, or a Claude Code output
style that replaces the coding prompt, or when it holds CLAUDE.md
or AGENTS.md and no build manifest (package.json, go.mod and the
like). Code projects, git worktrees and temporary folders are not
listed, nor are your home folder, CatalEx's own folders and hidden
tool folders (such as ~/.claude-mem). The check reads a few small
files each time and changes nothing; whatever it cannot read counts
as absent, so an empty list is a valid answer.

```text
catalex agents discover
```

Examples:

```sh
  catalex agents discover
  catalex agents discover --json
```

## catalex agents edit

Rename an agent or change its AI, model and effort.

Change a saved agent. Unspecified values are kept. A model or effort
must be one the AI offers; otherwise the command fails with the valid options
(valid_options with --json) and saves nothing. An empty --model or --effort
saves nothing for that setting, so the next launch uses the default order
that catalex defaults show reports. A new chat
takes the agent's latest model and effort; an existing chat keeps the ones it started with.

Changing the AI, model or effort only saves them: CatalEx starts no session and
runs no AI. An AI that cannot start in the folder is reported when you send the
agent its next message. Moving the agent to another AI with --agent also repairs
its folder for that AI, as catalex agents onboard --apply does. A move whose
tool choices cannot be kept without widening them fails at once with
AGENT_TOOLS_NOT_CARRIED and saves nothing. Otherwise CatalEx carries the tool
choices to the new AI when its tools are first read, which --json data.tools
does right away: it holds the tool permissions after the carry. A finding that
needs you leaves the agent saved and the command failing, with the findings.
--no-onboard only saves the agent.

```text
catalex agents edit ID [flags]
```

Examples:

```sh
  catalex agents edit AGENT_ID --name Reviewer
  catalex agents edit AGENT_ID --model gpt-5 --effort high
  catalex agents edit AGENT_ID --model '' --effort ''
  catalex agents edit AGENT_ID --agent codex
  catalex agents edit AGENT_ID --agent codex --no-onboard
  catalex agents edit AGENT_ID --isolation folder
  catalex agents edit DOCTOR_ID --delegate-to PATIENT_ID
  catalex agents edit PATIENT_ID --person-arg clinic=--patient
  catalex agents edit AGENT_ID --proactive-send on
  catalex agents edit AGENT_ID --web-view on
```

Flags:

```text
      --agent string                AI provider the agent runs on: codex or claude (from catalex providers)
      --delegate-to strings         Agent IDs this agent may send messages to about one of its people, replacing the list; none clears it
      --effort string               Reasoning effort the model supports, such as low, medium or high
      --folder string               New absolute folder on the selected computer
      --isolation string            folder: start the Claude Code agent with only its folder's settings and MCP servers; none: clear it
      --message-new-people string   on or off: let your other agents ask this agent to write to someone who has never written to it, such as a customer whose booking changed; off by default. Only write to people who expect to hear from you: you are responsible for their consent, which CatalEx does not check. WhatsApp can limit or ban a number that writes to many people who don't know it; up to 20 new people a day unless you change the limit. The agent's own messages to new people also need --proactive-send on
      --model string                Verified model ID from catalex defaults show; empty uses the provider's own default
      --name string                 New display name
      --no-onboard[=true|false]     With --agent, only save the agent: leave its folder and tool choices as they are
      --person-arg string           SERVER=FLAG[,DETAILS_FLAG]: the folder's MCP server and the flag that picks its person; CatalEx starts that server with the flag set to each chat's person ID, and with DETAILS_FLAG, when given, set to the person's details as JSON, such as their name and phone number, left out when CatalEx has none (Claude Code only; the folder's files stay as they are); none clears it
      --proactive-send string       on or off: let the agent send messages to its people without being asked; off by default, and off stops its queued and held sends
      --use-defaults[=true|false]   Use the defaults for new agents instead of --agent, --model and --effort
      --web-view string             on or off: whether every conversation of the agent is viewable on the web, in a page you sign in to with Google; on by default, so turn it off here to close the view. It needs the messaging service's web view to be on. Only you change it, here or in the app
```

## catalex agents grants

List, add or revoke what a person or group may always make an agent do.

A grant always allows one action for one person or one group with one agent,
beyond the shared profile. Only you create one. It ends when you revoke it or
when its person or group can no longer reach the agent.

```text
catalex agents grants
```

Examples:

```sh
  catalex agents grants list
  catalex agents grants add --agent AGENT_ID --person PERSON_REF --action command:'git push'
  catalex agents grants revoke GRANT_ID
```

## catalex agents grants add

Always allow one action for one person or group.

```text
catalex agents grants add --agent AGENT_ID (--person PERSON_REF | --group GROUP_REF) --action KIND:VALUE [flags]
```

Examples:

```sh
  catalex agents grants add --agent AGENT_ID --person PERSON_REF --action command:'git push'
  catalex agents grants add --agent AGENT_ID --group GROUP_REF --action site:docs.example.com
```

Flags:

```text
      --action string   The action as KIND:VALUE, such as command:'git push'
      --agent string    Agent ID
      --group string    The group's conversation ref, from the agent's chats
      --person string   The person's ref, from the agent's chats
```

## catalex agents grants list

List the grants, with their last use.

```text
catalex agents grants list [flags]
```

Examples:

```sh
  catalex agents grants list
  catalex agents grants list --agent AGENT_ID
```

Flags:

```text
      --agent string   List only this agent's grants
```

## catalex agents grants revoke

Revoke a grant; the next such request asks you again.

```text
catalex agents grants revoke GRANT_ID
```

Examples:

```sh
  catalex agents grants revoke GRANT_ID
```

## catalex agents limits

Show or change an agent's rate limits across all its accounts.

Show or change one agent's own rate limits, counted across every Slack app
and WhatsApp number that reaches it, with this window's use. Token limits
count the tokens the agent's turns reported; once a window's tokens reach
the limit, new messages are not sent to the agent until the window ends,
and a turn already running finishes. Every limit but Turns at once is off
until set; a limit without one shows no limit and no throttled messages.
Turns at once is 10 until set: messages over it wait their turn on this
computer, and none restores 10. Saving keeps the use in the rolling windows.

The proactive limits cap the messages the agent sends without being asked
(catalex messages send): per hour and per day, and the new people it messages
per day. Unlike the others they are on by default; none restores the default.

```text
catalex agents limits
```

Examples:

```sh
  catalex agents limits show AGENT_ID
  catalex agents limits set AGENT_ID --day 100
```

## catalex agents limits set

Change an agent's rate limits.

Change the limits named by flags and keep the others. Each takes a whole
number of at least 1, or none to remove the limit. An hour is the last 60
minutes and a day the last 24 hours. A save keeps the use in those windows, so a throttled
agent stays throttled.

```text
catalex agents limits set AGENT_ID [flags]
```

Examples:

```sh
  catalex agents limits set AGENT_ID --day 100 --turns 2
  catalex agents limits set AGENT_ID --tokens-hour 50000 --tokens-day 400000
  catalex agents limits set AGENT_ID --hour none
  catalex agents limits set AGENT_ID --proactive-hour 10 --proactive-day 50
```

Flags:

```text
      --day string                        Messages to this agent, per day: a whole number, or none
      --hour string                       Messages to this agent, per hour: a whole number, or none
      --proactive-day string              Messages sent without being asked, per day: a whole number, or none
      --proactive-hour string             Messages sent without being asked, per hour: a whole number, or none
      --proactive-new-people-day string   New people messaged without being asked, per day: a whole number, or none
      --revision int                      Rules revision from catalex agents limits show; omitted reads it first
      --tokens-day string                 Tokens, per day: a whole number, or none
      --tokens-hour string                Tokens, per hour: a whole number, or none
      --turns string                      Turns at once: a whole number, or none
```

## catalex agents limits show

Show an agent's limits with this window's use.

```text
catalex agents limits show AGENT_ID
```

Examples:

```sh
  catalex agents limits show AGENT_ID
```

## catalex agents list

List saved agents, then the account's agents on other computers.

List the selected computer's saved agents with their folder and AI
settings, then the agents of the account's other computers they can send
messages to. An agent with no model or effort saved shows Default and the
value its next launch sends; a note names each value skipped on the way, and
why. With --json, each agent's resolved member holds the model, effort,
their sources and the skipped values, and messaging_live and messaging_running
say whether it has a WhatsApp or Slack session open or working a turn. An agent in Full access is
marked · Full access after its name; --json carries full_access. An agent another computer no longer lists while a saved agent still
sends to it is shown unavailable; it receives nothing.

```text
catalex agents list
```

Examples:

```sh
  catalex agents list
  catalex agents list --json
```

## catalex agents onboard

Check an existing agent folder, repair it for CatalEx and register it.

Check whether an existing agent folder works when CatalEx starts its AI
there: its instructions, MCP servers, tool permissions, trust and launcher.
Without --apply nothing changes. With --apply, only the folder's own
instructions and settings files are repaired, then the folder is saved as
an agent unless a finding needs you first. Trust, hooks and launchers are
never changed. With --apply it then prints what the agent can use (files,
terminal, web, connected tools, approvals, folders, limits, channels) and the
next steps. Without --folder, the agent gets a new folder named after
it in CatalEx's agents folder, created with --apply. Works with a Local
CatalEx on this computer.

```text
catalex agents onboard [flags]
```

Examples:

```sh
  catalex agents onboard --name "Recipe Buddy" --apply
  catalex agents onboard --folder /Users/me/doctor-agent --agent claude
  catalex agents onboard --folder /Users/me/doctor-agent --name "Doctor Assistant" --agent claude --apply
  catalex agents onboard --folder /Users/me/patient-agent --person-arg clinic=--patient --apply
```

Flags:

```text
      --agent string               AI provider the agent runs on: codex or claude; default: the saved agent's, then claude for a Claude Code folder, then the defaults for new agents
      --allow-sends[=true|false]   With --apply, let an agent message the agent whose people its tools show; false only reports it, as the app does to ask first (default true)
      --apply[=true|false]         Repair the folder's own files and save it as an agent
      --folder string              Absolute agent folder on this computer, the one its AI starts in; default: a new folder named after the agent in CatalEx's agents folder
      --isolation string           folder or none; default: the saved agent's, and with --apply folder when its launcher isolates a Claude Code agent
      --name string                Display name for a new agent; default: the saved name, else the folder name; without --folder, Assistant (Assistant 2, ... when taken)
      --person-arg string          SERVER=FLAG[,DETAILS_FLAG]: the folder's MCP server and the flag that picks its person; CatalEx starts that server with the flag set to each chat's person ID, and with DETAILS_FLAG, when given, set to the person's details as JSON, such as their name and phone number, left out when CatalEx has none (Claude Code only; the folder's files stay as they are); default: the saved agent's, none clears it
```

## catalex agents picture

Set, show or remove an agent's picture.

An agent's picture is the image the CatalEx app shows for it, cropped to a
circle, in place of its robot. It is a PNG, JPEG or WebP file within the
size CatalEx allows (1 MiB by default), kept with the agent's
settings on CatalEx.

```text
catalex agents picture
```

Examples:

```sh
  catalex agents picture set AGENT_ID doctor.png
  catalex agents picture show AGENT_ID
  catalex agents picture remove AGENT_ID
```

## catalex agents picture remove

Remove an agent's picture so its robot shows again.

```text
catalex agents picture remove AGENT_ID
```

Examples:

```sh
  catalex agents picture remove AGENT_ID
```

## catalex agents picture set

Set an agent's picture from an image file.

Set the picture of an agent from a PNG, JPEG or WebP file. CatalEx
checks the image itself, not its name, and refuses anything else or larger
than its limit.

```text
catalex agents picture set AGENT_ID FILE
```

Examples:

```sh
  catalex agents picture set AGENT_ID doctor.png
  catalex agents picture set AGENT_ID doctor.jpg --json
```

## catalex agents picture show

Show an agent's picture, or save its image to a file.

Say whether an agent has a picture, and its type. With --output, save the
image to a new file instead; bytes never mix with --json output.

```text
catalex agents picture show AGENT_ID [flags]
```

Examples:

```sh
  catalex agents picture show AGENT_ID
  catalex agents picture show AGENT_ID --output doctor.png
```

Flags:

```text
      --output string   File to create with the image (must not exist)
```

## catalex agents review

Show or change how CatalEx reviews an agent's replies to other people.

While review is active on the computer that runs the agent, each reply it
proposes in a chat other people can use is checked against your sharing rules
before it is sent, and anything doubtful waits for you. A trusted person,
group or number skips review. A reply holding one of your secrets is never
sent, with review off or for someone trusted.

Review is not active on a computer until the messaging service offers it:
until then replies are not reviewed, and these settings are only saved.
'catalex agents review show' says which applies. The setting is on for every
agent unless you turn it off.

```text
catalex agents review
```

Examples:

```sh
  catalex agents review show AGENT_ID
  catalex agents review trusted add AGENT_ID --app whatsapp --person Rahul
  catalex agents review rules add AGENT_ID --name Calendar --text 'May tell people whether I am free on a given day'
```

## catalex agents review held

List an agent's replies waiting for you, read one, and send or drop it.

A reply review held waits for you on the computer that runs the agent, also
after a restart, until you send it, drop it or always allow replies like it.
The chat shows only that a reply is waiting for you.

```text
catalex agents review held
```

Examples:

```sh
  catalex agents review held list
  catalex agents review held show AGENT_ID HELD_ID
  catalex agents review held send AGENT_ID HELD_ID
```

## catalex agents review held allow

Send a held reply and save a rule allowing replies like it.

Send the held reply and save a sharing rule scoped to the person or group
it was for. Without --rule-text the agent's review model words the rule
from the reply.

```text
catalex agents review held allow AGENT_ID HELD_ID [flags]
```

Examples:

```sh
  catalex agents review held allow AGENT_ID HELD_ID
  catalex agents review held allow AGENT_ID HELD_ID --rule-text 'May tell people when we open'
```

Flags:

```text
      --rule-text string   the rule, in your words
```

## catalex agents review held drop

Drop a held reply; the agent is told you declined it.

```text
catalex agents review held drop AGENT_ID HELD_ID
```

Examples:

```sh
  catalex agents review held drop AGENT_ID HELD_ID
```

## catalex agents review held list

List the replies waiting for you, of one agent or of every agent, without their text.

```text
catalex agents review held list [AGENT_ID]
```

Examples:

```sh
  catalex agents review held list
  catalex agents review held list AGENT_ID
  catalex agents review held list AGENT_ID --json
```

## catalex agents review held rule

Show the rule Always allow would save for a held reply, worded from the reply.

Ask the agent's review model to word a sharing rule from a held reply, for
the person or group it was for. Nothing is saved: edit the words and pass
them to `catalex agents review held allow --rule-text`.

```text
catalex agents review held rule AGENT_ID HELD_ID
```

Examples:

```sh
  catalex agents review held rule AGENT_ID HELD_ID
```

## catalex agents review held send

Send a held reply exactly as it was held.

```text
catalex agents review held send AGENT_ID HELD_ID
```

Examples:

```sh
  catalex agents review held send AGENT_ID HELD_ID
```

## catalex agents review held show

Show a reply waiting for you, exactly as it would be sent.

```text
catalex agents review held show AGENT_ID HELD_ID
```

Examples:

```sh
  catalex agents review held show AGENT_ID HELD_ID
```

## catalex agents review held trust

Trust the person or group a held reply is for; the reply still waits for you.

Let the person or group a held reply is for skip review from now on, also when
the agent sent the message on its own. The held reply is not sent: it still
waits for you to send or drop it. Take the trust back with
catalex agents review trusted remove.

```text
catalex agents review held trust AGENT_ID HELD_ID
```

Examples:

```sh
  catalex agents review held trust AGENT_ID HELD_ID
```

## catalex agents review off

Set review of the agent's replies to other people to off.

Save review as off: the agent's replies in chats other people can use are not
checked against your sharing rules. While review is active on its computer, a
reply holding one of your secrets is still never sent.

```text
catalex agents review off AGENT_ID
```

Examples:

```sh
  catalex agents review off AGENT_ID
```

## catalex agents review on

Set review of the agent's replies to other people to on.

Save review as on for the agent's replies in chats other people can use.
Replies are reviewed only while review is active on its computer.

```text
catalex agents review on AGENT_ID
```

Examples:

```sh
  catalex agents review on AGENT_ID
```

## catalex agents review people

List the people and groups who have messaged an agent, to trust or name in a rule.

List each person and group whose chat with the agent other people can use.
Pass their name or number to catalex agents review trusted add or
catalex agents review rules add; REF names one of them exactly, for a script.
The list comes from CatalEx Cloud and needs you signed in.

```text
catalex agents review people AGENT_ID
```

Examples:

```sh
  catalex agents review people AGENT_ID
  catalex agents review people AGENT_ID --json
```

## catalex agents review refused

Allow once a request review refused in another person's chat.

Before you are asked about a request in another person's chat, review may
refuse one that plainly works against you. catalex agents audit lists it
with its reason. Allow it once, and the agent's next identical request in
that chat runs without asking you.

```text
catalex agents review refused
```

Examples:

```sh
  catalex agents review refused allow DECISION_ID
```

## catalex agents review refused allow

Allow a refused request once: the agent's next identical request in that chat runs.

```text
catalex agents review refused allow DECISION_ID
```

Examples:

```sh
  catalex agents review refused allow DECISION_ID
```

## catalex agents review rules

List, add, edit or remove the sharing rules review checks replies against.

A sharing rule says, in your words, what the agent may share and with whom:
every chat other people can use, one person or one group. A new agent has one
rule, which you can edit or remove. A reply no rule allows waits for you.
'catalex agents review people' lists who has messaged the agent.

```text
catalex agents review rules
```

Examples:

```sh
  catalex agents review rules list AGENT_ID
  catalex agents review rules add AGENT_ID --name Calendar --text 'May tell people whether I am free on a given day'
  catalex agents review rules remove AGENT_ID RULE_ID
```

## catalex agents review rules add

Add a sharing rule, for every shared chat or for one person or group.

```text
catalex agents review rules add AGENT_ID --name NAME --text TEXT [flags]
```

Examples:

```sh
  catalex agents review rules add AGENT_ID --name Calendar --text 'May tell people whether I am free on a given day'
  catalex agents review rules add AGENT_ID --name 'Rahul: invoices' --text 'May send Rahul his own invoices' --person Rahul
```

Flags:

```text
      --app string      The messaging app, such as whatsapp, slack or telegram
      --group string    The group's name, or its REF from catalex agents review people
      --name string     A short name you see on every reply that relies on the rule
      --person string   The person's name or number, or their REF from catalex agents review people
      --text string     What the agent may share, in your words
```

## catalex agents review rules edit

Change a sharing rule's name, text or who it covers.

Change what you name: --name, --text, and who the rule covers, with
--person or --group, or --everyone for every shared chat. The rest stays.

```text
catalex agents review rules edit AGENT_ID RULE_ID [flags]
```

Examples:

```sh
  catalex agents review rules edit AGENT_ID default --text 'Help with the docs; links to docs.example.com are fine.'
  catalex agents review rules edit AGENT_ID RULE_ID --everyone
```

Flags:

```text
      --app string              The messaging app, such as whatsapp, slack or telegram
      --everyone[=true|false]   Cover every chat other people can use
      --group string            The group's name, or its REF from catalex agents review people
      --name string             The rule's new short name
      --person string           The person's name or number, or their REF from catalex agents review people
      --text string             The rule's new text, in your words
```

## catalex agents review rules list

List the sharing rules.

```text
catalex agents review rules list AGENT_ID
```

Examples:

```sh
  catalex agents review rules list AGENT_ID
```

## catalex agents review rules remove

Remove a sharing rule.

```text
catalex agents review rules remove AGENT_ID RULE_ID
```

Examples:

```sh
  catalex agents review rules remove AGENT_ID RULE_ID
```

## catalex agents review show

Show an agent's reply review: on or off, who is trusted and the sharing rules.

```text
catalex agents review show AGENT_ID
```

Examples:

```sh
  catalex agents review show AGENT_ID
  catalex agents review show AGENT_ID --json
```

## catalex agents review stats

Show how many of an agent's replies to other people were sent, held or blocked.

Show, for the last 7 and 30 days, how many replies the agent proposed in
chats other people can use were reviewed, sent, held for you and blocked,
and why. The counts are kept on the computer that runs the agent and hold no
message text. Nothing is counted while review is not active there.

```text
catalex agents review stats AGENT_ID
```

Examples:

```sh
  catalex agents review stats AGENT_ID
  catalex agents review stats AGENT_ID --json
```

## catalex agents review suggest

Suggest a sharing rule from the held replies you sent.

When you sent most of the replies review held for you in the last 30 days,
the agent's review model words a sharing rule from them, for the person or
group most of them went to. Nothing is saved unless you pass --save; you can
also add it in your words with catalex agents review rules add.

```text
catalex agents review suggest AGENT_ID [flags]
```

Examples:

```sh
  catalex agents review suggest AGENT_ID
  catalex agents review suggest AGENT_ID --save
```

Flags:

```text
      --save[=true|false]   Save the suggested rule
```

## catalex agents review trusted

List, add or remove the people, groups and numbers whose replies skip review.

A trusted person skips review only in their direct chat with the agent; a
group skips it only when the group itself is trusted. While review is active, a
reply holding one of your secrets is never sent, also to someone trusted.
Name someone who has messaged the agent, or give a phone number for someone
who hasn't yet. 'catalex agents review people' lists who has.

```text
catalex agents review trusted
```

Examples:

```sh
  catalex agents review trusted list AGENT_ID
  catalex agents review trusted add AGENT_ID --person Rahul
  catalex agents review trusted remove AGENT_ID --person Rahul
```

## catalex agents review trusted add

Let one person, group or number on one app skip review.

```text
catalex agents review trusted add AGENT_ID (--person NAME | --group NAME | --app APP --number NUMBER) [flags]
```

Examples:

```sh
  catalex agents review trusted add AGENT_ID --person Rahul
  catalex agents review trusted add AGENT_ID --app slack --group 'Design team'
  catalex agents review trusted add AGENT_ID --app whatsapp --number +15551234567
```

Flags:

```text
      --app string      The messaging app, such as whatsapp, slack or telegram
      --group string    The group's name, or its REF from catalex agents review people
      --number string   A phone number, such as +15551234567
      --person string   The person's name or number, or their REF from catalex agents review people
```

## catalex agents review trusted list

List who skips review.

```text
catalex agents review trusted list AGENT_ID
```

Examples:

```sh
  catalex agents review trusted list AGENT_ID
```

## catalex agents review trusted remove

Review one person's, group's or number's replies again.

```text
catalex agents review trusted remove AGENT_ID (--person NAME | --group NAME | --app APP --number NUMBER) [flags]
```

Examples:

```sh
  catalex agents review trusted remove AGENT_ID --person Rahul
```

Flags:

```text
      --app string      The messaging app, such as whatsapp, slack or telegram
      --group string    The group's name, or its REF from catalex agents review people
      --number string   A phone number, such as +15551234567
      --person string   The person's name or number, or their REF from catalex agents review people
```

## catalex agents shared-profile

Show or change what other people's chats may make an agent do.

Chats that someone other than you can use run with the agent's shared
profile: each action (a tool, a command such as git push, an MCP tool, a site
or a folder outside the agent's folder) is Allow, Ask me or Never. Anything
not listed asks you. The Never allowed list is refused whatever the profile
says.

```text
catalex agents shared-profile
```

Examples:

```sh
  catalex agents shared-profile show AGENT_ID
  catalex agents shared-profile suggest AGENT_ID --apply
  catalex agents shared-profile set AGENT_ID --line command:'git push'=ask
```

## catalex agents shared-profile set

Set lines of an agent's shared profile, or Isolate.

Set each --line KIND:VALUE=CHOICE, adding it when the profile lacks it; KIND is
tool, command, mcp_tool, site or folder and CHOICE is allow, ask or never.
--isolate on runs other people's chats of the agent inside an operating-system
sandbox. Lines not named stay as they are.

```text
catalex agents shared-profile set AGENT_ID [flags]
```

Examples:

```sh
  catalex agents shared-profile set AGENT_ID --line command:'git push'=ask
  catalex agents shared-profile set AGENT_ID --line site:docs.example.com=allow --isolate on
```

Flags:

```text
      --isolate string     on or off: run other people's chats inside an operating-system sandbox
      --line stringArray   A line as KIND:VALUE=CHOICE; repeat for more
```

## catalex agents shared-profile show

Show an agent's shared profile.

```text
catalex agents shared-profile show AGENT_ID
```

Examples:

```sh
  catalex agents shared-profile show AGENT_ID
```

## catalex agents shared-profile suggest

Suggest a shared profile from what the agent used in its earlier sessions.

List the actions the agent used in its folder's earlier Claude Code and Codex
sessions, how often, and the suggested choice: Allow for an action that stays
in the agent's folder, Ask me for one that reaches outside it, and Never for
one on the Never allowed list. --apply saves the suggestions in the shared
profile, keeping its other lines.

```text
catalex agents shared-profile suggest AGENT_ID [flags]
```

Examples:

```sh
  catalex agents shared-profile suggest AGENT_ID
  catalex agents shared-profile suggest AGENT_ID --apply
```

Flags:

```text
      --apply[=true|false]   Save the suggested lines in the shared profile
```

## catalex agents show

Show what an agent can use and who can reach it.

Show, in plain words, what a saved agent can use: reading and editing
files, the terminal, the web, connected tools by name, approvals, extra
folders, its limits and the channels people reach it through, then the next
steps. Reading its tools may save its default tool settings the first time.
Change them with catalex agents tools, limits with catalex agents limits set.

```text
catalex agents show AGENT_ID
```

Examples:

```sh
  catalex agents show AGENT_ID
  catalex agents show AGENT_ID --json
```

## catalex agents sync

Show whether earlier conversations are synced to the server.

Show where syncing your AI providers' earlier conversations to the server
stands, as Settings › Cloud in the CatalEx app says it: waiting for the
connection, syncing, synced, not synced yet (CatalEx tries again by itself),
unsupported by this server, or waiting for the server connection. Read-only.

```text
catalex agents sync
```

Examples:

```sh
  catalex agents sync
  catalex agents sync --json
```

## catalex agents tools

Inspect, discover or save an agent's tools and permissions.

Inspect native tool discovery and saved permissions on the selected
computer. Reading starts nothing. --discover may start the agent briefly,
without a prompt, to list every tool source its chats load, which starts its
tool servers; it never signs in or grants trust.
Built-in tools a provider lists (group builtin) are chosen by native name,
such as Read or Glob, or by inventory ID. A new agent starts with only the web
tools, the task list and skills on; file tools, the terminal, subagents and
the rest start off. --builtin-tool-on and --builtin-tool-off add or remove
tools from the saved selection; --builtin-tool replaces the whole selection,
and leaving all three out keeps the saved choice. Terminal tools (group
terminal) follow --terminal-access.
--sandbox runs the agent's commands in its CLI's own sandbox and
--command-internet lets those commands reach the internet. --add-folder and
--remove-folder change the folders, besides the agent's own, that its files
and commands may use. --tool-off and --tool-on turn one tool of a selected
server off or on, as SERVER_ID:TOOL with the tool names in each server's
tools list. Leaving any of these out keeps the saved choice.
One flag is enough for a change: CatalEx reads the saved settings, keeps every
choice you leave out, generates the operation ID and sends the complete request
(RFC028). It prints the operation ID; after a lost reply repeat the same
command with --operation-id, --revision and --inventory-revision as printed.
Give --revision, --inventory-revision, --mcp-server, --terminal-access or
--approval-mode yourself to be strict: a stale revision is then refused.
A saved choice is pending until the agent's next message: it takes effect and
is checked then, so after a save send the agent a message (for example
catalex chats send CHAT --wait) and read this command again. Saving or
--apply again does not make it take effect sooner.
--full-access on gives the agent full access to this computer: no approvals,
no sandbox, Terminal on, every built-in tool and no folder limit. It changes
nobody who can reach the agent: everyone who can message it can ask it to use
that access. It first shows what changes and asks you to confirm; without a
terminal give --yes. --full-access off restores every setting as it was and needs no
confirmation. Inside an agent session only off is allowed: on is refused with
FULL_ACCESS_FROM_AGENT.
An agent with Terminal on and Sandbox commands off runs as this computer's
account: it can get around the checks that refuse turning Full access on from
inside an agent session, for example by removing the session mark or starting
a process outside its session. Every Full access change is recorded in the
agent's audit and announced to you.

```text
catalex agents tools [flags]
```

Examples:

```sh
  catalex agents tools --agent ID
  catalex agents tools --agent ID --full-access on
  catalex agents tools --agent ID --full-access off
  catalex agents tools --agent ID --discover
  catalex agents tools --agent ID --builtin-tool-on Read,Glob,Grep
  catalex agents tools --agent ID --builtin-tool-off Edit,Write
  catalex agents tools --agent ID --terminal-access off --approval-mode manual
  catalex agents tools --agent ID --sandbox on --command-internet off --add-folder /Users/me/shared
  catalex agents tools --agent ID --tool-off SERVER_ID:delete_file
  catalex agents tools --agent ID --operation-id CHANGE_ID --revision 3 --inventory-revision INVENTORY_ID --mcp-server SERVER_ID --terminal-access off --approval-mode inherit --apply
```

Flags:

```text
      --add-folder strings          Absolute path of an existing folder, besides the agent's own, its files and commands may use; repeated or comma-separated
      --agent string                Saved agent ID
      --apply[=true|false]          Replay the complete saved operation with the same operation ID after a lost reply; it does not make a pending change take effect, the agent's next message does
      --approval-mode string        inherit, manual, automatic, none or deny (none never asks: the agent runs in its CLI's full-access mode and can do anything this computer account can; deny never asks anyone: tools you allowed run, anything else is refused); unsupported native mappings are refused
      --builtin-tool strings        Built-in tool names (such as Read) or IDs to keep, repeated or comma-separated; replaces the saved selection; empty keeps none; omit to keep the saved choice
      --builtin-tool-off strings    Built-in tool names or IDs to remove from the saved selection, repeated or comma-separated; not with --builtin-tool
      --builtin-tool-on strings     Built-in tool names or IDs to add to the saved selection, repeated or comma-separated; not with --builtin-tool
      --command-internet string     on or off: let sandboxed commands reach the internet; omit to keep the saved choice
      --discover[=true|false]       Refresh discovery; may start the agent briefly, without a prompt, to list every tool source; never signs in or grants trust
      --full-access string          on or off: turn the agent's Full access switch on (after showing what it changes and asking you to confirm) or off; with --operation-id and --revision only for a retry
      --inventory-revision string   Exact discovery revision reviewed for this change; default: the current one
      --mcp-server strings          Optional discovered server IDs, repeated or comma-separated; empty disables optional servers; default: the saved choice; Required communication is retained
      --operation-id string         Stable ID for this owner change; default: a new one, printed; reuse only for an identical retry
      --remove-folder strings       Path of a folder to stop offering, as listed in extra_folders; repeated or comma-separated
      --revision int                Expected saved policy revision; default: the saved one, read just before the change
      --sandbox string              on or off: run the agent's commands in its CLI's own sandbox; omit to keep the saved choice
      --terminal-access string      inherit, off or on; existing native guards always remain binding
      --tool-off strings            SERVER_ID:TOOL to turn off, repeated or comma-separated
      --tool-on strings             SERVER_ID:TOOL to turn back on, repeated or comma-separated
      --yes[=true|false]            With --full-access on, confirm without asking; needed without a terminal
```

## catalex analytics

Show every conversation and its distribution.

Show every conversation of every source (native chats, Slack, WhatsApp) and their
distribution, read from this computer's deployments or, with --hosted,
from its connected messaging service.

```text
catalex analytics [flags]
```

Examples:

```sh
  catalex analytics
  catalex analytics --hosted --json
```

Flags:

```text
      --hosted[=true|false]   Read from the connected messaging service instead of this computer
```

## catalex analytics attention

List the problems that need attention, and ignore or restore them.

List what needs attention in a range, as the Analytics page's Needs attention
list shows it: risky actions, keys in agent text, private data, custom rule
matches, failed deliveries, failed turns and cost spikes, each per agent with
its count, its newest time and its key. Items you ignored are left out until
the problem happens again. Needs a CatalEx sign-in.

```text
catalex analytics attention [flags]
```

Examples:

```sh
  catalex analytics attention
  catalex analytics attention --range 7d --json
  catalex analytics attention ignore risky:AGENT_ID
  catalex analytics attention restore risky:AGENT_ID
  catalex analytics attention ignored
```

Flags:

```text
      --range string   Days to cover: 7d, 30d, 90d or all (default "30d")
```

## catalex analytics attention ignore

Hide an item until the problem happens again.

Hide an item for the whole account. It comes back when the problem happens
again after you ignored it. KEY is one shown by catalex analytics attention.

```text
catalex analytics attention ignore KEY
```

Examples:

```sh
  catalex analytics attention ignore risky:AGENT_ID
```

## catalex analytics attention ignored

List the ignored items.

List the items ignored for the account, with the time of each ignore.

```text
catalex analytics attention ignored
```

Examples:

```sh
  catalex analytics attention ignored --json
```

## catalex analytics attention restore

Show an ignored item again.

Show an ignored item in the list again at once.

```text
catalex analytics attention restore KEY
```

Examples:

```sh
  catalex analytics attention restore risky:AGENT_ID
```

## catalex analytics budget

Show, set or clear the monthly spending budget.

Show, set or clear the account's monthly spending budget. The Analytics page
measures this month's cost against it and shows the projection to the month's
end. The budget is one amount in US dollars for the whole account. Needs a
CatalEx sign-in.

```text
catalex analytics budget
```

Examples:

```sh
  catalex analytics budget show
  catalex analytics budget set --monthly 250
  catalex analytics budget clear
```

## catalex analytics budget clear

Remove the monthly spending budget.

Remove the account's monthly spending budget. The Analytics page then shows
spending without a budget.

```text
catalex analytics budget clear
```

Examples:

```sh
  catalex analytics budget clear
```

## catalex analytics budget set

Set the monthly spending budget in US dollars.

Set the account's monthly spending budget in US dollars, replacing any earlier
one. The amount may have up to six decimals and must be above zero.

```text
catalex analytics budget set [flags]
```

Examples:

```sh
  catalex analytics budget set --monthly 250
  catalex analytics budget set --monthly 99.50 --json
```

Flags:

```text
      --monthly string   Monthly budget in US dollars, above zero, such as 250 or 250.50
```

## catalex analytics budget show

Show the monthly spending budget.

Show the account's monthly spending budget, or that none is set.

```text
catalex analytics budget show
```

Examples:

```sh
  catalex analytics budget show
  catalex analytics budget show --json
```

## catalex analytics checks

List the analytics checks and turn each on or off.

List the built-in checks that count private data (email addresses, phone
numbers, card numbers, IBANs), keys in agent text and risky actions, with
whether each is on. A check that is off counts nothing for the turns that
run while it is off, and its figure reads as unknown for them. Every check
is on until turned off. Needs a CatalEx sign-in.

```text
catalex analytics checks
```

Examples:

```sh
  catalex analytics checks
  catalex analytics checks off pii.card
  catalex analytics checks on pii.card
```

## catalex analytics checks off

Turn a check off.

Turn a check off for the whole account, from the turns that start next
on each computer. CHECK_ID is one shown by catalex analytics checks.

```text
catalex analytics checks off CHECK_ID
```

Examples:

```sh
  catalex analytics checks off pii.card
```

## catalex analytics checks on

Turn a check on.

Turn a check on for the whole account, from the turns that start next
on each computer. CHECK_ID is one shown by catalex analytics checks.

```text
catalex analytics checks on CHECK_ID
```

Examples:

```sh
  catalex analytics checks on pii.card
```

## catalex analytics rules

List the custom analytics rules and add, rename or remove them.

List the account's custom rules. A rule is a name and a regular expression
(RE2); Analytics counts its matches in what people send, what agents write and
what tools return, under the rule's name, and never keeps the matched text.
Renaming a rule keeps its counts. Needs a CatalEx sign-in.

```text
catalex analytics rules
```

Examples:

```sh
  catalex analytics rules
  catalex analytics rules add --name "Project codes" --pattern 'PRJ-[0-9]{4}'
  catalex analytics rules rename RULE_ID --name Codes
  catalex analytics rules remove RULE_ID
```

## catalex analytics rules add

Add a custom rule.

Add a custom rule: a name and an RE2 regular expression. The service refuses,
saving nothing, an expression that is not valid, an empty name, and a rule
beyond its limits.

```text
catalex analytics rules add [flags]
```

Examples:

```sh
  catalex analytics rules add --name "Project codes" --pattern 'PRJ-[0-9]{4}'
```

Flags:

```text
      --name string      The rule's name, shown where its matches are counted
      --pattern string   The RE2 regular expression the rule counts
```

## catalex analytics rules remove

Remove a custom rule.

Remove a custom rule. It counts nothing from the turns that start next; what it already counted is no longer shown.

```text
catalex analytics rules remove RULE_ID
```

Examples:

```sh
  catalex analytics rules remove RULE_ID
```

## catalex analytics rules rename

Rename a custom rule.

Rename a custom rule. Its counts stay with it.

```text
catalex analytics rules rename RULE_ID [flags]
```

Examples:

```sh
  catalex analytics rules rename RULE_ID --name Codes
```

Flags:

```text
      --name string   The rule's new name
```

## catalex analytics summary

Show message activity and cost: totals, each day, and who and where.

Show the activity the Analytics page shows for one range, read from CatalEx Cloud:
messages, conversations, people, tokens, cost and reply times, a total per local
day, the split by platform, agent and person, the cost by model, chat, platform,
agent, token kind and computer, and message lengths, plus what agents did (tool
calls, approvals, risky actions, private data, delivery, who contacted them), the
busiest hours, the monthly budget and spending spikes. Filters narrow every number.
--cost-by prints the cost total and one cost breakdown as a table instead; --json
always prints everything. Turns stored before CatalEx recorded costs have none.
Each chat this computer served reads by the name this computer keeps for it,
or Deleted chat once it no longer holds it. Needs a CatalEx sign-in.

```text
catalex analytics summary [flags]
```

Examples:

```sh
  catalex analytics summary
  catalex analytics summary --range 7d --platform slack --json
  catalex analytics summary --cost-by model
```

Flags:

```text
      --agent string      Only this agent's conversations (a key from the summary's options)
      --cost-by string    Print the cost total and its breakdown by model, chat, platform, agent, token-kind or computer as a table
      --person string     Only this person's conversation (a key from the summary's options)
      --platform string   Only one platform: native_chat, slack, whatsapp, googlechat or messaging
      --range string      Days to cover: 7d, 30d, 90d or all (default "30d")
```

## catalex app

Act on the CatalEx app on this computer.

```text
catalex app
```

Examples:

```sh
  catalex app open
  catalex app status
  catalex app quit
```

## catalex app login

Turn opening the CatalEx app at login on or off.

```text
catalex app login
```

Examples:

```sh
  catalex app login on
  catalex app login off
```

## catalex app login off

Stop opening the CatalEx app at login.

Stop opening the CatalEx app at login.
The running app registers itself with the operating system; open it first
with catalex app open. When macOS needs your approval, the change waits for
it and the command exits 6; approve CatalEx in System Settings > General >
Login Items, then check with catalex app status.

```text
catalex app login off
```

Examples:

```sh
  catalex app login off
  catalex app login off --json
```

## catalex app login on

Open the CatalEx app when you log in to this computer.

Open the CatalEx app when you log in to this computer.
The running app registers itself with the operating system; open it first
with catalex app open. When macOS needs your approval, the change waits for
it and the command exits 6; approve CatalEx in System Settings > General >
Login Items, then check with catalex app status.

```text
catalex app login on
```

Examples:

```sh
  catalex app login on
  catalex app login on --json
```

## catalex app open

Launch or focus the CatalEx app.

```text
catalex app open [flags]
```

Examples:

```sh
  catalex app open
  catalex app open --section agents
  catalex app open --conversation REF
  catalex app open --restore
```

Flags:

```text
      --app-path string           Absolute installed CatalEx.app path; never falls back to another app
      --conversation string       Open the conversation with this reference
      --print-link[=true|false]   With --conversation, print the app link instead of launching the app
      --restore[=true|false]      Reopen the chat or screen that was open before an update, with its unsent message, and end an updating screen
      --section string            View to show: agents, settings, settings/providers, settings/channels
```

## catalex app quit

Quit the CatalEx app; agents and chats keep running.

Quit the CatalEx app on this computer and wait until its process has
exited. Agents and chats keep running, and a server the
app did not start keeps running too. Stop them with catalex stop.

```text
catalex app quit
```

Examples:

```sh
  catalex app quit
  catalex app quit --json
```

## catalex app status

Show whether the CatalEx app runs, its version and login registration.

Show whether the CatalEx app is running on this computer for this CatalEx home,
its version and whether it opens at login, as the operating system reports it.
Read-only: it never launches the app.

```text
catalex app status
```

Examples:

```sh
  catalex app status
  catalex app status --json
```

## catalex app updating

Show the CatalEx app's updating screen.

Show the updating screen in the running CatalEx app: the CatalEx logo and
"CatalEx is updating. Please don't close this window." For --reason too_old it
first says "Your app is too old and needs to be updated." The update runs from
catalex update auto, which asks for this screen before it switches; nothing here
updates anything. The screen ends when the app quits for the switch, or with
catalex app open --restore. An absent app is an observation, not a failure.

```text
catalex app updating [flags]
```

Examples:

```sh
  catalex app updating --reason quiet
  catalex app updating --reason too_old --json
```

Flags:

```text
      --reason string   Why the app updates: quiet (nobody is using this computer) or too_old (CatalEx Cloud refused this app)
```

## catalex channel-settings

Show or change who may act and what an account's conversations post.

Read and change the settings the messaging service keeps for an account's
app or number: who may answer, approve and cancel in Slack or Google Chat or Teams or Discord threads,
and which routine output the agent posts. Before the account uses an
installation, set saves an unusable draft instead; it applies when you run
set again after the account uses one.

```text
catalex channel-settings
```

Examples:

```sh
  catalex channel-settings show ACCOUNT_ID
  catalex channel-settings set ACCOUNT_ID --approval approvers_only --approver U012AB3CD
```

## catalex channel-settings discard

Discard an account's settings draft.

```text
catalex channel-settings discard ACCOUNT_ID
```

Examples:

```sh
  catalex channel-settings discard ACCOUNT_ID
```

## catalex channel-settings set

Change an account's channel settings, or save them as a draft.

Change the settings named by flags and keep the others: the applied values
when the account uses an installation, otherwise its draft. --post is
message, or message,progress to also send progress updates. --approval and
--approver apply to Slack or Google Chat or Teams or Discord only; a mode other than anyone needs at least
one person's ID: Slack member IDs such as U012AB3CD; Google Chat user names such as users/123; Microsoft Entra object IDs such as 00000000-0000-0000-0000-000000000000; Discord user IDs such as 123456789012345678.
The settings revision is read first unless --revision names it.

```text
catalex channel-settings set ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex channel-settings set ACCOUNT_ID --post message
  catalex channel-settings set ACCOUNT_ID --approval approvers_only --approver U012AB3CD --approver U045EF6GH
  catalex channel-settings set ACCOUNT_ID --approval approvers_only --approver users/123
```

Flags:

```text
      --approval string    Slack or Google Chat or Teams or Discord only: anyone, anyone_answers or approvers_only
      --approver strings   Slack or Google Chat or Teams or Discord only: a person's ID allowed to act; repeat for each, replacing the list
      --post strings       Routine output: message, or message,progress
      --revision string    Settings revision from catalex channel-settings show; omitted reads it first
```

## catalex channel-settings show

Show an account's channel settings, draft and next action.

```text
catalex channel-settings show ACCOUNT_ID
```

Examples:

```sh
  catalex channel-settings show ACCOUNT_ID
```

## catalex channels

Manage agents' native chat, shared link, Slack, WhatsApp and Google Chat channels.

```text
catalex channels
```

Examples:

```sh
  catalex channels list
  catalex channels add --agent AGENT_ID --type slack --account ACCOUNT_ID
  catalex channels add --agent AGENT_ID --type share_link
```

## catalex channels add

Add a native chat or messaging app channel to an agent.

Add a channel to an agent. A messaging app channel connects an available
agent account from catalex accounts list (--account), or with --new adds an
account of that app for this agent and starts its setup; --account of a
linked number several agents share joins the agent to it (--entries then
sets the numbers it answers, asking first when that takes senders from
another agent's prefix, or --yes confirms); the account is
connected when its setup finishes. A WhatsApp Personal agent (--type
whatsapp_personal) answers only the numbers and groups you allow, and in a
group only when mentioned or replied to; set them with catalex accounts entries
add. An account another agent uses is moved
only when confirmed: the command asks, or --move confirms. Admin accounts are never channels. A shared link
(--type share_link) is created at once, with no account or setup steps, and
prints its address; list it with channels list and unlink it with channels
remove. These channels need cloud hosting; without it CatalEx refuses with the reason.
Where CatalEx offers private messages to your account, a messaging app
channel's promise under them and what CatalEx still sees follow the result.

```text
catalex channels add [flags]
```

Examples:

```sh
  catalex channels add --agent AGENT_ID --type native_chat --name Tests
  catalex channels add --agent AGENT_ID --type slack --account ACCOUNT_ID
  catalex channels add --agent AGENT_ID --type whatsapp --new --name "Sales line"
  catalex channels add --agent AGENT_ID --type slack --account ACCOUNT_ID --move
  catalex channels add --agent AGENT_ID --type share_link
  catalex channels add --agent AGENT_ID --type whatsapp_personal --account ACCOUNT_ID --entries +919820041712 --yes
```

Flags:

```text
      --account string      Available agent account ID for a messaging app channel
      --agent string        Agent ID that owns the channel
      --entries strings     Numbers, prefixes such as +44* or group:<id> this agent answers on a linked number several agents share; joins the agent to it
      --move[=true|false]   Move the account from the agent using it, removing that agent's channel on it
      --name string         Display name of the channel; a messaging app channel defaults to its account's name, and with --new it names the new account
      --new[=true|false]    Add a new account of that app for this agent and start its setup
      --type string         Channel type: native_chat, slack, whatsapp, googlechat, whatsapp_personal, teams, discord, telegram or share_link
      --yes[=true|false]    With --entries, confirm taking entries from another agent's prefix without asking
```

## catalex channels behavior

Show or change a channel's saved engagement frequency.

Show saved preferences and the server's application state. Supply only the
preferences to change; omitted flags keep their saved values. The revision
is read first unless --revision names it. A save does not prove native
application. Frequency is loose send guidance; complete long replies remain
valid.
Use inherit to reset to the agent default; channels change frequency only.

```text
catalex channels behavior [flags]
```

Examples:

```sh
  catalex channels behavior --channel ID
  catalex channels behavior --channel ID --engagement-frequency quiet
  catalex channels behavior --channel ID --engagement-frequency inherit
```

Flags:

```text
      --channel string                Saved channel ID
      --engagement-frequency string   Reply style: quiet, natural or chatty (low, medium and high also work); inherit resets to the agent's default
      --revision int                  Expected behavior revision; a stale revision is refused without retrying
```

## catalex channels list

List channels with their readiness.

List channels with their readiness: those saved on this computer and, when you
are signed in, each agent's channel on a shared phone number, as the app shows
it. --json marks the shared ones "shared": true. A shared link's row shows its
address (--json: page_path and address). Signed out, or without a reachable
CatalEx Cloud, only this computer's channels are listed, with no addresses.
Where CatalEx offers private messages to your account, a PRIVACY column
shows the promise each messaging app channel carries under them (--json:
promise, cannot_read or does_not_keep), and what CatalEx still sees follows
the list.

```text
catalex channels list [flags]
```

Examples:

```sh
  catalex channels list
  catalex channels list --agent AGENT_ID
```

Flags:

```text
      --agent string   Only this agent's channels
```

## catalex channels remove

Remove a saved channel. Its conversations are kept, except on a bound account.

Remove a saved channel; its conversations are kept, except on a bound account
(a linked phone number), where they are removed. A Slack, WhatsApp or
Google Chat channel's account becomes available to other agents: the
command names it and asks first (default No), or --yes confirms. Without a
terminal it refuses unless --yes is given. Removing a shared link unlinks it:
its address stops working at once and needs no confirmation.

```text
catalex channels remove ID [flags]
```

Examples:

```sh
  catalex channels remove CHANNEL_ID
  catalex channels remove CHANNEL_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm without asking; its Slack, WhatsApp and Google Chat accounts become available to other agents
```

## catalex chats

List, create and manage native chats.

```text
catalex chats
```

Examples:

```sh
  catalex chats list
  catalex chats create --channel CHANNEL_ID
```

## catalex chats activity

Read a native chat's full activity: tool calls, thoughts and results.

Read what the agent did during a native chat, oldest first, as the CatalEx
app's Full conversation view shows it: your input, thoughts, each tool call
with its input and result, the agent's text and where each turn started and
ended. Continue from the cursor a read prints with --after; --wait holds the
read until a new item arrives or the time passes. --session reads any
session by its ID instead of a chat. The activity is kept on the
computer that ran the chat, so --computer is refused.

```text
catalex chats activity [ID] [flags]
```

Examples:

```sh
  catalex chats activity CHAT_ID
  catalex chats activity --session SESSION_ID
  catalex chats activity CHAT_ID --after 12 --wait 5s --json
```

Flags:

```text
      --after int           Read the items after this cursor (default 0: from the start)
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
      --session string      Read this session ID instead of a chat, for example a Slack conversation
      --wait duration       Hold the read up to this long for a new item, such as 5s
```

## catalex chats answer

Answer an agent's question or AI provider form.

Answer an open question by its operation ID: catalex chats watch, and
chats send --wait, print it after "operation" on the question's event. It is
not the message ID that catalex chats history shows in brackets; a message ID
is refused with MESSAGE_ID_NOT_OPERATION. Answer with a choice, a text
answer (--text-file or standard input) or form values (--values-file, a JSON
object). An AI provider form takes --native accept with --values-file, or
--native decline or cancel. An answered, expired, closed or foreign question
is refused with QUESTION_NOT_OPEN. On a chat of another computer (--computer),
an answer another device delivered first is refused with ALREADY_DECIDED
(exit 5). A delivered answer exits 0.

```text
catalex chats answer ID [flags]
```

Examples:

```sh
  catalex chats answer CHAT_ID --operation OPERATION_ID --choice yes
  echo "Use the staging database" | catalex chats answer CHAT_ID --operation OPERATION_ID
  catalex chats answer CHAT_ID --operation OPERATION_ID --native accept --values-file form.json
```

Flags:

```text
      --account string       Answer a Slack, WhatsApp or Google Chat conversation of this messaging account (see accounts chats answer)
      --choice string        Choice ID the question offered
      --deployment string    Deployment that holds the chat: native_chat or agent (default "native_chat")
      --native string        Answer an AI provider form: accept, decline or cancel
      --operation string     Operation ID of the question, as chats watch prints it (not its message ID)
      --retry string         Resend the recorded original command with this command ID instead of a new one
      --text-file string     Read a text answer from this file instead of standard input
      --values-file string   Read form values (one JSON object) from this file
      --wait[=true|false]    Wait for the answer's final receipt
```

## catalex chats approve

Grant or deny an AI provider permission request.

Decide a permission request with one of the options it offered (from
catalex chats watch), denial included. Only the original, still-valid
request of the chat's current AI session can be decided.

```text
catalex chats approve ID [flags]
```

Examples:

```sh
  catalex chats approve CHAT_ID --operation OPERATION_ID --option allow
  catalex chats approve CHAT_ID --operation OPERATION_ID --option deny
  catalex chats approve CONVERSATION --account ACCOUNT_ID --operation OPERATION_ID --option allow
```

Flags:

```text
      --account string      Decide a Slack, WhatsApp or Google Chat conversation of this messaging account (see accounts chats approve)
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
      --operation string    Original operation ID of the permission request
      --option string       Option ID the request offered, from catalex chats watch (for example allow or deny)
      --retry string        Resend the recorded original command with this command ID instead of a new one
      --wait[=true|false]   Wait for the decision's final receipt
```

## catalex chats archive

List or restore archived native chats.

```text
catalex chats archive
```

Examples:

```sh
  catalex chats archive list
  catalex chats archive restore
```

## catalex chats archive list

List archived chats with whether they are restorable.

```text
catalex chats archive list [flags]
```

Examples:

```sh
  catalex chats archive list --json
```

Flags:

```text
      --deployment string   Deployment whose archive to read: native_chat or agent (default "native_chat")
```

## catalex chats archive restore

Restore every archived chat missing on this computer.

Re-import every archived chat that is missing locally, each linked to its
earlier messages. Chats that cannot be restored are listed with a reason.

```text
catalex chats archive restore [flags]
```

Examples:

```sh
  catalex chats archive restore
```

Flags:

```text
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
```

## catalex chats attachments

Upload, download or revoke a native chat's files.

```text
catalex chats attachments
```

Examples:

```sh
  catalex chats attachments upload CHAT_ID report.pdf
  catalex chats attachments download CHAT_ID ARTIFACT_ID --output report.pdf
```

## catalex chats attachments download

Download a chat file's verified bytes to a file.

Download a chat file's bytes, verified against its recorded digest, to an
explicit output file. Bytes never mix with --json output.

```text
catalex chats attachments download ID ARTIFACT_ID [flags]
```

Examples:

```sh
  catalex chats attachments download CHAT_ID ARTIFACT_ID --output report.pdf
```

Flags:

```text
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
      --output string       File to create with the bytes (must not exist)
```

## catalex chats attachments revoke

Revoke a chat file so no new message can use it.

```text
catalex chats attachments revoke ID ARTIFACT_ID [flags]
```

Examples:

```sh
  catalex chats attachments revoke CHAT_ID ARTIFACT_ID
```

Flags:

```text
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
```

## catalex chats attachments show

Show a chat file and, for a voice message or video, its transcript.

Show a chat file's name, type and size. For audio and for video/mp4
(its audio track), CatalEx transcribes it on this computer before the
agent's turn; the transcript, its method
(local_asr) and processor, or the transcription error code, is shown here
and under data.attachment with --json. Before the message that carries the
file is sent, no transcript exists yet.

```text
catalex chats attachments show ID ARTIFACT_ID [flags]
```

Examples:

```sh
  catalex chats attachments show CHAT_ID ARTIFACT_ID
  catalex chats attachments show CHAT_ID ARTIFACT_ID --json
```

Flags:

```text
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
```

## catalex chats attachments upload

Upload a file to a chat for a later message.

Upload a file to the chat's attachment spool. The result names its artifact
ID; send it with catalex chats send --attach ARTIFACT_ID. CatalEx checks
the size and digest, and the contents of images, audio, documents and video.

```text
catalex chats attachments upload ID FILE [flags]
```

Examples:

```sh
  catalex chats attachments upload CHAT_ID notes.md
  catalex chats attachments upload CHAT_ID chart.png --type image/png
```

Flags:

```text
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
      --name string              Display name (default: the file's name)
      --type string              Media type (default: from the file extension; CatalEx picks it for audio)
```

## catalex chats cancel

Stop the chat's current turn.

Stop the native chat's running turn, identified by its current turn and
AI session. A chat with no running turn is refused.

```text
catalex chats cancel ID [flags]
```

Examples:

```sh
  catalex chats cancel CHAT_ID
  catalex chats cancel CHAT_ID --wait
```

Flags:

```text
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
      --retry string        Resend the recorded original command with this command ID instead of a new one
      --wait[=true|false]   Wait for the stop's final receipt
```

## catalex chats create

Create a native chat in an agent's native chat channel.

Create a native chat with its agent's folder and AI settings. Each native
chat is one person: CatalEx gives it its own person ID (contact_ref), which the
agent's session starts with. CatalEx must be running; a stopped CatalEx refuses
with RELAY_STOPPED, and a server setup, which only runs the messaging
service, with NATIVE_CHAT_NOT_SET_UP.

```text
catalex chats create [flags]
```

Examples:

```sh
  catalex chats create --channel CHANNEL_ID --name "Release notes"
```

Flags:

```text
      --channel string   Native chat channel ID
      --name string      Display name of the chat
```

## catalex chats history

Read bounded pages of a native chat's history.

Read a native chat's history, newest first, through the chat's service
link. Each page reports its availability; a partial result names the cursor
to continue from. With --computer, an offline computer's text history comes
from the account archive, read-only; the result says source account_archive.

```text
catalex chats history ID [flags]
```

Examples:

```sh
  catalex chats history CHAT_ID
  catalex chats history CHAT_ID --cursor CURSOR --pages 1 --json
```

Flags:

```text
      --cursor string       Continue from an opaque server-issued history cursor
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
      --limit int           Messages per page, 1–100 (default from CATALEX_CLIENT_CHAT_HISTORY_LIMIT)
      --pages int           Pages to read, 1–100 (default from CATALEX_CLIENT_CHAT_HISTORY_PAGES)
```

## catalex chats import

Import a known Codex or Claude Code session as a native chat.

Import an existing AI session (a Codex or Claude Code session ID on the
selected computer) into a folder as a native chat, keeping its
original identity.

```text
catalex chats import [flags]
```

Examples:

```sh
  catalex chats import --project PROJECT_ID --native-session SESSION_ID --title "Earlier work"
```

Flags:

```text
      --agent string             Base agent of the folder (default: the deployment's harness)
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --effort string            Reasoning effort; empty inherits the AI provider's one
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
      --model string             Verified model ID; empty inherits the AI provider's one
      --native-session string    Codex or Claude Code session ID to import
      --project string           Folder (project) ID from catalex projects list
      --title string             Title of the imported chat
```

## catalex chats link

Open a native chat of another computer over standard input and output.

Open the live link of a native chat on another computer of the account
(--computer is required) and relay its relay.connector.v1 frames: each
frame from the chat is one line on standard output, and each line of
standard input is one frame to the chat, starting with the welcome that
answers the chat's hello. When this device is approved for private
messages and the computer offers it, this device checks the computer's
key and seals every frame after the welcome, so CatalEx Cloud carries
only ciphertext; the hello it prints then carries link_key. The link ends
when standard input ends, then prints its result; a refusal keeps its
code, such as COMPUTER_OFFLINE or LINK_KEY_REQUIRED.

```text
catalex chats link ID
```

Examples:

```sh
  catalex chats link CHAT_ID --computer lab-mac --json < frames.jsonl
```

## catalex chats list

List native chats with their live activity.

List native chats with their live activity. With --computer, an offline
computer's chats come from the account archive, read-only, each with the
activity offline; the result says source account_archive.

```text
catalex chats list [flags]
```

Examples:

```sh
  catalex chats list
  catalex chats list --channel CHANNEL_ID --json
```

Flags:

```text
      --channel string   Only this native chat channel's chats
```

## catalex chats react

Add, replace or remove your reaction to a message.

Set your reaction to one message of the chat (a message ID from catalex
chats history). A reaction reaches the agent as input.

```text
catalex chats react ID [flags]
```

Examples:

```sh
  catalex chats react CHAT_ID --message MESSAGE_ID --emoji 👍
  catalex chats react CHAT_ID --message MESSAGE_ID --remove
```

Flags:

```text
      --deployment string     Deployment that holds the chat: native_chat or agent (default "native_chat")
      --emoji string          Emoji to set as your reaction
      --message string        Message ID to react to
      --remove[=true|false]   Remove your reaction instead
      --retry string          Resend the recorded original command with this command ID instead of a new one
      --wait[=true|false]     Wait for the reaction's final receipt
```

## catalex chats remove

Remove a saved chat. Its saved history is kept.

```text
catalex chats remove ID
```

Examples:

```sh
  catalex chats remove CHAT_ID
```

## catalex chats replace

Start a new AI session for a chat whose session failed.

Start a new AI session for a native chat whose AI session failed. The chat keeps its history;
the next message runs in the new session. A chat whose session is healthy is refused.

```text
catalex chats replace ID [flags]
```

Examples:

```sh
  catalex chats replace CHAT_ID
```

Flags:

```text
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
```

## catalex chats resume

Resume a chat's original AI session.

Resume the native chat's original AI session after it stopped or
failed. The original identity is kept; nothing new is created.

```text
catalex chats resume ID [flags]
```

Examples:

```sh
  catalex chats resume CHAT_ID
```

Flags:

```text
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
```

## catalex chats retry

Retry creating a chat that failed to start.

```text
catalex chats retry ID
```

Examples:

```sh
  catalex chats retry CHAT_ID
```

## catalex chats send

Send a message to a native chat.

Send a message to a native chat through its service link. The message is
read from --file or piped standard input. Without --wait the result is the
command's admission; with --wait it is the turn's outcome and the events it
committed, including any question or permission the agent then asks.
Until a receipt arrives the command is sent again each second, unchanged,
as the app does, so a new chat that is still starting admits it. The
command ID is printed: after a lost receipt, resend that same command
with --retry ID rather than sending a new one. If the AI refuses the turn, the command fails with the code AGENT_TURN_REFUSED,
the AI's own text, what CatalEx sent (sent with --json: model and effort, each
with where it came from) and the command that chooses other settings for the
agent. Nothing is retried and the saved settings stay. Slack and WhatsApp
conversations are read-only here.

```text
catalex chats send ID [flags]
```

Examples:

```sh
  echo "Summarize the README" | catalex chats send CHAT_ID --wait
  catalex chats send CHAT_ID --file message.txt --reply-to MESSAGE_ID
  catalex chats send CHAT_ID --retry COMMAND_ID --wait
```

Flags:

```text
      --attach stringArray   Attach an uploaded file by its artifact ID (repeatable)
      --deployment string    Deployment that holds the chat: native_chat or agent (default "native_chat")
      --file string          Read the message from this file instead of standard input
      --reply-to string      Quote this message ID from catalex chats history
      --retry string         Resend the recorded original command with this command ID instead of a new one
      --wait[=true|false]    Wait for the turn's outcome instead of the command's admission
```

## catalex chats settings

Show a native chat's model settings.

```text
catalex chats settings
```

Examples:

```sh
  catalex chats settings show CHAT_ID
```

## catalex chats settings show

Show the model settings a chat started with.

```text
catalex chats settings show ID [flags]
```

Examples:

```sh
  catalex chats settings show CHAT_ID --json
```

Flags:

```text
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
```

## catalex chats show

Show a native chat's state, settings and session.

Show a native chat's state, settings and session. When its failed session has
no automatic recovery attempt left, the line says so and --json carries
recovery_exhausted: true.

```text
catalex chats show ID [flags]
```

Examples:

```sh
  catalex chats show CHAT_ID
  catalex chats show CHAT_ID --json
```

Flags:

```text
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
```

## catalex chats usage

Show a native chat's turns, tokens, cache use and cost.

Show what a native chat used, as the CatalEx app's chat information shows it:
turns, input, cached and cache-written input and output tokens, the cost of the
turns that report one, and each model's share. Turns stored before CatalEx
recorded costs, and turns whose model has no known price, have no cost. The
usage is kept on the computer that ran the chat, so --computer is refused.

```text
catalex chats usage ID [flags]
```

Examples:

```sh
  catalex chats usage CHAT_ID
  catalex chats usage CHAT_ID --json
```

Flags:

```text
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
```

## catalex chats watch

Stream a native chat's events for a bounded time.

Stream a native chat's events as they are committed, for a bounded number
of events or time. With --json each event is one catalex.event.v1 line,
followed by one result. Watching takes no custody of the events.

```text
catalex chats watch ID [flags]
```

Examples:

```sh
  catalex chats watch CHAT_ID --events 10
  catalex chats watch CHAT_ID --duration-ms 60000 --json
```

Flags:

```text
      --deployment string   Deployment that holds the chat: native_chat or agent (default "native_chat")
      --duration-ms int     Stop after this many milliseconds, 1–600000 (default from CATALEX_CLIENT_CHAT_WATCH_MS)
      --events int          Stop after this many events (default: the configured frame budget)
```

## catalex claim

Move your WhatsApp trial's agents and their chats to this computer.

Claim a WhatsApp trial: its agents and their conversations move to this
computer, under your CatalEx account. Without a link it shows a QR code: scan
it with your phone's camera and press send, or type the code under it in your
WhatsApp trial chat. The code is replaced while it waits, for 30 minutes at
most. With the link from the trial chat it needs no phone camera. Signed out,
it signs in with Google first; signed in, it names the account and asks
whether to claim into it or sign in to another (--yes or --other-account
answers without a terminal). A link of a service that is neither CatalEx
Cloud nor this computer's is named and asked about first, since the claim
joins this computer to it; --service SERVICE answers that, not --yes.
CatalEx on this computer must have joined the account. The trial chat then
asks you to reply YES; only that WhatsApp's YES claims. The agents and
their instructions are shown and created once you agree (--yes agrees).
Each agent is created here as catalex agents onboard creates
one, with " (2)" and up after a name an agent here has, and its chat starts
with the trial conversation; an agent whose AI provider is not signed in
here asks for that first. Nothing is claimed until every agent is made,
and a refused or expired claim leaves the link working. Running it again
creates no agent twice. The link is a secret: it is never printed, and
LINK - reads it from standard input instead of the arguments. --review
stops once the claim is confirmed and lists the agents with their
instructions, creating nothing; --reviewed then creates the agents of
that claim only, never starting another or waiting for a YES.

For a program that shows the code itself: --show-code makes one and reports
it (url is what the QR code holds; --renew CODE_ID replaces that code),
--wait-sent CODE_ID waits until it was sent (state sent, with claim_id) or is
due to be replaced (state renew), and --claim-id CLAIM_ID then stands for the
link with --review, --reviewed and --handoff.

After the claim, connect your own WhatsApp so you chat with your first
agent in Message yourself: the result gives the trial's number (phone,
absent when the trial knew you by a hidden identity) and the commands that
link it. --handoff linked then has the trial chat say goodbye and point to
Message yourself; --handoff not_linked has it say how to connect WhatsApp
later. Without either, the not-linked words leave by themselves shortly.

```text
catalex claim [LINK] [flags]
```

Examples:

```sh
  catalex claim
  catalex claim https://catalex.example/t/CODE
  catalex claim https://catalex.example/t/CODE --yes --json
  catalex claim https://catalex.example/t/CODE --other-account
  catalex claim - --yes --review --json < link.txt
  catalex claim https://catalex.example/t/CODE --handoff linked
  catalex claim --show-code --yes --json
```

Flags:

```text
      --claim-id string              Go on with the claim a code started, by its ID, instead of a link
      --handoff string               Send the claimed trial's hand-off message now: linked once your own WhatsApp is linked, not_linked otherwise
      --other-account[=true|false]   Sign in to another Google account first and claim into it
      --renew string                 With --show-code, the ID of the code the new one replaces
      --review[=true|false]          Stop once the claim is confirmed and list the agents with their instructions, creating nothing
      --reviewed[=true|false]        Create the agents of the claim a --review run confirmed, never starting another claim or waiting for a YES
      --service string               Confirm a link of a service that is neither CatalEx Cloud nor this computer's, by naming that service; the claim joins this computer to it
      --show-code[=true|false]       Make a claim code to send from the WhatsApp trial chat and report it, without waiting
      --wait-sent string             Wait until the code with this ID was sent, or is due to be replaced
      --yes[=true|false]             Claim into the signed-in account without asking
```

## catalex computers

List, add and manage the computers of this CatalEx account.

```text
catalex computers
```

Examples:

```sh
  catalex computers list
  catalex computers add
  catalex computers rename COMPUTER_ID NAME
  catalex computers disconnect COMPUTER_ID
  catalex computers delete COMPUTER_ID
```

## catalex computers add

Create a one-time code that joins another computer to the account.

Create a one-time join code for a new computer (F1): it joins one computer,
once, and expires (by default after the service's configured lifetime).
Run the printed command on the new computer and paste the code there; the
command pins this device's key fingerprint with --trust, so the computer
accepts only this account's sign-in. The code is shown once and never put
in a URL. Where catalex is already installed there, catalex join does the same
without the installer. The new computer joins as a computer only; to use
catalex there as yourself too, create a sign-in code with catalex login-codes
create and run the command it prints there. Needs a CatalEx account signed in
on this device.

```text
catalex computers add [flags]
```

Examples:

```sh
  catalex computers add
  catalex computers add --lifetime 10m
  catalex computers add --json
```

Flags:

```text
      --lifetime duration   How long the code stays valid, such as 5m (default: the service's join code lifetime)
```

## catalex computers delete

Delete a disconnected computer and erase its agents and data.

Delete a computer that is already disconnected, after confirmation (default
No): it erases the computer's agents and their chats and data from CatalEx,
on CatalEx Cloud and on that computer. This cannot be undone. A connected
computer is refused: disconnect it first with catalex computers disconnect.
The computer you are on cannot be deleted. Without a terminal, use --yes to
confirm. Needs a CatalEx sign-in on this device and a CatalEx Cloud that
supports deleting computers.

```text
catalex computers delete ID [flags]
```

Examples:

```sh
  catalex computers delete COMPUTER_ID
  catalex computers delete COMPUTER_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm deleting the computer without asking
```

## catalex computers disconnect

Disconnect a computer from the account; it stops its agents at once.

Disconnect a computer from this CatalEx account after confirmation (default
No). This will remove this computer and disconnect all its associated agents
from CatalEx. It stops its agents at once and can no longer connect; the
channels of its agents stay bound and connecting it again with a new code
restores them. An offline computer can be disconnected. The computer you are
on cannot be disconnected; make it leave with catalex computers leave. Without
a terminal, use --yes to confirm. Delete a disconnected computer with catalex
computers delete. Needs a CatalEx sign-in on this device.

```text
catalex computers disconnect ID [flags]
```

Examples:

```sh
  catalex computers disconnect COMPUTER_ID
  catalex computers disconnect COMPUTER_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm disconnecting the computer without asking
```

## catalex computers keep

Keep a stale computer so it can connect again.

Keep a computer that was offline so long it became Stale: it may connect
again and serve its agents (F8). Remove it instead if it is gone. Needs a
CatalEx sign-in on this device.

```text
catalex computers keep ID
```

Examples:

```sh
  catalex computers keep COMPUTER_ID
```

## catalex computers leave

Stop serving agents from this computer; your sign-in stays.

Make the selected computer leave your CatalEx account after confirmation
(default No): it leaves on the messaging service with its own credential,
then forgets its membership and disconnects (F27). Its agents, settings and chats stay, your
sign-in stays, and it can join again with a new code. Signing out instead
keeps a joined computer serving. Without a terminal, use --yes.

```text
catalex computers leave [flags]
```

Examples:

```sh
  catalex computers leave
  catalex computers leave --yes
```

Flags:

```text
      --no-wait[=true|false]   Report the accepted leave without waiting for this computer to disconnect
      --yes[=true|false]       Confirm leaving the account without asking
```

## catalex computers list

List the account's computers with their activity, last connection or removal time.

List every computer of this CatalEx account: its ID, name, operating
system, whether it is connected, idle, offline, stale or disconnected, when it
last connected (or, once disconnected, when it was removed), when an agent last ran on it and how many agents it serves.
A computer offline too long is Stale: keep it or disconnect it. While this computer is connecting or offline, its row says
so instead of the service's state, and --json adds this_computer (computer_id,
connection, connection_problem). Needs a CatalEx sign-in on this device and computers on its
messaging service. Read-only.

```text
catalex computers list
```

Examples:

```sh
  catalex computers list
  catalex computers list --json
```

## catalex computers rename

Rename a computer of the account.

Give a computer of this CatalEx account a new name, the one every device
shows. Needs a CatalEx sign-in on this device.

```text
catalex computers rename ID NAME
```

Examples:

```sh
  catalex computers rename COMPUTER_ID 'Office VM'
```

## catalex computers settings

Show or change this computer's own settings.

Show this computer's settings, or change one. remote-chat-links decides
whether other devices of your account can open this computer's native chats
and create chats on it; off refuses them with REMOTE_LINKS_OFF. analytics,
on by default, decides whether CatalEx records this computer's activity in
your account's analytics; off records nothing its agents do and runs no
checks on it until analytics is on again, and keeps the figures already
recorded. They change only on the computer itself, so they work on the
selected computer and never with --computer.

```text
catalex computers settings [remote-chat-links|analytics on|off]
```

Examples:

```sh
  catalex computers settings
  catalex computers settings remote-chat-links off
  catalex computers settings analytics off
```

## catalex computers this

Show this computer's key and the device keys it trusts.

Show the selected computer's state (F20): its computer key's
fingerprint, the account it joined and the device keys it trusts for
sensitive changes, with why each is trusted. --trust-this-device makes a
computer that trusts no device key yet (one from before joining existed)
trust this device's key first; later keys arrive only as signed records.

```text
catalex computers this [flags]
```

Examples:

```sh
  catalex computers this
  catalex computers this --trust-this-device
```

Flags:

```text
      --trust-this-device[=true|false]   Make a computer that trusts no device key yet trust this device's key
```

## catalex connections

Manage saved connections to computers and messaging services.

```text
catalex connections
```

Examples:

```sh
  catalex connections list
  catalex connections rescan
```

## catalex connections add

Save an authenticated connection reference.

```text
catalex connections add NAME [flags]
```

Examples:

```sh
  catalex connections add office --url https://catalex.example --token-file /private/control.token
```

Flags:

```text
      --dashboard[=true|false]     Add it to the CatalEx app's list on this computer instead of this client's
      --token-file string          Read authorization from an owned private file; never pass a token as an argument
      --token-stdin[=true|false]   Read a bounded token from a pipe or redirected standard input; never echo it
      --url string                 Use this HTTPS service origin or literal loopback HTTP origin
```

## catalex connections edit

Update a reference while preserving its bound server identity.

```text
catalex connections edit NAME [flags]
```

Examples:

```sh
  catalex connections edit office --name work
  catalex connections edit office --token-file /private/control.token
```

Flags:

```text
      --dashboard[=true|false]     Edit the CatalEx app's entry on this computer instead of this client's
      --name string                Set a bounded display name without changing client identity
      --token-file string          Replace authorization from an owned private file
      --token-stdin[=true|false]   Replace authorization from noninteractive standard input
      --url string                 Set a verified origin for the same server identity
```

## catalex connections hosting

Show or change the selected computer's cloud hosting.

Show or change which messaging service the selected computer
connects to. This changes that computer's configuration, unlike the
other connections commands, which change only this client's references.

```text
catalex connections hosting
```

Examples:

```sh
  catalex connections hosting show
  catalex connections hosting set --url https://catalex.example.com --token-file /private/service.token
  catalex connections hosting off
  catalex connections hosting on
```

## catalex connections hosting off

Disconnect the selected computer from its messaging service.

Disconnect the selected computer from its messaging service without stopping
the service. The agent deployment finishes its work for the messaging service and
stops; if that work cannot finish, nothing changes. Native chats keep
running, and the agent's identity, credential and conversations are kept,
so connections hosting on resumes them. A computer that
runs the complete setup here turns it off with catalex local-setup off.

```text
catalex connections hosting off
```

Examples:

```sh
  catalex connections hosting off
```

## catalex connections hosting on

Reconnect the selected computer to the cloud hosting it last used.

Connect the selected computer again to the messaging service it was last
disconnected from, with the address and credential it kept: no URL or token
is needed. CatalEx restarts to reconnect, so native chats pause briefly;
Slack and WhatsApp conversations continue. To connect to another service,
use connections hosting set.

```text
catalex connections hosting on
```

Examples:

```sh
  catalex connections hosting on
```

## catalex connections hosting set

Connect the selected computer to a messaging service.

Connect the selected computer to a messaging service with a service
credential, verified against the service's assigned identity.
Give the service with --url and a private --token-file or --token-stdin. A running CatalEx
restarts to reconnect, so native chats pause briefly; a computer that runs its own messaging service changes with catalex local-setup.

```text
catalex connections hosting set [flags]
```

Examples:

```sh
  catalex connections hosting set --url https://catalex.example.com --token-file /private/service.token
```

Flags:

```text
      --token-file string          Read the service credential from an owned private file
      --token-stdin[=true|false]   Read the service credential from piped standard input
      --url string                 Messaging service origin (HTTPS, or HTTP on literal loopback)
```

## catalex connections hosting show

Show and verify the cloud hosting connection.

```text
catalex connections hosting show
```

Examples:

```sh
  catalex connections hosting show --json
```

## catalex connections list

List saved references without credentials.

```text
catalex connections list [flags]
```

Examples:

```sh
  catalex connections list
  catalex connections list --dashboard --json
```

Flags:

```text
      --dashboard[=true|false]   List the CatalEx app's list on this computer instead of this client's
```

## catalex connections remove

Remove a client reference while keeping server data.

```text
catalex connections remove NAME [flags]
```

Examples:

```sh
  catalex connections remove office
  catalex connections remove CONNECTION_ID --dashboard
```

Flags:

```text
      --dashboard[=true|false]   Act on the CatalEx app's list on this computer instead of this client's; never stops a server
```

## catalex connections rescan

Refresh the CatalEx installations found on this computer.

```text
catalex connections rescan [flags]
```

Examples:

```sh
  catalex connections rescan --json
  catalex connections rescan --dashboard
```

Flags:

```text
      --dashboard[=true|false]   Make the CatalEx app on this computer rescan its list instead of this client
```

## catalex connections use

Select a saved connection without changing its server.

```text
catalex connections use NAME [flags]
```

Examples:

```sh
  catalex connections use office
  catalex connections use CONNECTION_ID --dashboard
```

Flags:

```text
      --dashboard[=true|false]   Act on the CatalEx app's list on this computer instead of this client's; never stops a server
```

## catalex credentials

Enter, replace, check or remove a messaging account's credentials.

Manage the credentials of a named messaging account on
the messaging service this computer runs. An account first uses one of the
service's provider installations (bind); set then replaces that
installation's token or Google Chat key after checking it with the provider,
keeping its identity and routing. The saved secret is never shown. A computer connected to another team's service
reports the administrator's next action instead.

```text
catalex credentials
```

Examples:

```sh
  catalex credentials status ACCOUNT_ID
  catalex credentials set ACCOUNT_ID --token-file /private/slack.token
  catalex credentials set ACCOUNT_ID --key-file /private/chat-key.json
```

## catalex credentials bind

Use a provider installation for an account.

Use one of the messaging service's provider installations, listed by
catalex credentials installations, for a named account. An installation
serves one account; nothing is sent to the provider.

```text
catalex credentials bind ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex credentials bind ACCOUNT_ID --installation-id INSTALLATION_ID
```

Flags:

```text
      --installation-id string   Installation from catalex credentials installations
      --service-id string        Service identity from catalex credentials installations; omitted uses the one discovered
```

## catalex credentials check

Check an account's saved token with the provider without replacing it.

```text
catalex credentials check ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex credentials check ACCOUNT_ID
```

Flags:

```text
      --operation-id string   Operation ID to use; omitted creates one
      --revision int          Expected credential revision; omitted reads it first
```

## catalex credentials installations

List the provider installations an account can use.

```text
catalex credentials installations ACCOUNT_ID
```

Examples:

```sh
  catalex credentials installations ACCOUNT_ID
```

## catalex credentials operation

Show the outcome of an earlier set or check without sending it again.

```text
catalex credentials operation ACCOUNT_ID OPERATION_ID
```

Examples:

```sh
  catalex credentials operation ACCOUNT_ID OPERATION_ID
```

## catalex credentials set

Replace an account's token, key or OAuth client after checking it with the provider.

Check a new Slack bot token, WhatsApp access token or Google Chat
service-account key or OAuth client with the provider and replace the bound installation's
secret, keeping its identity and routing. Read a token from an owned private
--token-file or piped --token-stdin, and a Google Chat service-account key or OAuth client (the
downloaded JSON file) from --key-file or --key-stdin; never pass either as an argument.
A rejected token or key leaves the saved one in place. The operation ID is printed first; after an interrupted reply,
inspect it with catalex credentials operation instead of sending again.

```text
catalex credentials set ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex credentials set ACCOUNT_ID --token-file /private/slack.token
  catalex credentials set ACCOUNT_ID --token-stdin < /private/whatsapp.token
  catalex credentials set ACCOUNT_ID --key-file /private/chat-key.json
  catalex credentials set ACCOUNT_ID --key-file /private/chat-client.json
```

Flags:

```text
      --key-file string            Read a Google Chat service-account key or OAuth client from an owned private file
      --key-stdin[=true|false]     Read a Google Chat service-account key or OAuth client from piped standard input
      --operation-id string        Operation ID to use; omitted creates one
      --revision int               Expected credential revision from catalex credentials status; omitted reads it first
      --teams[=true|false]         Replace a Teams app's client secret: asked for hidden on a terminal, else read from piped standard input
      --token-file string          Read the token from an owned private file
      --token-stdin[=true|false]   Read the token from piped standard input
```

## catalex credentials status

Show an account's credential state and next action.

```text
catalex credentials status ACCOUNT_ID
```

Examples:

```sh
  catalex credentials status ACCOUNT_ID
```

## catalex credentials unbind

Stop an account using its installation; provider credentials are kept.

```text
catalex credentials unbind ACCOUNT_ID
```

Examples:

```sh
  catalex credentials unbind ACCOUNT_ID
```

## catalex debug

Read what CatalEx holds, to troubleshoot it.

```text
catalex debug
```

Examples:

```sh
  catalex debug sessions
  catalex debug sessions inspect SESSION_ID
  catalex debug agents --json
```

## catalex debug agents

Print one page of CatalEx's agents.

```text
catalex debug agents [flags]
```

Examples:

```sh
  catalex debug agents
  catalex debug agents --cursor NEXT_CURSOR
```

Flags:

```text
      --cursor string       Read one page after this opaque cursor
      --deployment string   Deployment to read: native_chat or agent (default "native_chat")
```

## catalex debug operations

Read operations.

```text
catalex debug operations
```

Examples:

```sh
  catalex debug operations inspect OPERATION_ID
```

## catalex debug operations inspect

Print one operation.

```text
catalex debug operations inspect ID [flags]
```

Examples:

```sh
  catalex debug operations inspect OPERATION_ID
```

Flags:

```text
      --deployment string   Deployment to read: native_chat or agent (default "native_chat")
```

## catalex debug projects

Print one page of CatalEx's projects.

```text
catalex debug projects [flags]
```

Examples:

```sh
  catalex debug projects
  catalex debug projects --cursor NEXT_CURSOR
```

Flags:

```text
      --cursor string       Read one page after this opaque cursor
      --deployment string   Deployment to read: native_chat or agent (default "native_chat")
```

## catalex debug sessions

Print one page of sessions; inspect one or read its events.

```text
catalex debug sessions [flags]
```

Examples:

```sh
  catalex debug sessions
  catalex debug sessions --cursor NEXT_CURSOR
  catalex debug sessions inspect SESSION_ID
  catalex debug sessions events SESSION_ID
```

Flags:

```text
      --cursor string       Read one page after this opaque cursor
      --deployment string   Deployment to read: native_chat or agent (default "native_chat")
```

## catalex debug sessions events

Print one page of a session's retained events.

```text
catalex debug sessions events ID [flags]
```

Examples:

```sh
  catalex debug sessions events SESSION_ID
  catalex debug sessions events SESSION_ID --cursor NEXT_CURSOR
```

Flags:

```text
      --cursor string       Read one page after this opaque cursor
      --deployment string   Deployment to read: native_chat or agent (default "native_chat")
```

## catalex debug sessions inspect

Print one session.

```text
catalex debug sessions inspect ID [flags]
```

Examples:

```sh
  catalex debug sessions inspect SESSION_ID
```

Flags:

```text
      --deployment string   Deployment to read: native_chat or agent (default "native_chat")
```

## catalex debug sessions list

Print one page of sessions.

```text
catalex debug sessions list [flags]
```

Examples:

```sh
  catalex debug sessions list
  catalex debug sessions list --cursor NEXT_CURSOR
```

Flags:

```text
      --cursor string       Read one page after this opaque cursor
      --deployment string   Deployment to read: native_chat or agent (default "native_chat")
```

## catalex defaults

Show or set the AI settings for new agents.

```text
catalex defaults
```

Examples:

```sh
  catalex defaults show
  catalex defaults set --agent claude --model haiku
```

## catalex defaults set

Set the defaults for new agents (and agents with nothing saved).

Set the AI, model and effort new agents use. Existing agents and chats keep
their settings, except an agent with nothing saved, which follows the new
default from its next launch.

```text
catalex defaults set [flags]
```

Examples:

```sh
  catalex defaults set --agent codex --model gpt-5 --effort medium
```

Flags:

```text
      --agent string    AI provider for new agents: codex or claude
      --effort string   Reasoning effort the model supports
      --model string    Verified model ID; empty uses the provider's own default
```

## catalex defaults show

Show the defaults and every verified model and effort.

Show the defaults for new agents and every verified model and effort. For each
AI it also shows the model an agent with nothing saved gets and where that
value comes from, then the values skipped on the way and why. The order is
the agent's saved value, CatalEx's defaults, the agent folder's own AI
configuration, your AI configuration, the AI's default and the first value
it offers.

```text
catalex defaults show
```

Examples:

```sh
  catalex defaults show
  catalex defaults show --json
```

## catalex delegations

Send a message to another agent on an agent's behalf; read what it sent.

Send a message to another agent on behalf of a sending agent, as the agent
itself can, for example from a background job; the receiving
agent may run on another computer of the account. The sending agent must
list the receiver among the agents it sends to, and the selected computer
must run. To reach someone who never wrote to the other agent, get
the ID of their chat first with open-chat. A refusal keeps its code (DELEGATE_NOT_ALLOWED,
DELEGATE_TARGET_UNKNOWN, DELEGATE_ROUTE_UNAVAILABLE, ...).

```text
catalex delegations
```

Examples:

```sh
  catalex delegations open-chat AGENT_ID --agent OTHER_AGENT_ID --new-recipient +15550100
  catalex delegations send AGENT_ID --to CONTACT_REF --text TEXT --idempotency-key KEY
  catalex delegations list AGENT_ID
```

## catalex delegations list

List one page of the messages the agent sent to other agents, newest first.

```text
catalex delegations list AGENT_ID [flags]
```

Examples:

```sh
  catalex delegations list AGENT_ID
  catalex delegations list AGENT_ID --status turn_done --since 2026-10-17T00:00:00Z
  catalex delegations list AGENT_ID --cursor NEXT_CURSOR --json
```

Flags:

```text
      --cursor string   Read the page after this next_cursor, with the same filters
      --since string    Only messages sent at or after this RFC 3339 time
      --status string   Only messages in this state: queued, delivered_to_agent, turn_done, held or failed
```

## catalex delegations open-chat

Get the ID of another agent's chat with someone, who may be new to it.

Get the ID of a chat between another agent (--agent) and a person who may
never have written to it, on behalf of FROM_AGENT_ID, which must list that
agent among the agents it may message. It sends the person nothing.

1. Turn on Message new people for the receiving agent:

   catalex agents edit OTHER_AGENT_ID --message-new-people on

2. Run this command. It prints the chat's ID.

3. Ask that agent to write to the person, in its own words:

   catalex delegations send AGENT_ID --to ID --text TEXT --idempotency-key KEY

Only for a person who expects to hear from you, never for lists of strangers:
you are responsible for their consent. An existing chat gives the same ID, so
running this again opens nothing twice.

```text
catalex delegations open-chat FROM_AGENT_ID [flags]
```

Examples:

```sh
  catalex delegations open-chat AGENT_ID --agent OTHER_AGENT_ID --new-recipient +15550100
  catalex delegations open-chat AGENT_ID --agent OTHER_AGENT_ID --new-recipient +15550100 --app APP --account ACCOUNT_ID --json
```

Flags:

```text
      --account string         The account ID to use, when more than one account of the app could
      --agent string           ID of the other agent, which will write to the person (from catalex agents list)
      --app string             The messaging app to use, when more than one could reach the person
      --new-recipient string   The person's phone number in international format, or their workspace email
```

## catalex delegations send

Send a message to the agent a person's ID belongs to.

Send a message to the agent whose person ID --to names, on behalf of
AGENT_ID. --to-chat names the person by the receiving agent's native chat
instead: each native chat is one person, and its ID is read from the chat.
Reuse --idempotency-key for every retry of the same message: a retry returns
the original message and sends nothing twice, including after DELEGATE_ROUTE_UNAVAILABLE or a lost answer (exit 6).

```text
catalex delegations send AGENT_ID [flags]
```

Examples:

```sh
  catalex delegations send AGENT_ID --to CONTACT_REF --text "The appointment moved to 3 pm." --idempotency-key appointment-42-moved
  catalex delegations send AGENT_ID --to-chat CHAT_ID --text "The appointment moved to 3 pm." --idempotency-key appointment-42-moved
```

Flags:

```text
      --idempotency-key string   A key for this message; reuse it for every retry so nothing is sent twice
      --text string              The message for the receiving agent
      --to string                The receiving agent's ID for the person (ct_...), from that agent's chat
      --to-chat string           The receiving agent's native chat whose person to message, instead of --to
```

## catalex delegations status

Show one message the agent sent to another agent, with its counts.

Show the state of a message the agent sent to another agent, and how many
messages its turn sent to the person or had held.
Where CatalEx can tell, delivery says whether those messages arrived:
pending, delivered or failed, with delivery_code saying why. It can change
after turn_done.

```text
catalex delegations status AGENT_ID MESSAGE_ID
```

Examples:

```sh
  catalex delegations status AGENT_ID MESSAGE_ID
  catalex delegations status AGENT_ID MESSAGE_ID --json
```

## catalex destinations

Set up a messaging app's first installation for an account.

```text
catalex destinations
```

Examples:

```sh
  catalex destinations setup ACCOUNT_ID
  catalex destinations setup ACCOUNT_ID --action prepare --value project_id=PROJECT --value agent_id=AGENT
```

## catalex destinations setup

Inspect or resume the account's provider setup checkpoints.

Use the selected computer's typed destination setup workflow. With no
action, show the current requirements. Choose only a published --action;
inputs come from private --input-file NAME=FILE or piped --input-stdin NAME;
on a terminal, a secret not supplied is asked for in a hidden prompt.
Nonsecret fields use --value NAME=VALUE. An existing attempt is inspected
before mutation; unavailable or uncertain evidence never creates a new app.

--wait follows a setup the person finishes in the provider (such as allowing
an app): given with an action (save_credentials, reopen), it prints the
approval link that action returns; a plain read has no link to print. It
finishes the account's binding when the service has the install, and exits 0
once the setup is verified. A step that needs an action, such as save_credentials, ends
the wait at once and names the allowed actions. A decline or
--wait-timeout (default 10m) exits non-zero with the command to repeat.

WhatsApp Personal (--whatsapp_personal --action link) shows a QR code. If an
AI agent runs it, the person may not see the QR code: ask them to run the
command themselves (Claude Code: ! COMMAND), or add --value phone=+NUMBER
for a pairing code. After linking, the agent answers only the numbers and
groups you add with catalex accounts entries add; with none added it
answers nobody.

Google Chat (--googlechat --action provision) builds the Chat app for you,
with no key file: it runs Google's gcloud as the person signed in to it,
checks the organization first, creates the project, service account,
keyless sign-in and Chat app, named after the agent people @mention, and
waits for Google to accept them. A rerun reuses what exists and gives the
app the agent's current name; --value app_name=NAME names it instead, 3 to
25 characters once on one line, and a longer or shorter name is refused.
Without the OAuth client it stops at the one console
page Google offers no API for and prints the command to resume. Give the
client as Google shows it, --value oauth_client_id=ID with --input-file
oauth_client_secret=FILE, or as its downloaded --input-file
oauth_client=FILE; setup checks with Google that it knows the client and
its redirect URI, then authorizes the installation and shows the code to
send the app. A rerun with the client resumes without checking the build
again when this computer finished it for the same setup and app name; an
authorize that fails makes the next run check every step. On a setup
already authorized it builds nothing and shows the next step.
With no usable Google sign-in, a terminal run opens Google sign-in; without
a terminal, --provision-sign-in browser opens it in the browser and waits
up to --provision-sign-in-timeout (default 5m) for the person to finish.
--provision-progress json also writes each step, the sign-in and the
signed-in account to stderr as JSON lines, so the app shows them live.

Google Chat (--googlechat --action remove_app) deletes the Google Cloud
project, and so the Chat app, that automatic setup built on this computer
for the account, as catalex accounts remove does; the app runs it after
removing an account. It deletes only the project this computer recorded
for the account, and says what is left and how to delete it otherwise.
Google keeps a deleted project restorable for 30 days.

```text
catalex destinations setup ACCOUNT_ID [flags]
```

Examples:

```sh
  catalex destinations setup ACCOUNT_ID
  catalex destinations setup ACCOUNT_ID --whatsapp
  catalex destinations setup ACCOUNT_ID --slack --action connect
  catalex destinations setup ACCOUNT_ID --slack --action connect --value app_name=NAME --value bot_display_name=BOT --value description=TEXT
  catalex destinations setup ACCOUNT_ID --slack --action save_credentials --wait --value app_id=APP_ID --value client_id=CLIENT_ID --input-file client_secret=/private/slack.client --input-file signing_secret=/private/slack.signing
  catalex destinations setup ACCOUNT_ID --slack --action reopen --wait
  catalex destinations setup ACCOUNT_ID --action authorize --input-stdin bot_token < /private/slack.token
  catalex destinations setup ACCOUNT_ID --googlechat --action authorize --value project_number=PROJECT_NUMBER --input-file service_account_key=/private/chat-key.json --input-file oauth_client=/private/chat-client.json
  catalex destinations setup ACCOUNT_ID --googlechat --action provision
  catalex destinations setup ACCOUNT_ID --googlechat --action provision --value app_name=Helper
  catalex destinations setup ACCOUNT_ID --googlechat --action provision --provision-sign-in browser --provision-progress json --json
  catalex destinations setup ACCOUNT_ID --googlechat --action provision --google-account you@example.com --value oauth_client_id=123456789012-abc.apps.googleusercontent.com --input-file oauth_client_secret=/private/chat-client.secret
  catalex destinations setup ACCOUNT_ID --googlechat --action provision --input-file oauth_client=/private/chat-client.json
  catalex destinations setup ACCOUNT_ID --googlechat --action remove_app
  catalex destinations setup ACCOUNT_ID --telegram --action authorize --input-file bot_token=/private/telegram.token
  catalex destinations setup ACCOUNT_ID --telegram --action reconcile
```

Flags:

```text
      --action string                        Published setup action; omitted inspects the current checkpoint
      --discord[=true|false]                 Connect the account's Discord app on the selected server
      --google-account string                Google account the Google Chat automatic setup (--action provision) acts as; omitted uses the account gcloud has active
      --googlechat[=true|false]              Connect the account's Google Chat app on the selected server
      --input-file stringArray               Requested field NAME=owned-private-file; never a secret value
      --input-stdin string                   Requested field name to read from piped standard input
      --operation-id string                  Original setup operation to inspect or resume; omitted uses the service's active attempt
      --out string                           Folder to save the file of --action package in; omitted uses the current folder
      --provision-check-timeout duration     How long --action provision waits for the provider to say whether it knows the client you gave; a slower answer skips the check; omitted uses the provider's default (10s for Google Chat)
      --provision-pause duration             First pause between the attempts of that wait, doubled after each; above zero and within the wait; omitted uses the provider's default
      --provision-pause-max duration         Longest pause between the attempts of that wait; at least the first pause and within the wait; omitted uses the provider's default
      --provision-progress string            With json, --action provision also writes each progress event (a step started or ended, the sign-in opened, the account signed in) to stderr as one JSON line with schema catalex.provision.progress.v1; stdout keeps the result
      --provision-sign-in string             With browser, --action provision opens the provider's sign-in in the browser when no usable account is signed in, even without a terminal; omitted, only a terminal run signs in
      --provision-sign-in-timeout duration   How long --provision-sign-in browser waits for the person to finish signing in; omitted uses the provider's default
      --provision-timeout duration           How long --action provision waits for the provider to accept the app's new access; omitted uses the provider's default
      --slack[=true|false]                   Create and connect the account's Slack app with one approval on the selected server
      --teams[=true|false]                   Connect the account's Teams app on the selected server
      --telegram[=true|false]                Connect the account's Telegram bot on the selected server
      --value stringArray                    Nonsecret requested field NAME=VALUE
      --wait[=true|false]                    Wait until the person has allowed the app and the account is bound; exits non-zero with the step to repeat when it is declined or times out
      --wait-timeout duration                How long --wait follows the setup (default 10m0s)
      --whatsapp[=true|false]                Use WhatsApp discovery, Meta sign-in and phone setup on the selected server
      --whatsapp_personal[=true|false]       Link your own WhatsApp number on the selected server
```

## catalex devices

List the devices signed in to your CatalEx account, sign one out or trust it.

```text
catalex devices
```

Examples:

```sh
  catalex devices list
  catalex devices trust CLIENT_ID
  catalex devices remove CLIENT_ID
```

## catalex devices approval-email

Email your account a link that approves this device.

Send the email that approves this device for changes again: the
service emails your account's address a link, Approve this device, that
works once and for 15 minutes on any device. catalex login asks the service to
send it when a Google sign-in leaves this device untrusted while another
device of the account is trusted. The service sends one email per sign-in a
minute and five resends an hour; past either, wait the time it names. When
no other device is trusted, trust this one with catalex devices trust-this.

```text
catalex devices approval-email
```

Examples:

```sh
  catalex devices approval-email
  catalex devices approval-email --json
```

## catalex devices approve-computers

Approve your computers to read private messages.

Approve each computer of your CatalEx account that is not yet approved to
read private messages: this device signs a record adding the computer's key
to the account's computer list, so CatalEx alone can never add a computer
that reads them. It lists each computer with its key fingerprint and asks
once to sign the records (default No); --yes confirms it. Only a device trusted
for changes can approve. A device trusted for changes also publishes its own
encryption key, and a new one every 30 days, so approved devices can seal
private messages to it. Nothing changes while private messages are not
offered for your account.

```text
catalex devices approve-computers [flags]
```

Examples:

```sh
  catalex devices approve-computers
  catalex devices approve-computers --yes
```

Flags:

```text
      --yes[=true|false]   Confirm approving the computers without asking
```

## catalex devices keys

List the encryption keys of the devices approved for private messages.

List the encryption key of each device approved to read private messages:
its name, whether it is a device you sign in on or a computer, its device
key fingerprint, its encryption key fingerprint and the key's version. Each
key record is verified on this device; a record that does not verify is
listed as invalid and nothing is sealed to it. Compare a fingerprint with the
one the device itself shows. Read-only. Nothing is listed while private
messages are not offered for your account.

```text
catalex devices keys
```

Examples:

```sh
  catalex devices keys
  catalex devices keys --json
```

## catalex devices list

List the devices signed in to the account.

List every device signed in to your CatalEx account: its ID, name, the
program it signed in from (App for the CatalEx app, Terminal for the catalex
command, Browser for a signed-in web conversation view), whether it is trusted for changes on your computers, how it signed
in and its key fingerprint. A device signed in with a password or Google is not trusted
for changes until a trusted device trusts it. A browser is trusted for changes
as soon as it signs in, but it holds no device key: it signs nothing and
cannot trust another device. Read-only.

```text
catalex devices list
```

Examples:

```sh
  catalex devices list
  catalex devices list --json
```

## catalex devices remove

Sign another device out of the account.

Sign another device out of your CatalEx account after confirmation
(default No): it can no longer reach the account, and its key leaves every
computer's trust list (F27). Use it for a lost device or a sign-in you do
not recognize. Without a terminal, use --yes to confirm.

```text
catalex devices remove ID [flags]
```

Examples:

```sh
  catalex devices remove CLIENT_ID
  catalex devices remove CLIENT_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm signing the device out without asking
```

## catalex devices trust

Trust another device for changes on your computers.

Trust another signed-in device for changes on your computers (F25): this
device signs a trust record adding that device's key to every computer's
trust list. Only a device trusted for changes can trust another. Signing
asks for confirmation on the terminal (default No); --yes confirms it.
A browser is trusted for changes as soon as it signs in and holds no device
key to add. Trust only a sign-in you recognize; sign out one you do not.

```text
catalex devices trust ID [flags]
```

Examples:

```sh
  catalex devices trust CLIENT_ID
  catalex devices trust CLIENT_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm signing the trust record without asking
```

## catalex devices trust-new

Add devices signed in with your sign-in codes to your computers' trust lists.

Sign the trust records that put every device signed in with one of this
device's sign-in codes on your computers' trust lists (F6), so it can make
sensitive changes on them. catalex login-codes create does this on its own
while it waits for the other device; run this after it stopped waiting or
when the code was created from the app. Nothing changes when there is no such
device.

```text
catalex devices trust-new
```

Examples:

```sh
  catalex devices trust-new
```

## catalex devices trust-this

Trust this device for changes through CatalEx on this computer.

Trust this device for changes on your computers by proving that it runs on a
computer that joined your account (F20, F25): CatalEx here signs a
short-lived attestation of this device's key, the CatalEx service checks it
and trusts exactly this device, and CatalEx trusts the key too.
catalex login does this on its own on such a machine, and first joins CatalEx
here to your account when it has joined nothing, and connects it again when it
joined this account but reads offline. It waits up to
CATALEX_CLIENT_CONNECT_TIMEOUT_MS for a connection that is coming up, and
fails with THIS_COMPUTER_OFFLINE, naming the reason CatalEx reports, when the
computer still does not connect;
a computer left joined to another account or service by an earlier sign-in is
reset silently first and joins this account. Use this command after signing in
elsewhere first, or to try again. Once the computer is connected it also starts the agents on it that are off
(a stopped deployment, for example) and leaves running agents untouched; a
failure there is a warning and never fails the command. Nothing changes on a
device that is trusted already and a computer that is online. The result says joined_this_computer
when it joined this computer just now. With --no-wait it only joins: it
returns as soon as CatalEx here accepted the join, while the computer
connects in the background, and trusts nothing; run the command again
without the flag to wait for the connection and trust this device.

```text
catalex devices trust-this [flags]
```

Examples:

```sh
  catalex devices trust-this
  catalex devices trust-this --no-wait
```

Flags:

```text
      --no-wait[=true|false]   Join this computer and return once the join is accepted, without waiting for it to connect or trusting this device
```

## catalex doctor

Check that CatalEx is ready; exits 1 when a part is not ready.

Check the selected computer's readiness: CatalEx itself, its storage, the
connection to your agents and the link to the messaging service. Exits 1 when
any of them is not ready or CatalEx cannot be reached. Read-only unless --fix
is given: --fix checks this computer, restarts CatalEx when it stopped or does
not answer, moves an oversized or unsafe activity log aside and reports each
finding as repaired or open, with a code and a remedy action in --json, and,
for an open one, the exact command that fixes it (command in --json). Damaged
saved data is never touched by --fix alone; --fresh-start moves it aside (it
stays on disk, unread) after a confirmation, or --yes. Deleting data never
uninstalls catalex, its components or the app.

```text
catalex doctor [flags]
```

Examples:

```sh
  catalex doctor
  catalex doctor --deployment agent --json
  catalex doctor --fix --json
```

Flags:

```text
      --deployment string          Deployment to check: native_chat or agent (default "native_chat")
      --fix[=true|false]           Repair this computer: restart what stopped and move an oversized or unsafe log aside
      --fresh-start[=true|false]   With --fix: move damaged saved data aside and start clean; agents and settings on this computer are no longer available
      --yes[=true|false]           With --fresh-start: confirm without asking
```

## catalex hosting

Read the messaging service's agents and conversations.

```text
catalex hosting
```

Examples:

```sh
  catalex hosting agents
  catalex hosting routes
  catalex hosting sessions SERVICE_ID PROJECT_ID AGENT_ID
```

## catalex hosting agents

List the agents your messaging service holds with channel and session counts.

```text
catalex hosting agents
```

Examples:

```sh
  catalex hosting agents --json
```

## catalex hosting routes

List this computer's app routes and whether each route's agent is offered.

```text
catalex hosting routes
```

Examples:

```sh
  catalex hosting routes --json
```

## catalex hosting sessions

List one messaging service agent's Slack and WhatsApp conversations.

```text
catalex hosting sessions SERVICE_ID PROJECT_ID AGENT_ID
```

Examples:

```sh
  catalex hosting sessions SERVICE_ID PROJECT_ID AGENT_ID
```

## catalex install

Install CatalEx on this computer from a verified release.

Install everything CatalEx needs on this computer from one published release:
its agent runtime, the app's server and, on macOS with Apple Silicon, the app.
Name components to install only those: catalex, service, web, app; service is CatalEx's agent runtime and web its app server.
Each archive is checked against the release's checksums before it is placed.
Commands share one folder (~/.local/bin unless already installed elsewhere)
and are recorded so update and uninstall know they are yours; the CatalEx
app's server stays off PATH in the installation folder, where catalex open
finds it. Nothing is set up, started or signed in; run catalex setup afterwards. The app is for macOS
on Apple Silicon and is not opened unless --open is given. With --self, the
running client installs and records itself instead, as the CatalEx app does
with the client it carries; a recorded client that is not older is kept.

```text
catalex install [COMPONENT...] [flags]
```

Examples:

```sh
  catalex install
  catalex install service
  catalex install service --version VERSION
  catalex install app --apps-dir ~/Applications --open
  catalex install catalex --self
  catalex install status
```

Flags:

```text
      --apps-dir string        Applications folder for the app (default: /Applications, else ~/Applications)
      --bin-dir string         Folder for the commands (default: the installed commands' folder, else ~/.local/bin)
      --from-dir string        Install from a local release build folder (assets/ and tree/)
      --no-path[=true|false]   Do not add the commands' folder to your login shell's PATH
      --open[=true|false]      Open the app after installing it
      --self[=true|false]      Install this running catalex instead of downloading one (component catalex only)
      --version string         Release to install (default: the newest)
      --yes[=true|false]       Quit a running CatalEx app that must be replaced
```

## catalex install status

Show the installed components, their release and integrity.

Show each installed command's recorded path, release and SHA-256 and whether
the file still matches it (intact, changed, missing, unrecorded or absent),
and the CatalEx app in the applications folder. The app's server is kept off
PATH, in the installation folder; the CatalEx app and catalex open run it.
Read-only.

```text
catalex install status [flags]
```

Examples:

```sh
  catalex install status
  catalex install status --json
```

Flags:

```text
      --apps-dir string   Applications folder holding the app (default: /Applications, else ~/Applications)
      --bin-dir string    Folder to look for unrecorded commands in (default: the installed commands' folder)
```

## catalex join

Join CatalEx on this computer to an account with a one-time code.

Join the selected computer to a CatalEx account (F2), with
a one-time join code from a signed-in device (catalex computers add there).
The code is read hidden from the terminal, as one piped line, or from a
private --join-file; it never goes in the command line. --trust pins the
fingerprint of the key that created the code: a code from any other key is
refused and nothing is saved. Running it again on a joined computer
changes nothing. Joining never signs anyone in on this computer.

```text
catalex join [flags]
```

Examples:

```sh
  catalex join --trust 16VD-FXD6-44CV-84CW-NGF3-1V19-3M --service https://catalex.example.com
  catalex join --trust FINGERPRINT --service https://catalex.example.com --join-file /root/join-code
```

Flags:

```text
      --join-file string       Read the code from this private file instead of the terminal
      --name string            The name your devices show for this computer (default: its computer name)
      --no-wait[=true|false]   Report the accepted join without waiting for this computer to connect
      --service string         The messaging service address the code is from (default: CatalEx Cloud)
      --trust string           Fingerprint of the key that created the code, from the join command
```

## catalex local-setup

Turn the complete setup on this computer on or off.

Turn the complete development setup on this computer (agents, native
chats and a messaging service here) on or off. On stops a running setup
first. When agents are connected to a remote service, on is refused unless
--replace-identity confirms replacing that connection: it is set aside with
its conversations, and connecting to it again resumes it. Off stops it and removes the local messaging service's containers, keeping
agents, conversations, media and saved data.

```text
catalex local-setup
```

Examples:

```sh
  catalex local-setup on
  catalex local-setup off
```

## catalex local-setup off

Turn the complete local setup off.

```text
catalex local-setup off [flags]
```

Examples:

```sh
  catalex local-setup off
```

Flags:

```text
      --no-wait[=true|false]   Return once the change is accepted instead of waiting for it
```

## catalex local-setup on

Turn the complete local setup on.

```text
catalex local-setup on [flags]
```

Examples:

```sh
  catalex local-setup on
```

Flags:

```text
      --no-wait[=true|false]            Return once the change is accepted instead of waiting for it
      --replace-identity[=true|false]   Confirm replacing the service connection the agents use; the earlier one is set aside with its conversations
```

## catalex login

Sign in to your CatalEx account from this terminal.

Sign in to your CatalEx account. It signs in with Google in the
system browser. The account service is --service, else the one the selected computer
uses, else CatalEx Cloud. The sign-in is kept for your user on this
computer; signing in again to the same service changes nothing unless
--force is given. Signing in and joining this computer to the account are one step:
when CatalEx on this computer has joined no account it joins this one, asking
nothing, and the computer then vouches for this device so it is trusted for
changes. A computer that joined another account never runs agents for it
while you are signed in to this one: it leaves that account (the account
keeps the computer, offline), sets its agents aside and joins a new
computer for this account with no agents, and the sign-in tells you so once
(switched_computer_account in --json); signing back in to the other
account returns them. When the join cannot complete, signing in fails, nothing is left signed in
and this computer is put back as it was, on the account it had left. It also starts the agents on this computer that
are off and leaves running agents untouched; a failure there is a warning.
Undo it with catalex computers leave. The same holds after login --code.

The Google sign-in follows Google's flow for desktop apps: it opens Google's
account chooser in your system browser, receives the answer on a local
port and waits for you, up to 10 minutes (CATALEX_CLIENT_SIGNIN_TIMEOUT_MS).
It prints the link too, for a browser that did not open. Ctrl-C stops it.

```text
catalex login [flags]
```

Examples:

```sh
  catalex login
  catalex login --service https://catalex.example.com
  catalex login --code --service https://catalex.example.com
```

Flags:

```text
      --code[=true|false]     Sign in with a one-time sign-in code from a signed-in device, read hidden from the terminal
      --force[=true|false]    Sign in again, replacing a saved sign-in
      --google[=true|false]   Sign in with Google in the system browser (the default)
      --name string           With --code, the name other devices see for this one (default: this computer's name)
      --service string        Account service origin: HTTPS, or HTTP on a loopback address
```

## catalex login-codes

Create one-time codes that sign in another device.

```text
catalex login-codes
```

Examples:

```sh
  catalex login-codes create
```

## catalex login-codes create

Create a one-time code that signs in another device as you.

Create a one-time sign-in code (F6). On the other device, run the printed
command and paste the code: that device signs in to this account and is
trusted for changes at once, because this trusted device vouches for it.
Only a trusted device can create one; trust a new sign-in first with
catalex devices trust.
The code works once and expires. It is shown once and never put in a URL.

```text
catalex login-codes create [flags]
```

Examples:

```sh
  catalex login-codes create
  catalex login-codes create --lifetime 10m
```

Flags:

```text
      --lifetime duration      How long the code stays valid, such as 5m (default: the service's sign-in code lifetime)
      --no-wait[=true|false]   Print the code and stop, without waiting for the other device to sign in
```

## catalex logout

Sign out of your CatalEx account on this computer.

Sign out of your CatalEx account: the account service removes this
sign-in and this computer forgets it. When the service cannot be reached,
the sign-in is still removed here. An account move whose outcome is not
known is forgotten too. Signing out only removes the sign-in: this computer
stays joined and connected to its account and its agents keep running, and the
next sign-in checks it again. Signing out never stops CatalEx: it keeps running
here, native chats included. With --stop-agents this computer also leaves the
account and drops its connection to CatalEx Cloud, so CatalEx runs on this
computer only (computer_left in --json; left_on_service is false when the
service could not be told and the computer was forgotten here only), and the
running agents' turns end and their runtimes close, so they stop answering
until their next message. The command waits until the computer has
disconnected; nothing is deleted or recorded as a stop. When disconnecting or
stopping the agents fails, you stay signed in; run it again.

```text
catalex logout [flags]
```

Examples:

```sh
  catalex logout
  catalex logout --stop-agents
```

Flags:

```text
      --stop-agents[=true|false]   Also leave the account and disconnect this computer from CatalEx Cloud, and end the running agents' turns and close their runtimes; CatalEx keeps running and nothing is deleted
```

## catalex marketplace

Browse, add, import and update agents on the CatalEx Marketplace.

```text
catalex marketplace
```

Examples:

```sh
  catalex marketplace list
  catalex marketplace add https://github.com/OWNER/REPO
  catalex marketplace import OWNER/REPO
  catalex marketplace update OWNER/REPO
  catalex marketplace remove OWNER/REPO
  catalex marketplace issues OWNER/REPO
```

## catalex marketplace add

Add a public GitHub repo to the Marketplace, then import it.

Add the public GitHub repo at https://github.com/OWNER/REPO to the CatalEx Marketplace, then import
it on the selected computer after confirmation (default No). A repo that is already listed is
imported as it is. The listing stays when you decline the import. Without a terminal, use --yes.
Needs a CatalEx sign-in on this device.

```text
catalex marketplace add GITHUB_URL [flags]
```

Examples:

```sh
  catalex marketplace add https://github.com/OWNER/REPO
  catalex marketplace add https://github.com/OWNER/REPO --yes
```

Flags:

```text
      --yes[=true|false]   Confirm the import without asking
```

## catalex marketplace import

Import a Marketplace agent onto the selected computer.

Import the repo of a Marketplace listing, named by its ID or OWNER/REPO, at the offered commit into
the selected computer after confirmation (default No). The agents appear in your agents list. When
this computer already holds the listing, this is the update: a fresh install, with the same
confirmation. CatalEx does not verify these repos: check the code on GitHub first. Without a
terminal, use --yes. Needs a CatalEx sign-in on this device.

```text
catalex marketplace import LISTING [flags]
```

Examples:

```sh
  catalex marketplace import OWNER/REPO
  catalex marketplace import LISTING_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm the import without asking
```

## catalex marketplace issues

Show the setup file issues CatalEx found in your repo.

Show the problems CatalEx found in the catalex.yaml of a listing you added, named by its ID or
OWNER/REPO, with the guide that explains the setup file. CatalEx used default settings for the
import; fix the file and the next refresh picks it up. Only the account that added the listing sees
its issues; for other accounts this prints "No issues to show." Read-only.

```text
catalex marketplace issues LISTING
```

Examples:

```sh
  catalex marketplace issues OWNER/REPO
  catalex marketplace issues LISTING_ID --json
```

## catalex marketplace list

List the Marketplace's agents and whether this computer has them.

List the repos on the CatalEx Marketplace with their CatalEx installs and GitHub stars and forks. The
STATE column says what the selected computer holds of each: Import (nothing yet), Imported (at the
offered commit) or Update (a newer commit is offered). Your own repos come first by default.
--search matches the name, description and owner/repo; --sort is default, installs, stars or forks.
CatalEx does not verify these repos: check the code on GitHub before importing. Needs a CatalEx
sign-in on this device. Read-only.

```text
catalex marketplace list [flags]
```

Examples:

```sh
  catalex marketplace list
  catalex marketplace list --search twin --sort stars --json
```

Flags:

```text
      --search string   Show only repos whose name, description or owner/repo contains this text
      --sort string     Order by default, installs, stars or forks (default "default")
```

## catalex marketplace remove

Remove one of your repos from the Marketplace.

Remove a listing you added, named by its ID or OWNER/REPO, after confirmation (default No). The repo
will no longer be available on the CatalEx Marketplace. Already imported agents continue to work as
is. Without a terminal, use --yes. Needs a CatalEx sign-in on this device.

```text
catalex marketplace remove LISTING [flags]
```

Examples:

```sh
  catalex marketplace remove OWNER/REPO
  catalex marketplace remove LISTING_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm the removal without asking
```

## catalex marketplace update

Update an imported Marketplace agent to the offered commit.

Move the agents this computer imported from a listing, named by its ID or OWNER/REPO, to a fresh clone of
the offered commit after confirmation (default No): this will do a fresh install of the agent. The
agents keep their IDs, chats and channels; the old folder stays on disk. A listing that is already at
the offered commit changes nothing. Without a terminal, use --yes. Needs a CatalEx sign-in on this device.

```text
catalex marketplace update LISTING [flags]
```

Examples:

```sh
  catalex marketplace update OWNER/REPO
  catalex marketplace update LISTING_ID --yes
```

Flags:

```text
      --yes[=true|false]   Confirm the update without asking
```

## catalex message-store

Show or change where CatalEx keeps your messages and for how long.

Show or change your account's message store and its retention. With the
Local store your computers keep your messages, and CatalEx Cloud deletes a
message's text and files once a computer has it, but not yet every copy:
some stay on CatalEx Cloud for a time, and in its daily backups for 7 days.
With the CatalEx Cloud store, CatalEx Cloud keeps them. The retention is
how long the store keeps a message: 24 hours or longer, 30 days by default.
A chat, an agent or a shared link may keep its messages in the other store.
Needs a CatalEx sign-in.

```text
catalex message-store
```

Examples:

```sh
  catalex message-store show
  catalex message-store retention --days 7
  catalex message-store switch local
  catalex message-store switch cloud --agent AGENT_ID
```

## catalex message-store overrides

List the chats, agents and shared links with their own message store.

List the account's message store and each chat, agent or shared link
that keeps its messages in the other store. The account's retention applies
to them all. Read-only.

```text
catalex message-store overrides
```

Examples:

```sh
  catalex message-store overrides
  catalex message-store overrides --json
```

## catalex message-store private

Turn private messages on or off.

Turn private messages on or off for your account, or with --agent,
--shared-link, or --chat and --account for one agent, shared link or chat.
Under private messages only your approved devices can read a
conversation, and it needs the Local store. Before the change it says
what stops working and what CatalEx still sees, and asks to confirm
unless --yes is given. Turning it off needs a device trusted for changes.
It applies to messages that arrive afterwards. Where CatalEx does not
offer private messages to your account, it changes nothing and says so.

```text
catalex message-store private on|off [flags]
```

Examples:

```sh
  catalex message-store private on
  catalex message-store private on --agent AGENT_ID --yes
  catalex message-store private off --chat CHAT --account ACCOUNT_ID --json
```

Flags:

```text
      --account string       The messaging account of --chat
      --agent string         Only this agent's chats, by agent ID
      --chat string          Only this chat, by the reference catalex accounts chats list prints; needs --account
      --shared-link string   Only the visitor chats of this agent's shared link, by agent ID
      --yes[=true|false]     Confirm the change without asking
```

## catalex message-store reset

Let a chat, agent or shared link use the account's message store again.

Remove the override of one chat, agent or shared link, so it keeps its
messages in the account's message store again. When that is the other
store, its message history is erased first, on CatalEx Cloud and on every
computer of the account; the account's other chats keep theirs. It asks to
confirm unless --yes is given, and needs a device trusted for changes.

```text
catalex message-store reset [flags]
```

Examples:

```sh
  catalex message-store reset --agent AGENT_ID
  catalex message-store reset --chat CHAT --account ACCOUNT_ID --yes --json
```

Flags:

```text
      --account string       The messaging account of --chat
      --agent string         Only this agent's chats, by agent ID
      --chat string          Only this chat, by the reference catalex accounts chats list prints; needs --account
      --shared-link string   Only the visitor chats of this agent's shared link, by agent ID
      --yes[=true|false]     Confirm the erase of its message history, on CatalEx Cloud and every computer, without asking
```

## catalex message-store retention

Set how long the message store keeps messages.

Set how long your account's message store keeps a message, in days: 1 (24
hours) or longer. A shorter retention erases the messages older than it in
the store's next maintenance pass; a longer one never brings back what was
erased. The message store stays as it is.

```text
catalex message-store retention [flags]
```

Examples:

```sh
  catalex message-store retention --days 7
  catalex message-store retention --days 1 --json
```

Flags:

```text
      --days int   How many days the store keeps a message: 1 (24 hours) or more
```

## catalex message-store show

Show the message store and how long it keeps messages.

Show your account's message store and its retention, and whether it is
the default. Read-only.

```text
catalex message-store show
```

Examples:

```sh
  catalex message-store show
  catalex message-store show --json
```

## catalex message-store switch

Erase message history, then switch the message store.

Switch your account's message store to local (your computers) or cloud
(CatalEx Cloud). No message moves between the stores: the switch first
erases all message history of the account, on CatalEx Cloud and on every
computer of the account, then selects the other store. It asks to confirm
unless --yes is given, and needs a device trusted for changes. Naming the
current store changes nothing.
With --agent, --shared-link, or --chat and --account, it switches only that
agent's chats, that shared link's visitor chats or that chat, which then
keep their messages in the named store whatever the account's is, and
erases only their history; catalex message-store reset undoes it.

```text
catalex message-store switch local|cloud [flags]
```

Examples:

```sh
  catalex message-store switch local
  catalex message-store switch cloud --yes --json
  catalex message-store switch cloud --agent AGENT_ID
  catalex message-store switch local --chat CHAT --account ACCOUNT_ID --yes
```

Flags:

```text
      --account string       The messaging account of --chat
      --agent string         Only this agent's chats, by agent ID
      --chat string          Only this chat, by the reference catalex accounts chats list prints; needs --account
      --shared-link string   Only the visitor chats of this agent's shared link, by agent ID
      --yes[=true|false]     Confirm the erase of the message history it switches, on CatalEx Cloud and every computer, without asking
```

## catalex messages

Send a message for an agent without waiting for the person to write.

```text
catalex messages
```

Examples:

```sh
  catalex messages send --agent AGENT_ID --text 'Your report is ready' --idempotency-key report-1
  catalex messages status --agent AGENT_ID SEND_ID
```

## catalex messages people

List who an agent can message, with each person's reference.

List the people an agent can message without being asked: everyone who has a
chat with it in a messaging app, oldest first, by contact reference and name.
Name one with catalex messages send --to. The reference an agent reads in a
messaging chat is the same one. Someone who has never written to the agent in
a messaging app is not listed; they must write first, or, on an app that
opens chats, be messaged with --new-recipient. Native chats are not listed:
messages send does not reach them.

```text
catalex messages people [flags]
```

Examples:

```sh
  catalex messages people --agent AGENT_ID
  catalex messages people --agent AGENT_ID --json
```

Flags:

```text
      --agent string   ID of the agent whose people to list (from catalex agents list)
```

## catalex messages send

Send a message to one of an agent's people now.

Send a message for an agent to one of its people now, without the person
writing first. It is the same send the agent's own tool makes: CatalEx only
delivers what you give it. The agent must be allowed to send without being
asked (catalex agents edit AGENT_ID --proactive-send on). Name the person with
--to; omit it only when the agent has exactly one person. To message someone
the agent has not messaged yet, give their address with --new-recipient
instead (a phone number in international format); the agent must be allowed
to message new people (catalex agents edit AGENT_ID --message-new-people on),
and you are responsible for having the person's consent. The result names the
person's reference: use --to with it from then on. Use a new
--idempotency-key for each message and reuse it only to retry the same one.

The result is queued (recorded, no outcome yet), delivered, held (outside the
app's delivery window: not sent now and not to be sent again, it goes out when
the person next writes), refused or failed. The exit is 0 for queued, delivered
and held, and 1 for refused and failed, with the code and the command that
fixes it. Read a later outcome with catalex messages status.

```text
catalex messages send [flags]
```

Examples:

```sh
  catalex messages send --agent AGENT_ID --to CONTACT_REF --text 'Your report is ready' --idempotency-key report-1
  catalex messages send --agent AGENT_ID --new-recipient +15551234567 --text 'Your report is ready' --idempotency-key report-2
  catalex messages send --agent AGENT_ID --text 'Good morning' --idempotency-key morning-1 --json
```

Flags:

```text
      --account string           The account ID to use, when the person is on more than one account of the app
      --agent string             ID of the agent that sends the message (from catalex agents list)
      --app string               The messaging app to use, when more than one reaches the person
      --idempotency-key string   A new key for each message; reuse it only to retry the same message
      --new-recipient string     Instead of --to: the address of someone the agent has not messaged yet, such as a phone number in international format; only when the agent may message new people
      --text string              The exact message text
      --to string                The person to message, by contact reference; omit it only when the agent has exactly one person
```

## catalex messages status

Show the outcome of a message an agent sent.

Show the current outcome of a send the agent made, by the send ID that
catalex messages send printed. A queued or held send changes later: a held one
is delivered when the person next writes. Another agent's send ID is
SEND_UNKNOWN. The exit follows the status as it does for send.

```text
catalex messages status SEND_ID [flags]
```

Examples:

```sh
  catalex messages status --agent AGENT_ID SEND_ID
  catalex messages status --agent AGENT_ID SEND_ID --json
```

Flags:

```text
      --agent string   ID of the agent that sent the message (from catalex agents list)
```

## catalex open

Launch or focus the CatalEx app at a view.

Launch or focus the installed CatalEx app on this computer, optionally at a
view. It never opens a browser; an absent app fails with its install action.

```text
catalex open [flags]
```

Examples:

```sh
  catalex open
  catalex open --section settings/providers
  catalex open --conversation REF
  catalex open --conversation REF --print-link
```

Flags:

```text
      --app-path string           Absolute installed CatalEx.app path; never falls back to another app
      --conversation string       Open the conversation with this reference
      --print-link[=true|false]   With --conversation, print the app link instead of launching the app
      --section string            View to show: agents, settings, settings/providers, settings/channels
```

## catalex path

Put the commands' folder on your login shell's PATH, or take it off.

```text
catalex path
```

Examples:

```sh
  catalex path status
  catalex path add
```

## catalex path add

Add the commands' folder to your login shell's profile once.

Add one marked block to the profile your login shell reads (~/.zprofile for
zsh, the first existing bash login file, or fish's conf.d), the same block
the installers and the CatalEx app add. Nothing changes when the profile
already adds the folder. Open a new terminal afterwards.

```text
catalex path add [flags]
```

Examples:

```sh
  catalex path add
  catalex path add --bin-dir ~/bin
```

Flags:

```text
      --bin-dir string   Folder holding the commands (default: the installed commands' folder, else ~/.local/bin)
```

## catalex path remove

Remove the marked block from every login profile; other lines are kept.

```text
catalex path remove [flags]
```

Examples:

```sh
  catalex path remove
```

Flags:

```text
      --bin-dir string   Folder holding the commands (default: the installed commands' folder, else ~/.local/bin)
```

## catalex path status

Show whether new terminals find the commands.

```text
catalex path status [flags]
```

Examples:

```sh
  catalex path status
  catalex path status --json
```

Flags:

```text
      --bin-dir string   Folder holding the commands (default: the installed commands' folder, else ~/.local/bin)
```

## catalex prepare

Make sure CatalEx's management service is ready on this computer.

Start or attach to this computer's management service without starting
configured agent or messaging workloads. It requires no account, AI provider
or completed setup and preserves saved identities and connection settings.
It is safe to run again at any time. A --connection never selects another
computer for this operation.

```text
catalex prepare
```

Examples:

```sh
  catalex prepare
  catalex prepare --json
```

## catalex projects

Manage the folders native chats work in.

```text
catalex projects
```

Examples:

```sh
  catalex projects list
  catalex projects add --root /path/on/computer --name Website
```

## catalex projects add

Register a folder on the selected computer.

Register an existing absolute folder on the selected computer for
native chats. The folder is resolved there, never against this terminal.

```text
catalex projects add [flags]
```

Examples:

```sh
  catalex projects add --root /Users/me/site --name Website --topic "Marketing site"
```

Flags:

```text
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
      --name string              Folder label
      --rich-cards string        Rich cards for chats created afterwards: on or off
      --root string              Absolute existing folder on the selected computer
      --topic string             Short topic shown with the folder
```

## catalex projects edit

Change a folder's label, topic or rich-card choice.

Change a folder's label, topic or rich cards. A folder's root cannot change.
Rich cards apply to chats created afterwards; existing chats keep theirs.

```text
catalex projects edit ID [flags]
```

Examples:

```sh
  catalex projects edit PROJECT_ID --name Docs
  catalex projects edit PROJECT_ID --rich-cards off
```

Flags:

```text
      --deployment string        Deployment whose console holds the chat or folder: native_chat or agent (default "native_chat")
      --idempotency-key string   Replay an earlier request with its original key instead of a new one
      --name string              New folder label
      --rich-cards string        Rich cards for chats created afterwards: on or off
      --topic string             New topic
```

## catalex projects list

List registered folders with their labels and rich-card choice.

```text
catalex projects list [flags]
```

Examples:

```sh
  catalex projects list
  catalex projects list --json
```

Flags:

```text
      --cursor string       Continue from an opaque server-issued page cursor
      --deployment string   Deployment whose folders to list: native_chat or agent (default "native_chat")
```

## catalex providers

Show every AI provider, its version, state and whether it is connected.

Show the AI providers (Codex, Claude Code) the selected computer found, whether
this setup uses each one (connected), its version and state. Detect them
again with catalex providers discover; connect or disconnect one with
catalex providers connect or disconnect. Sign in with catalex providers login.

```text
catalex providers
```

Examples:

```sh
  catalex providers
  catalex providers --json
```

## catalex providers connect

Use an installed, signed-in provider (codex or claude) in this setup.

Connect Codex or Claude Code to this setup. It must be installed and signed in.
Everything else is kept, and nothing stops or restarts: new agents can use
it at once.

```text
catalex providers connect PROVIDER
```

Examples:

```sh
  catalex providers connect codex
```

## catalex providers disconnect

Stop using a provider (codex or claude) in this setup.

Disconnect Codex or Claude Code from this setup, keeping everything else.
It is refused while an agent or chat uses it, and for the only provider.

```text
catalex providers disconnect PROVIDER
```

Examples:

```sh
  catalex providers disconnect codex
```

## catalex providers discover

Detect every AI provider again and list it.

Run the read-only checks of Codex and Claude Code again (installed, version,
sign-in) and list every one, connected or not. It never signs in.

```text
catalex providers discover
```

Examples:

```sh
  catalex providers discover
  catalex providers discover --json
```

## catalex providers login

Sign in to Codex or Claude Code with its own sign-in on this computer.

Run the provider's own sign-in on this computer: codex login, or claude auth
login. CatalEx never sees or records the credentials or the sign-in output.
A provider on a remote computer must sign in there.

```text
catalex providers login PROVIDER
```

Examples:

```sh
  catalex providers login claude
  catalex providers login codex
```

## catalex refresh

Re-verify installed agents and their model inventory.

Re-verify the installed AI agents in their current release and replace
their verified model inventory. Codex and Claude Code themselves are never replaced.

```text
catalex refresh
```

Examples:

```sh
  catalex refresh
  catalex refresh --json
```

## catalex restart

Restart CatalEx on the selected computer.

Stop, then start the selected computer's services, waiting for each.

```text
catalex restart [flags]
```

Examples:

```sh
  catalex restart
  catalex restart --json
```

Flags:

```text
      --force[=true|false]     First end this computer's management service if it does not answer (SIGTERM, then SIGKILL after a grace period), so a hung CatalEx can be restarted; a service that answers is left alone
      --no-wait[=true|false]   Return once the request is accepted instead of waiting for its outcome
```

## catalex service

Manage how CatalEx's service starts on this computer.

```text
catalex service
```

Examples:

```sh
  catalex service autostart status
  catalex service autostart off
```

## catalex service autostart

Start CatalEx's service at login, without opening the app.

At login, a per-user login item runs catalex start, so updates and your
agents run after a reboot even when the app stays closed. It never opens the
window. macOS uses a launch agent and Linux a systemd user unit; Windows is not
supported. catalex install and catalex setup turn it on, catalex uninstall
removes it, and a choice to turn it off stays off across updates. A CatalEx you
stopped starts again at the next login while it is on.

```text
catalex service autostart
```

Examples:

```sh
  catalex service autostart on
  catalex service autostart off
  catalex service autostart status
```

## catalex service autostart off

Stop starting CatalEx at login; it stays off across updates.

Stop starting CatalEx at login; it stays off across updates.
At login, a per-user login item runs catalex start, so updates and your
agents run after a reboot even when the app stays closed. It never opens the
window. macOS uses a launch agent and Linux a systemd user unit; Windows is not
supported. catalex install and catalex setup turn it on, catalex uninstall
removes it, and a choice to turn it off stays off across updates. A CatalEx you
stopped starts again at the next login while it is on.

```text
catalex service autostart off
```

Examples:

```sh
  catalex service autostart off
  catalex service autostart off --json
```

## catalex service autostart on

Start CatalEx at login.

Start CatalEx at login.
At login, a per-user login item runs catalex start, so updates and your
agents run after a reboot even when the app stays closed. It never opens the
window. macOS uses a launch agent and Linux a systemd user unit; Windows is not
supported. catalex install and catalex setup turn it on, catalex uninstall
removes it, and a choice to turn it off stays off across updates. A CatalEx you
stopped starts again at the next login while it is on.

```text
catalex service autostart on
```

Examples:

```sh
  catalex service autostart on
  catalex service autostart on --json
```

## catalex service autostart status

Show whether CatalEx starts at login.

Show whether CatalEx starts at login.
At login, a per-user login item runs catalex start, so updates and your
agents run after a reboot even when the app stays closed. It never opens the
window. macOS uses a launch agent and Linux a systemd user unit; Windows is not
supported. catalex install and catalex setup turn it on, catalex uninstall
removes it, and a choice to turn it off stays off across updates. A CatalEx you
stopped starts again at the next login while it is on.

```text
catalex service autostart status
```

Examples:

```sh
  catalex service autostart status
  catalex service autostart status --json
```

## catalex settings

Show the Developer settings catalog with defaults and ranges.

Show every configurable value of the selected computer with its
effective value, default, allowed range, unit, whether it can be edited and
what restarts when it changes. Secrets are never listed.

```text
catalex settings
```

Examples:

```sh
  catalex settings
  catalex settings --json
```

## catalex settings advanced

Show the Advanced settings in people's units.

```text
catalex settings advanced
```

Examples:

```sh
  catalex settings advanced
  catalex settings advanced --json
```

## catalex settings advanced set

Change Advanced settings; unnamed values are kept.

Change Advanced settings, each an integer in the unit catalex settings
advanced shows (for example minutes or MiB). Unnamed values keep their
current value.

```text
catalex settings advanced set KEY=VALUE... [flags]
```

Examples:

```sh
  catalex settings advanced set max_warm_runtimes=60 attachment_retention_days=7
```

Flags:

```text
      --no-wait[=true|false]   Return once the change is accepted instead of waiting for it to apply
```

## catalex settings endpoints

Inspect or safely move this computer's control listener.

```text
catalex settings endpoints
```

Examples:

```sh
  catalex settings endpoints show
  catalex settings endpoints set --port 7478
```

## catalex settings endpoints deployments

Inspect or migrate positively owned deployment listeners.

```text
catalex settings endpoints deployments
```

Examples:

```sh
  catalex settings endpoints deployments show native_chat
  catalex settings endpoints deployments set native_chat console_port 17855
```

## catalex settings endpoints deployments operation

Inspect an original deployment operation without another mutation.

```text
catalex settings endpoints deployments operation TARGET OPERATION_ID
```

Examples:

```sh
  catalex settings endpoints deployments operation native_chat 11111111111111111111111111111111
```

## catalex settings endpoints deployments recover

Explicitly reconcile the original fenced deployment operation.

```text
catalex settings endpoints deployments recover TARGET OPERATION_ID
```

Examples:

```sh
  catalex settings endpoints deployments recover native_chat 11111111111111111111111111111111
```

## catalex settings endpoints deployments set

Move one advertised active listener without changing its owner.

Use the selected computer's deployment endpoint operation. Only advertised
active fields may move; a receipt's child address never receives control
authority. The original ID is printed before submission. Lost replies inspect
the same original; --operation-id inspects a known request without resending.

```text
catalex settings endpoints deployments set TARGET FIELD PORT [flags]
```

Examples:

```sh
  catalex settings endpoints deployments set native_chat console_port 17855
  catalex settings endpoints deployments set service service_port 17853 --no-wait
```

Flags:

```text
      --no-wait[=true|false]   Return observed acceptance without following completion
      --operation-id string    Inspect this original operation without resubmission
      --revision string        Expected public generation; omitted reads it first
```

## catalex settings endpoints deployments show

Read active fields, supported handoffs and their original operation.

```text
catalex settings endpoints deployments show TARGET
```

Examples:

```sh
  catalex settings endpoints deployments show service --json
```

## catalex settings endpoints operation

Inspect the original endpoint transition without resending it.

```text
catalex settings endpoints operation OPERATION_ID
```

Examples:

```sh
  catalex settings endpoints operation 11111111111111111111111111111111
```

## catalex settings endpoints recover

Reconcile the original fenced endpoint operation.

```text
catalex settings endpoints recover OPERATION_ID
```

Examples:

```sh
  catalex settings endpoints recover 11111111111111111111111111111111
```

## catalex settings endpoints set

Reserve and hand off a positively owned control endpoint.

Change a supported control port or numeric loopback bind without restarting
unaffected agents. CatalEx owns reservation, readiness and recovery. Its
original operation is printed before sending. Lost replies inspect the same
ID after fresh private discovery; manual connections need explicit updates.

```text
catalex settings endpoints set [flags]
```

Examples:

```sh
  catalex settings endpoints set --port 7478
  catalex settings endpoints set --bind ::1 --operation-id 11111111111111111111111111111111
```

Flags:

```text
      --bind string            Numeric loopback bind address
      --no-wait[=true|false]   Return the observed receipt without following client reconnect
      --operation-id string    Inspect this original operation without resubmitting; omitted generates a new request
      --port int               Replacement control port
      --revision string        Expected nonsecret generation; omitted reads it first
```

## catalex settings endpoints show

Read the owned control endpoint and its nonsecret revision.

```text
catalex settings endpoints show
```

Examples:

```sh
  catalex settings endpoints show --json
```

## catalex settings set

Change settings; null restores a default.

Change Developer settings. VALUE is a JSON number, list, true or false, or
null (restore the default). CatalEx validates the change as loading
configuration does; a refused change names its field and writes nothing.
Running services restart when a changed limit needs it.

```text
catalex settings set KEY=VALUE... [flags]
```

Examples:

```sh
  catalex settings set limits.max_warm_runtimes=60
  catalex settings set limits.max_warm_runtimes=null
  catalex settings set controller.show_other_computers_chats=true
```

Flags:

```text
      --no-wait[=true|false]   Return once the change is accepted instead of waiting for it to apply
```

## catalex setup

Set up CatalEx: CatalEx Cloud, everything on this computer or a CatalEx service URL.

Set up CatalEx with the app's choices: --preset cloud (CatalEx Cloud: without a
--token-file and a saved sign-in, it first signs in with Google as catalex
login does, joins and trusts this computer, then connects; an AI agent runs it itself, in the background or with a long timeout, because it waits up to 10 minutes while the person finishes the Google sign-in at the link it prints; on an account that already has other trusted devices, such as the CatalEx app, this device must first be trusted from one of them: setup stops, says how, and you rerun it), everything
(agents, native chats and a messaging service on this computer) or
self-hosted (connect to the CatalEx service at --service-url), or an explicit --mode.
Every setup that runs agents on this computer includes native chats.
Saved choices are reused; only missing answers are needed. Without --start
setup only configures; with --start it also starts and waits for readiness.

On this computer setup runs the installed CatalEx runtime. A remote
computer selected with --connection is set up through its control API; saving
without --start needs a computer whose API offers that choice.

```text
catalex setup [flags]
```

Examples:

```sh
  catalex setup --preset cloud --native-providers claude --start
  catalex setup --preset everything --native-providers claude --start
  catalex setup --preset self-hosted --service-url https://catalex.example.com --token-file /private/service.token
  catalex setup --mode native_chat --start
```

Flags:

```text
      --agents-console-port int         Port on this computer for the agents' page; the saved choice or default is kept when omitted
      --agents-port int                 Port on this computer for agents; the saved choice or default is kept when omitted
      --chat-console-port int           Port on this computer for the native chats' page; the saved choice or default is kept when omitted
      --chat-port int                   Port on this computer for native chats; the saved choice or default is kept when omitted
      --claude-binary string            Claude Code executable to add on this computer (path or command name)
      --codex-binary string             Codex executable to use on this computer when it is not on the PATH (path or command name)
      --control-port int                Port on this computer for CatalEx's management service; the saved choice or default is kept when omitted
      --database-port int               Port on this computer for the messaging service's database; the saved choice or default is kept when omitted
      --destinations strings            Messaging destinations: slack, whatsapp, googlechat or several
      --mode string                     Explicit mode: native_chat, connect, development or server
      --native-providers strings        AI providers: codex, claude or both; empty initializes only the core; omission reuses saved choices
      --no-launch[=true|false]          With --start, do not open the CatalEx app
      --preset string                   The app's choice: everything, cloud or self-hosted
      --replace-identity[=true|false]   Confirm replacing the service connection the agents use; the earlier one is set aside with its conversations
      --service-port int                Port on this computer for the messaging service; the saved choice or default is kept when omitted
      --service-url string              CatalEx service URL for connect, self-hosted or cloud
      --start[=true|false]              Also start, wait for readiness and open the CatalEx app when this installation installed it
      --token-file string               Read the service credential from an owned private file
      --token-stdin[=true|false]        Read the service credential from piped standard input
      --tunnel string                   Managed tunnel for the messaging service here: ngrok, cloudflared or none
      --tunnel-public-url string        Public HTTPS URL of the tunnel (cloudflared, or a reserved ngrok domain)
      --tunnel-token-file string        Absolute owner-only cloudflared tunnel token file
```

## catalex start

Start CatalEx on the selected computer.

Start the selected computer's services and wait for the outcome. With no
published CatalEx on this computer, start first starts the management
service of the installed CatalEx runtime, then uses that same installation.

```text
catalex start [flags]
```

Examples:

```sh
  catalex start
  catalex start --json
```

Flags:

```text
      --no-wait[=true|false]   Return once the request is accepted instead of waiting for its outcome
```

## catalex status

Show CatalEx's setup, operation and component states on the selected computer.

Show the selected computer's configuration, current operation, its
end-to-end health (CatalEx, the messaging service and the agents' link
to it, checked on reads at most once a minute) and each component's state. When this
computer has joined your account, it also prints This computer: Connected,
Connecting… or Offline (CODE) with why in words and the step that fixes it;
--json adds this_computer with computer_id, connection, connection_problem,
connection_problem_detail and connection_remedy. Read-only:
it never starts anything. With nothing selected and no management service running
on this computer, it reads the saved state of the installed CatalEx runtime.

```text
catalex status [flags]
```

Examples:

```sh
  catalex status
  catalex status --json
  catalex status --connection office
```

Flags:

```text
      --local-only[=true|false]   Read only this computer: do not ask CatalEx Cloud which accounts need attention, so a status read made on a timer sends no request to it
```

## catalex status metrics

Show how many calls CatalEx makes and receives.

Show call counts for each part of CatalEx, since it started and in its last
summary window: requests to the messaging service and other hosts (by
method, route and status class, with latency), connector frames, the
app's status requests to CatalEx, agent turns by AI provider with the
tokens they report, messages per channel type and transcripts. Use it to
see where call volume is too high. The same counts are logged every minute
as "call summary" lines. Read-only; CatalEx must be running.

```text
catalex status metrics
```

Examples:

```sh
  catalex status metrics
  catalex status metrics --json
```

## catalex stop

Stop CatalEx on the selected computer.

Stop the selected computer's services; its management service stays available
unless --all closes it too. With nothing selected and no management service
running on this computer, the installed CatalEx runtime stops any retained
deployment.

```text
catalex stop [flags]
```

Examples:

```sh
  catalex stop
  catalex stop --json
```

Flags:

```text
      --all[=true|false]       Also close the management service, so nothing of CatalEx keeps running on the selected computer
      --force[=true|false]     First end this computer's management service if it does not answer (SIGTERM, then SIGKILL after a grace period), so a hung CatalEx can be stopped; a service that answers is left alone
      --no-wait[=true|false]   Return once the request is accepted instead of waiting for its outcome
```

## catalex transcript

Show a Slack or WhatsApp conversation's read-only snapshot.

Show a messaging conversation's read-only snapshot: from a deployment of the
selected computer (--deployment native_chat or agent) or a connected messaging
service conversation that its agent deployment holds (--hosted). Session IDs
are listed by catalex analytics and catalex hosting sessions. There is no
send action for Slack or WhatsApp.

```text
catalex transcript SESSION_ID [flags]
```

Examples:

```sh
  catalex transcript SESSION_ID --deployment agent
  catalex transcript SESSION_ID --hosted
```

Flags:

```text
      --deployment string     Deployment that holds the conversation: native_chat or agent
      --hosted[=true|false]   Read a messaging service conversation this computer's agent deployment holds
```

## catalex uninstall

Remove installed components; saved data is kept.

Remove the named components (catalex, service, web, app; service is CatalEx's agent runtime and web its app server), or every
component CatalEx's installers own when none is named. CatalEx is stopped
first. Saved chats and settings are kept unless --purge deletes CatalEx's
saved data too, with the CatalEx app's own state when it goes
(its computer list, the setup wizard's progress and the app's data
folder), so a later install starts afresh. Unnamed components keep their
files and PATH entry; the PATH block goes with the last command. A command
changed since it was installed is kept, and a running app must be quit
first (--wait-for-app waits for it to quit). Removing the app also removes the earlier app's leftover speech folder
when it holds only the app's own files; install and update remove it too.

```text
catalex uninstall [COMPONENT...] [flags]
```

Examples:

```sh
  catalex uninstall
  catalex uninstall service
  catalex uninstall app
  catalex uninstall --purge
```

Flags:

```text
      --apps-dir string             Applications folder holding the app (default: /Applications, else ~/Applications)
      --purge[=true|false]          Also delete CatalEx's saved chats, credentials and owned data, the removed CatalEx app's own state, and the release files
      --wait-for-app[=true|false]   Wait for a running CatalEx app to quit before removing it, up to the operation timeout
```

## catalex update

Update the installed components to the newest release.

Update the named components (catalex, service, web, app; service is CatalEx's agent runtime and web its app server), or every component
installed by CatalEx's installers when none is named, to the newest
release; nothing is ever downgraded. A command changed since it was installed
is kept and reported. While CatalEx runs, update refuses unless --restart lets
it stop CatalEx, update and upgrade its saved deployments, then start it again.
A running app is quit only with --yes. --check only reports. Both say whether
the newest release is in the public release log.

```text
catalex update [COMPONENT...] [flags]
```

Examples:

```sh
  catalex update --check
  catalex update --restart
  catalex update service web --restart
  catalex update --yes --open
```

Flags:

```text
      --apps-dir string        Applications folder holding the app (default: /Applications, else ~/Applications)
      --check[=true|false]     Only report the newest release and what would change
      --from-dir string        Update from a local release build folder (assets/ and tree/)
      --open[=true|false]      Open the app after updating it
      --restart[=true|false]   Stop a running CatalEx, update it and start it again
      --yes[=true|false]       Quit a running CatalEx app that must be replaced
```

## catalex update auto

Stage the newest release and switch to it when the computer is quiet.

Run one pass of CatalEx's automatic update: read the release list, download
and verify the newest release into the updates folder while the running one
keeps working, and switch to it when the computer is quiet: nothing has
happened for updates.quiet (catalex settings advanced), no input in the app
while it is in front, no agent turn, no work an agent left running in the
background and no message to or from an agent; an app behind other apps,
hidden or minimized does not hold the switch. A release that waited
updates.max_wait (an hour by default) switches even while agents work, and
each agent the switch cut off is told so once CatalEx is back. The
switch stops CatalEx, keeps a copy of the saved data, installs the release,
migrates, starts it and checks it is healthy; a release that is not healthy
is rolled back and never tried again. An open app in front shows its
updating screen, is replaced and opens again by itself; one behind other
apps or hidden comes back as it was, without coming forward. CatalEx runs
this in the background by itself. A development build and an installation
Homebrew owns are never updated.
--now switches without waiting for quiet and with automatic updates off. A
switch that is due only because the release waited updates.max_wait leaves
an open app, whose new version replaces it once the computer is quiet or
when the app starts; --app-only does that now.

```text
catalex update auto [flags]
```

Examples:

```sh
  catalex update auto
  catalex update auto --now
  catalex update auto --app-only
```

Flags:

```text
      --app-only[=true|false]   Only replace the app with its waiting new version now, quitting and opening the app
      --now[=true|false]        Switch at once, without waiting for the computer to be quiet
      --reason string           What the updating screen says: quiet or too_old (default "quiet")
```

## catalex update status

Show whether a switch runs and whether an app update waits.

Show, without changing anything or reading the network, whether an update
switch is running and whether a new version of the CatalEx app waits to
replace the running one. The CatalEx app reads this at its start, and stands
down from restarting CatalEx while a switch runs. A switch older than
CATALEX_CLIENT_UPDATE_SWITCH_MAX_MS counts as abandoned.

```text
catalex update status
```

Examples:

```sh
  catalex update status
  catalex update status --json
```

## catalex usage

Show CPU, memory, disk and token usage per chat and service.

```text
catalex usage
```

Examples:

```sh
  catalex usage
  catalex usage --json
```

## catalex version

Show the installed client version.

```text
catalex version
```

Examples:

```sh
  catalex version
  catalex version --json
```
