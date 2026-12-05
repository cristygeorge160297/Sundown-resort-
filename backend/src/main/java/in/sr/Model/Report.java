package in.sr.Model;

public class Report {

    // Customer Statistics
    private int totalCustomers;
    private int activeCustomers;
    private int inactiveCustomers;


    // Booking Statistics
    private int totalBookings;
    private int pendingBookings;
    private int confirmedBookings;
    private int completedBookings;
    private int cancelledBookings;


    // Billing Statistics
    private int totalBills;
    private int paidBills;
    private int pendingBills;
    private int failedBills;
    private double totalRevenue;


    // Service Request Statistics
    private int totalRequests;
    private int pendingRequests;
    private int inProgressRequests;
    private int completedRequests;
    private int cancelledRequests;
	public int getTotalCustomers() {
		return totalCustomers;
	}
	public void setTotalCustomers(int totalCustomers) {
		this.totalCustomers = totalCustomers;
	}
	public int getActiveCustomers() {
		return activeCustomers;
	}
	public void setActiveCustomers(int activeCustomers) {
		this.activeCustomers = activeCustomers;
	}
	public int getInactiveCustomers() {
		return inactiveCustomers;
	}
	public void setInactiveCustomers(int inactiveCustomers) {
		this.inactiveCustomers = inactiveCustomers;
	}
	public int getTotalBookings() {
		return totalBookings;
	}
	public void setTotalBookings(int totalBookings) {
		this.totalBookings = totalBookings;
	}
	public int getPendingBookings() {
		return pendingBookings;
	}
	public void setPendingBookings(int pendingBookings) {
		this.pendingBookings = pendingBookings;
	}
	public int getConfirmedBookings() {
		return confirmedBookings;
	}
	public void setConfirmedBookings(int confirmedBookings) {
		this.confirmedBookings = confirmedBookings;
	}
	public int getCompletedBookings() {
		return completedBookings;
	}
	public void setCompletedBookings(int completedBookings) {
		this.completedBookings = completedBookings;
	}
	public int getCancelledBookings() {
		return cancelledBookings;
	}
	public void setCancelledBookings(int cancelledBookings) {
		this.cancelledBookings = cancelledBookings;
	}
	public int getTotalBills() {
		return totalBills;
	}
	public void setTotalBills(int totalBills) {
		this.totalBills = totalBills;
	}
	public int getPaidBills() {
		return paidBills;
	}
	public void setPaidBills(int paidBills) {
		this.paidBills = paidBills;
	}
	public int getPendingBills() {
		return pendingBills;
	}
	public void setPendingBills(int pendingBills) {
		this.pendingBills = pendingBills;
	}
	public int getFailedBills() {
		return failedBills;
	}
	public void setFailedBills(int failedBills) {
		this.failedBills = failedBills;
	}
	public double getTotalRevenue() {
		return totalRevenue;
	}
	public void setTotalRevenue(double totalRevenue) {
		this.totalRevenue = totalRevenue;
	}
	public int getTotalRequests() {
		return totalRequests;
	}
	public void setTotalRequests(int totalRequests) {
		this.totalRequests = totalRequests;
	}
	public int getPendingRequests() {
		return pendingRequests;
	}
	public void setPendingRequests(int pendingRequests) {
		this.pendingRequests = pendingRequests;
	}
	public int getInProgressRequests() {
		return inProgressRequests;
	}
	public void setInProgressRequests(int inProgressRequests) {
		this.inProgressRequests = inProgressRequests;
	}
	public int getCompletedRequests() {
		return completedRequests;
	}
	public void setCompletedRequests(int completedRequests) {
		this.completedRequests = completedRequests;
	}
	public int getCancelledRequests() {
		return cancelledRequests;
	}
	public void setCancelledRequests(int cancelledRequests) {
		this.cancelledRequests = cancelledRequests;
	}
    
    
}
