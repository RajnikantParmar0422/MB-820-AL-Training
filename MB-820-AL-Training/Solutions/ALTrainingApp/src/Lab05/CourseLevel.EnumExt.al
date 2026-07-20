// Lab 5 — Enum extension: adds a new value to the Course Level enum
// without modifying the original enum object.
// Extension value numbers must be inside the app idRange (50100-50149).
enumextension 50121 "Course Level Ext" extends "Course Level"
{
    value(50100; Expert)
    {
        Caption = 'Expert';
    }
}
