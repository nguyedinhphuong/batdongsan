package com.javaweb.batdongsan.controller.customer;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "controller")
@RequestMapping("/customer")
public class CustomerController {

    @GetMapping("/index")
    public ModelAndView index(){
        ModelAndView mav = new ModelAndView("customer/index");
        mav.addObject("page","Quản trị viên");
        return mav;
    }
}
