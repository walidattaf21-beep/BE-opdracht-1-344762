<?php

namespace Tests\Unit;

use App\Helpers\Paginatie;
use PHPUnit\Framework\TestCase;

class PaginatieTest extends TestCase
{
    /**
     * Unittest 1: 13 records met max 4 per pagina geeft 4 pagina's,
     * en pagina 3 begint bij record 9 (offset 8).
     */
    public function test_berekent_aantal_paginas_en_offset(): void
    {
        $paginatie = new Paginatie(13, 3, 4);

        $this->assertSame(4, $paginatie->getAantalPaginas());
        $this->assertSame(3, $paginatie->getHuidigePagina());
        $this->assertSame(8, $paginatie->getOffset());
        $this->assertTrue($paginatie->heeftVorige());
        $this->assertTrue($paginatie->heeftVolgende());
    }

    /**
     * Unittest 2: een ongeldige pagina (te klein of te groot) wordt
     * teruggezet naar de eerste of de laatste pagina.
     */
    public function test_ongeldige_pagina_wordt_gecorrigeerd(): void
    {
        $teKlein = new Paginatie(13, -5, 4);
        $teGroot = new Paginatie(13, 99, 4);

        $this->assertSame(1, $teKlein->getHuidigePagina());
        $this->assertSame(0, $teKlein->getOffset());
        $this->assertFalse($teKlein->heeftVorige());

        $this->assertSame(4, $teGroot->getHuidigePagina());
        $this->assertSame(12, $teGroot->getOffset());
        $this->assertFalse($teGroot->heeftVolgende());
    }
}
