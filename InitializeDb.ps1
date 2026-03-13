param(
    [string]$DbPath = "d:\CodeBase\repos\PF_Q3\TodoApi\todos.db"
)

# Load SQLite assembly
Add-Type -Path "D:\CodeBase\repos\PF_Q3\TodoApi\bin\Debug\net10.0\Microsoft.Data.Sqlite.dll"

# Create or open database
$connectionString = "Data Source=$DbPath"
$connection = New-Object Microsoft.Data.Sqlite.SqliteConnection($connectionString)
$connection.Open()

# Create table
$command = $connection.CreateCommand()
$command.CommandText = @"
CREATE TABLE IF NOT EXISTS Todos (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Task TEXT NOT NULL,
    IsCompleted INTEGER DEFAULT 0
);
"@

try {
    $command.ExecuteNonQuery()
    Write-Host "Database initialized successfully at $DbPath"
} finally {
    $connection.Close()
}
