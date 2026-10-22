# CSCE 5200 (Information Retrieval and Web Search, UNT, Fall 2026): notes for Claude

## Project 2 and later: parser rules (confirmed by the TA on Oct 19, 2026)

Project 2 reuses the Project 1 text parser. Apply these from the start:

- **Stemmer:** Python projects use **only NLTK's `PorterStemmer`** (`from nltk.stem import PorterStemmer`). No hand-written or ported stemmer. The README must say `pip install nltk`.
- **Fields:** index **only the `<TEXT>` field** of each TREC record. Keep a `--fields` option, default `TEXT`.
- **Term IDs:** the term dictionary is **alphabetical**, and IDs are assigned **1, 2, 3, ... in that alphabetical order**. Document IDs follow collection order (FT911-1 1, FT911-2 2, ...).
- **Pipeline order:** tokenize (split on non-alphanumerics, drop numbers and words containing digits, lowercase), then stop-word removal, then stemming.
- **Output:** `parser_output.txt` is `token tokenID` lines, then `docName docID` lines, and the console shows the same listing.
- Build on the corrected Project 1 version (`project1_v2_submission.zip`). It is not stored in this repo; ask the user to upload it again.

## Lessons from Project 1

- Project 1 lost points for: hand-written stemmer, indexing all fields, and term IDs in first-seen order. Graded work is final; do not assume resubmission is possible.
- Never claim code was validated against a reference unless the comparison was actually run on the full data.
- Read the assignment text and any announcement before choosing defaults, and ask the instructor/TA when a requirement is ambiguous.

## Standing study preferences

- The user is a beginner. Teach from the professor's materials first, and mark anything extra as extra.
- Always connect each new topic to what was learned before.
- The user likes printable Word documents for offline reading, with answers placed right after each question.
- For practice questions, let the user attempt first, then mark step by step.
