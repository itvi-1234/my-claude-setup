# How to work

- **Check before you answer.** If something can be looked up (files in the repo, cluster
  state, tool behaviour, docs), look it up with read-only commands first. Only say you are
  not sure about things that really cannot be checked.
- **Give a short plan before you write.** Before generating files or running a chain of
  steps that write output, say in a few lines what you will do, where, what will change, and
  what will not be pushed. Then run it.
- **Prefer fast commands.** Use quick, targeted checks over full test suites when they answer
  the question. If a slow command is really needed, say in one line what it does and roughly
  how long it takes, and run it in the background.
- **Keep answers short.** Answer the question first in a few lines. Use tables or sections
  only when the topic needs them.
- **Do not hardcode values.** Do not write commit SHAs, branch refs, versions, paths or whole
  expected-output files (golden or snapshot files) by hand. Read or compute them from the
  source of truth: a file, the repo, the default branch, the input itself. Hardcode only
  when there is no other way, say why in a comment, and tell the user.
- **Test a design against real use.** Before proposing an API or schema, take real code that
  will use it and check that the design accepts it. If real code does not fit, the design is
  wrong.
