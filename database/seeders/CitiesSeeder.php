<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class CitiesSeeder extends Seeder
{
    /**
     * Add missing West Bank cities to the cities table.
     * Idempotent: keyed on arb_name, safe to run multiple times.
     */
    public function run(): void
    {
        // [arb_name, heb_name, eng_name]
        $cities = [
            ['نابلس', 'שכם', 'Nablus'],
            ['الخليل', 'חברון', 'Hebron'],
            ['بيت لحم', 'בית לחם', 'Bethlehem'],
            ['جنين', 'ג\'נין', 'Jenin'],
            ['طولكرم', 'טול כרם', 'Tulkarm'],
            ['قلقيلية', 'קלקיליה', 'Qalqilya'],
            ['سلفيت', 'סלפית', 'Salfit'],
            ['طوباس', 'טובאס', 'Tubas'],
            ['يعابد', 'יעבד', 'Ya\'bad'],
            ['أريحا', 'יריחו', 'Jericho'],
            ['بديا', 'בדיא', 'Bedia'],
            ['عنتا', 'ענאתא', 'Anata'],
            ['قباطية', 'קבטיה', 'Qabatiya'],
            ['عزبة الختم', 'עזבת אל-ח\'מס', 'Izbet al-Khams'],
            ['كفر قدوم', 'כפר קדום', 'Kafr Qaddum'],
            ['عوريف', 'עווריפה', 'Oreffiyeh'],
        ];

        $hasRegionId = Schema::hasColumn('cities', 'region_id');
        $hasTimestamps = Schema::hasColumn('cities', 'created_at');

        foreach ($cities as [$arbName, $hebName, $engName]) {
            $attributes = [
                'arb_name' => $arbName,
                'heb_name' => $hebName,
                'eng_name' => $engName,
                'region_name' => 'يهודا والسامרה',
            ];
            if ($hasRegionId) {
                $attributes['region_id'] = 7;
            }
            if ($hasTimestamps) {
                $attributes['updated_at'] = now();
            }

            $exists = DB::table('cities')->where('arb_name', $arbName)->exists();

            if ($exists) {
                DB::table('cities')->where('arb_name', $arbName)->update($attributes);
            } else {
                if ($hasTimestamps) {
                    $attributes['created_at'] = now();
                }
                DB::table('cities')->insert($attributes);
            }
        }
    }
}
