<?php

namespace App\Helpers;

/**
 * Rekent alles uit wat nodig is voor pagination:
 * aantal pagina's, de huidige pagina en de offset voor de query.
 */
class Paginatie
{
    public const MAX_PER_PAGINA = 4;

    private int $totaalRecords;
    private int $perPagina;
    private int $huidigePagina;

    public function __construct(int $totaalRecords, int $gevraagdePagina, int $perPagina = self::MAX_PER_PAGINA)
    {
        $this->totaalRecords = max(0, $totaalRecords);
        $this->perPagina     = max(1, $perPagina);

        // Een te kleine of te grote pagina wordt teruggezet naar de dichtstbijzijnde geldige pagina
        $this->huidigePagina = min(max(1, $gevraagdePagina), $this->getAantalPaginas());
    }

    /**
     * Aantal pagina's. Er is altijd minimaal 1 pagina (ook als er geen records zijn).
     */
    public function getAantalPaginas(): int
    {
        return max(1, (int) ceil($this->totaalRecords / $this->perPagina));
    }

    /**
     * Het aantal records dat in de query overgeslagen moet worden (LIMIT offset, aantal).
     */
    public function getOffset(): int
    {
        return ($this->huidigePagina - 1) * $this->perPagina;
    }

    public function getHuidigePagina(): int
    {
        return $this->huidigePagina;
    }

    public function getPerPagina(): int
    {
        return $this->perPagina;
    }

    public function getTotaalRecords(): int
    {
        return $this->totaalRecords;
    }

    public function heeftVorige(): bool
    {
        return $this->huidigePagina > 1;
    }

    public function heeftVolgende(): bool
    {
        return $this->huidigePagina < $this->getAantalPaginas();
    }
}
