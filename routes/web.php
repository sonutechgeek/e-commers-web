<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\UserController;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/home', function () {
    return view('home',["name"=>"sonu","users"=>["sonu","peter","pavan"]]);
});

Route::get('user',[UserController::class,'getUser']);
Route::get('user/{name}',[UserController::class,'getUserName']);

Route::get('admin',[UserController::class,'adminLogin']);

Route :: view('/about','about');
//passs directaly data to the view 

Route :: view('/about','about',['name'=>'sonu','age'=>27]);