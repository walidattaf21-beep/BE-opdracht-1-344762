<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * BE-opdracht 04: zet de database van Jamin in de stand van opdracht 4.
     * - database/createscript.sql: 7 tabellen (incl. Contact) met testdata
     * - database/storedprocedures.sql: stored procedures voor Overzicht Allergenen
     * - de aanpassing uit opdracht 2 (Winegums inactief) blijft behouden
     *
     * Draait na de migraties van opdracht 2, die de tabellen zonder Contact aanmaken.
     */
    public function up(): void
    {
        // De testsuite draait op SQLite; daar zijn deze MySQL-scripts niet nodig.
        if (DB::getDriverName() === 'sqlite') {
            return;
        }

        // 1. Tabellen + testdata (createscript zonder CREATE DATABASE / USE)
        $createscript = file_get_contents(database_path('createscript.sql'));
        $createscript = preg_replace('/^\s*(CREATE DATABASE|USE)\b.*$/mi', '', $createscript);
        DB::unprepared($createscript);

        // 2. Stored procedures (DELIMITER wordt alleen door de MySQL-console begrepen)
        foreach ($this->leesStoredProcedures() as $statement) {
            DB::unprepared($statement);
        }

        // 3. Aanpassing uit opdracht 2 opnieuw toepassen
        DB::statement('UPDATE Product SET IsActief = 0, DatumGewijzigd = SYSDATE(6) WHERE Id = 10');
    }

    public function down(): void
    {
        foreach (['sp_GetAllAllergenen', 'sp_GetProductenMetAllergenen', 'sp_CountProductenMetAllergenen', 'sp_GetLeverancierByProductId'] as $sp) {
            DB::unprepared("DROP PROCEDURE IF EXISTS {$sp}");
        }
    }

    /**
     * Haalt de losse statements uit database/storedprocedures.sql.
     */
    private function leesStoredProcedures(): array
    {
        $sql = file_get_contents(database_path('storedprocedures.sql'));
        $sql = preg_replace('/^\s*USE\b.*$/mi', '', $sql);

        [$voor, $rest] = array_pad(explode('DELIMITER $$', $sql, 2), 2, '');
        $rest = explode('DELIMITER ;', $rest)[0];

        $statements = [];
        foreach (explode(';', $voor) as $stmt) {
            if (preg_match('/DROP PROCEDURE/i', $stmt)) {
                $statements[] = trim(preg_replace('/^\s*--.*$/m', '', $stmt));
            }
        }
        foreach (explode('$$', $rest) as $stmt) {
            $stmt = trim($stmt);
            if (stripos($stmt, 'CREATE PROCEDURE') !== false) {
                $statements[] = $stmt;
            }
        }

        return $statements;
    }
};
