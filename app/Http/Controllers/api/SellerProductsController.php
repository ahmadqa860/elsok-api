<?php

namespace App\Http\Controllers\api;

use App\Http\Controllers\Controller;
use App\Http\Requests\ProductRequest;
use App\Product;
use App\Seller;
use Illuminate\Http\Request;

class SellerProductsController extends Controller
{

    public function index()
    {
        $seller = auth()->user()->seller;

        if ($products = Seller::find($seller->id)->sellerProducts) {
            foreach ($products as $product) {
                $product->Images;
            }
            return response()->json($products, 200);
        }
        return response()->json('no products found');
    }

    /* public function store(ProductRequest $request) */
    public function store(Request $request)
    {     
         $res = Product::create_new($request);
         return response()->json($res, 200);
    }

    public function show($id)
    {
        $seller = auth()->user()->seller;
        if ($products = Seller::find($seller->id)->sellerProducts) {
            foreach ($products as $product) {
                if ($product->id == $id) {
                    $product->Images;
                    return response()->json($product, 200);
                }
            }
        }

        return response()->json("product not found", 200);
    }

    public function edit($id)
    {
        $seller = auth()->user()->seller;
        if ($products = Seller::find($seller->id)->sellerProducts) {
            foreach ($products as $product) {
                if ($product->id == $id) {
                    $product->Images;
                    return response()->json($product, 200);
                }
            }
        }
        return response()->json("product not found", 200);
    }

    public function update(Request $request, $id)
    {
        $seller = auth()->user()->seller;
        if ($sellerProducts = Seller::find($seller->id)->sellerProducts) {
            foreach ($sellerProducts as $product) {
                if ($product->id == $id) {
                    $product->categorie_id = $request['categorie_id'] ?? $request['category_id'] ?? $product->categorie_id;
                    $product->product_title = $request['product_title'] ?? $request['title'] ?? $product->product_title;
                    $product->product_description = $request['product_description'] ?? $request['description'] ?? $product->product_description;
                    $product->product_price = $request['product_price'] ?? $request['price'] ?? $product->product_price;
                    $product->save();
                    return response()->json("Updated", 200);
                }
            }
        }
        return response()->json("product not found", 200);
    }

    public function destroy($id)
    {
        $seller = auth()->user()->seller;
        if ($sellerProducts = Seller::find($seller->id)->sellerProducts) {
            foreach ($sellerProducts as $product) {
                if ($product->id == $id) {
                    foreach ($product->Images as $image) {
                        $file = public_path('storage/images/' . $image->img_src);
                        if (is_file($file)) {
                            unlink($file);
                        }
                    }
                    $product->Images()->delete();
                    $product->delete();
                    return response()->json("Deleted", 200);
                }
            }
        }
        return response()->json("product not found", 200);
    }
}
