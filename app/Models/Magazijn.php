<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class Magazijn extends Model
{
    /**
     * De tabel die bij dit model hoort.
     */
    protected $table = 'Magazijn';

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
        'ProductId',
        'VerpakkingsEenheidInKilogram',
        'AantalAanwezig',
        'IsActief',
        'Opmerking',
        'DatumAangemaakt',
        'DatumGewijzigd',
    ];

    /**
     * Relatie: Een magazijn-record hoort bij Ã©Ã©n product.
     */
    public function product()
    {
        return $this->belongsTo(Product::class, 'ProductId', 'Id');
    }

    /**
     * Haalt alle producten op die in het magazijn staan,
     * gesorteerd op barcode oplopend.
     */
    public function getOverzicht(): array
    {
        $sql = 'SELECT  PROD.Id AS ProductId
                       ,PROD.Naam
                       ,PROD.Barcode
                       ,MAGA.VerpakkingsEenheidInKilogram
                       ,MAGA.AantalAanwezig
                FROM    Magazijn AS MAGA
                INNER JOIN Product AS PROD
                        ON PROD.Id = MAGA.ProductId
                WHERE   MAGA.IsActief = 1
                ORDER BY PROD.Barcode ASC';

        return DB::select($sql);
    }

    /**
     * Haalt één product uit het magazijn op, inclusief aantal aanwezig.
     */
    public function getByProductId(int $productId): ?object
    {
        $sql = 'SELECT  PROD.Id AS ProductId
                       ,PROD.Naam
                       ,PROD.Barcode
                       ,MAGA.AantalAanwezig
                FROM    Magazijn AS MAGA
                INNER JOIN Product AS PROD
                        ON PROD.Id = MAGA.ProductId
                WHERE   PROD.Id = :productId';

        $result = DB::select($sql, ['productId' => $productId]);

        return $result[0] ?? null;
    }
}
