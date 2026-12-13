<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class Allergeen extends Model
{
    /**
     * De tabel die bij dit model hoort.
     */
    protected $table = 'Allergeen';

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
        'Omschrijving',
        'IsActief',
        'Opmerking',
        'DatumAangemaakt',
        'DatumGewijzigd',
    ];

    /**
     * Relatie: Een allergeen heeft meerdere product-koppelingen.
     */
    public function productPerAllergenen()
    {
        return $this->hasMany(ProductPerAllergeen::class, 'AllergeenId', 'Id');
    }

    /**
     * Alle allergenen voor de keuzelijst (stored procedure sp_GetAllAllergenen).
     */
    public function getAllAllergenen(): array
    {
        return DB::select('CALL sp_GetAllAllergenen()');
    }

    /**
     * Producten met allergenen, A-Z op naam product, per pagina
     * (stored procedure sp_GetProductenMetAllergenen).
     * Geef null mee als allergeenId om alle allergenen te tonen.
     */
    public function getProductenMetAllergenen(?int $allergeenId, int $offset, int $limit): array
    {
        return DB::select(
            'CALL sp_GetProductenMetAllergenen(:allergeenId, :offset, :limit)',
            [
                'allergeenId' => $allergeenId,
                'offset'      => $offset,
                'limit'       => $limit,
            ]
        );
    }

    /**
     * Totaal aantal records voor de pagination
     * (stored procedure sp_CountProductenMetAllergenen).
     */
    public function countProductenMetAllergenen(?int $allergeenId): int
    {
        $result = DB::select(
            'CALL sp_CountProductenMetAllergenen(:allergeenId)',
            ['allergeenId' => $allergeenId]
        );

        return (int) ($result[0]->Aantal ?? 0);
    }

    /**
     * Haalt alle allergenen van het gekozen product op,
     * gesorteerd op naam oplopend.
     */
    public function getAllergenenByProductId(int $productId): array
    {
        $sql = 'SELECT  ALLE.Naam
                       ,ALLE.Omschrijving
                FROM    ProductPerAllergeen AS PPAL
                INNER JOIN Allergeen AS ALLE
                        ON ALLE.Id = PPAL.AllergeenId
                WHERE   PPAL.ProductId = :productId
                ORDER BY ALLE.Naam ASC';

        return DB::select($sql, ['productId' => $productId]);
    }
}
