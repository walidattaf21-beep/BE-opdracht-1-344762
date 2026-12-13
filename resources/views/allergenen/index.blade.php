<x-app-layout>
    <link rel="stylesheet" href="{{ asset('css/jamin.css') }}">

    <div class="jamin-container">
        <h1>{{ $title }}</h1>

        @if ($melding)
            <p class="jamin-melding">{{ $melding }}</p>
        @endif

        {{-- Keuzelijst allergeen + knop Maak selectie (Wireframe-02) --}}
        <form method="GET" action="{{ route('allergenen.index') }}" class="jamin-filter">
            <label for="allergeenId">Allergeen:</label>
            <select name="allergeenId" id="allergeenId">
                <option value="">Alle allergenen</option>
                @foreach ($allergenen as $allergeen)
                    <option value="{{ $allergeen->Id }}" @selected($allergeenId === (int) $allergeen->Id)>
                        {{ $allergeen->Naam }}
                    </option>
                @endforeach
            </select>
            <button type="submit" class="jamin-knop">Maak selectie</button>
        </form>

        <table class="jamin-table">
            <thead>
                <tr>
                    <th>Naam Product</th>
                    <th>Naam Allergeen</th>
                    <th>Omschrijving</th>
                    <th>Aantal Aanwezig</th>
                    <th class="center">Info</th>
                </tr>
            </thead>
            <tbody>
                @forelse ($producten as $product)
                    <tr>
                        <td>{{ $product->ProductNaam }}</td>
                        <td>{{ $product->AllergeenNaam }}</td>
                        <td>{{ $product->Omschrijving }}</td>
                        <td>{{ $product->AantalAanwezig }}</td>
                        <td class="center">
                            <a href="{{ route('allergenen.leverancier', array_filter(['productId' => $product->ProductId, 'allergeenId' => $allergeenId])) }}"
                               class="icon-vraag"
                               title="Leverancier informatie van {{ $product->ProductNaam }}">?</a>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="5" class="jamin-melding">Er zijn geen producten met dit allergeen gevonden</td>
                    </tr>
                @endforelse
            </tbody>
        </table>

        {{-- Pagination: maximaal 4 records per pagina --}}
        @if ($paginatie->getAantalPaginas() > 1)
            <nav class="jamin-paginatie" aria-label="Paginering">
                @if ($paginatie->heeftVorige())
                    <a href="{{ route('allergenen.index', array_filter(['allergeenId' => $allergeenId, 'pagina' => $paginatie->getHuidigePagina() - 1])) }}">&laquo; Vorige</a>
                @else
                    <span class="uit">&laquo; Vorige</span>
                @endif

                @for ($i = 1; $i <= $paginatie->getAantalPaginas(); $i++)
                    @if ($i === $paginatie->getHuidigePagina())
                        <span class="actief">{{ $i }}</span>
                    @else
                        <a href="{{ route('allergenen.index', array_filter(['allergeenId' => $allergeenId, 'pagina' => $i])) }}">{{ $i }}</a>
                    @endif
                @endfor

                @if ($paginatie->heeftVolgende())
                    <a href="{{ route('allergenen.index', array_filter(['allergeenId' => $allergeenId, 'pagina' => $paginatie->getHuidigePagina() + 1])) }}">Volgende &raquo;</a>
                @else
                    <span class="uit">Volgende &raquo;</span>
                @endif
            </nav>
        @endif

        <p class="jamin-aantal">
            Pagina {{ $paginatie->getHuidigePagina() }} van {{ $paginatie->getAantalPaginas() }}
            ({{ $paginatie->getTotaalRecords() }} records)
        </p>

        <a href="{{ route('dashboard') }}" class="jamin-link jamin-terug">Terug naar de homepage</a>
    </div>
</x-app-layout>
