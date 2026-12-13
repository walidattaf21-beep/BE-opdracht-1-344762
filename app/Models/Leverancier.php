<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class Leverancier extends Model
{
    /**
     * De tabel die bij dit model hoort.
     */
    protected $table = 'Leverancier';

    /**
     * De primary key van de tabel.
     */
    protected $primaryKey = 'Id';

    /**
     * Timestamps worden niet automatisch beheerd door Laravel.
     */
    public $timestamps = false;

    /**
     * De velden die mass-assignable zijn.
     */
    protected $fillable = [
        'Naam',
        'ContactPersoon',
        'LeverancierNummer',
        'Mobiel',
        'IsActief',
        'Opmerking',
        'DatumAangemaakt',
        'DatumGewijzigd',
    ];

    /**
     * Relatie: Een leverancier heeft meerdere product-koppelingen.
     */
    public function productPerLeveranciers()
    {
        return $this->hasMany(ProductPerLeverancier::class, 'LeverancierId', 'Id');
    }

    /**
     * Leveranciergegevens inclusief adres (uit tabel Contact) van een product
     * (stored procedure sp_GetLeverancierByProductId).
     */
    public function getLeverancierMetContactByProductId(int $productId): ?object
    {
        $result = DB::select(
            'CALL sp_GetLeverancierByProductId(:productId)',
            ['productId' => $productId]
        );

        return $result[0] ?? null;
    }

    /**
     * Haalt de leverancier op die het gekozen product levert.
     */
    public function getLeverancierByProductId(int $productId): ?object
    {
        $sql = 'SELECT  DISTINCT
                        LEVE.Id
                       ,LEVE.Naam
                       ,LEVE.ContactPersoon
                       ,LEVE.LeverancierNummer
                       ,LEVE.Mobiel
                FROM    Leverancier AS LEVE
                INNER JOIN ProductPerLeverancier AS PPLE
                        ON PPLE.LeverancierId = LEVE.Id
                WHERE   PPLE.ProductId = :productId
                LIMIT 1';

        $result = DB::select($sql, ['productId' => $productId]);

        return $result[0] ?? null;
    }

    /**
     * Haalt alle leveringen van het gekozen product op,
     * gesorteerd op datum levering oplopend.
     */
    public function getLeveringenByProductId(int $productId): array
    {
        $sql = 'SELECT  PROD.Naam
                       ,PPLE.DatumLevering
                       ,PPLE.Aantal
                       ,PPLE.DatumEerstVolgendeLevering
                FROM    ProductPerLeverancier AS PPLE
                INNER JOIN Product AS PROD
                        ON PROD.Id = PPLE.ProductId
                WHERE   PPLE.ProductId = :productId
                ORDER BY PPLE.DatumLevering ASC';

        return DB::select($sql, ['productId' => $productId]);
    }
}
