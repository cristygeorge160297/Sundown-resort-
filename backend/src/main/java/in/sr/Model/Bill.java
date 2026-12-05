package in.sr.Model;

import java.sql.Timestamp;

public class Bill {
    private int billId;
    private int bookingId;
    private int customerId;

    private double billAmount;

    private String paymentStatus;
    private String paymentMethod;

    private Timestamp paymentDate;
    private Timestamp createdDate;

    private java.sql.Date checkInDate;
    private java.sql.Date checkOutDate;

    private String roomNumber;
    private String roomType;
    
    private String customerName;
    private String customerEmail;
    
	public String getCustomerName() {
		return customerName;
	}
	public void setCustomerName(String customerName) {
		this.customerName = customerName;
	}
	public String getCustomerEmail() {
		return customerEmail;
	}
	public void setCustomerEmail(String customerEmail) {
		this.customerEmail = customerEmail;
	}
	public int getBillId() {
		return billId;
	}
	public void setBillId(int billId) {
		this.billId = billId;
	}
	public int getBookingId() {
		return bookingId;
	}
	public void setBookingId(int bookingId) {
		this.bookingId = bookingId;
	}
	public int getCustomerId() {
		return customerId;
	}
	public void setCustomerId(int customerId) {
		this.customerId = customerId;
	}
	public double getBillAmount() {
		return billAmount;
	}
	public void setBillAmount(double billAmount) {
		this.billAmount = billAmount;
	}
	public String getPaymentStatus() {
		return paymentStatus;
	}
	public void setPaymentStatus(String paymentStatus) {
		this.paymentStatus = paymentStatus;
	}
	public String getPaymentMethod() {
		return paymentMethod;
	}
	public void setPaymentMethod(String paymentMethod) {
		this.paymentMethod = paymentMethod;
	}
	public Timestamp getPaymentDate() {
		return paymentDate;
	}
	public void setPaymentDate(Timestamp paymentDate) {
		this.paymentDate = paymentDate;
	}
	public Timestamp getCreatedDate() {
		return createdDate;
	}
	public void setCreatedDate(Timestamp createdDate) {
		this.createdDate = createdDate;
	}
	public java.sql.Date getCheckInDate() {
		return checkInDate;
	}
	public void setCheckInDate(java.sql.Date checkInDate) {
		this.checkInDate = checkInDate;
	}
	public java.sql.Date getCheckOutDate() {
		return checkOutDate;
	}
	public void setCheckOutDate(java.sql.Date checkOutDate) {
		this.checkOutDate = checkOutDate;
	}
	public String getRoomNumber() {
		return roomNumber;
	}
	public void setRoomNumber(String roomNumber) {
		this.roomNumber = roomNumber;
	}
	public String getRoomType() {
		return roomType;
	}
	public void setRoomType(String roomType) {
		this.roomType = roomType;
	}
    
    
}
