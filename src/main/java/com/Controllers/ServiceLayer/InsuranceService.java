package com.Controllers.ServiceLayer;

import java.util.List;

import com.Controllers.Model.InsuranceStore;

public interface InsuranceService 
{
	public void addDataInsurance(InsuranceStore ins);
	
	public List<InsuranceStore> viewInsurance();
	
	public void deleteDataWithId(int x);
	
	public InsuranceStore updateDataWithId(int x);
	
	public void updateData(InsuranceStore ins);
	
	public int totalClaims();
	
	public int totalPendingClaims();
	
	public int totalApprovedClaims();
	public int totalRejectedClaims();
	
	
	public List<InsuranceStore> searchClaims(String sBy, String sVal);
}
