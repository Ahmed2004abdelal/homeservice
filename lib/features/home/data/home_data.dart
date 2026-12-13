import 'package:homeservice/features/home/data/models/category_model.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';

const List<CategoryModel> homeCategories = [
  CategoryModel(
    name: 'Carpenter',
    imagePath: 'assets/images/home/category_carpenter.png',
  ),
  CategoryModel(
    name: 'Cleaner',
    imagePath: 'assets/images/home/category_cleaner.png',
  ),
  CategoryModel(
    name: 'Painter',
    imagePath: 'assets/images/home/category_painter.png',
  ),
  CategoryModel(
    name: 'Electrician',
    imagePath: 'assets/images/home/category_electrician.png',
  ),
  CategoryModel(
    name: 'Beauty',
    imagePath: 'assets/images/home/category_beauty.png',
  ),
  CategoryModel(
    name: 'AC Repair',
    imagePath: 'assets/images/home/category_ac_repair.png',
  ),
  CategoryModel(
    name: 'Plumber',
    imagePath: 'assets/images/home/category_plumber.png',
  ),
  CategoryModel(
    name: 'Men’s Salon',
    imagePath: 'assets/images/home/category_mens_salon.png',
  ),
];

const List<ServiceModel> homeBestServices = [
  ServiceModel(
    title: 'Complete Kitchen Cleaning',
    imagePath: 'assets/images/home/service_kitchen.png',
    rating: 5,
    reviews: 130,
    price: 150,
    oldPrice: 180,
    providerName: 'Mark Willions',
    providerImagePath: 'assets/images/home/avatar_mark.png',
  ),
  ServiceModel(
    title: 'Window Cleaning',
    imagePath: 'assets/images/home/service_window.png',
    rating: 5,
    reviews: 130,
    price: 80,
    oldPrice: 100,
    providerName: 'Jane Cooper',
    providerImagePath: 'assets/images/home/avatar_jane.png',
  ),
  ServiceModel(
    title: 'Living Room Cleaning',
    imagePath: 'assets/images/home/service_living.png',
    rating: 5,
    reviews: 240,
    price: 200,
    oldPrice: 230,
    providerName: 'Ronald Mark',
    providerImagePath: 'assets/images/home/avatar_ronald.png',
  ),
  ServiceModel(
    title: 'AC Service',
    imagePath: 'assets/images/home/service_ac.png',
    rating: 5,
    reviews: 180,
    price: 50,
    oldPrice: 120,
    providerName: 'James Wilson',
    providerImagePath: 'assets/images/home/avatar_james.png',
  ),
];
