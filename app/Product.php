<?php

namespace App;

use Illuminate\Database\Eloquent\Model;
use App\Product_image;

class Product extends Model
{

    static public function create_new($request)
    {
        $product = new self();
        $product->seller_id = auth()->user()->seller->id;
        $product->categorie_id = $request['categorie_id'] ?? $request['category_id'] ?? $request['category'] ?? null;
        $product->product_title = $request['product_title'] ?? $request['title'] ?? $request['name'] ?? null;
        $product->product_description = $request['product_description'] ?? $request['description'] ?? null;
        $product->product_price = $request['product_price'] ?? $request['price'] ?? null;
        $product->save();
        $res = Product_image::create_new($product->id,$request);
        return $res; 
    }


    public function Images()
    {
        return $this->hasMany('App\Product_image');
    }

    protected $hidden = [
        'seller_id', 'created_at', 'updated_at'
    ];
}