import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/portfolio_model.dart';
import '../models/pricing_model.dart';

class DummyData {
  static final List<CategoryModel> categories = [
  CategoryModel(
    title: 'Pernikahan',
    icon: Icons.favorite_border,
    image: 'assets/images/categories/pernikahan.png',
  ),
  CategoryModel(
    title: 'Lamaran',
    icon: Icons.diamond_outlined,
    image: 'assets/images/categories/lamaran.png',
  ),
  CategoryModel(
    title: 'Ulang Tahun',
    icon: Icons.cake_outlined,
    image: 'assets/images/categories/ulang_tahun.png',
  ),
  CategoryModel(
    title: 'Aqiqah',
    icon: Icons.child_care_outlined,
    image: 'assets/images/categories/aqiqah.png',
  ),
  CategoryModel(
    title: 'Acara Kantor',
    icon: Icons.business_center_outlined,
    image: 'assets/images/categories/acara_kantor.png',
  ),
];

  static final List<PortfolioModel> portfolios = [
  PortfolioModel(
    name: 'Arjuna & Kayla',
    type: 'Luxury Wedding',
    image: 'assets/images/portfolios/1.png',
  ),
  PortfolioModel(
    name: 'Nadia & Hafiz',
    type: 'Soft Floral',
    image: 'assets/images/portfolios/2.png',
  ),
  PortfolioModel(
    name: 'Salsa & Dimas',
    type: 'Black Gold',
    image: 'assets/images/portfolios/3.png',
  ),
  PortfolioModel(
    name: 'Annisa & Bayu',
    type: 'Classic Gold',
    image: 'assets/images/portfolios/4.png',
  ),
  PortfolioModel(
    name: 'Muhammad Al-Fatih',
    type: 'Aqiqah Blue',
    image: 'assets/images/portfolios/5.png',
  ),
];

  static final List<PricingModel> pricings = [
    PricingModel(
      title: 'BASIC',
      price: 'Rp75.000',
      features: [
        '1 Tema Undangan',
        'Musik Pilihan',
        'Form RSVP',
        'Batas Revisi 2x',
      ],
    ),
    PricingModel(
      title: 'PREMIUM',
      price: 'Rp150.000',
      popular: true,
      features: [
        '1 Tema Premium',
        'Musik Pilihan',
        'Galeri Foto',
        'Form RSVP',
        'Hitung Mundur',
        'Batas Revisi 3x',
      ],
    ),
    PricingModel(
      title: 'EXCLUSIVE',
      price: 'Rp250.000',
      features: [
        'Desain Eksklusif Custom',
        'Musik Pilihan',
        'Galeri Foto & Video',
        'Form RSVP',
        'Love Story / Timeline',
        'Batas Revisi Unlimited',
      ],
    ),
  ];
}