<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\View;

class UserController extends Controller
{
    //
    // function getUser() : string {
    //     return "sonu chaudhary";
    // }

    function getUser(){
        return view('user');
    }

    // function getUserName($name) : string {
    //     return " $name this is dynamic route sonu chaudhary";
    // }
    function getUserName($name){
        return view('getuser',['name'=>$name]);
    }

    function adminLogin(){
        if(View::exists('admin.login')){
            return view('admin.login');
        }else{
            echo "No View Found";
        }
    }


}
