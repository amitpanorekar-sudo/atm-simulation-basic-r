# ATM Machine Project - Bonus Features
# Name: [Amit Shivaji Panorekar]

# initial setup
balance <- 10000
correct_pin <- "1234"
withdraw_count <- 0
max_withdrawals <- 3
daily_limit <- 20000
total_withdrawn <- 0

# transaction history
history <- c()

cat("--- Welcome to Smart ATM ---\n")

# PIN verification
attempts <- 1
pin_ok <- FALSE

while(attempts <= 3)
{
  pin <- readline("Enter your PIN: ")
  
  if(pin == correct_pin)
  {
    pin_ok <- TRUE
    cat("Login successful!\n")
    break
  } else
  {
    cat("Incorrect PIN.", 3 - attempts, "tries left\n")
    attempts <- attempts + 1
  }
}

# check if pin was correct or not
if(pin_ok == FALSE)
{
  cat("Access blocked due to repeated wrong PIN.\n")
  
} else
{
  i <- 1
  while(i == 1)
  {
    cat("\n====== ATM OPTIONS ======\n")
    cat("1. View Balance\n")
    cat("2. Deposit Funds\n")
    cat("3. Withdraw Funds\n")
    cat("4. View Transactions\n")
    cat("5. Exit\n")
    cat("========================\n")
    
    ch <- readline("Choose an option: ")
    
    if(ch == "1")
    {
      cat("Current balance:", balance, "\n")
      
    } else if(ch == "2")
    {
      amt <- as.numeric(readline("Enter deposit amount: "))
      
      if(amt > 0)
      {
        balance <- balance + amt
        cat("Deposit completed\n")
        cat("New Balance:", balance, "\n")
        history <- c(history, paste("Deposited:", amt))
      } else
      {
        cat("Enter a valid amount\n")
      }
      
    } else if(ch == "3")
    {
      if(withdraw_count >= max_withdrawals)
      {
        cat("Daily withdrawal limit reached\n")
        
      } else
      {
        amt <- as.numeric(readline("Enter withdrawal amount: "))
        
        if(amt <= 0)
        {
          cat("Enter a valid amount\n")
        } else if(amt > balance)
        {
          cat("Not enough balance\n")
        } else if((total_withdrawn + amt) > daily_limit)
        {
          cat("Daily limit exceeded:", daily_limit, "\n")
        } else
        {
          balance <- balance - amt
          withdraw_count <- withdraw_count + 1
          total_withdrawn <- total_withdrawn + amt
          
          cat("Transaction successful\n")
          cat("Remaining balance:", balance, "\n")
          
          history <- c(history, paste("Withdrawn:", amt))
        }
      }
      
    } else if(ch == "4")
    {
      if(length(history) == 0)
      {
        cat("No transaction records\n")
      } else
      {
        cat("--- Transaction Summary ---\n")
        for(x in history)
        {
          cat(x, "\n")
        }
      }
      
    } else if(ch == "5")
    {
      cat("\nSession closed. Visit again!\n")
      break
      
    } else
    {
      cat("Please select a valid option (1-5)\n")
    }
  }
}