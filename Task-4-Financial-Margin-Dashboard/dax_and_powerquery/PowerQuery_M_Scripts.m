// ============================================================================
// Task 4 — Corporate Financial & Margin Performance Dashboard
// Power Query (M) Scripts — Data Cleaning & Star Schema Ingestion
// Handles raw Excel quirks: leading space in ' Sales', 53 null Discount Band rows
// ============================================================================

// ----------------------------------------------------------------------------
// Query 1: Staging_FinancialSample (Raw Excel -> Cleaned Table)
// Replace FilePath with your local absolute path to financial_sample.xlsx
// ----------------------------------------------------------------------------
let
    FilePath = "C:\Path\To\financial_sample.xlsx",
    Source = Excel.Workbook(File.Contents(FilePath), null, true),
    Financials_Sheet = Source{[Item="Sheet1",Kind="Sheet"]}[Data],
    PromotedHeaders = Table.PromoteHeaders(Financials_Sheet, [PromoteAllScalars=true]),

    // Fix leading/trailing spaces in column headers (specifically ' Sales' -> 'Sales')
    TrimmedHeaders = Table.TransformColumnNames(PromotedHeaders, Text.Trim),

    // Explicit type enforcement
    Typed = Table.TransformColumnTypes(TrimmedHeaders, {
        {"Segment", type text},
        {"Country", type text},
        {"Product", type text},
        {"Discount Band", type text},
        {"Units Sold", type number},
        {"Manufacturing Price", Currency.Type},
        {"Sale Price", Currency.Type},
        {"Gross Sales", Currency.Type},
        {"Discounts", Currency.Type},
        {"Sales", Currency.Type},
        {"COGS", Currency.Type},
        {"Profit", Currency.Type},
        {"Date", type date},
        {"Month Number", Int64.Type},
        {"Month Name", type text},
        {"Year", Int64.Type}
    }),

    // Trim text values & replace 53 null Discount Band cells (verified Discounts = 0) with "None"
    TrimmedText = Table.TransformColumns(Typed, {
        {"Segment", Text.Trim, type text},
        {"Country", Text.Trim, type text},
        {"Product", Text.Trim, type text},
        {"Discount Band", each if _ = null or Text.Trim(_) = "" then "None" else Text.Trim(_), type text},
        {"Month Name", Text.Trim, type text}
    }),

    // Rename 'Sales' -> 'Net Sales' to make Income Statement hierarchy explicit
    Renamed = Table.RenameColumns(TrimmedText, {{"Sales", "Net Sales"}}),

    // Add surrogate DateKey and TransactionID
    AddedDateKey = Table.AddColumn(Renamed, "DateKey", each Date.Year([Date])*10000 + Date.Month([Date])*100 + Date.Day([Date]), Int64.Type),
    Indexed = Table.AddIndexColumn(AddedDateKey, "TransactionID", 1, 1, Int64.Type)
in
    Indexed


// ----------------------------------------------------------------------------
// Query 2: Dim_Date (Continuous Daily Calendar: 2013-09-01 to 2014-12-31)
// ----------------------------------------------------------------------------
let
    StartDate = #date(2013, 9, 1),
    EndDate = #date(2014, 12, 31),
    DayCount = Duration.Days(EndDate - StartDate) + 1,
    DateList = List.Dates(StartDate, DayCount, #duration(1, 0, 0, 0)),
    ToTable = Table.FromList(DateList, Splitter.SplitByNothing(), {"Date"}, null, ExtraValues.Error),
    Typed = Table.TransformColumnTypes(ToTable, {{"Date", type date}}),
    AddDateKey = Table.AddColumn(Typed, "DateKey", each Date.Year([Date])*10000 + Date.Month([Date])*100 + Date.Day([Date]), Int64.Type),
    AddYear = Table.AddColumn(AddDateKey, "Year", each Date.Year([Date]), Int64.Type),
    AddQuarter = Table.AddColumn(AddYear, "Quarter", each "Q" & Text.From(Date.QuarterOfYear([Date])), type text),
    AddYearQuarter = Table.AddColumn(AddQuarter, "YearQuarter", each Text.From([Year]) & "-" & [Quarter], type text),
    AddMonthNo = Table.AddColumn(AddYearQuarter, "MonthNumber", each Date.Month([Date]), Int64.Type),
    AddMonthName = Table.AddColumn(AddMonthNo, "MonthName", each Date.MonthName([Date]), type text),
    AddMonthShort = Table.AddColumn(AddMonthName, "MonthShort", each Date.ToText([Date], "MMM"), type text),
    AddYearMonth = Table.AddColumn(AddMonthShort, "YearMonth", each Date.ToText([Date], "yyyy-MM"), type text),
    AddDayOfWeek = Table.AddColumn(AddYearMonth, "DayOfWeek", each Date.DayOfWeek([Date], Day.Monday) + 1, Int64.Type),
    AddDayName = Table.AddColumn(AddDayOfWeek, "DayName", each Date.DayOfWeekName([Date]), type text),
    AddWeekend = Table.AddColumn(AddDayName, "IsWeekend", each [DayOfWeek] >= 6, type logical)
in
    AddWeekend


// ----------------------------------------------------------------------------
// Query 3: Direct CSV Import (Fastest path using pre-built Star Schema CSVs)
// Point FolderPath to Task-4-Financial-Margin-Dashboard\data\star_schema\
// ----------------------------------------------------------------------------
/*
Fact_Financials: Csv.Document(File.Contents(FolderPath & "Fact_Financials.csv"), [Encoding=65001, QuoteStyle=QuoteStyle.Csv])
Dim_Segment:     Csv.Document(File.Contents(FolderPath & "Dim_Segment.csv"),     [Encoding=65001, QuoteStyle=QuoteStyle.Csv])
Dim_Product:     Csv.Document(File.Contents(FolderPath & "Dim_Product.csv"),     [Encoding=65001, QuoteStyle=QuoteStyle.Csv])
Dim_Date:        Csv.Document(File.Contents(FolderPath & "Dim_Date.csv"),        [Encoding=65001, QuoteStyle=QuoteStyle.Csv])
Budget_Targets:  Csv.Document(File.Contents(FolderPath & "Budget_Targets.csv"),  [Encoding=65001, QuoteStyle=QuoteStyle.Csv])
*/
