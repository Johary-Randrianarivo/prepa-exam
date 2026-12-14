<?php

namespace App\Model;

use PDO;

class TestDb
{
    public function __construct(private PDO $db) {}

    public function testDb(): array
    {
        $stmt = $this->db->query('SELECT 1');
        $ok = $stmt !== false && $stmt->fetchColumn() == 1;

        return [
            'status' => $ok ? 'connected' : 'failed',
            'driver' => $this->db->getAttribute(PDO::ATTR_DRIVER_NAME),
            'server_info' => $this->db->getAttribute(PDO::ATTR_SERVER_INFO),
        ];
    }
}