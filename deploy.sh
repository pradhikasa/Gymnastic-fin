#!/bin/bash

touch database/database.sqlite
php artisan migrate --force

php artisan tinker --execute="
use App\Models\User;
use Illuminate\Support\Facades\Hash;

if (!User::where('email', env('ADMIN_EMAIL'))->exists()) {
    User::create([
        'name' => env('ADMIN_NAME'),
        'email' => env('ADMIN_EMAIL'),
        'password' => Hash::make(env('ADMIN_PASSWORD')),
        'is_admin' => 1,
    ]);
}
"
