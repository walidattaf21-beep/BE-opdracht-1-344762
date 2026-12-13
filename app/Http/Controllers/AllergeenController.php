<?php

namespace App\Http\Controllers;

use App\Helpers\Paginatie;
use App\Models\Allergeen;
use App\Models\Leverancier;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Throwable;

class AllergeenController extends Controller
{
    private Allergeen $allergeenModel;
    private Leverancier $leverancierModel;

    public function __construct()
    {
        $this->allergeenModel   = new Allergeen();
        $this->leverancierModel = new Leverancier();
    }

    /**
     * Scherm Overzicht Allergenen (Wireframe-02)
     * Scenario_01: filteren op een allergeen met de knop "Maak selectie"
     */
    public function index(Request $request)
    {
        $melding = null;

        // Validatie: allergeenId moet leeg zijn of een positief geheel getal
        $allergeenId = $this->leesPositiefGetal($request->query('allergeenId'));
        if ($request->filled('allergeenId') && $allergeenId === null) {
            $melding = 'Ongeldige keuze in de keuzelijst, alle allergenen worden getoond.';
        }

        // Validatie: pagina moet een positief geheel getal zijn, anders pagina 1
        $gevraagdePagina = $this->leesPositiefGetal($request->query('pagina')) ?? 1;

        try {
            $allergenen = $this->allergeenModel->getAllAllergenen();

            // Bestaat het gekozen allergeen echt?
            if ($allergeenId !== null && ! in_array($allergeenId, array_map(fn ($a) => (int) $a->Id, $allergenen), true)) {
                $melding     = 'Het gekozen allergeen bestaat niet, alle allergenen worden getoond.';
                $allergeenId = null;
            }

            $totaal     = $this->allergeenModel->countProductenMetAllergenen($allergeenId);
            $paginatie  = new Paginatie($totaal, $gevraagdePagina);
            $producten  = $this->allergeenModel->getProductenMetAllergenen(
                $allergeenId,
                $paginatie->getOffset(),
                $paginatie->getPerPagina()
            );
        } catch (Throwable $e) {
            Log::error('Overzicht Allergenen kon niet geladen worden: ' . $e->getMessage());

            return view('allergenen.index', [
                'title'       => 'Overzicht Allergenen',
                'allergenen'  => [],
                'producten'   => [],
                'allergeenId' => null,
                'paginatie'   => new Paginatie(0, 1),
                'melding'     => 'Er is iets misgegaan bij het ophalen van de gegevens. Probeer het later opnieuw.',
            ]);
        }

        return view('allergenen.index', [
            'title'       => 'Overzicht Allergenen',
            'allergenen'  => $allergenen,
            'producten'   => $producten,
            'allergeenId' => $allergeenId,
            'paginatie'   => $paginatie,
            'melding'     => $melding ?? session('melding'),
        ]);
    }

    /**
     * Scherm Overzicht leverancier gegevens (Wireframe-03 en Wireframe-04)
     * Scenario_02: leverancier met adres
     * Scenario_03: leverancier zonder adres -> melding
     */
    public function leverancier(Request $request, int $productId)
    {
        $allergeenId = $this->leesPositiefGetal($request->query('allergeenId'));

        try {
            $leverancier = $this->leverancierModel->getLeverancierMetContactByProductId($productId);
        } catch (Throwable $e) {
            Log::error('Leveranciergegevens konden niet geladen worden: ' . $e->getMessage());

            return redirect()
                ->route('allergenen.index', array_filter(['allergeenId' => $allergeenId]))
                ->with('melding', 'Er is iets misgegaan bij het ophalen van de leveranciergegevens.');
        }

        if ($leverancier === null) {
            return redirect()
                ->route('allergenen.index', array_filter(['allergeenId' => $allergeenId]))
                ->with('melding', 'Van dit product is geen leverancier bekend.');
        }

        return view('allergenen.leverancier', [
            'title'          => 'Overzicht leverancier gegevens',
            'leverancier'    => $leverancier,
            'heeftAdres'     => $this->heeftAdresgegevens($leverancier),
            'allergeenId'    => $allergeenId,
        ]);
    }

    /**
     * Geeft het getal terug als het een positief geheel getal is, anders null.
     */
    private function leesPositiefGetal(mixed $waarde): ?int
    {
        $getal = filter_var($waarde, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

        return $getal === false ? null : $getal;
    }

    /**
     * Een leverancier heeft adresgegevens als stad, straat en huisnummer bekend zijn.
     */
    private function heeftAdresgegevens(object $leverancier): bool
    {
        return ! empty($leverancier->Stad)
            && ! empty($leverancier->Straat)
            && ! empty($leverancier->Huisnummer);
    }
}
