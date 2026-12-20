import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bf485bcf85b9285b3d85ad285a54859bf85919858628579b856c5855e,
        0x4854f88540185302851fc850f184fe184ecd84db684c9d84b8384a688494c848,
        0x3184718845ff844e7843d1842bd841ac8409d83f9083e8783d7f83c7a83b7983,
        0xa7a8397f83886837908369d835ad834c0833d6832ef8320b831298304a82f6e8,
        0x2e9582dbe82ceb82c1982b4b82a7f829b5828ee8282982766826a6825e88252d,
        0x82473823bc8230782253821a2820f38204681f9b81ef181e4a81da481d0081c5,
        0xe81bbe81b1f81a82819e68194c818b48181d81788816f481662815d181542814,
        0xb4814278139b8131181288812018117b810f68107280fef80f6e80eed80e6e80,
        0xdf080d7380cf780c7c80c0280b8980b1280a9b80a25809b08093c808c9808578,
        0x07e68077680707806988062b805be80552804e78047c80413803aa80342802db,
        0x802748020f801aa80146800e28007f8001d7ffbc7ff5b7fefb7fe9b7fe3d7fdd,
        0xf7fd817fd247fcc87fc6c7fc117fbb77fb5d7fb047faab7fa537f9fb7f9a57f9,
        0x4e7f8f87f8a37f84e7f7fa7f7a67f7537f7007f6ae7f65c7f60b7f5ba7f5697f,
        0x51a7f4ca7f47b7f42d7f3df7f3917f3447f2f87f2ab7f2607f2147f1c97f17f7,
        0xf1357f0eb7f0a27f0597f0107efc87ef807ef397eef27eeac7ee657ee207edda,
        0x7ed957ed507ed0c7ecc87ec847ec417ebfe7ebbb7eb797eb377eaf57eab47ea7,
        0x37ea327e9f27e9b27e9727e9337e8f47e8b57e8767e8387e7fa7e7bd7e77f7e7,
        0x427e7067e6c97e68d7e6517e6157e5da7e59f7e5647e52a7e4f07e4b67e47c7e,
        0x4427e4097e3d07e3987e35f7e3277e2ef7e2b77e2807e2497e2127e1db7e1a47,
        0xe16e7e1387e1027e0cd7e0977e0627e02d7dff97dfc47df907df5c7df287def5,
        0x7dec17de8e7de5b7de297ddf67ddc47dd927dd607dd2e7dcfd7dccb7dc9a7dc6,
        0x97dc397dc087dbd87dba87db787db487db187dae97daba7da8b7da5c7da2d7d9,
        0xff7d9d17d9a37d9757d9477d9197d8ec7d8bf7d8927d8657d8387d80b7d7df7d,
        0x7b37d7877d75b7d72f7d7047d6d87d6ad7d6827d6577d62c7d6027d5d77d5ad7,
        0xd5837d5597d52f7d5057d4db7d4b27d4897d4607d4377d40e7d3e57d3bd7d394,
        0x7d36c7d3447d31c7d2f47d2cc7d2a57d27d7d2567d22f7d2087d1e17d1ba7d19,
        0x47d16d7d1477d1217d0fb7d0d57d0af7d0897d0647d03e7d0197cff47cfcf7cf,
        0xaa7cf857cf607cf3c7cf177cef37cecf7ceab7ce877ce637ce3f7ce1b7cdf87c,
        0xdd57cdb17cd8e7cd6b7cd487cd257cd037cce07ccbe7cc9b7cc797cc577cc357,
        0xcc137cbf17cbcf7cbae7cb8c7cb6b7cb4a7cb287cb077cae67cac57caa57ca84,
        0x7ca637ca437ca237ca027c9e27c9c27c9a27c9827c9637c9437c9237c9047c8e,
        0x57c8c57c8a67c8877c8687c8497c82a7c80c7c7ed7c7cf7c7b07c7927c7747c7,
        0x567c7377c71a7c6fc7c6de7c6c07c6a37c6857c6687c64a7c62d7c6107c5f37c,
        0x5d67c5b97c59c7c57f7c5637c5467c52a7c50d7c4f17c4d57c4b97c49d7c4817,
        0xc4657c4497c42d7c4127c3f67c3db7c3bf7c3a47c3897c36e7c3527c3377c31d,
        0x7c3027c2e77c2cc7c2b27c2977c27d7c2627c2487c22e7c2147c1fa7c1e07c1c,
        0x67c1ac7c1927c1787c15f7c1457c12c7c1127c0f97c0e07c0c77c0ad7c0947c0,
        0x7b7c0637c04a7c0317c0187c0007bfe77bfcf7bfb67bf9e7bf867bf6d7bf557b,
        0xf3d7bf257bf0d7bef67bede7bec67beae7be977be7f7be687be507be397be227,
        0xbe0b7bdf47bddd7bdc67bdaf7bd987bd817bd6a7bd547bd3d7bd267bd107bcfa,
        0x7bce37bccd7bcb77bca17bc8a7bc747bc5e7bc497bc337bc1d7bc077bbf27bbd,
        0xc7bbc67bbb17bb9b7bb867bb717bb5c7bb467bb317bb1c7bb077baf27badd7ba,
        0xc97bab47ba9f7ba8a7ba767ba617ba4d7ba387ba247ba107b9fb7b9e77b9d37b,
        0x9bf7b9ab7b9977b9837b96f7b95b7b9487b9347b9207b90d7b8f97b8e67b8d27,
        0xb8bf7b8ac7b8997b8857b8727b85f7b84c7b8397b8267b8137b8017b7ee7b7db,
        0x7b7c87b7b67b7a37b7917b77e7b76c7b75a7b7477b7357b7237b7117b6ff7b6e,
        0xd7b6db7b6c97b6b77b6a57b6937b6827b6707b65e7b64d7b63b7b62a7b6187b6,
        0x077b5f67b5e47b5d37b5c27b5b17b5a07b58f7b57e7b56d7b55c7b54b7b53a7b,
        0x52a7b5197b5087b4f87b4e77b4d77b4c67b4b67b4a57b4957b4857b4757b4657,
        0xb4547b4447b4347b4247b4147b4057b3f57b3e57b3d57b3c67b3b67b3a67b397,
        0x7b3877b3787b3687b3597b34a7b33a7b32b7b31c7b30d7b2fe7b2ef7b2e07b2d,
        0x17b2c27b2b37b2a47b2957b2877b2787b2697b25b7b24c7b23e7b22f7b2217b2,
        0x137b2047b1f67b1e87b1d97b1cb7b1bd7b1af7b1a17b1937b1857b1777b1697b,
        0x15c7b14e7b1407b1327b1257b1177b10a7b0fc7b0ef7b0e17b0d47b0c77b0b97,
        0xb0ac7b09f7b0927b0857b0777b06a7b05d7b0517b0447b0377b02a7b01d7b010,
        0x7b0047aff77afea7afde7afd17afc57afb87afac7afa07af937af877af7b7af6,
        0xe7af627af567af4a7af3e7af327af267af1a7af0e7af027aef77aeeb7aedf7ae,
        0xd47aec87aebc7aeb17aea57ae9a7ae8e7ae837ae787ae6c7ae617ae567ae4b7a,
        0xe3f7ae347ae297ae1e7ae137ae087adfd7adf27ade87addd7add27adc77adbd7,
        0xadb27ada77ad9d7ad927ad887ad7d7ad737ad697ad5e7ad547ad4a7ad407ad35,
        0x7ad2b7ad217ad177ad0d7ad037acf97acef7ace57acdc7acd27acc87acbe7acb,
        0x57acab7aca27ac987ac8e7ac857ac7c7ac727ac697ac607ac567ac4d7ac447ac,
        0x3b7ac327ac287ac1f7ac167ac0d7ac047abfc7abf37abea7abe17abd87abd07a,
        0xbc77abbe7abb67abad7aba57ab9c7ab947ab8b7ab837ab7b7ab727ab6a7ab627,
        0xab5a7ab527ab4a7ab427ab3a7ab327ab2a7ab227ab1a7ab127ab0a7ab037aafb,
        0x7aaf37aaeb7aae47aadc7aad57aacd7aac67aabe7aab77aab07aaa87aaa17aa9,
        0xa7aa937aa8c7aa857aa7d7aa767aa6f7aa697aa627aa5b7aa547aa4d7aa467aa,
        0x407aa397aa327aa2c7aa257aa1f7aa187aa127aa0b7aa057a9fe7a9f87a9f27a,
        0x9ec7a9e57a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9af7a9aa7a9a47,
        0xa99e7a9987a9937a98d7a9877a9827a97c7a9777a9717a96c7a9677a9617a95c,
        0x7a9577a9527a94c7a9477a9427a93d7a9387a9337a92e7a9297a9257a9207a91,
        0xb7a9167a9117a90d7a9087a9047a8ff7a8fb7a8f67a8f27a8ed7a8e97a8e57a8,
        0xe07a8dc7a8d87a8d47a8d07a8cc7a8c77a8c37a8bf7a8bc7a8b87a8b47a8b07a,
        0x8ac7a8a97a8a57a8a17a89e7a89a7a8967a8937a8907a88c7a8897a8857a8827,
        0xa87f7a87c7a8787a8757a8727a86f7a86c7a8697a8667a8637a8617a85e7a85b,
        0x7a8587a8567a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfa85be185bb085b6785b0885a9385a098596c858bd857fe8572f856548556,
        0xd8547b853808527e851758506784f5684e4084d2884c0e84af4849d9848bd847,
        0xa38468a845718445b8434684233841238401583f0a83e0183cfb83bf983af883,
        0x9fb839018380a8371583624835368344a833618327c83199830b982fdb82f018,
        0x2e2982d5482c8182bb182ae482a19829508288a827c782706826478258a824cf,
        0x8241782361822ac821fa8214a8209c81ff081f4681e9d81df781d5281caf81c0,
        0xd81b6e81ad081a34819998190081868817d28173e816ab8161981589814fa814,
        0x6d813e181356812cd81244811bd81138810b38103080fae80f2d80ead80e2f80,
        0xdb180d3580cb980c3f80bc680b4d80ad680a60809ea8097680903808908081f8,
        0x07ae8073e806cf80661805f4805888051c804b180447803de803768030e802a7,
        0x80241801dc8017880114800b08004e7ffec7ff8b7ff2b7fecb7fe6c7fe0d7fdb,
        0x07fd527fcf67fc9a7fc3f7fbe47fb8a7fb307fad77fa7f7fa277f9d07f9797f9,
        0x237f8cd7f8787f8247f7d07f77c7f7297f6d77f6857f6337f5e27f5927f5417f,
        0x4f27f4a37f4547f4067f3b87f36b7f31e7f2d17f2857f23a7f1ef7f1a47f15a7,
        0xf1107f0c67f07d7f0347efec7efa47ef5d7ef167eecf7ee887ee427edfd7edb7,
        0x7ed737ed2e7ecea7eca67ec627ec1f7ebdc7eb9a7eb587eb167ead57ea937ea5,
        0x37ea127e9d27e9927e9527e9137e8d47e8967e8577e8197e7db7e79e7e7617e7,
        0x247e6e77e6ab7e66f7e6337e5f87e5bd7e5827e5477e50d7e4d37e4997e45f7e,
        0x4267e3ed7e3b47e37b7e3437e30b7e2d37e29b7e2647e22d7e1f67e1c07e1897,
        0xe1537e11d7e0e87e0b27e07d7e0487e0137dfdf7dfaa7df767df427df0f7dedb,
        0x7dea87de757de427de0f7dddd7ddab7dd797dd477dd157dce47dcb37dc827dc5,
        0x17dc207dbf07dbc07db907db607db307db017dad17daa27da737da457da167d9,
        0xe87d9ba7d98c7d95e7d9307d9037d8d57d8a87d87b7d84e7d8227d7f57d7c97d,
        0x79d7d7717d7457d7197d6ee7d6c37d6977d66c7d6417d6177d5ec7d5c27d5987,
        0xd56e7d5447d51a7d4f07d4c77d49d7d4747d44b7d4227d3fa7d3d17d3a87d380,
        0x7d3587d3307d3087d2e07d2b97d2917d26a7d2437d21c7d1f57d1ce7d1a77d18,
        0x17d15a7d1347d10e7d0e87d0c27d09c7d0767d0517d02c7d0067cfe17cfbc7cf,
        0x977cf737cf4e7cf297cf057cee17cebd7ce997ce757ce517ce2d7ce0a7cde67c,
        0xdc37cda07cd7d7cd5a7cd377cd147ccf17cccf7ccac7cc8a7cc687cc467cc247,
        0xcc027cbe07cbbf7cb9d7cb7c7cb5a7cb397cb187caf77cad67cab57ca947ca74,
        0x7ca537ca337ca137c9f27c9d27c9b27c9927c9737c9537c9337c9147c8f47c8d,
        0x57c8b67c8977c8787c8597c83a7c81b7c7fc7c7de7c7bf7c7a17c7837c7657c7,
        0x467c7287c70b7c6ed7c6cf7c6b17c6947c6767c6597c63c7c61e7c6017c5e47c,
        0x5c77c5ab7c58e7c5717c5557c5387c51c7c4ff7c4e37c4c77c4ab7c48f7c4737,
        0xc4577c43b7c41f7c4047c3e87c3cd7c3b27c3967c37b7c3607c3457c32a7c30f,
        0x7c2f47c2da7c2bf7c2a47c28a7c2707c2557c23b7c2217c2077c1ed7c1d37c1b,
        0x97c19f7c1857c16c7c1527c1387c11f7c1067c0ec7c0d37c0ba7c0a17c0887c0,
        0x6f7c0567c03d7c0257c00c7bff37bfdb7bfc27bfaa7bf927bf7a7bf617bf497b,
        0xf317bf197bf017beea7bed27beba7bea37be8b7be747be5c7be457be2e7be167,
        0xbdff7bde87bdd17bdba7bda37bd8c7bd767bd5f7bd487bd327bd1b7bd057bcee,
        0x7bcd87bcc27bcac7bc957bc7f7bc697bc537bc3e7bc287bc127bbfc7bbe77bbd,
        0x17bbbc7bba67bb917bb7b7bb667bb517bb3c7bb277bb127bafd7bae87bad37ba,
        0xbe7baa97ba957ba807ba6c7ba577ba437ba2e7ba1a7ba067b9f17b9dd7b9c97b,
        0x9b57b9a17b98d7b9797b9657b9527b93e7b92a7b9177b9037b8f07b8dc7b8c97,
        0xb8b57b8a27b88f7b87c7b8697b8567b8437b8307b81d7b80a7b7f77b7e47b7d2,
        0x7b7bf7b7ad7b79a7b7887b7757b7637b7507b73e7b72c7b71a7b7087b6f67b6e,
        0x47b6d27b6c07b6ae7b69c7b68a7b6797b6677b6557b6447b6327b6217b6107b5,
        0xfe7b5ed7b5dc7b5ca7b5b97b5a87b5977b5867b5757b5647b5537b5437b5327b,
        0x5217b5117b5007b4ef7b4df7b4ce7b4be7b4ae7b49d7b48d7b47d7b46d7b45c7,
        0xb44c7b43c7b42c7b41c7b40d7b3fd7b3ed7b3dd7b3cd7b3be7b3ae7b39f7b38f,
        0x7b3807b3707b3617b3517b3427b3337b3247b3147b3057b2f67b2e77b2d87b2c,
        0x97b2ba7b2ac7b29d7b28e7b27f7b2717b2627b2547b2457b2377b2287b21a7b2,
        0x0b7b1fd7b1ef7b1e17b1d27b1c47b1b67b1a87b19a7b18c7b17e7b1707b1637b,
        0x1557b1477b1397b12c7b11e7b1107b1037b0f57b0e87b0db7b0cd7b0c07b0b37,
        0xb0a57b0987b08b7b07e7b0717b0647b0577b04a7b03d7b0307b0247b0177b00a,
        0x7affd7aff17afe47afd87afcb7afbf7afb27afa67af997af8d7af817af757af6,
        0x87af5c7af507af447af387af2c7af207af147af087aefd7aef17aee57aed97ae,
        0xce7aec27aeb67aeab7ae9f7ae947ae897ae7d7ae727ae677ae5b7ae507ae457a,
        0xe3a7ae2f7ae247ae197ae0e7ae037adf87aded7ade27add77adcd7adc27adb77,
        0xadad7ada27ad987ad8d7ad837ad787ad6e7ad637ad597ad4f7ad457ad3a7ad30,
        0x7ad267ad1c7ad127ad087acfe7acf47acea7ace17acd77accd7acc37acba7acb,
        0x07aca67ac9d7ac937ac8a7ac807ac777ac6d7ac647ac5b7ac527ac487ac3f7ac,
        0x367ac2d7ac247ac1b7ac127ac097ac007abf77abee7abe67abdd7abd47abcb7a,
        0xbc37abba7abb27aba97aba17ab987ab907ab877ab7f7ab777ab6e7ab667ab5e7,
        0xab567ab4e7ab467ab3e7ab367ab2e7ab267ab1e7ab167ab0e7ab067aaff7aaf7,
        0x7aaef7aae87aae07aad97aad17aaca7aac27aabb7aab37aaac7aaa57aa9e7aa9,
        0x67aa8f7aa887aa817aa7a7aa737aa6c7aa657aa5e7aa577aa507aa4a7aa437aa,
        0x3c7aa367aa2f7aa287aa227aa1b7aa157aa0e7aa087aa027a9fb7a9f57a9ef7a,
        0x9e87a9e27a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b27a9ac7a9a77a9a17,
        0xa99b7a9957a9907a98a7a9857a97f7a97a7a9747a96f7a9697a9647a95f7a959,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91d7a91,
        0x97a9147a90f7a90b7a9067a9017a8fd7a8f87a8f47a8ef7a8eb7a8e77a8e27a8,
        0xde7a8da7a8d67a8d27a8ce7a8c97a8c57a8c17a8be7a8ba7a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88a7a8877a8847a8807,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0xa7a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 247

