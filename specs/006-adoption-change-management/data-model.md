# Data Model: Adoption and Change Management

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

The entities are documentation content structures, realized as tables and lists in the section 07 pages. Table formats are in [contracts/adoption-artifacts.md](./contracts/adoption-artifacts.md). Every default value is labeled "North Star default, adjustable".

## Adoption strategy

| Field | Rule |
|---|---|
| outcomes | Business outcomes per business unit, each with a baseline and owner (business owner) |
| alignment | one sentence linking wave outcomes to the organization's objectives and digital transformation strategy (section 01 vision) |
| sponsorship | Executive sponsor; business owner per wave; roles from the section 04 glossary |
| scope | Copilot Chat light track for all employees from the Controlled pilot stage once the section 05 Identity and access controls (Conditional Access) cover all employees, otherwise from Production; independent of waves; full wave program for Microsoft 365 Copilot (Premium) and Cowork users |
| success measures | Link to KPI ids in section 09 (ADO-L, ADO-O, VAL-L, VAL-O); no new KPI ids |
| risks | Adoption risks (low use, concerns, quality, cost) with owner and mitigation |

## Adoption wave

| Field | Rule |
|---|---|
| type | pilot wave, standard wave, organization-wide launch (final wave) |
| size | pilot 50–300 users; standard 500–2,000 users; organization-wide launch: all remaining Premium and Cowork users |
| duration | pilot 6–8 weeks; standard 8 weeks (2 prepare, launch, 4 support, 2 review); organization-wide launch uses the same support period |
| overlap | next wave may start after the previous launch |
| readiness criteria | license and Cowork access (link 03); oversharing wave closure (link 05); stage gate (link 10); support and communications ready; at least 80% of the wave's people managers briefed; Cowork module completed by users who get Cowork access |
| organization-wide launch condition | the pilot wave plus at least one standard wave closed, and the kit is stable (the last closed wave met the support targets and its review required no new template, training module, or support process); linked to the section 10 stage gates |
| worked example | 300-user organization: light track for everyone, one pilot wave, about 6 champions with at least one per team, then the organization-wide launch (launch condition adjusted because the organization is smaller than one standard wave: the organization-wide launch follows the closed pilot once the kit is stable; the pilot and the organization-wide launch meet the section 10 Production evidence "pilot and one further wave closed"; the light track follows the section 05 Identity and access condition) |
| status | planned → preparing → launched → supporting → reviewed → closed |

## Persona (adoption view)

| Field | Rule |
|---|---|
| persona | From section 03 (license personas) or section 06 (maker personas); no competing persona set |
| entitlement | Copilot Chat (Basic); Microsoft 365 Copilot (Premium); Premium plus Cowork access (link 03) |
| scenarios | 2–3 per relevant host (Microsoft 365 Copilot, Copilot Chat, Cowork, approved agents) |
| training path | Curriculum track by role and entitlement |
| champion coverage | Champion assigned per team or site |

## Scenario

Fields: name, persona, host, outcome, sample prompt or task, prerequisites (entitlement, data readiness, approved agent from the catalog in 06), status (generally available, preview, Frontier). Cross-industry examples; industry-specific catalogs remain deferred.

## Training module

| Field | Rule |
|---|---|
| audience | end user (by entitlement), manager, champion, maker, administrator |
| entitlement | Copilot Chat, Microsoft 365 Copilot (Premium), or Premium plus Cowork access (section 03) |
| duration | for example about 30 minutes (Cowork module) or about 45 minutes (manager briefing) |
| format | self-paced, live, in-the-flow, community |
| gate | Cowork and responsible-use module (about 30 minutes) required before Cowork access; Premium onboarding within the first two weeks, tracked, not gated; manager briefing (about 45 minutes) before wave launch |
| source | Microsoft resource (with status) or organization content |
| availability | Copilot Academy available to all users (North Star default); restricting it needs a documented reason and replacement light-track content |
| content rule | end-user tracks teach the acceptable use guidance owned by section 05 (Cowork approvals, AI-generated content disclosure); maker track links section 06 |
| status | Microsoft resources: generally available, preview, or Frontier, with verification date; organization content: active or retired |

