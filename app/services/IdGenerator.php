<?php


class IdGenerator
{
    public static function farmingRsbsaId(): string
    {
        return self::next('FRM', 5);
    }

    public static function fisheryRsbsaId(): string
    {
        return self::next('FSH', 5);
    }

    public static function fisheryFishrId(): string
    {
        return self::next('FIR', 5);
    }

    public static function programId(): string
    {
        return self::next('PRG', 3);
    }

    public static function assistanceId(): string
    {
        return self::next('AST', 5);
    }

    public static function next(string $prefix, int $pad): string
    {
        $year = (int) date('Y');
        $pdo  = Database::connect();

        $pdo->prepare(
            'INSERT INTO id_sequences (prefix, year, last_number) VALUES (?, ?, LAST_INSERT_ID(1))
             ON DUPLICATE KEY UPDATE last_number = LAST_INSERT_ID(last_number + 1)'
        )->execute([$prefix, $year]);

        $number = (int) $pdo->query('SELECT LAST_INSERT_ID()')->fetchColumn();
        return sprintf('%s-%d-%0' . $pad . 'd', $prefix, $year, $number);
    }
}

