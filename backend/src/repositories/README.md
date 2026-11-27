# Repository boundary

Future feature repositories belong in this directory. A repository should own
static, parameterized SQL for one cohesive data area and use only the helpers
exported by `src/database/`. It may map database rows to plain domain data, but
must not contain HTTP handling, authorization policy or feature workflow logic.

Callers that need several repository operations to succeed together should use
`withTransaction` and pass its connection to each query. Repositories must not
create their own pools, interpolate values into SQL, expose driver errors or
silently overwrite existing records. Phase 2.3 intentionally adds this boundary
without implementing feature-specific repositories.
