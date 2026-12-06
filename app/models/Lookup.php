<?php

class Lookup
{
    private static array $cache = [];


    public static function barangays(): array
    {
        return self::$cache['barangays'] ??= array_column(
            Model::raw('SELECT id, name FROM barangays ORDER BY name'), 'name', 'id'
        );
    }


    public static function users(): array
    {
        return self::$cache['users'] ??= array_column(
            Model::raw('SELECT full_name, full_name AS label FROM users WHERE is_active = 1 ORDER BY full_name'),
            'label',
            'full_name'
        );
    }


    public static function profileStatuses(): array
    {
        return Profile::STATUSES;
    }


    public static function farmingStatuses(): array
    {
        return FarmingProfile::STATUSES;
    }


    public static function fisheryStatuses(): array
    {
        return FisheryProfile::STATUSES;
    }
}
