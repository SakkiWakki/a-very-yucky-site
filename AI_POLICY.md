# AI Policy

This outlines the AI Policy I would like to force myself into for this personal project.

The AI Policy is designed around specifically the blast-radius of what I think happens if one were to only resort to vibe coding. This includes considerations like security, documentation, optimization, architecture, etc. This list is non-exhaustive because I believe that it's not possible for me to enumerate every single possible case, but I hope to exercise my own judgement in terms of what constitutes "good engineering" in the AI age.

A language model is still a next token predictor after all, and although I think being able to control the context window effectively is still an extremely good skill, transformers and state-space models still have their own limitations in terms of what they can reason effectively about, and even then, most of the time language models can only derive relationships between already known knowledge over novel ideas depending on the individual model's training. I see this as a fundamental limitation of current AI architectures.

Thus, I believe that the human should be in charge of the design choices, which includes, incorporating AI code in any design.

## Hard Rules

For me, I will follow some hard rules for this repo in terms of AI usage:

1. Formal documentation must be written by myself directly.
2. I must be able to argue for all design choices, from test cases to the FFI layers.
3. I must be able to understand every line of code in the repo.
4. All usage of AI must be within explosion scope if something were to go wrong.

### On Rule 4

For example, it is fine to:

- entirely vibe code a helper script,
- ask an AI to format a file,
- consult an AI assistant for suggestions, etc.

It is **not** fine to delegate design decisions and user-facing or architecturally load-bearing code entirely to AI.

And even then, I will have to manually decide whether a piece of code should be AI assisted or human-only. For example, code relating to security must be all written by myself, while code that's just UI/UX could be AI-assisted. 
