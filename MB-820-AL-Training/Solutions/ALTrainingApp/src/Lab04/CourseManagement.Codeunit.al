// Lab 4 — Codeunit with reusable business logic + an event subscriber.
// CalculateTotalPrice: global procedure, called from the Course Card action.
// ShowCourseCreatedMessage: local subscriber, runs automatically after
// any Course record is inserted (publisher/subscriber pattern).
codeunit 50130 "Course Management"
{
    procedure CalculateTotalPrice(CourseCode: Code[20]; Participants: Integer): Decimal
    var
        Course: Record Course;
    begin
        if Participants <= 0 then
            Error('The number of participants must be greater than zero.');

        if not Course.Get(CourseCode) then
            Error('Course %1 does not exist.', CourseCode);

        exit(Course.Price * Participants);
    end;

    [EventSubscriber(ObjectType::Table, Database::Course, 'OnAfterInsertEvent', '', true, true)]
    local procedure ShowCourseCreatedMessage(var Rec: Record Course; RunTrigger: Boolean)
    begin
        Message('A new course "%1" (%2) has been created.', Rec.Name, Rec."Code");
    end;
}