## Champion

| Field | Rule |
|---|---|
| ratio | about one per 50 users; at least one per team or site |
| time | 2 hours a week during a wave's first 3 months, then 2 hours a month |
| responsibilities | demonstrate scenarios, run team sessions, collect feedback, make re-enablement offers at the 30-day review |
| recognition | non-monetary: role in performance goals, certificate or badge, early access through the Frontier subset, quarterly sponsor recognition |
| Frontier subset | about 10% of champions plus the platform team form the Frontier pilot audience and the default named audience of the section 11 Pilot step |
| status | active → inactive (detected in the champion review) → replaced; renewal yearly |

## Communication item

Fields: wave, audience, owner, channel, timing, template. Templates: wave launch; readiness and invitation; weekly tip; 30-day inactivity notice with re-enablement offer; 60-day reclamation notice (section 03 rules); adopted-feature announcement (section 11); manager briefing. The 30-day notice is a custom organizational message to inactive Copilot users (manager email only when identifiable reports are approved); Microsoft's premade usage-report message is the alternative where custom messages are not licensed. Organizational message roles: the program lead holds Organizational Messages Writer, the platform owner holds Organizational Messages Approver, and the cost owner signs off the 30-day and 60-day notices (section 03).

## Progress report

| Field | Rule |
|---|---|
| report | monthly adoption report; quarterly AI council summary; wave-close summary |
| audience | executive sponsor and business owners; AI council (presented by the program lead as its secretary); wave stakeholders |
| cadence | monthly (adoption report); quarterly (AI council summary); after each wave review (wave-close summary) |
| content | wave status, ADO and VAL KPIs (section 09), risks, decisions needed |
| forum | direct report to the executive sponsor and business owners; section 04 AI council forum, at one monthly meeting per quarter; wave review |
| owner | program lead |

## Support and feedback item

| Field | Rule |
|---|---|
| type | how-to, access or license, quality (wrong or poor answer), data exposure or harmful output, feature request |
| tier | self-help, champion, service desk, platform team |
| owner | named role per tier (champion, service desk, platform team); destination owner from sections 04, 05, or 06 |
| response | how-to 1 business day; access or license 2 business days; quality triaged within 5 business days; data exposure or harmful output immediately to section 05 incident response |
| destination | enablement, governance backlog (04), incident response (05), extension backlog (06), Microsoft |
| in-product feedback | feedback to Microsoft and surveys on; content samples, log files, screenshots, and attachments off; Microsoft follow-up off; feedback portal at Microsoft's default; regulated units may turn feedback and surveys off with a documented reason; single home: section 05 control baseline settings table |

## Adoption signal

| Field | Rule |
|---|---|
| signal | usage, sentiment, value |
| source | Microsoft source with status (for example Copilot Dashboard, admin center Copilot reports, Cowork usage, agents usage report, Viva Pulse) |
| owner, cadence | named role; weekly during wave support, monthly afterwards |
| privacy | group level only; minimum group size of Microsoft's threshold or at least 10, whichever is higher; per-user last activity only for the section 03 license review; admin report name concealment stays on unless a privacy assessment (and works council consultation where required) approves identifiable reports; without approval: the 30-day organizational message still reaches inactive users, open group sessions, no manager notice, license decisions per licensing group under the section 03 rule |
| threshold | license or group-size limits of the source, with an alternative signal |

## Re-enablement

At the section 03 30-day inactivity review: a custom organizational message to inactive Copilot users with the champion's re-enablement offer (15-minute session or two role scenarios); open champion sessions for users the message cannot reach; manager email and direct champion contact only when identifiable reports are approved. At 60 days: reclamation notice under section 03 rules. If identifiable reports are not approved, the group-level fallback applies (see Adoption signal privacy).

## Adoption evidence

Fields: evidence item, producing activity, stage gate. Lives in the section 10 stage table as an "Adoption evidence:" clause; section 07 explains how to produce it.
