package com.example.demo.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
	@Table(name = "orders")
	public class Order {

	    @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private int id;

	    private String medicineName;
	    private int quantity;
	    private int totalPrice;

	    private String customerName;
	    private String mobile;
	    private String email;

	    @Column(length = 500)
	    private String address;

	  
	    public int getId() { return id; }
	    public void setId(int id) { this.id = id; }

	    public String getMedicineName() { return medicineName; }
	    public void setMedicineName(String medicineName) { this.medicineName = medicineName; }

	    public int getQuantity() { return quantity; }
	    public void setQuantity(int quantity) { this.quantity = quantity; }

	    public int getTotalPrice() { return totalPrice; }
	    public void setTotalPrice(int totalPrice) { this.totalPrice = totalPrice; }

	    public String getCustomerName() { return customerName; }
	    public void setCustomerName(String customerName) { this.customerName = customerName; }

	    public String getMobile() { return mobile; }
	    public void setMobile(String mobile) { this.mobile = mobile; }

	    public String getEmail() { return email; }
	    public void setEmail(String email) { this.email = email; }

	    public String getAddress() { return address; }
	    public void setAddress(String address) { this.address = address; }
	}


