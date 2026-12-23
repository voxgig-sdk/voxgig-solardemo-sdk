<?php
declare(strict_types=1);

// VoxgigSolardemo SDK utility: feature_init

require_once __DIR__ . '/Option.php';

class VoxgigSolardemoFeatureInit
{
    /**
     * @param VoxgigSolardemoContext $ctx
     * @param VoxgigSolardemoBaseFeature $f
     * @return void
     */
    public static function call(VoxgigSolardemoContext $ctx, mixed $f): void
    {
        $fopts = VoxgigSolardemoOption::featureOptions($ctx, $f->get_name());
        if (($fopts['active'] ?? null) === true) {
            $f->init($ctx, $fopts);
        }
    }
}
