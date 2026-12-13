<x-app-layout>
    <link rel="stylesheet" href="{{ asset('css/jamin.css') }}">

    <div class="jamin-container">
        <h1>{{ $title }}</h1>

        <div class="jamin-info">
            <div><span>Product:</span> {{ $leverancier->ProductNaam }}</div>
        </div>

        <table class="jamin-table">
            <thead>
                <tr>
                    <th>Naam Leverancier</th>
                    <th>Contactpersoon</th>
                    <th>Mobiel</th>
                    <th>Stad</th>
                    <th>Straat</th>
                    <th>Huisnummer</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>{{ $leverancier->LeverancierNaam }}</td>
                    <td>{{ $leverancier->ContactPersoon }}</td>
                    <td>{{ $leverancier->Mobiel }}</td>
                    @if ($heeftAdres)
                        {{-- Scenario_02 (Wireframe-03) --}}
                        <td>{{ $leverancier->Stad }}</td>
                        <td>{{ $leverancier->Straat }}</td>
                        <td>{{ $leverancier->Huisnummer }}</td>
                    @else
                        {{-- Scenario_03 (Wireframe-04) --}}
                        <td colspan="3" class="jamin-melding">Er zijn geen adresgegevens bekent</td>
                    @endif
                </tr>
            </tbody>
        </table>

        <a href="{{ route('allergenen.index', array_filter(['allergeenId' => $allergeenId])) }}" class="jamin-link jamin-terug">Terug naar Overzicht Allergenen</a>
    </div>
</x-app-layout>
