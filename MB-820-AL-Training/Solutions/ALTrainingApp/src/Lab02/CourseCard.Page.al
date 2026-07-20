// Lab 2 — Course Card page (edit one course)
// The "Calculate Group Price" action is added in Lab 4 (codeunit call).
// The "Level" field is added in Lab 5 (enum).
page 50102 "Course Card"
{
    Caption = 'Course Card';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = Course;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique code of the course, e.g. AL-INTRO.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Name of the course.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Longer description of the course.';
                }
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    ToolTip = 'Difficulty level of the course.';
                }
            }
            group(Details)
            {
                Caption = 'Details';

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
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Date when the course record was created.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalculateGroupPrice)
            {
                ApplicationArea = All;
                Caption = 'Calculate Group Price';
                Image = Calculate;
                ToolTip = 'Calculates the total price for 10 participants.';

                trigger OnAction()
                var
                    CourseMgt: Codeunit "Course Management";
                    TotalPrice: Decimal;
                begin
                    TotalPrice := CourseMgt.CalculateTotalPrice(Rec."Code", 10);
                    Message('Total price for 10 participants: %1', TotalPrice);
                end;
            }
        }
        area(Promoted)
        {
            actionref(CalculateGroupPrice_Promoted; CalculateGroupPrice)
            {
            }
        }
    }
}
