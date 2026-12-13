<x-app-layout>
    <link rel="stylesheet" href="{{ asset('css/jamin.css') }}">
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Dashboard') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8 space-y-6">
            @if (session('melding'))
                <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-md font-semibold">{{ session('melding') }}</div>
            @endif
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg p-6 text-gray-900">
                <div class="flex items-center justify-between">
                    <div>
                        <h3 class="text-lg font-medium text-gray-900">
                            {{ __("Welkom terug,") }} <span class="font-bold">{{ Auth::user()->name }}</span>!
                        </h3>
                        <p class="text-sm text-gray-500 mt-1">
                            {{ __("Je bent succesvol ingelogd.") }}
                        </p>
                    </div>
                    <div class="text-right">
                        <span class="text-xs font-semibold uppercase tracking-wider text-gray-400 block mb-1">
                            {{ __('Rol in database') }}
                        </span>
                        <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-semibold bg-indigo-100 text-indigo-800 border border-indigo-200">
                            {{ ucfirst(Auth::user()->rol) }}
                        </span>
                    </div>
                </div>

                <div class="mt-6 border-t border-gray-100 pt-4 grid grid-cols-1 md:grid-cols-3 gap-4 text-sm">
                    <div class="bg-gray-50 p-4 rounded-md">
                        <span class="text-gray-500 block text-xs font-medium uppercase">Gebruikersnaam</span>
                        <span class="font-semibold text-gray-800">{{ Auth::user()->name }}</span>
                    </div>
                    <div class="bg-gray-50 p-4 rounded-md">
                        <span class="text-gray-500 block text-xs font-medium uppercase">E-mailadres</span>
                        <span class="font-semibold text-gray-800">{{ Auth::user()->email }}</span>
                    </div>
                    <div class="bg-gray-50 p-4 rounded-md">
                        <span class="text-gray-500 block text-xs font-medium uppercase">Rol</span>
                        <span class="font-semibold text-indigo-600">{{ ucfirst(Auth::user()->rol) }}</span>
                    </div>
                </div>

                {{-- Links naar de schermen, afhankelijk van de rol --}}
                <div class="jamin-knoppen">
                    @if (Auth::user()->magAllergenenZien())
                        <a href="{{ route('allergenen.index') }}" class="jamin-knop-link jamin-rood">Overzicht Allergenen</a>
                    @endif
                    @if (Auth::user()->magMagazijnZien())
                        <a href="{{ route('magazijn.index') }}" class="jamin-knop-link jamin-blauw">Overzicht Magazijn Jamin</a>
                    @endif
                    <a href="{{ route('leverancier.overzicht') }}" class="jamin-knop-link jamin-groen">Overzicht Leveranciers</a>
                    @if (Auth::user()->heeftRol('admin'))
                        <a href="{{ route('gebruikers.index') }}" class="jamin-knop-link jamin-grijs">Overzicht Gebruikers</a>
                    @endif
                </div>
            </div>
        </div>
    </div>
</x-app-layout>
