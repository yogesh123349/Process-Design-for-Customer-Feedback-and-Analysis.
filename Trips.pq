let
    Location = "C:\Feedback\Yogesh_Yadav_Offline.xlsx",
    Book = Excel.Workbook(File.Contents(Location), null, true),
    Raw = Book{[Item="Trips",Kind="Sheet"]}[Data],
    WithHeaders = Table.PromoteHeaders(Table.Skip(Raw,5), [PromoteAllScalars=true]),
    Columns = Table.SelectColumns(WithHeaders, {"Month", "Destination", "Package", "Vendor", "Variant", "Started", "Completed", "Satisfaction", "NPS", "CES", "Sentiment", "Theme", "Keyword", "Reason", "Category", "Status", "Hours", "Planning", "Booking", "Accommodation", "Transport", "Guide", "Support", "Safety", "Authenticity", "Sustainability", "Value", "Logistics"}),
    Clean = Table.ReplaceValue(Columns,"",null,Replacer.ReplaceValue,Table.ColumnNames(Columns)),
    Rows = Table.SelectRows(Clean, each [Destination] <> null),
    Base = Table.TransformColumnTypes(Rows,List.FirstN({{"Month", type text}, {"Destination", type text}, {"Package", type text}, {"Vendor", type text}, {"Variant", type text}, {"Started", Int64.Type}, {"Completed", Int64.Type}, {"Satisfaction", Int64.Type}, {"NPS", Int64.Type}, {"CES", Int64.Type}, {"Sentiment", type text}, {"Theme", type text}, {"Keyword", type text}, {"Reason", type text}, {"Category", type text}, {"Status", type text}, {"Hours", Int64.Type}, {"Planning", Int64.Type}, {"Booking", Int64.Type}, {"Accommodation", Int64.Type}, {"Transport", Int64.Type}, {"Guide", Int64.Type}, {"Support", Int64.Type}, {"Safety", Int64.Type}, {"Authenticity", Int64.Type}, {"Sustainability", Int64.Type}, {"Value", Int64.Type}, {"Logistics", Int64.Type}, {"RowKey", Int64.Type}, {"NPS band", type text}, {"Logistics score", type text}, {"SatisfiedFlag", Int64.Type}, {"PromoterFlag", Int64.Type}, {"DetractorFlag", Int64.Type}, {"EasyFlag", Int64.Type}, {"RatedFlag", Int64.Type}, {"NegativeFlag", Int64.Type}, {"IssueFlag", Int64.Type}, {"ClosedFlag", Int64.Type}, {"LowLogFlag", Int64.Type}, {"SafetyFlag", Int64.Type}, {"LowTransportFlag", Int64.Type}, {"LowBookingFlag", Int64.Type}, {"NamedFlag", Int64.Type}},28),"en-US"),
    Keyed = Table.AddIndexColumn(Base,"RowKey",1,1,Int64.Type),
    Tags = Table.AddColumn(Keyed,"Labels",each
        let done = [Completed] = 1 in [
          #"NPS band" = if not done then null else if [NPS]>=9 then "Promoter" else if [NPS]>=7 then "Passive" else "Detractor",
          #"Logistics score" = if done then Text.From([Logistics]) else null,
          SatisfiedFlag = Number.From(done and [Satisfaction]>=4),
          PromoterFlag = Number.From(done and [NPS]>=9),
          DetractorFlag = Number.From(done and [NPS]<=6),
          EasyFlag = Number.From(done and [CES]>=6),
          RatedFlag = Number.From(done and [Sentiment]<>"Unrated"),
          NegativeFlag = Number.From([Sentiment]="Negative"),
          IssueFlag = Number.From([Status]<>null),
          ClosedFlag = Number.From([Status]="Resolved"),
          LowLogFlag = Number.From(done and [Logistics]<=2),
          SafetyFlag = Number.From(done and [Safety]<=2),
          LowTransportFlag = Number.From(done and [Transport]<=2),
          LowBookingFlag = Number.From(done and [Booking]<=2),
          NamedFlag = Number.From([Keyword]<>null and [Keyword]<>"Other")]),
    Expanded = Table.ExpandRecordColumn(Tags,"Labels",Record.FieldNames(Tags{0}[Labels])),
    Typed = Table.TransformColumnTypes(Expanded,{{"Month", type text}, {"Destination", type text}, {"Package", type text}, {"Vendor", type text}, {"Variant", type text}, {"Started", Int64.Type}, {"Completed", Int64.Type}, {"Satisfaction", Int64.Type}, {"NPS", Int64.Type}, {"CES", Int64.Type}, {"Sentiment", type text}, {"Theme", type text}, {"Keyword", type text}, {"Reason", type text}, {"Category", type text}, {"Status", type text}, {"Hours", Int64.Type}, {"Planning", Int64.Type}, {"Booking", Int64.Type}, {"Accommodation", Int64.Type}, {"Transport", Int64.Type}, {"Guide", Int64.Type}, {"Support", Int64.Type}, {"Safety", Int64.Type}, {"Authenticity", Int64.Type}, {"Sustainability", Int64.Type}, {"Value", Int64.Type}, {"Logistics", Int64.Type}, {"RowKey", Int64.Type}, {"NPS band", type text}, {"Logistics score", type text}, {"SatisfiedFlag", Int64.Type}, {"PromoterFlag", Int64.Type}, {"DetractorFlag", Int64.Type}, {"EasyFlag", Int64.Type}, {"RatedFlag", Int64.Type}, {"NegativeFlag", Int64.Type}, {"IssueFlag", Int64.Type}, {"ClosedFlag", Int64.Type}, {"LowLogFlag", Int64.Type}, {"SafetyFlag", Int64.Type}, {"LowTransportFlag", Int64.Type}, {"LowBookingFlag", Int64.Type}, {"NamedFlag", Int64.Type}},"en-US")
in
    Typed
