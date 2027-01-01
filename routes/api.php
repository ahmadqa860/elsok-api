<?php

use Illuminate\Auth\TokenGuard;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return response()->json(['message' => 'Elsok API', 'status' => 'active']);
});

Route::get('/index', function () {
    return view('welcome');
});

Route::post('login', 'api\UserController@login')->middleware('throttle:10,1');

Route::get('login', function () {
    return response()->json(['message' => 'Unauthenticated.'], 401);
})->name('login');
Route::post('register', 'api\UserController@register')->middleware('throttle:10,1');

Route::group(['middleware' => 'auth:api'], function () {

    Route::group(['middleware' => 'ShopOwnerRole'], function () {
        Route::resource('shop/my-products', 'api\ShopProductsController');
        Route::resource('shop/my-shop', 'api\ShopController');
        Route::resource('shop/landing-page', 'api\LandingPageController');
    });

    Route::resource('user/profile', 'api\ProfileController');

    Route::post('owner/register', 'api\shopOwnerController@register');

    Route::resource('seller', 'api\SellerController');
    Route::resource('seller-products', 'api\SellerProductsController');
    Route::apiResource('my-listings', 'api\SellerProductsController');
});

Route::get('listings', 'api\ProductsController@getProducts');
Route::get('listings/{id}', 'api\ProductsController@getProductDetails');
Route::get('listings/{id}/contact', 'api\ProductsController@getProductContactDetails');
Route::get('shop/products', 'api\ProductsController@getProducts');
Route::get('shop/products/{id}', 'api\ProductsController@getProductDetails');
Route::get('shop/productContact/{id}','api\ProductsController@getProductContactDetails');
Route::get('shop/{categoryUrl}', 'api\CategoriesController@getCategoryProducts');

Route::get('categories','api\CategoriesController@getCategories');
Route::get('cities','api\CitiesController@getCities');
