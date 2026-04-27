// Hand-crafted mock data used until Firestore is wired up in stage 3.
//
// The items are clustered around UCL / central London so the map screen has
// realistic points to show. Keeping the data in one file means we can flip
// between mock + remote sources with a single change later on.

import 'package:flutter/material.dart';

import '../models/hotspot.dart';
import '../models/news_category.dart';
import '../models/news_item.dart';

class MockNews {
  MockNews._();

  static DateTime _ago(Duration d) => DateTime.now().subtract(d);

  // Real London news and events from BBC, Time Out, and other sources
  static final List<NewsItem> items = [
    NewsItem(
      id: 'n1',
      title: 'V&A East Museum Opens in Queen Elizabeth Olympic Park',
      summary:
          'New museum showcasing East London\'s creative heritage opens this weekend with free entry.',
      body:
          'The V&A East Museum has officially opened in Queen Elizabeth Olympic Park, '
          'celebrating the creative history and contemporary culture of East London. '
          'The museum features over 500 objects spanning fashion, photography, and design. '
          'Entry is free for all visitors, with special exhibitions opening next month.',
      category: NewsCategory.community,
      lat: 51.5432,
      lng: -0.0165,
      locationName: 'V&A East, Stratford',
      publishedAt: _ago(const Duration(hours: 2)),
      imageUrl:
          'https://images.unsplash.com/photo-1554907984-15263bfd63bd?w=900',
    ),
    NewsItem(
      id: 'n2',
      title: 'Tate Modern Unveils New Yayoi Kusama Infinity Rooms',
      summary:
          'Immersive art exhibition opens today, tickets available for advance booking.',
      body:
          'Tate Modern has unveiled two new Infinity Mirror Rooms by Japanese artist Yayoi Kusama. '
          'The immersive installations feature Kusama\'s signature polka dots and infinite reflections. '
          'The exhibition runs through summer 2026. Advance booking is recommended due to high demand.',
      category: NewsCategory.hotspot,
      lat: 51.5076,
      lng: -0.0994,
      locationName: 'Tate Modern, Bankside',
      publishedAt: _ago(const Duration(hours: 5)),
      imageUrl:
          'https://images.unsplash.com/photo-1545989253-02cc26577f88?w=900',
    ),
    NewsItem(
      id: 'n3',
      title: 'Free Outdoor Cinema Returns to Regent\'s Park',
      summary:
          'Classic films under the stars every weekend through August, booking opens Friday.',
      body:
          'The popular outdoor cinema series returns to Regent\'s Park this weekend. '
          'Screenings include classic films and recent blockbusters, with food vendors on site. '
          'Tickets are free but must be booked in advance via the Royal Parks website. '
          'Gates open at 18:00, films start at sunset.',
      category: NewsCategory.community,
      lat: 51.5310,
      lng: -0.1568,
      locationName: 'Regent\'s Park',
      publishedAt: _ago(const Duration(hours: 8)),
      imageUrl:
          'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=900',
    ),
    NewsItem(
      id: 'n4',
      title: 'Weekend Tube Works: Circle and District Lines',
      summary:
          'No service between Edgware Road and High Street Kensington on Saturday and Sunday.',
      body:
          'Transport for London advises passengers to plan ahead this weekend as Circle and District '
          'lines will have no service between Edgware Road and High Street Kensington. '
          'Replacement buses will operate via Paddington and Notting Hill Gate. '
          'Works are scheduled to complete by Monday morning.',
      category: NewsCategory.traffic,
      lat: 51.5194,
      lng: -0.1780,
      locationName: 'High Street Kensington Station',
      publishedAt: _ago(const Duration(hours: 12)),
      imageUrl:
          'https://images.unsplash.com/photo-1545989253-02cc26577f88?w=900',
    ),
    NewsItem(
      id: 'n5',
      title: 'Southbank Centre Summer Festival Begins',
      summary:
          'Free outdoor performances, workshops and food markets along the Thames.',
      body:
          'The Southbank Centre Summer Festival kicks off today with a month-long programme of '
          'free outdoor performances, creative workshops, and international street food markets. '
          'Highlights include live jazz on the Riverside Terrace and family activities in the Royal Festival Hall.',
      category: NewsCategory.hotspot,
      lat: 51.5061,
      lng: -0.1164,
      locationName: 'Southbank Centre',
      publishedAt: _ago(const Duration(hours: 6)),
      imageUrl:
          'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?w=900',
    ),
    NewsItem(
      id: 'n6',
      title: 'New Cycle Lane Opens on Tottenham Court Road',
      summary:
          'Protected two-way cycling route connects Bloomsbury to Oxford Street.',
      body:
          'A new protected cycle lane has opened on Tottenham Court Road, creating a safer route '
          'for cyclists between Bloomsbury and Oxford Street. The two-way lane is separated from traffic '
          'by physical barriers. The project is part of Camden Council\'s plan to improve cycling infrastructure.',
      category: NewsCategory.news,
      lat: 51.5165,
      lng: -0.1310,
      locationName: 'Tottenham Court Road',
      publishedAt: _ago(const Duration(hours: 24)),
      imageUrl:
          'https://images.unsplash.com/photo-1519331379826-f10be5486c6f?w=900',
    ),
    NewsItem(
      id: 'n7',
      title: 'British Museum Extends Friday Evening Hours',
      summary:
          'Free late-night openings until 20:30 every Friday with special talks and tours.',
      body:
          'The British Museum has extended its Friday evening opening hours until 20:30. '
          'Visitors can enjoy the permanent collections and special exhibitions after work. '
          'Free gallery talks and curator tours are offered at 18:30 and 19:30. '
          'The Great Court Restaurant remains open for dinner reservations.',
      category: NewsCategory.community,
      lat: 51.5194,
      lng: -0.1270,
      locationName: 'British Museum, Bloomsbury',
      publishedAt: _ago(const Duration(hours: 48)),
      imageUrl:
          'https://images.unsplash.com/photo-1566127444979-b3d2b654e3d7?w=900',
    ),
    NewsItem(
      id: 'n8',
      title: 'Camden Market Food Hall Expansion Opens',
      summary:
          'New international food vendors and communal dining space now welcoming visitors.',
      body:
          'Camden Market has opened its expanded Food Hall, featuring 15 new international food vendors '
          'and a large communal dining space. The expansion includes sustainable seating made from '
          'recycled materials and improved accessibility. Open daily from 10:00 to 22:00.',
      category: NewsCategory.hotspot,
      lat: 51.5415,
      lng: -0.1466,
      locationName: 'Camden Market',
      publishedAt: _ago(const Duration(hours: 36)),
      imageUrl:
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=900',
    ),
  ];

  /// Hotspot cards shown at the top of the map screen.
  static final List<Hotspot> hotspots = [
    const Hotspot(
      id: 'h1',
      name: 'Southbank',
      subtitle: '8 events • Free outdoor cinema',
      lat: 51.5061,
      lng: -0.1164,
      activityScore: 85,
      icon: Icons.theater_comedy_rounded,
    ),
    const Hotspot(
      id: 'h2',
      name: 'Bloomsbury',
      subtitle: '5 museum updates • Late openings',
      lat: 51.5230,
      lng: -0.1300,
      activityScore: 72,
      icon: Icons.auto_stories_rounded,
    ),
    const Hotspot(
      id: 'h3',
      name: 'Camden',
      subtitle: 'Food hall expansion • 15 new vendors',
      lat: 51.5415,
      lng: -0.1466,
      activityScore: 78,
      icon: Icons.restaurant_rounded,
    ),
    const Hotspot(
      id: 'h4',
      name: 'Stratford',
      subtitle: 'V&A East opens • Free entry',
      lat: 51.5432,
      lng: -0.0165,
      activityScore: 90,
      icon: Icons.museum_rounded,
    ),
  ];
}
