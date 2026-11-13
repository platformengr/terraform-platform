# Debugging Terraform: message to move

Owned by the platform team. Every failure is a disagreement between two of three things: the **code** (`.tf` files),
the **state** (what Terraform remembers) and the **world** (what really exists). Name the two before you choose a fix.
Never fix a state problem by changing infrastructure.

| What you see | Which two disagree | Read this | Usual fix | Never |
| --- | --- | --- | --- | --- |
| `Error acquiring the state lock` | Two operations, or a dead one and the next | `Lock Info`: `Who`, `Created`, `Operation` | Wait, or ask `Who`. When the operation is dead: `terraform force-unlock <ID>` | `-lock=false` |
| A plan with `to destroy` nobody asked for | Code and state (an address changed) | The `#` line above each resource: `is not in configuration`, `must be replaced` | A `moved` block, or `removed` plus `import` when the type changed | Apply, and let it recreate |
| A plan with a change nobody wrote | State and world (drift) | `terraform plan -refresh-only` | Put the hand change in code, or apply to undo it, on purpose | Apply without asking why |
| `No changes.` and something is still wrong in the cluster | World and nothing: the object was never managed | `kubectl get` in the namespace | Remove it by hand, or bring it under Terraform with `import` | Assume the plan is the whole truth |
| `Error: Cycle:` | Code with itself | The addresses in the message | Share a value both sides know through a `local`, and drop one reference | `-target` |
| `Invalid for_each argument` | Code and what can be known at plan time | The expression in `for_each` | A map with keys written in the code; only values may be computed | `-target` |
| `already exists` during apply | World and state | The address and the object's id | An `import` block | Delete the object so Terraform can create it |
| `locked provider ... does not match configured version constraint` | Code and lock file | The two versions in the message | `terraform init -upgrade`, then read the lock diff and the changelog | Delete `.terraform.lock.hcl` |
| `Instance cannot be destroyed` | Code and a guard (`prevent_destroy`) | The address in the message | Find out why the plan destroys it. To retire on purpose: a `removed` block with `destroy = false` | Remove `prevent_destroy` to get past it |
| `Unsupported Terraform Core version` | Code and the CLI | `required_version` in `versions.tf` | Widen the constraint to what the code needs | Install an old CLI for an old constraint |
