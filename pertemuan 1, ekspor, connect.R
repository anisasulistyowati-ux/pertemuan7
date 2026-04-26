library (DBI)
library (odbc)
odbcListDrivers()
# cara koneksi
dbConnect(odbc(),
               Driver = "MySQL ODBC 8.0 ANSI Driver",
               Server = "127.0.0.1",
               UID = "root",
               PWD = "8122006a",
               Port = 3306)

con1 = dbConnect(odbc(),
                 Driver = "MySQL ODBC 8.0 ANSI Driver",
                 Server = "127.0.0.1",
                 UID = "root",
                 PWD = "8122006a",
                 Port = 3306)

con2 = dbConnect(odbc(),
                 Driver = "MySQL ODBC 8.0 ANSI Driver",
                 Server = "127.0.0.1",
                 UID = "root",
                 PWD = "8122006a",
                 Port = 3306,
                 Database = "classicmodels")

# hapus koneksi
dbDisconnect(con1)

# melihat tabel di koneksi 2
dbListTables(con2)

# melihat field tabel
dbListFields() # blm tau listnya
?dbListFields # cari list fieldsnya
dbListFields(con2,"employees")

# melihat isi/data tabel
?dbReadTable
dbReadTable(con2, "employees")

# eksekusi dengan query
?dbGetQuery
dbGetQuery(con2, "SELECT * from employees")

#menganalisis data
df1 = dbGetQuery(con2, "SELECT * from employees")
summary(df1)

#melihat tabel
View(df1)

