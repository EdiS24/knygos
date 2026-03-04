<?php

namespace App\DataFixtures;

use App\Entity\Knyga;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;

class AppFixtures extends Fixture
{
    private function generate_serial(): string
    {
        static $max3 = 999;
        static $max4 = 9999;
        static $max2 = 99;
        static $max1 = 9;
        return strtoupper(sprintf(
            "%03s-%04s-%03s-%02s-%01s",
            random_int(0, $max3),
            random_int(0, $max4),
            random_int(0, $max3),
            random_int(0, $max2),
            random_int(0, $max1)
        ));
    }

    public function load(ObjectManager $manager): void
    {
        // $product = new Product();
        // $manager->persist($product);

        for ($i = 0; $i < 20; $i++) {
            $knyga = new Knyga();
            $knyga->setPavadinimas('knyga ' . $i);
            $knyga->setAutorius('autorius ' . $i);
            $knyga->setIsleidimoMetai(mt_rand(1990, 2025));
            $knyga->setIsbnNumeris($this->generate_serial());
            $manager->persist($knyga);
        }

        $manager->flush();
    }
}
