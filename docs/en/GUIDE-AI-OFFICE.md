# The 3D AI office

The AI office is a real agency inside Tunti: an **AI CEO (Vera)** and **16 agents** across 4 departments, drawn on a **3D page** that updates in real time.

| Department | Agents (examples) |
|---|---|
| **Sales** | prospector, CRM, message writer, calls and closing |
| **Content** | strategist, copywriter, social media (**Alba**), design (**Teo**) |
| **Campaigns** | strategist, ad copy, audience, analytics |
| **Web & SEO** | site architect, developer, technical SEO, keywords |

---

## Giving an order

From the Tunti chat, in your own words:

> *"office: find 20 restaurants in Gràcia with no website and draft the message for each one"*

What happens:

1. the CEO splits the order into the right tasks;
2. agents work **in parallel** (3 at a time, to stay within free-tier limits);
3. each one writes its output to `Documents\Tunti\Uffici IA\<name>\lavori\`;
4. the CEO writes a final **REPORT** with concrete results.

On the 3D page you see who is working, what they are saying (speech bubble) and a green tick when they are done.

## The first office

The first time, Tunti asks who the office works for (your company or a client): from then on the agents know what they are talking about. You can have **several offices**, one per client.

## Shifts (working for hours)

> *"put the office to work for 8 hours, one round per hour"*

- One **round** every 30–180 minutes, in the **background**: the chat stays free.
- The shift ends by itself after 8 hours (or when you stop it).
- The 3D page shows *"⏳ next round at HH:MM (posts left today: N)"*.
- To stop: *"stop the shift"*, or the **Go home** button.

## Daily caps (so accounts don't get blocked)

Before **every** phone action, Tunti checks the daily limits:

| Action | Cap |
|---|---|
| Posts | **3** per day |
| Follows | **20** per day |
| Likes | **15** per day |
| Messages/DMs | **10** per day |

They reset at midnight. Past a cap the agent stops and writes in the report what is left for tomorrow.

**Language of the office**: in the top right of the 3D page there is an **IT / ES / EN** selector. It changes the labels of the whole page (Order, Team, Work, Activity and the three buttons) and remembers the choice for that office: also the reports and the CEO's messages follow it.

## The three buttons on the 3D page

| Button | What it does |
|---|---|
| **Pause** | workers leave their desks and go to the lounge: cigarette, snack, console. The shift waits. |
| **Back to work** | they return to their desks and the shift resumes. |
| **Go home** | end of shift: the office empties and stays closed until a new order arrives. |

A new order brings everyone back to work automatically.

## The office phone

**Alba** (social media) is the only agent allowed to use the phone connected to the Brain: she looks at the screen before and after every step, posts or updates only what the order asks for, and never follows or likes accounts you did not name.

## FAQ

**Does it cost anything?** No: the office only uses free AI and free data (maps, images).

**Can I see it from my phone?** `office.html` is a local file opened on the PC; from the phone you can use Tunti's web app.

**Do agents make things up?** There is an explicit rule: every name, address, phone number must be copied from a real result; if missing they write *"not found"*, and anything unverified is flagged.

**How long does it take?** A normal order: 1–3 minutes. A shift: as long as you set.

---

Back to the **[README](../../README.en.md)** · More guides in **[docs/en](.)**
