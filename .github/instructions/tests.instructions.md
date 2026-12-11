---
applyTo: "tests/**,**/*Tests.cs,**/*.Tests/**"
---
# Test instructions

- xUnit; name tests `Method_Scenario_ExpectedResult`; Arrange/Act/Assert.
- Unit tests use a fake/stub `IChatClient`; never require a running Ollama model.
- API tests use `WebApplicationFactory<Program>`; cover authn (401), authz (403), validation (400), rate limiting (429).
- Integration tests that need real Ollama are tagged `[Trait("Category","Integration")]` and excluded from default CI.
- Tests must be deterministic: no sleeping, no network, no real clocks (use `TimeProvider`).
- Each test references the requirement it verifies (comment `// REQ-xxx` or trait `Requirement`).
- Never put real secrets or tokens in test data.
