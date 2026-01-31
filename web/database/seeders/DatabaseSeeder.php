<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // Seed languages first (required for translations)
        $this->call([
            LanguageSeeder::class,
        ]);

        // Seed users, roles, and rights
        $this->call([
            UserSeeder::class,
        ]);
    }
}
