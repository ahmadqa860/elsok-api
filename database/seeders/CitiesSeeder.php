<?php

namespace Database\Seeders;

use App\Citie;
use Illuminate\Database\Seeder;

class CitiesSeeder extends Seeder
{
    /**
     * Seed the cities table. Idempotent: updates English names and
     * inserts any missing cities without touching existing rows.
     */
    public function run(): void
    {
        $cities = [
            // West Bank
            ['نابلس', 'Nablus'],
            ['الخليل', 'Hebron'],
            ['بيت لحم', 'Bethlehem'],
            ['جنين', 'Jenin'],
            ['طولكرم', 'Tulkarm'],
            ['قلقيلية', 'Qalqilya'],
            ['سلفيت', 'Salfit'],
            ['طوباس', 'Tubas'],
            ['يعابد', 'Ya\'bad'],
            ['أريحا', 'Jericho'],
            ['بديا', 'Bedia'],
            ['عنتا', 'Anata'],
            ['قباطية', 'Qabatiya'],
            ['عزبة الختم', 'Izbet al-Khams'],
            ['كفر قدوم', 'Kafr Qaddum'],
            ['عوريف', 'Oreffiyeh'],
            // Israel
            ['أريأل', 'Ariel'],
            ['أسكلون', 'Ashkelon'],
            ['أشدود', 'Ashdod'],
            ['أم الفحم', 'Umm al-Fahm'],
            ['أور عكيفا', 'Or Akiva'],
            ['أور يهودا', 'Or Yehuda'],
            ['أورشليم, القدس', 'Jerusalem'],
            ['أوفاكيم', 'Ofakim'],
            ['أيلعاد', 'El\'ad'],
            ['إيلات', 'Eilat'],
            ['الخضيرة', 'Hadera'],
            ['الرملة', 'Ramla'],
            ['الطيبة', 'Tayibe'],
            ['الطيرة', 'Tira'],
            ['العفولة', 'Afula'],
            ['اللد', 'Lod'],
            ['الناصرة', 'Nazareth'],
            ['الناصرة العليا', 'Nazareth Illit'],
            ['بئر السبع', 'Beersheba'],
            ['بات يام', 'Bat Yam'],
            ['باقا جت', 'Baqa-Jatt'],
            ['بني براك', 'Bnei Brak'],
            ['بيت شيمش', 'Beit Shemesh'],
            ['بيتار عيليت', 'Beitar Illit'],
            ['بيتح تكفا', 'Petah Tikva'],
            ['بيسان', 'Beit She\'an'],
            ['تل أبيب يافا', 'Tel Aviv'],
            ['جبعاتايم', 'Giv\'atayim'],
            ['حولون', 'Holon'],
            ['حيفا', 'Haifa'],
            ['ديمونة', 'Dimona'],
            ['رأس العين', 'Rosh HaAyin'],
            ['رحوبوت', 'Rehovot'],
            ['رعنانا', 'Ra\'anana'],
            ['رمات جان', 'Ramat Gan'],
            ['رمات هشارون', 'Ramat HaSharon'],
            ['رهط', 'Rahat'],
            ['ريشون لتسيون', 'Rishon LeZion'],
            ['سخنين', 'Sakhnin'],
            ['سديروت', 'Sderot'],
            ['صفد', 'Safed'],
            ['طبريا', 'Tiberias'],
            ['طمرة', 'Tamra'],
            ['طيرة الكرمل', 'Tirat Carmel'],
            ['عراد', 'Arad'],
            ['عكا', 'Acre'],
            ['غفعات شموعيل', 'Giv\'at Shmuel'],
            ['قلنسوة', 'Qalansawe'],
            ['كرميئيل', 'Karmiel'],
            ['كريات آتا', 'Kiryat Ata'],
            ['كريات أونو', 'Kiryat Ono'],
            ['كريات بياليك', 'Kiryat Bialik'],
            ['كريات جات', 'Kiryat Gat'],
            ['كريات شمونة', 'Kiryat Shmona'],
            ['كريات ملاخي', 'Kiryat Malakhi'],
            ['كريات موتسكين', 'Kiryat Motzkin'],
            ['كريات يام', 'Kiryat Yam'],
            ['كفار سابا', 'Kfar Saba'],
            ['كفر قاسم', 'Kafr Qasim'],
            ['مجدال هعيمق', 'Migdal HaEmek'],
            ['معالوت ترشيحا', 'Ma\'alot-Tarshiha'],
            ['معلي أدوميم', 'Ma\'ale Adumim'],
            ['موديعين عيليت', 'Modi\'in Illit'],
            ['موديعين-مكابيم-ريعوت', 'Modi\'in-Maccabim-Re\'ut'],
            ['نتانيا', 'Netanya'],
            ['نتيبوت', 'Netivot'],
            ['نهاريا', 'Nahariya'],
            ['نيس تسيونا', 'Ness Ziona'],
            ['نيشر', 'Nesher'],
            ['هرتسليا', 'Herzliya'],
            ['هود هشارون', 'Hod HaSharon'],
            ['يبنة', 'Yavne'],
            ['يهود مونوسون', 'Yehud-Monosson'],
            ['يوقنعم', 'Yokneam'],
            // Arab localities (existing rows with missing eng_name)
            ['أبو سنان', 'Abu Snan'],
            ['المغار', 'Al-Mghar'],
            ['بيت جن', 'Beit Jann'],
            ['جت', 'Jatt'],
            ['جولس', 'Jules'],
            ['حرفيش', 'Hurfeish'],
            ['دالية الكرمل', 'Daliyat al-Karmel'],
            ['رامة', 'Rameh'],
            ['سجور', 'Sajur'],
            ['عسفيا', 'Isfia'],
            ['عين الأسد', 'Ein al-Asad'],
            ['كفر كنا', 'Kafr Kanna'],
            ['كفر ياسيف', 'Kafr Yasif'],
            ['يركا', 'Yirkah'],
        ];

        foreach ($cities as [$arbName, $engName]) {
            Citie::updateOrCreate(
                ['arb_name' => $arbName],
                ['eng_name' => $engName]
            );
        }
    }
}
