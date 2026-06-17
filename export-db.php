<?php
/**
 * ShopZone — Full Database Export Script
 * Exports SQLite → MySQL-compatible .sql file
 *
 * Usage:  php export-db.php
 * Output: shopzone_database.sql (in project root)
 */

require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$pdo = DB::getPdo();
$out = fopen(__DIR__ . '/shopzone_database.sql', 'w');

// ─── helpers ────────────────────────────────────────────────────────────────

function w($fh, string $line = ''): void
{
    fwrite($fh, $line . "\n");
}

/**
 * Convert a SQLite type string to MySQL type.
 */
function toMysqlType(string $raw, bool $isPk = false): string
{
    $t = strtolower(trim($raw));

    if ($isPk) {
        return 'bigint unsigned NOT NULL AUTO_INCREMENT';
    }

    // varchar(n)
    if (preg_match('/^varchar\s*\((\d+)\)/i', $t, $m)) {
        return "varchar({$m[1]})";
    }
    if ($t === 'varchar' || $t === '') {
        return 'varchar(255)';
    }

    // decimal/numeric
    if (preg_match('/^(decimal|numeric)\s*\((\d+)\s*,\s*(\d+)\)/i', $t, $m)) {
        return "decimal({$m[2]},{$m[3]})";
    }
    if (preg_match('/^(decimal|numeric)/i', $t)) {
        return 'decimal(10,2)';
    }

    // integer variants
    if (in_array($t, ['integer', 'int', 'bigint', 'mediumint', 'smallint'])) {
        return 'bigint';
    }
    if (str_contains($t, 'unsigned big int')) {
        return 'bigint unsigned';
    }

    if ($t === 'tinyint(1)') {
        return 'tinyint(1)';
    }
    if (preg_match('/^tinyint/i', $t)) {
        return 'tinyint';
    }

    // text variants
    if ($t === 'longtext')   return 'longtext';
    if ($t === 'mediumtext') return 'mediumtext';
    if ($t === 'text')       return 'longtext';

    // float/real
    if (in_array($t, ['real', 'float', 'double'])) return 'double';

    // date/time
    if ($t === 'datetime')  return 'datetime';
    if ($t === 'timestamp') return 'timestamp';
    if ($t === 'date')      return 'date';
    if ($t === 'time')      return 'time';

    if ($t === 'json')  return 'json';
    if ($t === 'blob')  return 'longblob';

    return 'longtext'; // safe fallback
}

/**
 * Quote a value for MySQL INSERT.
 */
function quoteVal(PDO $pdo, mixed $val): string
{
    if ($val === null) {
        return 'NULL';
    }
    return $pdo->quote((string) $val);
}

// ─── header ─────────────────────────────────────────────────────────────────

w($out, '-- ============================================================');
w($out, '-- ShopZone — Full Database Export');
w($out, '-- Generated : ' . date('Y-m-d H:i:s'));
w($out, '-- Source    : SQLite 3.x  →  MySQL 8+ compatible');
w($out, '-- ============================================================');
w($out);
w($out, 'CREATE DATABASE IF NOT EXISTS `shopzone`');
w($out, '  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;');
w($out, 'USE `shopzone`;');
w($out);
w($out, 'SET NAMES utf8mb4;');
w($out, 'SET time_zone = \'+00:00\';');
w($out, 'SET foreign_key_checks = 0;');
w($out, 'SET sql_mode = \'NO_AUTO_VALUE_ON_ZERO\';');
w($out);

// ─── get tables (excluding SQLite internals) ─────────────────────────────────

