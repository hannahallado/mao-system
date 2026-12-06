<?php

class Sector extends Model
{
    protected static string $table = 'sectors';
    protected static array $fillable = [
        'name', 'code', 'description', 'icon', 'is_active',
    ];
    protected static bool $timestamps = true;

    public const SECTORS = [
        'RICE' => 'Rice',
        'CORN' => 'Corn',
        'HVC' => 'High-value Crops',
        'SUGARCANE' => 'Sugarcane',
        'LIVESTOCK' => 'Livestock',
        'POULTRY' => 'Poultry',
        'FISHERIES' => 'Fisheries',
    ];


    public static function active(): array
    {
        return self::where(['is_active' => 1], 'name ASC');
    }


    public static function getByCode(string $code): ?array
    {
        return self::rawOne(
            'SELECT * FROM ' . self::ident('sectors') . ' WHERE code = ? LIMIT 1',
            [strtoupper($code)]
        );
    }


    public static function getSectorIdForCommodity(string $commodity): ?int
    {
        static $mapping = null;
        $mapping ??= require BASE_PATH . '/config/commodity-sectors.php';

        $commodity = strtolower($commodity);

        if (!isset($mapping[$commodity])) {
            return null;
        }

        $mapped = $mapping[$commodity];


        if (is_array($mapped)) {
            return $mapped[0];
        }


        return null;
    }


    public static function getSectorCodeForCommodity(string $commodity): ?string
    {
        static $mapping = null;
        $mapping ??= require BASE_PATH . '/config/commodity-sectors.php';

        $commodity = strtolower($commodity);

        if (!isset($mapping[$commodity]) || !is_array($mapping[$commodity])) {
            return null;
        }

        return $mapping[$commodity][1];
    }


    public static function getCommoditiesForSector(int $sectorId): array
    {
        static $mapping = null;
        $mapping ??= require BASE_PATH . '/config/commodity-sectors.php';

        $commodities = [];
        foreach ($mapping as $commodity => $mapped) {
            if (is_array($mapped) && $mapped[0] === $sectorId) {
                $commodities[] = $commodity;
            }
        }

        return $commodities;
    }


    public function getIconClass(): string
    {
        $icons = [
            'RICE' => 'fa-wheat-awn',
            'CORN' => 'fa-corn',
            'HVC' => 'fa-leaf',
            'SUGARCANE' => 'fa-candy-cane',
            'LIVESTOCK' => 'fa-cow',
            'POULTRY' => 'fa-chicken',
            'FISHERIES' => 'fa-fish',
        ];
        return $icons[$this->code] ?? 'fa-industry';
    }


    private static function ident(string $name): string
    {
        if (!preg_match('/^[A-Za-z_][A-Za-z0-9_]*$/', $name)) {
            throw new InvalidArgumentException("Invalid identifier: $name");
        }
        return '`' . $name . '`';
    }
}
