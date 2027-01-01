<?php

namespace App;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\UploadedFile;

class Product_image extends Model
{
    private const ALLOWED_MIMES = ['image/jpeg', 'image/png', 'image/gif', 'image/webp', 'image/bmp'];
    private const MAX_SIZE = 5242880; // 5 MB

    static public function create_new($productId, $request = null)
    {
        if (!$request) {
            return 0;
        }

        $files = [];
        if ($request->hasFile('uploadImages')) {
            $files = (array) $request->file('uploadImages');
        } else {
            // Android clients send uploadImages0, uploadImages1, ...
            foreach ($request->allFiles() as $key => $file) {
                if (str_starts_with((string) $key, 'uploadImages')) {
                    $files[] = $file;
                }
            }
        }

        $saved = 0;
        foreach ($files as $file) {
            if (!$file instanceof UploadedFile || !$file->isValid()) {
                continue;
            }
            if (!in_array($file->getMimeType(), self::ALLOWED_MIMES, true) || $file->getSize() > self::MAX_SIZE) {
                continue;
            }

            $imageName = date('d.m.Y.H.i.s') . '-' . $file->hashName();
            $file->storeAs('images', $imageName, 'public');

            $image = new self();
            $image->img_src = $imageName;
            $image->product_id = $productId;
            $image->save();
            $saved++;
        }

        return $saved;
    }

    protected $hidden = [
        'id', 'created_at', 'updated_at', 'product_id'
    ];
}
