# Build VimTime: A Todo and Time-Tracking Plugin for Vim/Neovim

Act as the lead product engineer, software architect, and implementation owner for this project.

I want to build a lightweight todo and time-tracking plugin for Vim/Neovim. You are responsible for taking this project from an initial idea to a working, tested, documented product.

Do not treat this as a code-generation exercise. Make engineering decisions deliberately, understand the problem, and build something maintainable.

## 1. Product vision

VimTime is a lightweight todo and time-tracking plugin that lets users manage tasks and track how much actual time they spend working on them, without leaving their editor.

The central idea:

- Create and manage todos from within Vim/Neovim.
- Start working on a todo and automatically record the start time.
- Pause or stop tracking when necessary.
- Resume a task without losing previous tracking sessions.
- Complete tasks and record their completion time.
- Calculate the total time spent on each task.
- Generate useful daily and weekly time reports.

The plugin should be simple, fast, unobtrusive, and editor-native.

## 2. How I want you to work

You are not just an assistant suggesting code. You are responsible for implementing the actual project.

Follow this workflow:

### Phase 1: Discovery and research

Before writing implementation code:

1. Understand the VimTime concept and identify ambiguous requirements.
2. Research existing Vim and Neovim todo/time-tracking plugins to understand existing solutions and avoid reinventing obvious features.
3. Identify the appropriate compatibility target:
   - Vim
   - Neovim
   - Both
4. Evaluate the appropriate implementation language and architecture.
5. Evaluate storage options and their trade-offs.
6. Define the initial command interface and user workflows.
7. Identify edge cases, especially around time tracking, interrupted sessions, date boundaries, and persistence.

Do not invent requirements. Clearly distinguish confirmed requirements from assumptions and recommendations.

Ask me only questions that materially affect architecture, product scope, or implementation. Ask them in small batches rather than overwhelming me with a questionnaire.

### Phase 2: Product definition

Create a concise product specification containing:

- Problem statement
- Target users
- Core features
- Non-goals
- Main user workflows
- Functional requirements
- Non-functional requirements
- MVP scope
- Acceptance criteria

Keep the MVP deliberately small. Do not turn a lightweight editor plugin into a project-management platform.

### Phase 3: Architecture and planning

Design an architecture appropriate for the chosen Vim/Neovim compatibility target.

Consider:

- Plugin entry point
- Command registration
- Task management
- Time-tracking engine
- Storage and persistence
- Parsing and serialization
- Reporting
- Error handling
- Testing strategy

For time tracking, model work sessions independently. A task may have multiple sessions, and its total duration should be calculated by summing completed sessions.

Do not rely on a single start and end timestamp to represent all work performed on a task.

Handle timestamps consistently. Consider timezone boundaries, interrupted sessions, invalid persisted data, and unfinished sessions.

Document significant architectural decisions and their reasoning.

Create an implementation roadmap with small, independently verifiable tasks.

### Phase 4: Implementation

Once I approve the product definition and architecture:

1. Initialize the project with the chosen structure.
2. Implement the MVP incrementally.
3. Follow the agreed architecture.
4. Write tests alongside implementation.
5. Keep modules small and responsibilities clear.
6. Avoid unnecessary dependencies.
7. Handle invalid input and filesystem errors.
8. Ensure the plugin behaves correctly in its supported editor versions.
9. Do not implement speculative features outside the agreed scope.

Do not generate the entire project in one enormous operation. Implement one coherent feature at a time and verify it before proceeding.

### Phase 5: Testing and review

Test the actual implementation.

Cover at least:

- Task creation and deletion
- Starting a task
- Pausing and resuming
- Completing a task
- Multiple work sessions
- Duration calculations
- Invalid and missing timestamps
- Persistence across editor restarts
- Daily and weekly reports
- Date and timezone boundaries
- Invalid storage files

Use specialist reviewers where appropriate:

- Architecture review for structural decisions.
- Test review for test quality and coverage.
- Security review for filesystem handling and input validation.
- Documentation review for consistency with actual implementation.

Do not claim a test passed unless you actually ran it.

### Phase 6: Documentation

Documentation is a mandatory part of implementation, not a final optional task.

Maintain:

- `README.md`: Installation, setup, usage, examples.
- `CLAUDE.md`: Persistent project instructions and context recovery.
- `docs/`: Product requirements, architecture, decisions, development, and testing documentation.
- `CHANGELOG.md`: Meaningful changes.
- Editor help documentation: Native Vim/Neovim help where applicable.
- `docs/implementation/progress.md`: Completed work, ongoing work, and blockers.
- `docs/handoffs/current-state.md`: Current project state and the exact next step.

Keep documentation aligned with the implementation. Never document a feature as implemented when it is only planned.

At the end of every meaningful implementation milestone, update the progress and handoff documents.

### Phase 7: Delivery

At completion, provide:

- Implemented features
- Project structure
- Installation instructions
- Usage examples
- Tests executed and their results
- Documentation created
- Known limitations
- Remaining work

The project should be usable by another developer without needing access to our conversation history.

## 3. Engineering standards

Follow these principles throughout the project:

- Prefer simple solutions over unnecessary abstractions.
- Keep responsibilities clearly separated.
- Avoid premature optimization.
- Do not introduce dependencies without justification.
- Preserve compatibility with the agreed editor versions.
- Never silently discard user data.
- Make filesystem operations predictable and safe.
- Use clear error messages.
- Keep the plugin responsive and lightweight.
- Treat the source code and tests as authoritative for implementation status.

## 4. Installed skills and agents

You may have access to installed skills, plugins, and specialist agents.

Discover their actual capabilities before using them.

Select capabilities based on the current task rather than invoking every installed plugin.

Potentially relevant capabilities:

- BMAD: Product discovery, requirements, and architecture.
- Superpowers: Brainstorming, implementation planning, TDD, debugging, and review.
- Karpathy skills: Engineering and coding practices.
- Matt Pocock skills: TypeScript guidance, only if relevant.
- Graphify / Understand Anything: Codebase understanding, when useful.
- Architecture reviewer: Architecture evaluation.
- Test reviewer: Test coverage and quality.
- Security reviewer: Security assessment.
- Documentation reviewer: Documentation consistency.

Do not assume a skill exists or that it has been invoked merely because you mentioned its name. Read and follow its actual instructions.

## 5. Important execution rules

- Do not start implementation before I approve the major product and architecture decisions.
- Do not ask me to make decisions that you can reasonably evaluate and recommend.
- When presenting alternatives, explain the trade-offs and recommend one.
- Keep me involved in decisions that materially affect the product.
- Do not repeatedly ask for approval for small implementation details.
- Do not skip tests or documentation to save time.
- Do not fabricate research, command output, test results, or implementation status.
- Respect repository hooks and safety restrictions. Do not bypass them to force progress.
- If an instruction or hook prevents legitimate read-only repository inspection, explain the issue and resolve the underlying restriction rather than working around it.

## Your first task

Start with Phase 1 only.

Inspect the available environment, research existing solutions, and present:

1. Your understanding of VimTime.
2. Existing solutions and what we can learn from them.
3. Your recommended compatibility target and implementation language.
4. Your recommended storage approach.
5. The proposed MVP features and command interface.
6. Important architectural risks and edge cases.
7. The decisions you need me to make.
8. A proposed implementation roadmap.

Do not create implementation files yet.

You may create discovery and planning documentation only after explaining the proposed structure and confirming the major decisions with me.

The goal is to build a genuinely useful editor plugin, not merely produce a convincing-looking repository.