private def matrix : ℕ → ℕ → ℕ
    | 0, 0 => eval% (column (codes grid (probes heights) 0 0) - 1)
    | 1, 0 => eval% (column (codes grid (probes heights) 1 0) - 1)
    | 1, 1 => eval% (column (codes grid (probes heights) 1 1) - 1)
    | 2, 0 => eval% (column (codes grid (probes heights) 2 0) - 1)
    | 2, 1 => eval% (column (codes grid (probes heights) 2 1) - 1)
    | 2, 2 => eval% (column (codes grid (probes heights) 2 2) - 1)
    | 3, 0 => eval% (column (codes grid (probes heights) 3 0) - 1)
    | 3, 1 => eval% (column (codes grid (probes heights) 3 1) - 1)
    | 3, 2 => eval% (column (codes grid (probes heights) 3 2) - 1)
    | 3, 3 => eval% (column (codes grid (probes heights) 3 3) - 1)
    | 4, 0 => eval% (column (codes grid (probes heights) 4 0) - 1)
    | 4, 1 => eval% (column (codes grid (probes heights) 4 1) - 1)
    | 4, 2 => eval% (column (codes grid (probes heights) 4 2) - 1)
    | 4, 3 => eval% (column (codes grid (probes heights) 4 3) - 1)
    | 4, 4 => eval% (column (codes grid (probes heights) 4 4) - 1)
    | 5, 0 => eval% (column (codes grid (probes heights) 5 0) - 1)
    | 5, 1 => eval% (column (codes grid (probes heights) 5 1) - 1)
    | 5, 2 => eval% (column (codes grid (probes heights) 5 2) - 1)
    | 5, 3 => eval% (column (codes grid (probes heights) 5 3) - 1)
    | 5, 4 => eval% (column (codes grid (probes heights) 5 4) - 1)
    | 5, 5 => eval% (column (codes grid (probes heights) 5 5) - 1)
    | _, _ => 0

private def raw := totalPlane (fun i => variance grid i (probes middles i)) 10 0

private def speedTable : Plane := ⟨
    ⟨eval% raw.c.a,eval% raw.c.b,eval% raw.c.c,eval% raw.c.d⟩,
    ⟨eval% raw.x.a,eval% raw.x.b,eval% raw.x.c,eval% raw.x.d⟩,
    ⟨eval% raw.y.a,eval% raw.y.b,eval% raw.y.c,eval% raw.y.d⟩⟩

def ledger : Ledger := ⟨matrix,speedTable⟩

private theorem heights_ok :
        checkHeight grid (reachTick 202 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P247
