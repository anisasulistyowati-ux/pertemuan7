install.packages("ggplot2")
library(ggplot2)
library (DBI)
library (odbc)

con2 = dbConnect(odbc(),
                 Driver = "MySQL ODBC 8.0 ANSI Driver",
                 Server = "127.0.0.1",
                 UID = "root",
                 PWD = "8122006a",
                 Port = 3306,
                 Database = "classicmodels")


# ambil data banyaknya productline
dt1 =dbGetQuery(con2, "SELECT productline, count(*) jumlah FROM products
group by productline")
#panggil dt1
dt1 #dt1 harus

#kustom tampilan data
dt1$jumlah <- as.numeric(dt1$jumlah)
nilai1 <- round(dt1$jumlah/sum(dt1$jumlah)*100,2)

# Create a basic bar
rm(pie) #rm(pie) untuk menghapus object “pie” - optional
pie <- ggplot(dt1, aes(x="", y=jumlah, fill=productline)) +
  geom_bar(stat="identity", width=1)
pie #memanggi
?ggplot

# Convert to pie chart (polar coordinates) and add labels
pie <-ggplot(dt1, aes(x="", y=jumlah, fill=productline)) +
  geom_bar(stat="identity", width=1) +
  coord_polar("y", start=0) +
  geom_text(aes(label = paste0(nilai1, "%")), position = position_stack(vjust = 0.5))
pie

# Add color scale (hex colors)
pie <- pie + scale_fill_manual(values=c("#55DDE0", "#33658A", "#FF00FF", "#2F4858", "#F6AE2D", "#F26419", "#999999"))
pie

# Remove labels and add title
pie <- pie + labs(x = NULL, y = NULL, fill = NULL, 
                  title = "Product Line - Market Share")


# Tidy up the theme
pie <- pie + theme_classic() + theme(axis.line = element_blank(),
                                     axis.text = element_blank(),
                                     axis.ticks = element_blank(),
                                     plot.title = element_text(hjust = 0.5, color = "#666666"))
theme_classic()
pie


#total penjualan setiap lini produk
dt2 = dbGetQuery(con2, "SELECT p.productline, sum(quantityordered*priceeach) AS TotalSales
                 FROM productlines pl
                 JOIN products p ON pl.productline = p.productline
                 JOIN orderdetails od ON p.productcode = od.productcode
                 GROUP BY pl.productline")

bar = ggplot(dt2, aes(x = reorder(productline, -TotalSales), 
                        y = TotalSales)) +
 geom_bar(stat = "identity", fill = "lightblue")+ 
  labs(title = "Total Penjualan per Lini Produk",
       x = "Lini Produk",
       y = "Total Penjualan (USD)") + 
  theme_minimal() +
  theme((axis.text.x = element_text(angle = 45, hjust = 1)))
bar

# penjuakan album
dt3 = dbGetQuery(con2, "SELECT DATE_FORMAT(orderDate, '%Y-%m') AS orderMonth,
SUM(quantityOrdered * priceEach) AS monthlySales
FROM orders
JOIN orderdetails ON orders.orderNumber = orderdetails.orderNumber
GROUP BY orderMonth")

dt3$orderMonth=as.Date(paste0(dt3$orderMonth,'-01',
                              sep =''))
dt3


ggplot(dt3, aes(x = as.Date(paste(orderMonth, '-01', sep = ''),
                              format = '%Y-%m-%d'), y = monthlySales)) +
  geom_line(color = "pink") +
  theme_minimal() +
  labs(title = "Tren Penjualan Bulanan",
       x = "Bulan",
       y = "Total Penjualan (USD)")
dt3

dt4 <- dbGetQuery(con2, "SELECT productName, buyPrice FROM products")
ggplot(dt4, aes(x = buyPrice)) +
  geom_histogram(binwidth = 5, fill = "lightyellow", color = "pink", aes(y =..density.. )) +
  geom_density(color="lightblue") +
  theme_minimal() +
  labs(title = "Distribusi Harga Produk",
       x = "Harga Beli (USD)",
       y = "Frekuensi")


dt5 = dbGetQuery(con2, "SELECT productCode, productName, productLine, buyPrice
                 FROM productlines JOIN products USING (productLine)
                 JOIN orderdetails USING (productCode)
                 WHERE productLine = 'Classic Cars' OR productLine = 'Vintage Cars'
                 GROUP BY productCode")
dt5
View(dt5)
## uji 2 sampel independen ##
uji1 = t.test (buyPrice ~ productLine, var.equal=TRUE, data = dt5)
uji1




