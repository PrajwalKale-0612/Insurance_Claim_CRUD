package com.Controllers;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.Controllers.Model.InsuranceStore;
import com.Controllers.ServiceLayer.InsuranceService;

@Controller
public class AdminController 
{
	@RequestMapping("/admin-login")
	public String log()
	{
		
		return "LoginForm";
	}
	
	
	@RequestMapping("/adminLoginCred")
	public String logSuccess(@RequestParam("username")String a,@RequestParam("password")String b,HttpSession hs)
	{
		if(a.equals("Admin")  && b.equals("Admin@123"))
		{
			return "AdminDashBoard";
		}
		
		hs.setAttribute("temp","Admin");
		return "LoginForm";
	}
	
	
	@RequestMapping("/dashboard")
	public String dashB(Model m,HttpSession hs)
	{
		
//		if(hs.getAttribute("temp")==null)
//		{
//			return "redirect:/admin-login";
//		}

		int count=inser.totalClaims();
		m.addAttribute("total",count);
		
		int pendingCount=inser.totalPendingClaims();
		m.addAttribute("pendingCount",pendingCount);
		int approvedCount=inser.totalApprovedClaims();
		m.addAttribute("approvedCount",approvedCount);
		int rejectedCount=inser.totalRejectedClaims();
		m.addAttribute("rejectedCount",rejectedCount);
		
		
		
		return "AdminDashBoard";
	}
	
	
	@RequestMapping("/add-claim")
	public String addClaim()
	{
		return "AddClaim";
	}
	
	
	

	@RequestMapping("/searchData")
	public String searchData()
	{
		return "SearchClaim";
	}
	
	
@RequestMapping("/search-claim")
public String searchClaim(@RequestParam("searchBy") String sBy, @RequestParam("searchValue") String sVal,Model m) 
{

    if (sBy != null && sVal != null
            && !sVal.trim().isEmpty()) 
    {
    	   
    	if(inser.searchClaims(sBy,sVal)==null ||inser.searchClaims(sBy,sVal).isEmpty())
    	{
//   		 	return "redirect:/searchData";
    			m.addAttribute("msg", "You Enterd Wrong Data");
    			return "Popup";
    	}
    	else
    	{
    		List<InsuranceStore> l1 =inser.searchClaims(sBy, sVal);
            m.addAttribute("temp", l1);
            return "ShowClaim";
    	}
        
    }
    return "redirect:/searchData";
    
    
}

	
	@Autowired
	InsuranceService inser;
	
	@RequestMapping("/saveData")
	public String savData(@ModelAttribute InsuranceStore ins,Model model)
	{
		String validationError=ins.validate();
		if(validationError=="null")
		{
			model.addAttribute("error", validationError);
			System.out.println("Error : "+validationError);
			return "AddClaim";
		}
		
		inser.addDataInsurance(ins);
		return "AdminDashBoard";

	}
	
	
	@RequestMapping("/view-claims")
	public String viewData(Model m)
	{
		List<InsuranceStore> l1=inser.viewInsurance();
		 m.addAttribute("temp",l1);
		 return "Insurance-claimData";
	}
	
	@RequestMapping("delete-claim/{id}")
	public String deleteData(@PathVariable("id")int x)
	{
		inser.deleteDataWithId(x);
		return "redirect:/view-claims";
	}
	
	
	@RequestMapping("/edit-claim/{id}")
	public String updateData(@PathVariable("id")int x,Model m)
	{
		InsuranceStore insData=inser.updateDataWithId(x);
		m.addAttribute("temp",insData);
		return "UpdateForm";
	}
	
	@RequestMapping("/saveUpdateData")
	public String update(@ModelAttribute InsuranceStore ins)
	{
		inser.updateData(ins);
		return "redirect:/view-claims";
	}
	
	
	@RequestMapping("/logout")
	public String logOut(HttpSession hs)
	{
		hs.invalidate();
		return "redirect:/admin-login";
	}
	
	
	
	
}
