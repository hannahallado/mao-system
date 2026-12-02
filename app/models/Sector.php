<?php
/** Agricultural sectors: Rice, Corn, High-value Crops, Sugarcane, Livestock, Poultry, Fisheries. */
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

    /**
     * Get only active sectors.
     * Usage: Sector::active()
     */
    public static function active(): array
    {
        return self::where(['is_active' => 1], 'name ASC');
    }

    /**
     * Find sector by code (case-insensitive, stored uppercase).
     */
    public static function getByCode(string $code): ?array
    {
        return self::rawOne(
            'SELECT * FROM ' . self::ident('sectors') . ' WHERE code = ? LIMIT 1',
            [strtoupper($code)]
        );
    }

    /**
     * Get sector ID for a commodity
     * 
     * Maps a commodity key (from config/modules.php) to its sector ID.
     * Returns NULL for unmapped commodities (sector-agnostic records).
     * 
     * Requirements: 6.1, 6.2
     * 
     * @param string $commodity The commodity key (e.g., 'rice', 'corn', 'vegetables')
     * @return int|null Sector ID, or NULL for unmapped commodities
     */
    public static function getSectorIdForCommodity(string $commodity): ?int
    {
        static $mapping = null;
        $mapping ??= require BASE_PATH . '/config/commodity-sectors.php';

        $commodity = strtolower($commodity);
        
        if (!isset($mapping[$commodity])) {
            return null; // Unmapped commodity
        }

        $mapped = $mapping[$commodity];
        
        // If the mapping is an array [sector_id, code, name], return the sector_id
        if (is_array($mapped)) {
            return $mapped[0];
        }

        // If the mapping is null, return null (sector-agnostic)
        return null;
    }

    /**
     * Get sector code for a commodity
     * 
     * @param string $commodity The commodity key
     * @return string|null Sector code (e.g., 'RICE'), or NULL for unmapped
     */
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

    /**
     * Get all commodities for a sector
     * 
     * Requirements: 6.1
     * 
     * @param int $sectorId The sector ID
     * @return array Array of commodity keys belonging to this sector
     */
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

    /**
     * Get icon class for UI display based on sector code.
     */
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

    /**
     * Helper to safely identify table/column names (from base Model).
     */
    private static function ident(string $name): string
    {
        if (!preg_match('/^[A-Za-z_][A-Za-z0-9_]*$/', $name)) {
            throw new InvalidArgumentException("Invalid identifier: $name");
        }
        return '`' . $name . '`';
    }
}
