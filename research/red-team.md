# fd-bench: red team and usefulness

## 1. Verdict

Worth building, but not to answer "are FDs no longer necessary". A simulator gives free data access, a known objective and compliant staff, and those are the parts of FD work that public accounts say take the most time. Pitch it as a measure of the technical core of FD work, with a human baseline, and it can hold up.

## 2. Objections, ranked

**1. The sim removes the binding constraints. Fatal to the headline, fixable for a narrower claim.**
Nabeel Qureshi, writing about his time at Palantir, says pilots could spend "all 8-12 weeks just getting data access", that "organizational politics" is often what gets in the way, and that you had to gain users' trust ([nabeelqu.substack.com](https://nabeelqu.substack.com/p/reflections-on-palantir)). FDE leads interviewed by Insight Partners describe bad days as being blocked on access, or resetting a customer who expects AI to fix something it can't ([insightpartners.com](https://www.insightpartners.com/ideas/a-day-in-the-life-how-four-companies-run-fde-motions/)). OpenAI's listing asks for 50% travel and "calm and judgment when the stakes are high" ([openai.com](https://openai.com/careers/forward-deployed-engineer-(fde)-sf-san-francisco/)). In fd-bench the agent gets data access for free and every phase is technical. A high score is an upper bound on one slice of the job, not evidence the role goes away.

**2. The objective is given. Partly fixable.**
"Share of achievable value" assumes a known metric. Deciding what to optimize is the job: OpenAI FDEs run a validation phase to check that the scoped work is the most valuable thing to do ([Pragmatic Engineer](https://newsletter.pragmaticengineer.com/i/170794709/3-the-fde-role-at-openai)), and ServiceNow starts at the C-level to pin down the outcome (Insight Partners). Fix: hide the objective, have personas disagree, and score whether the agent picks the one the hidden owner actually cares about.

**3. Generator circularity. Fixable with effort.**
The worlds are built from the same primitives (inventory, suppliers, orders) the agent is meant to discover. A model that guesses the generator's schema wins, and an LLM interviewing LLM personas is not the same as interviewing people. Holding out sectors does not help if every sector draws on the same primitive library. Fix: give the test split new primitives, seed the mess from real public data dumps, and hand-write some personas.

**4. Exploitable simulator. Fixable, and you already know about it.**
Epoch rated Vending-Bench 2 "Flawed": with any tactic allowed, an agent made over $1M in 102 simulated days against a ~$63k/year "good" strategy, and models ran under unequal context conditions ([epoch.ai](https://epoch.ai/benchmarks/vending-bench-2/review)). Normalizing to the oracle helps, because any score above 100% flags an exploit.

**5. Adoption and handoff are missing. Fixable.**
In the DSL, workflows run the moment they are written. Real deployments need knowledge transfer so the customer can maintain them (Insight Partners). Fix: give personas a compliance probability that depends on how the agent rolled the change out.

**6. Product absorption gets mixed in with model capability. Framing issue.**
Constellation Research expects FDEs to fade as vendors build the lessons into products ([constellationr.com](https://www.constellationr.com/index.php/insights/news/forward-deployed-engineers-promise-peril-ai-deployments)). FD headcount can fall for reasons a model benchmark can't see.

**7. Construct validity in general.** A review of 445 LLM benchmarks found patterns in tasks and scoring that undermine the claims built on them ([arXiv 2511.04703](https://arxiv.org/abs/2511.04703v1)). A sweeping claim like "FDs no longer necessary" is the kind it criticizes.

## 3. Who would use it

- **Frontier labs.** OpenAI and Anthropic both hire FDEs, and Anthropic's listing has FDEs build MCP servers and agent skills inside customer systems ([anthropic.com](https://job-boards.greenhouse.io/anthropic/jobs/4985877008)). A cheap, deterministic, contamination-resistant test of messy enterprise discovery is useful to them. Procedural generation is a real selling point here.
- **FDE-heavy companies.** They would use the phase breakdown to decide which steps (entity resolution, modeling) to automate, more than the headline number.
- **Investors.** a16z warns of "expensive services businesses with a software valuation multiple" ([a16z.com](https://a16z.com/the-palantirization-of-everything/)). A trend on how automatable integration and modeling are feeds that debate, but a sim score alone won't convince them.
- **Researchers.** The 2x2 of gold vs built ontology against strong vs weak operator is the most novel part. Nothing else tests whether modeling first makes agents better operators.

What earns trust: SWE-bench Verified threw out 68.3% of samples after 93 developers reviewed them ([openai.com](https://openai.com/index/introducing-swe-bench-verified/)). GDPval uses tasks written by professionals averaging 14 years of experience, graded blind by experts ([openai.com](https://openai.com/index/gdpval/)). METR reports results in human task time ([metr.org](https://metr.org/blog/2025-03-19-measuring-ai-ability-to-complete-long-tasks/)). RLI uses real paid projects and reports an automation rate, 2.5% at launch ([arXiv 2510.26787](https://arxiv.org/abs/2510.26787v1)). Each one ties the score to humans or real money. fd-bench currently leaves the human baseline for later.

## 4. Recommended framing

- Drop "so FDs are no longer necessary". Claim instead: "Given access, how much of a business can an agent map, model and operate from messy sources?" Say plainly that the score is an upper bound on the technical loop.
- Move human baselines into the MVP. Even 3 to 5 engineers on 2 cafe worlds give a reference point, and you can report results in human hours, like METR.
- Lead with the 2x2 ontology result as the research contribution, and treat the share-of-value curve as secondary.
- Add an elicitation score: did the agent find the real objective and the persona who was wrong?
- Open-source the generator, publish an exploit audit before any leaderboard, and report cost per run.
