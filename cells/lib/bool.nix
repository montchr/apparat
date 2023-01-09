{
  inputs,
  cell,
}: {
  /*
  Inline if-then-else ternary.

  Type: Bool -> Any -> Any

  Example:
    let foo = "bar"; in
    tern (foo == "bar") "fnord" "word"
    => "fnord"
  */
  iif = p: t: f:
    if p
    then t
    else f;
}
