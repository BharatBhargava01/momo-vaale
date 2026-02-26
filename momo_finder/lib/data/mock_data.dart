import '../models/stall.dart';
import '../models/menu_item.dart';
import '../models/review.dart';

class MockData {
  MockData._();

  // ── Map center: CR Park, New Delhi ──
  static const double mapCenterLat = 28.5355;
  static const double mapCenterLng = 77.2500;

  // ── Featured / Momo of the Day ──
  static const Stall momoOfTheDay = Stall(
    id: 'featured-1',
    name: 'Spicy C-Momo Special',
    description: 'Editor\'s Pick – the most loved momo in South Delhi',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuD6B050h76bX_IUUpMAPr3DrGbdhqAX6e-2oyNlpWfzy9p2kLGejozLuLsoEEgl7y3TMwlbcGxrtRcrvIeB--F_dXVj2GRJL_pUKkwl072rZOL1Ry06rHr5qw7xl7MEh_5SokfAWcIRE5KR_Olyo8F0rOUJXCMVdjQ72BZwGwOq62pJhP0wvmpI460FPbLMjO7rafVa1tEd7CWeuBozJ2fNWaRzj70LtY2ODvL1RO_BP0EyjWxYF1TjEq3JN6suv9dTLEk-iT0-nRKr',
    rating: 4.9,
    reviewCount: 1200,
    distance: '15-20 min',
    priceRange: '₹120',
    cuisineTags: ['Spicy', 'C-Momo'],
    latitude: 28.5385,
    longitude: 77.2475,
  );

  // ── Trending Stalls (Home) ──
  static const List<Stall> trendingStalls = [
    Stall(
      id: 'trending-1',
      name: 'CR Park Jhol Point',
      description: 'Best Jhol Momos in South Delhi',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDEoC6MeLAMNqiUGLsuEtjjDYEMXYkBPw_uxPw4ft3K1L0KJ__4u1tZip0WIsDQAAaYANpiqUFvPVvaKQO8bQky-DczXpgBMckccsfKO02qM8aa3jHXnQPaNPizKH1VktLQci2x3m0vgq--VQOMgKl4Nl4WzXSCyjhqMthauLRa2Cwf4aq3hoo3QulVXY_Gdq0qCQd3A1tahkxCNhp9szl2juB9WgfDQb3Pn9lbCY5WOLhXOhLz5OSYN8cPYrUHDFLgcPNcYTLrj6fC',
      rating: 4.7,
      distance: '1.2 km',
      priceRange: '₹100',
      cuisineTags: ['Jhol'],
      badge: 'POPULAR',
      latitude: 28.5345,
      longitude: 77.2485,
    ),
    Stall(
      id: 'trending-2',
      name: 'Dolma Aunty Momos',
      description: 'Authentic Tibetan Style from Lajpat Nagar',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD5gwP3wjlq2u940_K7jHX9coSQJvYKMOsSSY-AOFTEJ6Q7ueUJfIhj0LHV9LDwDmXvGMJjEYKzawKMCcEGKKaztsNziZtNqt2vMI6Dn-8gIDmIv_Xd7R_vwI39KE5arjlJe76zXKE5ZQgY5A5EWLCYNtKkMMMAzoRqVX50t3Dl9f-BCIJxoBI6CkPMWyJlKpLX8F3PcD397AJGSy0u_RG2uepL2dPBk5z_79PL-p7MLSNbo0q3CpVj3h0FgIGtfvfEQKZuFnhv6pUC',
      rating: 4.6,
      distance: '0.8 km',
      priceRange: '₹80',
      cuisineTags: ['Tibetan'],
      badge: 'FAST DELIVERY',
      latitude: 28.5320,
      longitude: 77.2510,
    ),
  ];

