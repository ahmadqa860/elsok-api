<?php

namespace App;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;

class Product_image extends Model
{

    static public function create_new($productId,$request=null){

        $ex = ['png', 'jpeg', 'jpg', 'gif', 'bmp'];
        
        $imagesCount = isset($_FILES['uploadImages']['name']) ? count($_FILES['uploadImages']['name']) : 0;

        if($request && $request->device ==='web'){
            if ($request->hasFile('uploadImages'))
            {
                for($count = 0;$count < $imagesCount;$count++){
                    
                    if (isset($_FILES['uploadImages']['name'][$count])) {
                    
                        $file_info = pathinfo(($_FILES['uploadImages']['name'][$count]));
                        if (in_array(strtolower($file_info['extension']), $ex)) {
                            if (isset($_FILES['uploadImages']['tmp_name'][$count]) && is_uploaded_file($_FILES['uploadImages']['tmp_name'][$count])) {
                                $file = $request->file('uploadImages')[$count];
                                $image_name = date('d.m.Y.H.i.s') . '-' . $file->getClientOriginalName();
                                $request->file('uploadImages')[$count]->move(public_path() . '/storage/images', $image_name);
                                $image = new self();
                                $image->img_src = $image_name;
                                $image->product_id = $productId;
                                $image->save();
                            }
                        }
                    }
                }
                $url = Storage::url($image_name);
                return $url;
            }else{
                return false;
            }
        }
        if($request && $request->device ==='android'){
            $imagesCount = count($request)-5;
            for($i=0;$i<$imagesCount;$i++){
                    $val=strval($i);
                    $uploadImage = 'uploadImages'.$val;
                    if ($request->hasFile($uploadImage))
                    {
                            if (isset($_FILES[$uploadImage]['tmp_name']) && is_uploaded_file($_FILES[$uploadImage]['tmp_name'])) {
                                $file = $request->file($uploadImage);
                                $image_name = date('d.m.Y.H.i.s') . '-' . $file->getClientOriginalName();
                                $request->file($uploadImage)->move(public_path() . '/storage/images', $image_name);
                            }
                    }
            }
            return true;
        }


        return true;
    }



    protected $hidden = [
        'id', 'created_at', 'updated_at', 'product_id'
    ];
}