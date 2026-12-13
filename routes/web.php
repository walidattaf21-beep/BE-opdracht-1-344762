<?php

use App\Http\Controllers\AllergeenController;
use App\Http\Controllers\GebruikerController;
use App\Http\Controllers\MagazijnController;
use App\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

// Alleen admin en magazijnmedewerker mogen het magazijn zien
Route::middleware(['auth', 'rol:admin,magazijnmedewerker'])->group(function () {
    Route::get('/magazijn', [MagazijnController::class, 'index'])->name('magazijn.index');
    Route::get('/magazijn/{productId}/levering', [MagazijnController::class, 'levering'])->whereNumber('productId')->name('magazijn.levering');
    Route::get('/magazijn/{productId}/allergenen', [MagazijnController::class, 'allergenen'])->whereNumber('productId')->name('magazijn.allergenen');
});

// Userstory 01: Overzicht Allergenen - alleen voor manager en admin
Route::middleware(['auth', 'rol:admin,manager'])->group(function () {
    Route::get('/allergenen', [AllergeenController::class, 'index'])->name('allergenen.index');
    Route::get('/allergenen/{productId}/leverancier', [AllergeenController::class, 'leverancier'])->whereNumber('productId')->name('allergenen.leverancier');
});

// Alleen admin mag het gebruikersoverzicht zien
Route::middleware(['auth', 'rol:admin'])->group(function () {
    Route::get('/gebruikers', [GebruikerController::class, 'index'])->name('gebruikers.index');
});

require __DIR__.'/auth.php';
