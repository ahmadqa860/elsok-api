<?php

namespace App;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class Product_image extends Model
{
    const ALLOWED_EXTENSIONS = ['png', 'jpeg', 'jpg', 'gif', 'bmp'];
    const MAX_FILE_SIZE_KB = 5120;

    /**
     * Build a safe, unique file name for an uploaded image.
     * Never trust the client-provided file name (path traversal /
     * double-extension attacks).
     */
    static private function safeImageName($file)
    {
        $ext = strtolower($file->getClientOriginalExtension());
        if (!in_array($ext, self::ALLOWED_EXTENSIONS)) {
            return null;
        }
        return date('d.m.Y.H.i.s') . '-' . Str::random(10) . '.' . $ext;
    }

    static public function create_new($productId,$request=null){

        $ex = self::ALLOWED_EXTENSIONS;
        
        $imagesCount = isset($_FILES['uploadImages']['name']) ? count($_FILES['uploadImages']['name']) : 0;

        if($request && $request->device ==='web'){
            if ($request->hasFile('uploadImages'))
            {
                for($count = 0;$count < $imagesCount;$count++){

                    if (isset($_FILES['uploadImages']['name'][$count])) {

                        $tmpName = $_FILES['uploadImages']['tmp_name'][$count] ?? null;
                        if (!$tmpName || !is_uploaded_file($tmpName)) {
                            continue;
                        }
                        $file = $request->file('uploadImages')[$count];
                        if (!$file || $file->getSize() > self::MAX_FILE_SIZE_KB * 1024) {
                            continue;
                        }
                        $image_name = self::safeImageName($file);
                        if ($image_name === null) {
                            continue;
                        }
                        $file->move(public_path() . '/storage/images', $image_name);
                        $image = new self();
                        $image->img_src = $image_name;
                        $image->product_id = $productId;
                        $image->save();
                    }
                }
                return true;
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
                        $tmpName = $_FILES[$uploadImage]['tmp_name'] ?? null;
                        if (!$tmpName || !is_uploaded_file($tmpName)) {
                            continue;
                        }
                        $file = $request->file($uploadImage);
                        if (!$file || $file->getSize() > self::MAX_FILE_SIZE_KB * 1024) {
                            continue;
                        }
                        $image_name = self::safeImageName($file);
                        if ($image_name === null) {
                            continue;
                        }
                        $file->move(public_path() . '/storage/images', $image_name);
                        $image = new self();
                        $image->img_src = $image_name;
                        $image->product_id = $productId;
                        $image->save();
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