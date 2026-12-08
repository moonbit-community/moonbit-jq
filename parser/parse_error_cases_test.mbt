///|
/// Test error handling
test "parse rejects a bare format prefix" {
  try @parser.parse("@") catch {
    @parser.UnexpectedChar(0, '@') => ()
    err => fail("expected UnexpectedChar(0, '@'), got \{err}")
  } noraise {
    _ => fail("expected UnexpectedChar(0, '@')")
  }
}

///|
test "parse reports a missing then expression at EOF" {
  try @parser.parse("if .x then") catch {
    @parser.Diagnostic(message, span) => {
      assert_eq(
        message,
        @parser.UnexpectedToken("TEof", "expression").to_string(),
      )
      assert_eq(span.start, 10)
      assert_eq(span.end, 10)
    }
    err => fail("expected a located parser diagnostic, got \{err}")
  } noraise {
    _ => fail("expected a diagnostic for the missing then expression")
  }
}
