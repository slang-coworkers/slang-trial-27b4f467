//DIAGNOSTIC_TEST:SIMPLE(diag=diag):

// A `case`/`default` statement is only meaningful as a direct member of the
// body of a `switch` statement. One that is nested inside another statement is
// not part of the switch at all: the duplicate-case and multiple-default
// diagnostics never see it, and the target code that gets emitted is invalid.
// The compiler must therefore reject it.

static int output;

// `case` nested inside a block statement, as a duplicate of the label above.
void nestedInBlock(int x)
{
    switch (x)
    {
        case 0:
            {
        case 0:
//diag: ^^^^ 'case'/'default' statement must be directly in the switch body
//diag: ^^^^ this 'case'/'default' statement is nested inside another statement
                output = 1;
            }
            break;
    }
}

// `case` nested inside an `if` statement.
void nestedInIf(uint3 tid)
{
    switch (int(tid.x))
    {
        case 0:
            output = 1;
            if (tid.y == 0)
            {
        case 1:
//diag: ^^^^ 'case'/'default' statement must be directly in the switch body
//diag: ^^^^ this 'case'/'default' statement is nested inside another statement
                output = 2;
            }
            break;
    }
}

// `default` nested inside a block statement.
void nestedDefault(int x)
{
    switch (x)
    {
        case 0:
            {
        default:
//diag: ^^^^^^^ 'case'/'default' statement must be directly in the switch body
//diag: ^^^^^^^ this 'case'/'default' statement is nested inside another statement
                output = 3;
            }
            break;
    }
}

// Directly nested `case`/`default` statements are still accepted.
void directLabels(int x)
{
    switch (x)
    {
        case 0:
        case 1:
            output = 4;
            break;
        case 2:
            {
                output = 5;
            }
            break;
        default:
            output = 6;
            break;
    }
}
