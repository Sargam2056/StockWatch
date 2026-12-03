# StockWatch - Application Wireframes

## Screen 1: Watchlist

```
+------------------------------+
|  StockWatch              [+] |
|------------------------------|
|  My Watchlist                |
|                              |
|  AAPL      $230.50    +1.20% |
|------------------------------|
|  NVDA      $185.20    +2.35% |
|------------------------------|
|  MU        $120.40    -0.85% |
|------------------------------|
|  META      $580.25    +0.75% |
|------------------------------|
|                              |
|                              |
|  Swipe left to remove stock  |
+------------------------------+
```

The watchlist is the main screen of the application.
Users can view their saved stocks, current available
prices, and percentage changes. Tapping a stock opens
its details screen. The plus button opens the stock
search screen. Users can swipe left to remove a stock.

## Screen 2: Stock Search

```
+------------------------------+
|  < Back       Stock Search   |
|------------------------------|
|                              |
|  Enter stock symbol          |
|  [ AAPL                   ]  |
|                              |
|         [ Search ]           |
|                              |
|------------------------------|
|  Search Result               |
|                              |
|  AAPL                        |
|  Apple Inc.                  |
|  $230.50                     |
|                              |
|     [ Add to Watchlist ]     |
|                              |
+------------------------------+
```

Users can enter a stock ticker symbol and search for
stock information. The application retrieves data from
an external API and displays the result. Users can
then add the stock to their watchlist.

## Screen 3: Stock Details

```
+------------------------------+
|  < Back       Stock Details  |
|------------------------------|
|                              |
|  AAPL                        |
|  Apple Inc.                  |
|                              |
|  $230.50                     |
|  +1.20%                      |
|                              |
|------------------------------|
|  Market Information          |
|                              |
|  Open              $228.00   |
|  Day High          $232.10   |
|  Day Low           $227.50   |
|  Previous Close    $227.77   |
|                              |
|------------------------------|
|                              |
+------------------------------+
```

The stock details screen displays additional market
information about the selected stock, including its
price, percentage change, opening price, daily high,
daily low, and previous closing price.

## Application Navigation

```
              Watchlist
              /       \
             /         \
      Stock Search    Stock Details
             |
      Add to Watchlist
             |
      Return to Watchlist
```

## Loading, Error, and Empty States

### Loading State

```
+------------------------------+
|                              |
|       Loading stock data...  |
|                              |
+------------------------------+
```

### Error State

```
+------------------------------+
|                              |
|  Unable to retrieve data.    |
|                              |
|         [ Try Again ]        |
|                              |
+------------------------------+
```

### Empty Watchlist

```
+------------------------------+
|  StockWatch              [+] |
|------------------------------|
|                              |
|  Your watchlist is empty.    |
|                              |
|  Search and add stocks to    |
|  start building your list.   |
|                              |
|       [ Add Stock ]          |
|                              |
+------------------------------+
```

## Local Data Storage

The application will save the user's selected stock
symbols locally so the watchlist remains available
when the application is closed and reopened.

## Design Notes

- The application will be developed using SwiftUI.
- Navigation will be kept simple and user-friendly.
- Positive price changes will be displayed in green.
- Negative price changes will be displayed in red.
- Stock prices shown in these wireframes are sample data.
- Additional market information will depend on the
  selected stock API.