  // ── Stall List (Momo Finder) ──
  static const List<Stall> allStalls = [
    Stall(
      id: 'stall-1',
      name: "Tenzin's Tibetan Kitchen",
      description: 'Spicy, Chicken • Majnu ka Tilla',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDPMgXriHrTrj_YgNnPNNJQCh9wIUy-c2dX0K3ZZvscpBhjn8OZjNerVc4_mF2Lg6yMkiTNwd-bxBdyWCaYDyW2C0CJzigIP0pOwXJ7DlSCstZErCNbbV8UPQhaxZQYyYSVySq6nGbXxBde7AkJxEWjdHIl_jKCU5asVFj9tTdqSdG5SHzYOg-O6WGKYVvFP_vxe4Ju4eBzql3TOgPRsaVxd3z0gb2mLFVar3ebzowqPP5oi6t63GEREFmbXVxK_FcXLuOnZSDVNZIY',
      rating: 4.8,
      distance: '15-20 min',
      priceRange: '₹120 for two',
      cuisineTags: ['Spicy', 'Chicken'],
      latitude: 28.5400,
      longitude: 77.2530,
    ),
    Stall(
      id: 'stall-2',
      name: 'Darjeeling Momos',
      description: 'Veg, Fried • Lajpat Nagar',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDDyX9F-4jyHlF3bXNPbB7bVIqNj0xzJlhXiOmAB-66RjjCwAlS72eDxC-dx-eJYODHCk2C9KW8xnXefcw0GE2akmBphkOlrYGdZO_60mh5M2G4a40QI6K9dtUHA25Yv_seSMpPCSc20r1GDyNvqsaYzLvpq1gWiNf3_U7J7vee7ZDqNxrrEbiBevvjZUxvDEwfbvzKkY-ED-akKhym5BgHvuf41XCjJctXlOdWRZ-gJ1P1msYsU-kyHcXtzhWgEqlN2A2ClSeAYGRZ',
      rating: 4.5,
      distance: '5 min',
      priceRange: '₹80 for two',
      cuisineTags: ['Veg', 'Fried'],
      isFavorite: true,
      latitude: 28.5330,
      longitude: 77.2430,
    ),
    Stall(
      id: 'stall-3',
      name: 'Dragon Fire Stall',
      description: 'Schezwan, Spicy • Nehru Place',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBKDLaSJVtQdJpybr-vL6gydJynxZTr5DO1B5pnusGlQ3aHXOA9gA9ENjqzWWRgfJwaa_W12C89NEN_SfJ_1jjoTgcNlAT76OEg2Ie1z2phVlp-zoAkt8JC9WRceubht2vgBMekmGNtqfEY2oCZf24Y8ahrv93hK-X6D5EmOd_vmkglIXscY-9GkBzRy6KkvmDxU0aas97NiZ6DAkMSXmODOdgfLkrIhz6rUMXzRt6UQLYyQflwhnwNMqyUmrZgRLaDV4-zUOZUBoyK',
      rating: 4.2,
      distance: 'Closed',
      priceRange: 'Opens 5 PM',
      cuisineTags: ['Schezwan', 'Spicy'],
      isOpen: false,
      latitude: 28.5280,
      longitude: 77.2555,
    ),
    Stall(
      id: 'stall-4',
      name: "Mama's Dumplings",
      description: 'Paneer, Cheese • Hauz Khas',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDtejW74ueaNGs2A-waMtYWxwkoVLWgB8ufA4hG_U6ccLiPB0OBLy20qmqJ-M_nNfhIsiTp_H7joKQdEdM-PRjeZZhamg9maEBgWLtHcGQHNCln7vKTqBYKj4OjlPHV3wecQ1K5xwb-m_Qlj_vg0-i42EtkCStetgPJKrC1pZIu7ek23ijler5mIPFXkK2kcSYFnFuQyNoECsmfdgTtCIfasT1ieo-bQ5xF0I11OevTP4du3F6fc543xlacP9eEa2sKPTbB7MnZF4j-',
      rating: 4.9,
      distance: '1.2 km',
      priceRange: '₹150 for two',
      cuisineTags: ['Paneer', 'Cheese'],
      latitude: 28.5490,
      longitude: 77.2070,
    ),
    Stall(
      id: 'stall-5',
      name: "Yeti's Corner",
      description: 'Pork, Buff • Safdarjung',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBZLg7JptERMgKraHkZQm27FsF7SlqC_bk5tswbM-L56OJkvHmRLyiwGB95r0in8WFHoRsr8ehh7-HC4Rp1mvPGXl2HzYkSTP3_RnuOkCMUQw6NGTpwEn0j4CZ10wEsmxnsPe6wne0hbVWUkf0HnyWleMOU3_W2X9OwcCvME4FHakIg1ilIWsIA3BOZj5rBotS5fEFSfPAmuBhg0j8yTbjNXVqyea6xdRIXa8841K9SKrrRerC6lwhhFNVmSOTC3bwDPJc3qYfLAP6V',
      rating: 4.4,
      distance: '10 min',
      priceRange: '₹100 for two',
      cuisineTags: ['Pork', 'Buff'],
      latitude: 28.5530,
      longitude: 77.2100,
    ),
  ];

