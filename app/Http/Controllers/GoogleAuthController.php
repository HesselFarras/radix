<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Laravel\Socialite\Facades\Socialite;
use Throwable;

class GoogleAuthController extends Controller
{
    public function redirect(): RedirectResponse
    {
        return Socialite::driver('google')->redirect();
    }

    public function callback(): RedirectResponse
    {
        try {
            $googleUser = Socialite::driver('google')->user();
        } catch (Throwable) {
            return redirect()->route('login')->withErrors([
                'email' => 'Login Google gagal. Coba lagi.',
            ]);
        }

        if (! $googleUser->getEmail()) {
            return redirect()->route('login')->withErrors([
                'email' => 'Google tidak memberikan alamat email.',
            ]);
        }

        $user = DB::transaction(function () use ($googleUser): User {
            $user = User::query()->where('google_id', $googleUser->getId())->first();

            if (! $user) {
                $user = User::query()->where('email', $googleUser->getEmail())->first();
            }

            if (! $user) {
                $user = new User;
                $user->name = $googleUser->getName() ?: $googleUser->getNickname() ?: $googleUser->getEmail();
                $user->email = $googleUser->getEmail();
                $user->nim = null;
                $user->role = 'student';
                $user->password = Str::random(64);
                $user->is_active = true;
            }

            $user->google_id = $googleUser->getId();
            $user->email_verified_at ??= now();
            $user->save();

            return $user;
        });

        if (! $user->is_active) {
            return redirect()->route('login')->withErrors([
                'email' => 'Akun ini dinonaktifkan. Hubungi administrator.',
            ]);
        }

        Auth::login($user);
        request()->session()->regenerate();

        return redirect()->intended($user->role === 'admin'
            ? route('admin.dashboard')
            : ($user->onboarding_completed_at ? route('dashboard') : route('onboarding.show')));
    }
}
