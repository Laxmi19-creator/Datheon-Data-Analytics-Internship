// ============================================================================
// Datheon Data Analytics Internship — Task 2
// Power Query (M) ETL Scripts for Superstore Star Schema
// NOTE: Update `BasePath` parameter to point to your local Star Schema folder
//       (or raw `superstore_sales.csv` file).
// ============================================================================

// ----------------------------------------------------------------------------
// PARAMETER: BasePath
// ----------------------------------------------------------------------------
// Create a Text Parameter named `BasePath` pointing to:
//   "C:\...\Task-2-PowerBI-Executive-Dashboard\data\star_schema\"
// (Or replace with raw CSV path below if loading directly from raw file.)


// ----------------------------------------------------------------------------
// QUERY 1: Fact_Orders (Loads pre-split clean Star Schema CSV)
// ----------------------------------------------------------------------------
let
    Source = Csv.Document(
        File.Contents(BasePath & "Fact_Orders.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Row ID", Int64.Type},
            {"Order ID", type text},
            {"Order Date", type date},
            {"Ship Date", type date},
            {"Ship Mode", type text},
            {"Customer ID", type text},
            {"Product Key", type text},
            {"Product ID", type text},
            {"Country", type text},
            {"City", type text},
            {"State", type text},
            {"Postal Code", type text},
            {"Region", type text},
            {"Sales", type number},
            {"Quantity", Int64.Type},
            {"Discount", type number},
            {"Profit", type number},
            {"Shipping Days", Int64.Type},
            {"Is Returned", type text},
            {"Discount Band", type text},
            {"Regional Manager", type text}
        }
    )
in
    ChangedTypes


// ----------------------------------------------------------------------------
// QUERY 2: Dim_Customer
// ----------------------------------------------------------------------------
let
    Source = Csv.Document(
        File.Contents(BasePath & "Dim_Customer.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Customer ID", type text},
            {"Customer Name", type text},
            {"Segment", type text},
            {"First Order Date", type date},
            {"Primary Region", type text}
        }
    ),
    RemovedDuplicates = Table.Distinct(ChangedTypes, {"Customer ID"})
in
    RemovedDuplicates


// ----------------------------------------------------------------------------
// QUERY 3: Dim_Product
// ----------------------------------------------------------------------------
let
    Source = Csv.Document(
        File.Contents(BasePath & "Dim_Product.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Product Key", type text},
            {"Product ID", type text},
            {"Product Name", type text},
            {"Category", type text},
            {"Sub-Category", type text}
        }
    ),
    RemovedDuplicates = Table.Distinct(ChangedTypes, {"Product Key"})
in
    RemovedDuplicates


// ----------------------------------------------------------------------------
// QUERY 4: Dim_Date (Mark as Date Table on [Date])
// ----------------------------------------------------------------------------
let
    Source = Csv.Document(
        File.Contents(BasePath & "Dim_Date.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Date", type date},
            {"Date Key", Int64.Type},
            {"Year", Int64.Type},
            {"Quarter", type text},
            {"Quarter Number", Int64.Type},
            {"Month Number", Int64.Type},
            {"Month Name", type text},
            {"Month Short", type text},
            {"Year-Month", type text},
            {"Year-Month Sort", Int64.Type},
            {"Week of Year", Int64.Type},
            {"Day of Week", type text},
            {"Day of Week Number", Int64.Type},
            {"Is Weekend", type text}
        }
    )
in
    ChangedTypes


// ----------------------------------------------------------------------------
// BONUS QUERY: Raw Concatenated CSV Parser (Direct from superstore_sales.csv)
// Use if connecting directly to the raw Datheon file containing Orders,
// People, and Returns concatenated in a single CSV.
// ----------------------------------------------------------------------------
/*
let
    RawLines = Lines.FromBinary(
        File.Contents(RawCsvPath),
        null,
        null,
        65001
    ),
    HeaderIndex = List.PositionOf(RawLines, "Person,Region"),
    OrdersLines = List.FirstN(RawLines, HeaderIndex),
    OrdersBinary = Text.ToBinary(Text.Combine(OrdersLines, "#(lf)"), 65001),
    OrdersTable = Csv.Document(OrdersBinary, [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    PromotedOrders = Table.PromoteHeaders(OrdersTable, [PromoteAllScalars=true]),
    FixedPostal = Table.ReplaceValue(PromotedOrders, "", "05401", Replacer.ReplaceValue, {"Postal Code"}),
    TypedOrders = Table.TransformColumnTypes(
        FixedPostal,
        {
            {"Row ID", Int64.Type},
            {"Order Date", type date},
            {"Ship Date", type date},
            {"Sales", type number},
            {"Quantity", Int64.Type},
            {"Discount", type number},
            {"Profit", type number}
        }
    )
in
    TypedOrders
*/
