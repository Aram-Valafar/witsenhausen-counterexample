import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bfb78bee78bd778bb778b8f78b5e78b2478ae378a9978a47789ed7898,
        0xd78925788b678841787c578744786bd78631785a07850a78471783d378330782,
        0x8b781e3781377808977fd877f2477e6f77db977d0077c4677b8b77acf77a1277,
        0x95477895777d6777177765777598774d877418773597729a771db7711c7705e7,
        0x6fa176ee476e2876d6c76cb176bf776b3e76a86769ce7691876862767ad766fa,
        0x7664776595764e47643476386762d87622c76180760d57602c75f8475edc75e3,
        0x675d9175ced75c4a75ba875b0775a67759c97592b7588e757f375758756be756,
        0x267558e754f875462753ce7533a752a77521675185750f67506774fd974f4c74,
        0xec074e3574dab74d2274c9a74c1274b8c74b0674a81749fd7497a748f8748777,
        0x47f674776746f774679745fb7457f74503744887440d743947431b742a37422b,
        0x741b57413f740ca7405573fe173f6e73efc73e8a73e1973da873d3873cc973c5,
        0xb73bed73b7f73b1373aa773a3b739d173966738fd738947382b737c37375c736,
        0xf57368f7362a735c573560734fc7349973436733d37337173310732af7324f73,
        0x1ef7319073131730d3730757301772fba72f5e72f0272ea672e4b72df172d977,
        0x2d3d72ce472c8b72c3272bdb72b8372b2c72ad572a7f72a29729d47297f7292a,
        0x728d6728827282f727dc7278972737726e57269372642725f1725a1725517250,
        0x1724b27246372414723c6723787232b722dd7229172244721f8721ac72160721,
        0x15720ca720807203671fec71fa271f5971f1071ec771e7f71e3771def71da871,
        0xd6071d1a71cd371c8d71c4771c0171bbc71b7671b3271aed71aa971a6571a217,
        0x19dd7199a7195771915718d2718907184e7180d717cb7178a7174971709716c8,
        0x716887164871609715c97158a7154b7150d714ce714907145271415713d77139,
        0xa7135d71320712e4712a77126b7122f711f4711b87117d7114271107710cc710,
        0x92710587101e70fe470fab70f7170f3870eff70ec770e8e70e5670e1e70de670,
        0xdae70d7770d3f70d0870cd170c9a70c6470c2d70bf770bc170b8b70b5670b207,
        0x0aeb70ab670a8170a4c70a18709e3709af7097b7094770914708e0708ad7087a,
        0x7084770814707e1707af7077d7074a70719706e7706b5706847065270621705f,
        0x0705bf7058f7055e7052e704fd704cd7049e7046e7043e7040f703df703b0703,
        0x817035270324702f5702c7702997026a7023c7020f701e1701b3701867015970,
        0x12c700ff700d2700a5700797004c700206fff46ffc86ff9c6ff706ff456ff196,
        0xfeee6fec36fe986fe6d6fe426fe176fded6fdc26fd986fd6e6fd446fd1a6fcf0,
        0x6fcc66fc9d6fc736fc4a6fc216fbf86fbcf6fba66fb7e6fb556fb2d6fb046fad,
        0xc6fab46fa8c6fa646fa3c6fa156f9ed6f9c66f99f6f9786f9516f92a6f9036f8,
        0xdc6f8b66f88f6f8696f8426f81c6f7f66f7d06f7ab6f7856f75f6f73a6f7146f,
        0x6ef6f6ca6f6a56f6806f65b6f6366f6126f5ed6f5c96f5a56f5806f55c6f5386,
        0xf5146f4f16f4cd6f4a96f4866f4626f43f6f41c6f3f96f3d66f3b36f3906f36d,
        0x6f34b6f3286f3066f2e36f2c16f29f6f27d6f25b6f2396f2186f1f66f1d46f1b,
        0x36f1926f1706f14f6f12e6f10d6f0ec6f0cb6f0ab6f08a6f0696f0496f0296f0,
        0x086efe86efc86efa86ef886ef686ef486ef296ef096eeea6eeca6eeab6ee8c6e,
        0xe6d6ee4e6ee2f6ee106edf16edd26edb46ed956ed776ed586ed3a6ed1c6ecfe6,
        0xece06ecc26eca46ec866ec686ec4b6ec2d6ec106ebf26ebd56ebb86eb9a6eb7d,
        0x6eb606eb436eb276eb0a6eaed6ead16eab46ea986ea7b6ea5f6ea436ea276ea0,
        0xb6e9ef6e9d36e9b76e99b6e97f6e9646e9486e92d6e9116e8f66e8db6e8c06e8,
        0xa56e88a6e86f6e8546e8396e81e6e8046e7e96e7cf6e7b46e79a6e7806e7666e,
        0x74b6e7316e7176e6fd6e6e46e6ca6e6b06e6966e67d6e6636e64a6e6316e6176,
        0xe5fe6e5e56e5cc6e5b36e59a6e5816e5686e5506e5376e51e6e5066e4ed6e4d5,
        0x6e4bd6e4a46e48c6e4746e45c6e4446e42c6e4146e3fc6e3e56e3cd6e3b56e39,
        0xe6e3866e36f6e3586e3406e3296e3126e2fb6e2e46e2cd6e2b66e29f6e2896e2,
        0x726e25b6e2456e22e6e2186e2016e1eb6e1d56e1bf6e1a96e1926e17c6e1676e,
        0x1516e13b6e1256e10f6e0fa6e0e46e0cf6e0b96e0a46e08f6e0796e0646e04f6,
        0xe03a6e0256e0106dffb6dfe66dfd16dfbd6dfa86df946df7f6df6b6df566df42,
        0x6df2d6df196df056def16dedd6dec96deb56dea16de8d6de796de666de526de3,
        0xf6de2b6de186de046ddf16dddd6ddca6ddb76dda46dd916dd7e6dd6b6dd586dd,
        0x456dd326dd206dd0d6dcfa6dce86dcd56dcc36dcb06dc9e6dc8c6dc796dc676d,
        0xc556dc436dc316dc1f6dc0d6dbfb6dbea6dbd86dbc66dbb56dba36db926db806,
        0xdb6f6db5d6db4c6db3b6db2a6db196db086daf76dae66dad56dac46dab36daa2,
        0x6da926da816da706da606da4f6da3f6da2f6da1e6da0e6d9fe6d9ee6d9de6d9c,
        0xe6d9be6d9ae6d99e6d98e6d97e6d96e6d95f6d94f6d9406d9306d9216d9116d9,
        0x026d8f36d8e36d8d46d8c56d8b66d8a76d8986d8896d87a6d86b6d85c6d84e6d,
        0x83f6d8306d8226d8136d8056d7f66d7e86d7da6d7cb6d7bd6d7af6d7a16d7936,
        0xd7856d7776d7696d75b6d74d6d7406d7326d7246d7176d7096d6fc6d6ee6d6e1,
        0x6d6d36d6c66d6b96d6ac6d69f6d6916d6846d6776d66a6d65e6d6516d6446d63,
        0x76d62b6d61e6d6116d6056d5f86d5ec6d5e06d5d36d5c76d5bb6d5ae6d5a26d5,
        0x966d58a6d57e6d5726d5666d55b6d54f6d5436d5376d52c6d5206d5156d5096d,
        0x4fe6d4f26d4e76d4dc6d4d16d4c56d4ba6d4af6d4a46d4996d48e6d4836d4796,
        0xd46e6d4636d4586d44e6d4436d4396d42e6d4246d4196d40f6d4056d3fb6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a16d3976d38d6d3846d37a6d37,
        0x16d3676d35e6d3546d34b6d3426d3386d32f6d3266d31d6d3146d30b6d3026d2,
        0xf96d2f06d2e76d2df6d2d66d2cd6d2c56d2bc6d2b46d2ab6d2a36d29b6d2926d,
        0x28a6d2826d27a6d2726d26a6d2626d25a6d2526d24a6d2426d23b6d2336d22b6,
        0xd2246d21c6d2156d20d6d2066d1fe6d1f76d1f06d1e96d1e26d1db6d1d36d1cc,
        0x6d1c66d1bf6d1b86d1b16d1aa6d1a46d19d6d1966d1906d1896d1836d17d6d17,
        0x66d1706d16a6d1646d15e6d1586d1516d14c6d1466d1406d13a6d1346d12e6d1,
        0x296d1236d11e6d1186d1136d10d6d1086d1036d0fd6d0f86d0f36d0ee6d0e96d,
        0x0e46d0df6d0da6d0d56d0d16d0cc6d0c76d0c36d0be6d0b96d0b56d0b16d0ac6,
        0xd0a86d0a46d09f6d09b6d0976d0936d08f6d08b6d0876d0846d0806d07c6d078,
        0x6d0756d0716d06e6d06a6d0676d0636d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0236d0216d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0076d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfe78bf578be278bc778ba378b7678b4178b0378abe78a7078a1a789bd7895,
        0x9788ed7887b78803787847870078677785e878555784bd7842178381782dd782,
        0x367818c780df7803077f7d77ec977e1377d5c77ca377be877b2c77a70779b277,
        0x8f47783577776776b6775f77753777478773b8772f97723a7717b770bd76fff7,
        0x6f4276e8576dca76d0e76c5476b9a76ae176a2a76973768bc7680776753766a0,
        0x765ed7653c7648c763dd7632e76281761d57612a7608075fd775f3075e8975de,
        0x375d3f75c9b75bf975b5775ab775a1875979758dc75840757a57570b75672755,
        0xda75543754ad7541875384752f07525e751cd7513d750ae7502074f9274f0674,
        0xe7b74df074d6674cde74c5674bcf74b4974ac474a3f749bc74939748b7748367,
        0x47b674736746b87463a745bd74541744c57444a743d074357742df74267741f0,
        0x7417a741047408f7401b73fa773f3573ec373e5173de073d7073d0173c9273c2,
        0x473bb673b4973add73a7173a067399b73931738c87385f737f77379073729736,
        0xc27365c735f7735927352e734ca7346773404733a273341732e07327f7321f73,
        0x1bf7316073102730a37304672fe972f8c72f3072ed472e7972e1e72dc472d6a7,
        0x2d1072cb772c5f72c0672baf72b5772b0072aaa72a54729fe729a97295472900,
        0x728ac7285872805727b2727607270e726bc7266b7261a725c97257972529724d,
        0x97248a7243c723ed7239f7235172304722b77226a7221e721d2721867213b720,
        0xf0720a57205b7201171fc771f7d71f3471eeb71ea371e5b71e1371dcb71d8471,
        0xd3d71cf671cb071c6a71c2471bde71b9971b5471b0f71acb71a8771a43719ff7,
        0x19bc7197971936718f3718b17186f7182d717ec717ab7176a71729716e9716a8,
        0x7166871629715e9715aa7156b7152c714ee714af7147171433713f6713b87137,
        0xb7133e71302712c5712897124d71211711d67119a7115f71124710ea710af710,
        0x757103b7100170fc770f8e70f5570f1c70ee370eaa70e7270e3a70e0270dca70,
        0xd9270d5b70d2470ced70cb670c7f70c4970c1270bdc70ba670b7170b3b70b067,
        0x0ad070a9c70a6770a32709fe709c970995709617092e708fa708c77089370860,
        0x7082d707fb707c870796707647073170700706ce7069c7066b7063a70609705d,
        0x8705a7705767054670516704e5704b5704867045670426703f7703c870399703,
        0x6a7033b7030c702de702b0702817025370226701f8701ca7019d7016f7014270,
        0x115700e8700bc7008f70062700367000a6ffde6ffb26ff866ff5a6ff2f6ff046,
        0xfed86fead6fe826fe576fe2c6fe026fdd76fdad6fd836fd596fd2f6fd056fcdb,
        0x6fcb26fc886fc5f6fc366fc0c6fbe36fbbb6fb926fb696fb416fb186faf06fac,
        0x86faa06fa786fa506fa296fa016f9da6f9b26f98b6f9646f93d6f9166f8ef6f8,
        0xc96f8a26f87c6f8566f82f6f8096f7e36f7bd6f7986f7726f74d6f7276f7026f,
        0x6dd6f6b76f6926f66e6f6496f6246f6006f5db6f5b76f5926f56e6f54a6f5266,
        0xf5026f4df6f4bb6f4976f4746f4516f42d6f40a6f3e76f3c46f3a16f37f6f35c,
        0x6f3396f3176f2f56f2d26f2b06f28e6f26c6f24a6f2286f2076f1e56f1c46f1a,
        0x26f1816f1606f13f6f11d6f0fd6f0dc6f0bb6f09a6f07a6f0596f0396f0186ef,
        0xf86efd86efb86ef986ef786ef586ef396ef196eef96eeda6eebb6ee9b6ee7c6e,
        0xe5d6ee3e6ee1f6ee006ede26edc36eda46ed866ed676ed496ed2b6ed0d6ecef6,
        0xecd16ecb36ec956ec776ec596ec3c6ec1e6ec016ebe46ebc66eba96eb8c6eb6f,
        0x6eb526eb356eb186eafc6eadf6eac26eaa66ea896ea6d6ea516ea356ea196e9f,
        0xd6e9e16e9c56e9a96e98d6e9726e9566e93b6e91f6e9046e8e96e8cd6e8b26e8,
        0x976e87c6e8616e8476e82c6e8116e7f76e7dc6e7c26e7a76e78d6e7736e7586e,
        0x73e6e7246e70a6e6f06e6d76e6bd6e6a36e68a6e6706e6576e63d6e6246e60b6,
        0xe5f26e5d86e5bf6e5a66e58e6e5756e55c6e5436e52b6e5126e4fa6e4e16e4c9,
        0x6e4b06e4986e4806e4686e4506e4386e4206e4086e3f16e3d96e3c16e3aa6e39,
        0x26e37b6e3636e34c6e3356e31e6e3076e2ef6e2d96e2c26e2ab6e2946e27d6e2,
        0x676e2506e2396e2236e20d6e1f66e1e06e1ca6e1b46e19e6e1876e1726e15c6e,
        0x1466e1306e11a6e1056e0ef6e0da6e0c46e0af6e0996e0846e06f6e05a6e0446,
        0xe02f6e01a6e0066dff16dfdc6dfc76dfb26df9e6df896df756df606df4c6df38,
        0x6df236df0f6defb6dee76ded36debf6deab6de976de836de706de5c6de486de3,
        0x56de216de0e6ddfa6dde76ddd46ddc16ddad6dd9a6dd876dd746dd616dd4e6dd,
        0x3c6dd296dd166dd046dcf16dcde6dccc6dcba6dca76dc956dc836dc706dc5e6d,
        0xc4c6dc3a6dc286dc166dc046dbf36dbe16dbcf6dbbd6dbac6db9a6db896db776,
        0xdb666db556db446db326db216db106daff6daee6dadd6dacc6dabb6daab6da9a,
        0x6da896da796da686da586da476da376da266da166da066d9f66d9e66d9d66d9c,
        0x66d9b66d9a66d9966d9866d9766d9676d9576d9476d9386d9286d9196d9096d8,
        0xfa6d8eb6d8dc6d8cc6d8bd6d8ae6d89f6d8906d8816d8736d8646d8556d8466d,
        0x8386d8296d81a6d80c6d7fe6d7ef6d7e16d7d26d7c46d7b66d7a86d79a6d78c6,
        0xd77e6d7706d7626d7546d7466d7396d72b6d71d6d7106d7026d6f56d6e76d6da,
        0x6d6cd6d6bf6d6b26d6a56d6986d68b6d67e6d6716d6646d6576d64a6d63e6d63,
        0x16d6246d6186d60b6d5ff6d5f26d5e66d5d96d5cd6d5c16d5b56d5a86d59c6d5,
        0x906d5846d5786d56c6d5616d5556d5496d53d6d5326d5266d51a6d50f6d5046d,
        0x4f86d4ed6d4e16d4d66d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6d4736,
        0xd4686d45e6d4536d4486d43e6d4336d4296d41f6d4146d40a6d4006d3f56d3eb,
        0x6d3e16d3d76d3cd6d3c36d3b96d3af6d3a66d39c6d3926d3886d37f6d3756d36,
        0xc6d3626d3596d3506d3466d33d6d3346d32b6d3226d3186d30f6d3066d2fe6d2,
        0xf56d2ec6d2e36d2da6d2d26d2c96d2c16d2b86d2b06d2a76d29f6d2976d28e6d,
        0x2866d27e6d2766d26e6d2666d25e6d2566d24e6d2466d23e6d2376d22f6d2276,
        0xd2206d2186d2116d2096d2026d1fb6d1f46d1ec6d1e56d1de6d1d76d1d06d1c9,
        0x6d1c26d1bb6d1b46d1ae6d1a76d1a06d19a6d1936d18d6d1866d1806d17a6d17,
        0x36d16d6d1676d1616d15b6d1546d14f6d1496d1436d13d6d1376d1316d12c6d1,
        0x266d1206d11b6d1156d1106d10b6d1056d1006d0fb6d0f66d0f16d0eb6d0e66d,
        0x0e16d0dd6d0d86d0d36d0ce6d0c96d0c56d0c06d0bc6d0b76d0b36d0ae6d0aa6,
        0xd0a66d0a26d09d6d0996d0956d0916d08d6d0896d0856d0826d07e6d07a6d077,
        0x6d0736d06f6d06c6d0696d0656d0626d05f6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0246d0226d0216d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0116d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 195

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
        checkHeight grid (reachTick 148 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 195 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 195 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 195 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 195 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 195 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 195 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P195