  // ── Favorite Stalls ──
  static const List<Stall> favoriteStalls = [
    Stall(
      id: 'fav-1',
      name: 'Everest Momo Corner',
      description: 'Tibetan Style',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCdSW8jjsOYvVfem-fmX5USma8y_zqLh1XT2rglA4p-PGyT46mNK2RW2G8sTNLAJVbY23KuqX3ZsG53bzkg5fFIjmoMZBebY8TPfMtlC70Ak5IIRe6vqBx3xMeO1zgmaWR3AQlUVP7wCmwddECgiR38sqxnJSb8NTPtGEEtf7aO__h_4U_WTNxZXFS5TCg8F340RfK1HU2On6i3pj9GlZrXF3IDdrEHd-k03-fqASl538JpHKhzggMVRXhFPSiJnv7-b8HxjfD2yNX1',
      rating: 4.8,
      reviewCount: 120,
      distance: '0.6 km',
      priceRange: '₹90',
      cuisineTags: ['Tibetan'],
      badge: 'Most Visited',
      isFavorite: true,
      openingHours: 'Open until 10:00 PM',
      latitude: 28.5365,
      longitude: 77.2490,
    ),
    Stall(
      id: 'fav-2',
      name: 'Himalayan Delight',
      description: 'Jhol Momo',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBTtSkNd1VLUaN-X4XWW9OGBlruFdNtWEDVFQHJMpGg98SX0ZS1zkZgeOZMKeuv3YUGXcRhuAipSWQ-xQmxqQjygzI6dXt_OW70BF_T5a8IR8uSZwbJIK920SEdzP9D0ITqgOoAo9B0IjnHUgl7x-R2GcckHXjT1FillPdcRvaHkKezWeylYsh26AXpeLvqwg6HLppVpOl8Ust2w0Gq2INOOSdIBS1JGaiUuxHG6RdYvii7NHwxrRU5l_6j_ZGEDL2APZ4LS4X9yOAk',
      rating: 4.5,
      reviewCount: 85,
      distance: '4 km',
      priceRange: '₹100',
      cuisineTags: ['Jhol Momo'],
      isFavorite: true,
      openingHours: 'Closes in 45 mins',
      latitude: 28.5310,
      longitude: 77.2440,
    ),
    Stall(
      id: 'fav-3',
      name: 'Kolkata Kitchen',
      description: 'Fried Specials',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCQc5ooZaXWrMuwRKqb7xFuHXBfgmXocSw3XceS_icosNqi4__HDTwkxPnqKZz0jDKCLEuIkDN0lmr-XnXVxhnGOf1KtXYBbIOsc5qcXAuBUHOoq1eEcYnglC4B1u7DZQ--1DVS917o5WPUscgoZSQ3XZvAfGJCCjGjo7tXuY4BySHTefEnxzZ_EoqoWYEQMVQcIF9OWHl5kk-i6yirHIjUgl5JSkF57mQrc3X9fzkMTvgst1KdOOL4bAuQJz5RSEI1B5NBshQfGa4l',
      rating: 4.2,
      reviewCount: 210,
      distance: 'Opens tomorrow 11 AM',
      priceRange: '₹70',
      cuisineTags: ['Fried'],
      isOpen: false,
      isFavorite: true,
    ),
  ];

