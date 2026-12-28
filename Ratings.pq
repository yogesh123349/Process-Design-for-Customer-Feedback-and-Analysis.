let
    Fields = {"Planning", "Booking", "Accommodation", "Transport", "Guide", "Support", "Safety", "Authenticity", "Sustainability", "Value", "Logistics"},
    Complete = Table.SelectRows(Trips, each [Completed]=1),
    Source = Table.SelectColumns(Complete,{"RowKey"} & Fields),
    Long = Table.Unpivot(Source,Fields,"Service","Score"),
    Low = Table.AddColumn(Long,"LowFlag",each Number.From([Score]<=2),Int64.Type),
    Owners = #table({"Service","Owner","Action"},{
        {"Planning", "Design", "Check pace and interests at approval."},
        {"Booking", "Ticketing", "Reconfirm tickets before departure."},
        {"Accommodation", "Lodging", "Verify room type before arrival."},
        {"Transport", "Dispatch", "Arrange a backup vehicle for delays."},
        {"Guide", "Operations", "Brief the guide on the agreed route."},
        {"Support", "Support", "Check how quickly staff first respond."},
        {"Safety", "Duty manager", "Review each low score immediately."},
        {"Authenticity", "Design", "Review activities with local hosts."},
        {"Sustainability", "Partners", "Check water refill points on each route."},
        {"Value", "Sales", "Explain exclusions before payment."},
        {"Logistics", "Dispatch", "Confirm pickup details the night before."}}), 
    Joined = Table.NestedJoin(Low,{"Service"},Owners,{"Service"},"Mapping",JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Joined,"Mapping",{"Owner","Action"}),
    Typed = Table.TransformColumnTypes(Expanded,{{"RowKey",Int64.Type},{"Service",type text},{"Score",Int64.Type},{"Owner",type text},{"Action",type text}})
in
    Typed
