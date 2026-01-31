<?php

namespace Database\Seeders;

use App\Models\Language;
use Illuminate\Database\Seeder;

class LanguageSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $languages = [
            ['code' => 'vi', 'name' => 'Tiếng Việt', 'native_name' => 'Tiếng Việt', 'flag' => '🇻🇳', 'is_default' => true, 'sort_order' => 1],
            ['code' => 'en', 'name' => 'English', 'native_name' => 'English', 'flag' => '🇬🇧', 'is_default' => false, 'sort_order' => 2],
            ['code' => 'ja', 'name' => 'Japanese', 'native_name' => '日本語', 'flag' => '🇯🇵', 'is_default' => false, 'sort_order' => 3],
            ['code' => 'ko', 'name' => 'Korean', 'native_name' => '한국어', 'flag' => '🇰🇷', 'is_default' => false, 'sort_order' => 4],
        ];

        foreach ($languages as $language) {
            Language::updateOrCreate(
                ['code' => $language['code']],
                $language
            );
        }
    }
}

