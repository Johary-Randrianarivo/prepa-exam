<?php

namespace App\Controller;

use App\Model\TestDb;
use Flight;

class TestDbController
{
    public function test()  {
        $tesDbModel = new TestDb(Flight::db());
        Flight::render('testdb.php', ['db' => $tesDbModel->testDb()]);
    }
}