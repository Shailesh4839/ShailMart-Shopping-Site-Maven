package com.shailmart.service;

import java.util.List;

import com.shailmart.beans.TransactionBean;

public interface TransService 
{

    // Method to get the user ID based on the transaction ID
    public String getUserId(String transId);

    // Method to get all transactions
    public List<TransactionBean> getAllTransactions();

    // Method to Refund transactions
    public String refundTransaction(String transId);

}