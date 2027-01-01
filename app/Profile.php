<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Profile extends Model
{
    static public function create_new($request)
    {

        $userId = auth()->user()->id;
        $profile = self::where('user_id', $userId)->first();

        if ($profile) {
            $profile->identity = $request['identity'];
            $profile->name = $request['name'];
            $profile->mobile = $request['mobile'];
            $profile->citie_id = $request['city_id'];
            $profile->address = $request['address'];
            $profile->save();
        } else {
            $profile = new self();
            $profile->user_id = $userId;
            $profile->identity = $request['identity'];
            $profile->name = $request['name'];
            $profile->mobile = $request['mobile'];
            $profile->citie_id = $request['city_id'];
            $profile->address = $request['address'];
            $profile->save();
        }

        if ($request['userType'] == "owner") {

            if (!Shop_owner::where('user_id', $userId)->exists()) {
                Shop_owner::create_new();
            }

            for ($i = 2; $i < 4; $i++) {
                $exists = User_permission::where('user_id', $userId)
                    ->where('permission_id', $i)
                    ->exists();
                if (!$exists) {
                    $permission = new User_permission;
                    $permission->user_id = $userId;
                    $permission->permission_id = $i;
                    $permission->save();
                }
            }
        } else {

            if (!Seller::where('user_id', $userId)->exists()) {
                Seller::create_new();
            }

            $exists = User_permission::where('user_id', $userId)
                ->where('permission_id', 3)
                ->exists();
            if (!$exists) {
                $permission = new User_permission;
                $permission->user_id = $userId;
                $permission->permission_id = 3;
                $permission->save();
            }
        }
    }

    

    protected $hidden = [
        'user_id', 'id', 'created_at', 'updated_at'
    ];
}