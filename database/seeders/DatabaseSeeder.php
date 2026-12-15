<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // Hanya buat akun default jika tabel users masih benar-benar kosong
        if (User::count() === 0) {
            User::create([
                'name' => 'PRIMA HADI RAMADHAN',
                'email' => 'primhad03@gmail.com',
                'password' => Hash::make('password123'),
                'alamat' => 'Jakarta, Indonesia',
                'status' => 'Available for Work',
                'link_github' => 'https://github.com/prima',
            ]);
        }
    }
}