  // ── Map Discovery Stall ──
  static const Stall mapSelectedStall = Stall(
    id: 'map-1',
    name: "Mama's Spicy Momos",
    description: 'North Indian • Street Food',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDW2xMWbHjbgKL5nKQ4T1kNzvbL8Gk5c00oQLffsjQXDYH1z6g0adH2YLPpk77T202CfzoLBgXNmOY05vgLUEET840ujJOZzgmIm4uefK5NWhrTCCw78veQadsc-uYVXFiAHw7yQEGanWy2A2BxK73ScB3uYl0cmwpbImsZUelE_ni0yRvlmqJVnh-oKVKT_aFgY9EqRS_Es-8yn8YUemdfKsYcGyIgY--kNP2VF36r6LLaJCkZzlhTTwoCd7QXTMjdIRROZCu8vGvx',
    rating: 4.8,
    distance: '0.2 km',
    priceRange: '₹60',
    cuisineTags: ['North Indian', 'Street Food'],
    latitude: 28.5370,
    longitude: 77.2495,
  );

  // ── Menu Items (Stall Details) — ₹ prices ──
  static const List<MenuItem> menuItems = [
    MenuItem(
      id: 'menu-1',
      name: 'Steamed Buff Momos',
      description:
          'Traditional steamed dumplings filled with spiced buffalo meat, served with fiery red chutney.',
      price: 100,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAlYvtxrpu-eIVjVUHCU6uWgK19aRhfd1ELnpsynuVe9AMUjPk70DK8jMwj8jb9W73CiA-Ja7qiqoX4bTBQw2vI5plp7OEE-5fMTDoWUlS-FRUeWMf_s3cfRY0md1u5Q1C9yo0c2NJ5M9TEPnT7bQNk0-6icb5e4aM8orQJuIaeq4EziOUurGduEwhZxGIolxHV7eHv_hH92gzn65bC-eSBcjls96_BL7ItlUNpbnx6QcccRpmbH1IHcNz1BRwIuyuM-SrYP1DzdGp-',
    ),
    MenuItem(
      id: 'menu-2',
      name: 'Crispy Fried Chicken Momo',
      description:
          'Deep fried to golden perfection, served with spicy schezwan chutney.',
      price: 120,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAS6WyUJsPAADjVOmt3h9qnWE9NBVa8DaJdI9-WPReF2PZFzQ_7JJgQR_pcV3RRwmiDDxj0E_2vMQTtrOEqr2Nb3mNrCXCaTjzj_tQBirTDlTk-snlCx3LBiHG1B6YaeVI8Et-wyfunzw9bWUh2kH_TxRhL50HO24X7mfDOzU5CxutWN4PzVGsUbItskIptlBEEeG5xn9vtt8y_X7Qgan2y9JfsZYbhgUjnVJzXA7LCCg9hh8_1giBKWdA4KZjfcexIx3FyFjiVF9cf',
    ),
    MenuItem(
      id: 'menu-3',
      name: 'Spicy Jhol Momo',
      description: 'Drowned in a tangy, spicy sesame and tomato jhol (broth).',
      price: 130,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDuL8d7GiG4KIUiUA1ZIwTTh1zDPvnxFxC1bO2lQEBp2ovWdZ3FbonALzP2tmb5dHe0nj155ria9wMEN_2epbPyI0LBr0oXvpNDCtWFA7qOi946QIO-mJxGJaLqcwSoNAo-LII7xzHqfy0fCnkeWCT-9_xCnQL-1xfpWYsEEPjFSkz6a3dezEQZx3pkQiPMrNvIqG_oVdW1cjcSWPMvsiCtc_jShSrFYNcTesIqdV7VzHMamkFFLtNfZeiRQNcbVzGlgNN9ftNoyoI0',
    ),
  ];