$tables = $pdo
    ->query("SELECT name FROM sqlite_master
             WHERE type='table'
               AND name NOT LIKE 'sqlite_%'
             ORDER BY name")
    ->fetchAll(PDO::FETCH_COLUMN);

$totalTables = count($tables);
$totalRows   = 0;

echo "\n📦 ShopZone DB Exporter\n";
echo "   Found {$totalTables} tables\n\n";

// ─── export each table ───────────────────────────────────────────────────────

foreach ($tables as $table) {

    // 1. Column definitions via PRAGMA
    $pragma = $pdo
        ->query("PRAGMA table_info(`{$table}`)")
        ->fetchAll(PDO::FETCH_ASSOC);

    if (empty($pragma)) {
        continue;
    }

    // 2. Indexes via PRAGMA
    $idxList = $pdo
        ->query("PRAGMA index_list(`{$table}`)")
        ->fetchAll(PDO::FETCH_ASSOC);

    // 3. Foreign keys via PRAGMA
    $fkList = $pdo
        ->query("PRAGMA foreign_key_list(`{$table}`)")
        ->fetchAll(PDO::FETCH_ASSOC);

    // ── build column lines ──────────────────────────────────────────────────
    $primaryCols  = [];
    $columnLines  = [];
    $autoIncrCol  = null;

    foreach ($pragma as $col) {
        $name    = $col['name'];
        $rawType = $col['type'];
        $notNull = (int) $col['notnull'];
        $default = $col['dflt_value'];
        $pk      = (int) $col['pk'];

        // Detect single-column integer primary key = AUTO_INCREMENT in SQLite
        $isSinglePkAutoInc = ($pk === 1 && count(array_filter($pragma, fn($c) => (int)$c['pk'] === 1)) === 1
                              && in_array(strtolower($rawType), ['integer', 'int', 'bigint']));

        if ($pk) {
            $primaryCols[] = "`{$name}`";
        }
        if ($isSinglePkAutoInc) {
            $autoIncrCol = $name;
        }

        $mysqlType = toMysqlType($rawType, $isSinglePkAutoInc);

        $line = "  `{$name}` {$mysqlType}";

        // NOT NULL (already included for AUTO_INCREMENT)
        if (!$isSinglePkAutoInc) {
            $line .= $notNull ? ' NOT NULL' : ' DEFAULT NULL';
        }

        // Default value (skip for AUTO_INCREMENT, skip if already set above as DEFAULT NULL)
        if (!$isSinglePkAutoInc && $default !== null) {
            // Strip surrounding quotes SQLite sometimes adds
            $cleanDefault = trim($default, "'\"");

            if (strtolower($default) === 'null') {
                // already handled
            } elseif (strtolower($default) === 'current_timestamp') {
                $line .= ' DEFAULT CURRENT_TIMESTAMP';
            } elseif (is_numeric($cleanDefault)) {
                // Replace the DEFAULT NULL we set earlier
                $line = str_replace(' DEFAULT NULL', '', $line);
                $line = str_replace(' NOT NULL', ' NOT NULL', $line);
                $line .= " DEFAULT {$cleanDefault}";
            } else {
                $line = str_replace(' DEFAULT NULL', '', $line);
                $line .= " DEFAULT " . $pdo->quote($cleanDefault);
            }
        }

        $columnLines[] = $line;
    }

    // ── add PRIMARY KEY constraint ──────────────────────────────────────────
    if (!empty($primaryCols)) {
        $columnLines[] = '  PRIMARY KEY (' . implode(', ', $primaryCols) . ')';
    }

    // ── add UNIQUE / INDEX constraints ─────────────────────────────────────
    $indexLines = [];
    foreach ($idxList as $idx) {
        $idxName    = $idx['name'];
        $isUnique   = (int) $idx['unique'];
        $idxColumns = $pdo
            ->query("PRAGMA index_info(`{$idxName}`)")
            ->fetchAll(PDO::FETCH_ASSOC);

        $idxCols = implode(', ', array_map(fn($c) => "`{$c['name']}`", $idxColumns));
        $keyword = $isUnique ? 'UNIQUE KEY' : 'KEY';
        $indexLines[] = "  {$keyword} `{$idxName}` ({$idxCols})";
    }

    // ── add FOREIGN KEY constraints ────────────────────────────────────────
    $fkLines = [];
    foreach ($fkList as $fk) {
        $fkLines[] = "  CONSTRAINT `fk_{$table}_{$fk['from']}` "
                   . "FOREIGN KEY (`{$fk['from']}`) "
                   . "REFERENCES `{$fk['table']}` (`{$fk['to']}`)"
                   . " ON DELETE " . strtoupper($fk['on_delete'] ?? 'RESTRICT')
                   . " ON UPDATE " . strtoupper($fk['on_update'] ?? 'RESTRICT');
    }

    // ── write CREATE TABLE ─────────────────────────────────────────────────
    w($out, '-- ──────────────────────────────────────────────────────────');
    w($out, "-- Table: `{$table}`");
    w($out, '-- ──────────────────────────────────────────────────────────');
    w($out, "DROP TABLE IF EXISTS `{$table}`;");
    w($out, "CREATE TABLE `{$table}` (");

    $allLines = array_merge($columnLines, $indexLines, $fkLines);
    $last     = count($allLines) - 1;
    foreach ($allLines as $i => $l) {
        w($out, $l . ($i < $last ? ',' : ''));
    }

    $autoLine = $autoIncrCol ? " AUTO_INCREMENT=1" : '';
    w($out, ") ENGINE=InnoDB{$autoLine} DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;");
    w($out);

    // ── write INSERT data ──────────────────────────────────────────────────
    $stmt = $pdo->query("SELECT * FROM `{$table}`");
    $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
    $rowCount = count($rows);
    $totalRows += $rowCount;

    if ($rowCount > 0) {
        $columns = array_keys($rows[0]);
        $colList = implode(', ', array_map(fn($c) => "`{$c}`", $columns));

        // Chunk every 200 rows for readability and safety
        foreach (array_chunk($rows, 200) as $chunk) {
            w($out, "INSERT INTO `{$table}` ({$colList}) VALUES");
            $valueRows = [];
            foreach ($chunk as $row) {
                $vals        = array_map(fn($v) => quoteVal($pdo, $v), array_values($row));
                $valueRows[] = '(' . implode(', ', $vals) . ')';
            }
            w($out, implode(",\n", $valueRows) . ';');
            w($out);
        }

        echo "   ✅ {$table} ({$rowCount} rows)\n";
    } else {
        echo "   ✅ {$table} (empty)\n";
    }
}

// ─── footer ──────────────────────────────────────────────────────────────────

w($out);
w($out, 'SET foreign_key_checks = 1;');
w($out);
w($out, '-- ============================================================');
w($out, "-- Export complete: {$totalTables} tables, {$totalRows} rows");
w($out, '-- ============================================================');

fclose($out);

$size = number_format(filesize(__DIR__ . '/shopzone_database.sql') / 1024, 1);
echo "\n✅ Done! shopzone_database.sql ({$size} KB)\n";
echo "   Tables : {$totalTables}\n";
echo "   Rows   : {$totalRows}\n\n";
echo "▶  To import on MySQL production server:\n";
echo "   mysql -u root -p < shopzone_database.sql\n\n";
