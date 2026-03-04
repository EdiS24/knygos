<?php

namespace App\Entity;

use App\Repository\KnygaRepository;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Validator\Constraints as Assert;


#[ORM\Entity(repositoryClass: KnygaRepository::class)]
class Knyga
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[Assert\NotBlank]
    #[ORM\Column(length: 255)]
    private ?string $pavadinimas = null;

    #[Assert\NotBlank]
    #[ORM\Column(length: 255)]
    private ?string $autorius = null;

    #[Assert\NotBlank]
    #[Assert\PositiveOrZero]
    #[ORM\Column(type: Types::INTEGER)]
    private ?int $isleidimoMetai = null;

    #[Assert\NotBlank]
    #[Assert\Regex(
        pattern: '/^\d{3}-\d{4}-\d{3}-\d{2}-\d{1}$/',
        message: 'ISBN must be in format XXX-XXXX-XXX-XX-X.'
    )]
    #[ORM\Column(length: 255)]
    private ?string $isbnNumeris = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getPavadinimas(): ?string
    {
        return $this->pavadinimas;
    }

    public function setPavadinimas(string $pavadinimas): static
    {
        $this->pavadinimas = $pavadinimas;

        return $this;
    }

    public function getAutorius(): ?string
    {
        return $this->autorius;
    }

    public function setAutorius(string $autorius): static
    {
        $this->autorius = $autorius;

        return $this;
    }

    public function getIsleidimoMetai(): ?int
    {
        return $this->isleidimoMetai;
    }

    public function setIsleidimoMetai(int $isleidimoMetai): static
    {
        $this->isleidimoMetai = $isleidimoMetai;

        return $this;
    }

    public function getIsbnNumeris(): ?string
    {
        return $this->isbnNumeris;
    }

    public function setIsbnNumeris(string $isbnNumeris): static
    {
        $this->isbnNumeris = $isbnNumeris;

        return $this;
    }
}
