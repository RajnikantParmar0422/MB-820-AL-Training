// Lab 2 — Course List page (browse all courses)
// UsageCategory = Lists makes it searchable via Tell Me ("Courses").
// CardPageId links the list to the Course Card for New/Edit.
page 50103 "Course List"
{
    Caption = 'Courses';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Course;
    CardPageId = "Course Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Courses)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique code of the course.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the course.';
                }
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    ToolTip = 'Difficulty level of the course.';
                }
                field("Duration (Hours)"; Rec."Duration (Hours)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Length of the course in hours.';
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                    ToolTip = 'Price per participant.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Whether the course can currently be sold.';
                }
            }
        }
    }
}
