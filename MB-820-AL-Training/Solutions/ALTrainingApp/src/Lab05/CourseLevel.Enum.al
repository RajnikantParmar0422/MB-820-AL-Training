// Lab 5 — Extensible enum for the course difficulty level.
// Value 0 is the conventional blank value ("not set").
enum 50120 "Course Level"
{
    Extensible = true;
    AssignmentCompatibility = true;
    Caption = 'Course Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Beginner)
    {
        Caption = 'Beginner';
    }
    value(2; Intermediate)
    {
        Caption = 'Intermediate';
    }
    value(3; Advanced)
    {
        Caption = 'Advanced';
    }
}
