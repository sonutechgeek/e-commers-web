<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;

/**
 * CONCEPT: Custom Artisan Commands
 * Run: php artisan app:install
 * Useful for bootstrapping apps in CI/CD pipelines
 */
class AppInstall extends Command
{
    protected $signature   = 'app:install {--fresh : Drop all tables and re-migrate}';
    protected $description = 'Install the application: migrate, seed, and set up storage link';

    public function handle(): int
    {
        $this->info('🚀 Installing LaravelMaster...');

        if ($this->option('fresh')) {
            if (!$this->confirm('This will wipe all data. Continue?', false)) {
                $this->warn('Aborted.');
                return Command::FAILURE;
            }
            $this->call('migrate:fresh');
        } else {
            $this->call('migrate');
        }

        $this->call('db:seed');
        $this->call('storage:link');
        $this->call('cache:clear');
        $this->call('config:clear');

        $this->info('');
        $this->info('✅ Installation complete!');
        $this->table(
            ['Item', 'Value'],
            [
                ['App URL',    config('app.url')],
                ['Admin',      'admin@admin.com'],
                ['Password',   'password'],
                ['DB Driver',  config('database.default')],
            ]
        );

        return Command::SUCCESS;
    }
}