  // ── Reviews ──
  static const List<Review> reviews = [
    Review(
      userName: 'Rahul Sharma',
      avatarUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD9p_DPwT61KuEDJo1Wan1mLA9fpcgQ9fzKxHVjOeqhJbmpIlBfMQV24bux5l63mhfaIX2N4jakWRZJlpyGDZVfZZ02J5wrYCcAv5xaYOcoeEtyAIMxbCmxhJSsYR26zyzjJ2XO0OLmi5KeBItgXl6rAc66Oupz3Wjg2RGoExKXcJocGPGXUn19jZlxaT_1wO5SKyMvlvMpwZK0X4N1QVMrYQFMqibmP9fAgH5EFJ1LY-VXFMCAv2KWfQeSKL1g5PDdwEwDNFznNnt1',
      rating: 5.0,
      comment: 'Best momos in all of Delhi! The chutney is fire 🔥',
    ),
    Review(
      userName: 'Priya Gupta',
      avatarUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAe8MgpcTF3M66YhRptBDBpCWawAhpC17C0YTkItLzx_aFDV5XiGzU6VE2o8BKv-Aq9eKticYDVM-violL6us9QrfHFroJMbthR9WcmsurjtOSLui2JhqZWuLgdNayiMw-00FBmaeIuzU4A4QOySCkijbIWSPmrBcv0bsiDZsIE87q9EowFChyNMzKntPj6Dc8VSdST2-vrY8bRAQkN-EAW6UyN9F_OxjtFhshpXgCU48VQzBhpIgblYzmFpFkkaZB4seGOgC5SijoP',
      rating: 3.5,
      comment: 'Loved the Jhol momo. Thoda crowded but totally worth it!',
    ),
  ];

  // ── Map background ──
  static const String mapImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAqwuS1HV3gwKL8z886MDkcY87USQCqU6yNDnVwdFmbCHmvIsRAmWpRq0kENMcfkcJ2w6TPYk5EEPuriw9LMOjdKdNrpXexa8bTLptYEe3de0QsbD-xS-TRS81VPWujgPjQRT_Y0C54_Gxh7B1UlBOhk1EM5PwovzSgkxDz878yMTFz-tt-oGPMiafTte8-k1zC4JVoLD2rKQoHO3XvlPRt6X4N5Hv7GXdyz3oBuy2zJxradBi2zEC6wHOO2ZoGyLBdYAd8w1xrFCfU';

  // ── User profile ──
  static const String profileImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDRqsURLb17ey4pK_6uxCF-4GQpH3E0AW5NXDoqA1Kt7whsU3lGd2fd5GcEIA19hbXIKE-OiDFHKX-OfBGfS4QOig41sHvVWJxzQ0KWEBYZViEASb9Ar5Q5BWPlFSo3Ti5q8F3jHJAk8PGuls8XBXWxOuITjc9qKH1M2HQi6h1aA1JFlts3WnF-giACI8BToCjBOGvndLtCdBxyQzkRydEFder2kgSlFa1zZXkwRHC2QUcDqxjALShCd9AqKoaYsUl6sYnz9WBEYQ-J';

  // ── Quick Map (Home) ──
  static const String quickMapImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuB-57LmVOnaJoA3JU4pkoWvedbqhT0t-PrwnB684Ub8BNz8tLTuRMO9PoxTd8ZZdSzZwfCiPDuWPWIDTiE_4T2dd93mhBuAvaQPE1IBlTX-Ext70Coh-BieJJ9qXUve3t8HO4CqAMeXhD94KV16WMvWMt7mEPNBsS1eQllGmdFnzFZA2AqslrXmSZd7lK9-IFMfSabPzWTlckMMaXB_5vKVgncFWgL07GAyGbz-Dg_1ELZHB_EvAE3vLGe8NsdNUF9JghomQF6BPgqu';

  // ── Hero image (Stall Details) ──
  static const String stallHeroImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuC-YC-1XVxsS61pgMQgf4SZl7Te9VJ9gOepqPSHbtciA-CCZ4mNMTq3JrNXNHKT0tKymH613kTouN5sQdn0lrThaS-zCf5QQ7sptgWzaAHYeNLZzqA3Sh81lirg7Nj5IqzliwmziZNMXu2uqf4C1droCzIbdvvto_0-8wq2T5EPTIR8pG44ILX7EuBSnUqONrn5E1uvd7v02f-cN3U3ctlFTEycNU0ytTvGH0wLYBXOpL2GNVKce2VvF-nI9NMGpGB0-FaPX-L1CRZT';
}
