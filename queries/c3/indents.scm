; extends

(expr_stmt
  [
    (call_expr trailing: (compound_stmt))
    (rethrow_expr (call_expr trailing: (compound_stmt)))
    (assignment_expr right: (call_expr trailing: (compound_stmt)))
    (assignment_expr right: (rethrow_expr (call_expr trailing: (compound_stmt))))
    (assignment_expr right: (initializer_list))
  ]) @indent.dedent

(return_stmt
  [
    (call_expr trailing: (compound_stmt))
    (rethrow_expr (call_expr trailing: (compound_stmt)))
    (initializer_list)
  ]) @indent.dedent

(declaration_stmt
  (declaration
    [
      (call_expr trailing: (compound_stmt))
      (rethrow_expr (call_expr trailing: (compound_stmt)))
      (initializer_list)
    ])) @indent.dedent

(global_declaration
  (declaration
    (initializer_list))) @indent.dedent
