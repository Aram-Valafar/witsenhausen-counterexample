import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfc75bf175bde75bc475ba275b7a75b4975b1375ad575a9075a45759f,
        0x47599c7593f758db758737580475791757197569c7561b755967550c7547f753,
        0xee7535a752c2752287518b750eb7504a74fa674f0074e5874dae74d0374c5774,
        0xba974afb74a4b7499a748e97483774785746d27461f7456c744b874405743517,
        0x429d741ea741377408473fd173f1f73e6d73dbc73d0b73c5b73bab73afb73a4d,
        0x7399f738f27384573799736ee736447359a734f173449733a2732fc73256731b,
        0x27310e7306b72fc972f2872e8772de872d4972cab72c0f72b7372ad772a3d729,
        0xa47290c72874727dd72747726b27261e7258b724f972467723d672347722b872,
        0x2297219c721107208471ff971f6f71ee671e5d71dd671d4f71cc971c4371bbf7,
        0x1b3b71ab871a36719b471934718b471834717b671738716bb7163e715c271547,
        0x714cd71453713da71362712ea71273711fd71187711127109e7102a70fb770f4,
        0x570ed370e6170df170d8170d1170ca270c3470bc670b5970aed70a8170a15709,
        0xaa70940708d67086d708047079c70734706cd70667706017059b70536704d170,
        0x46d7040a703a770344702e2702807021f701be7015e700fe7009f700406ffe26,
        0xff846ff266fec96fe6d6fe116fdb56fd5a6fcff6fca46fc4a6fbf06fb976fb3e,
        0x6fae66fa8e6fa366f9df6f9886f9326f8dc6f8866f8316f7dc6f7876f7336f6d,
        0xf6f68c6f6396f5e66f5946f5416f4f06f49e6f44e6f3fd6f3ad6f35d6f30d6f2,
        0xbe6f26f6f2206f1d26f1846f1366f0e96f09c6f04f6f0036efb76ef6b6ef206e,
        0xed56ee8a6ee3f6edf56edab6ed616ed186eccf6ec866ec3e6ebf56ebae6eb666,
        0xeb1f6ead76ea916ea4a6ea046e9be6e9786e9336e8ed6e8a96e8646e81f6e7db,
        0x6e7976e7546e7106e6cd6e68a6e6486e6056e5c36e5816e5406e4fe6e4bd6e47,
        0xc6e43b6e3fb6e3bb6e37b6e33b6e2fb6e2bc6e27d6e23e6e2006e1c16e1836e1,
        0x456e1076e0ca6e08c6e04f6e0126dfd66df996df5d6df216dee56dea96de6e6d,
        0xe336ddf86ddbd6dd826dd486dd0e6dcd46dc9a6dc606dc276dbee6dbb56db7c6,
        0xdb436db0b6dad26da9a6da626da2b6d9f36d9bc6d9846d94d6d9176d8e06d8aa,
        0x6d8736d83d6d8076d7d16d79c6d7666d7316d6fc6d6c76d6936d65e6d62a6d5f,
        0x56d5c16d58d6d55a6d5266d4f36d4c06d48c6d45a6d4276d3f46d3c26d38f6d3,
        0x5d6d32b6d2fa6d2c86d2966d2656d2346d2036d1d26d1a16d1716d1406d1106d,
        0x0e06d0b06d0806d0506d0216cff16cfc26cf936cf646cf356cf066ced86cea96,
        0xce7b6ce4d6ce1f6cdf16cdc36cd966cd686cd3b6cd0e6cce16ccb46cc876cc5a,
        0x6cc2e6cc016cbd56cba96cb7d6cb516cb256cafa6cace6caa36ca776ca4c6ca2,
        0x16c9f76c9cc6c9a16c9776c94c6c9226c8f86c8ce6c8a46c87a6c8516c8276c7,
        0xfe6c7d46c7ab6c7826c7596c7306c7086c6df6c6b76c68e6c6666c63e6c6166c,
        0x5ee6c5c66c59f6c5776c54f6c5286c5016c4da6c4b36c48c6c4656c43e6c4186,
        0xc3f16c3cb6c3a56c37f6c3596c3336c30d6c2e76c2c16c29c6c2776c2516c22c,
        0x6c2076c1e26c1bd6c1986c1746c14f6c12a6c1066c0e26c0be6c0996c0756c05,
        0x26c02e6c00a6bfe76bfc36bfa06bf7c6bf596bf366bf136bef06becd6beab6be,
        0x886be656be436be216bdfe6bddc6bdba6bd986bd766bd546bd336bd116bcf06b,
        0xcce6bcad6bc8c6bc6a6bc496bc286bc076bbe76bbc66bba56bb856bb646bb446,
        0xbb246bb046bae36bac36baa46ba846ba646ba446ba256ba056b9e66b9c66b9a7,
        0x6b9886b9696b94a6b92b6b90c6b8ee6b8cf6b8b06b8926b8736b8556b8376b81,
        0x96b7fb6b7dd6b7bf6b7a16b7836b7656b7486b72a6b70d6b6f06b6d26b6b56b6,
        0x986b67b6b65e6b6416b6246b6086b5eb6b5ce6b5b26b5956b5796b55d6b5416b,
        0x5256b5086b4ed6b4d16b4b56b4996b47d6b4626b4466b42b6b4106b3f46b3d96,
        0xb3be6b3a36b3886b36d6b3526b3376b31d6b3026b2e86b2cd6b2b36b2986b27e,
        0x6b2646b24a6b2306b2166b1fc6b1e26b1c86b1af6b1956b17b6b1626b1486b12,
        0xf6b1166b0fd6b0e46b0ca6b0b16b0996b0806b0676b04e6b0366b01d6b0046af,
        0xec6afd46afbb6afa36af8b6af736af5b6af436af2b6af136aefb6aee46aecc6a,
        0xeb46ae9d6ae856ae6e6ae576ae406ae286ae116adfa6ade36adcc6adb66ad9f6,
        0xad886ad716ad5b6ad446ad2e6ad176ad016aceb6acd56acbe6aca86ac926ac7c,
        0x6ac676ac516ac3b6ac256ac106abfa6abe56abcf6abba6aba46ab8f6ab7a6ab6,
        0x56ab506ab3b6ab266ab116aafc6aae76aad36aabe6aaa96aa956aa806aa6c6aa,
        0x586aa446aa2f6aa1b6aa076a9f36a9df6a9cb6a9b76a9a46a9906a97c6a9696a,
        0x9556a9416a92e6a91b6a9076a8f46a8e16a8ce6a8bb6a8a86a8956a8826a86f6,
        0xa85c6a84a6a8376a8246a8126a7ff6a7ed6a7db6a7c86a7b66a7a46a7926a780,
        0x6a76e6a75c6a74a6a7386a7266a7146a7036a6f16a6df6a6ce6a6bd6a6ab6a69,
        0xa6a6896a6776a6666a6556a6446a6336a6226a6116a6006a5f06a5df6a5ce6a5,
        0xbe6a5ad6a59d6a58c6a57c6a56c6a55b6a54b6a53b6a52b6a51b6a50b6a4fb6a,
        0x4eb6a4db6a4cc6a4bc6a4ac6a49d6a48d6a47e6a46e6a45f6a4506a4406a4316,
        0xa4226a4136a4046a3f56a3e66a3d76a3c86a3ba6a3ab6a39c6a38e6a37f6a371,
        0x6a3626a3546a3466a3376a3296a31b6a30d6a2ff6a2f16a2e36a2d56a2c76a2b,
        0xa6a2ac6a29e6a2916a2836a2766a2686a25b6a24d6a2406a2336a2266a2196a2,
        0x0c6a1ff6a1f26a1e56a1d86a1cb6a1be6a1b26a1a56a1996a18c6a1806a1736a,
        0x1676a15a6a14e6a1426a1366a12a6a11e6a1126a1066a0fa6a0ee6a0e26a0d76,
        0xa0cb6a0bf6a0b46a0a86a09d6a0926a0866a07b6a0706a0656a0596a04e6a043,
        0x6a0386a02d6a0236a0186a00d6a00269ff869fed69fe369fd869fce69fc369fb,
        0x969faf69fa569f9a69f9069f8669f7c69f7269f6869f5f69f5569f4b69f4169f,
        0x3869f2e69f2569f1b69f1269f0969eff69ef669eed69ee469edb69ed269ec969,
        0xec069eb769eae69ea569e9d69e9469e8b69e8369e7a69e7269e6a69e6169e596,
        0x9e5169e4969e4169e3969e3169e2969e2169e1969e1169e0969e0269dfa69df3,
        0x69deb69de469ddc69dd569dce69dc669dbf69db869db169daa69da369d9c69d9,
        0x569d8f69d8869d8169d7a69d7469d6d69d6769d6169d5a69d5469d4e69d4769d,
        0x4169d3b69d3569d2f69d2969d2469d1e69d1869d1269d0d69d0769d0269cfc69,
        0xcf769cf169cec69ce769ce269cdd69cd869cd369cce69cc969cc469cbf69cba6,
        0x9cb669cb169cad69ca869ca469c9f69c9b69c9769c9369c8e69c8a69c8669c82,
        0x69c7e69c7b69c7769c7369c6f69c6c69c6869c6569c6169c5e69c5a69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3c69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bfe75bf775be775bd175bb375b8e75b6175b2e75af475ab375a6b75a1c759c,
        0x87596e7590d758a77583b757cb75755756da7565b755d875551754c575436753,
        0xa37530e75275751d97513b7509a74ff774f5274eac74e0374d5874cad74c0074,
        0xb5274aa2749f27494174890747de7472b74678745c5745117445e743aa742f77,
        0x424374190740dd7402a73f7873ec673e1473d6373cb273c0273b5373aa4739f5,
        0x739487389b737ef7374373698735ef735457349d733f57334f732a9732047315,
        0xf730bc7301a72f7872ed772e3772d9872cfa72c5d72bc072b2572a8a729f0729,
        0x58728c07282872792726fd72668725d472542724b07241f7238e722ff7227072,
        0x1e372156720ca7203e71fb471f2a71ea171e1971d9271d0c71c8671c0171b7d7,
        0x1af971a77719f571974718f371874717f571777716f97167c71600715857150a,
        0x71490714177139e71326712af71238711c27114d710d87106470ff170f7e70f0,
        0xb70e9a70e2970db970d4970cda70c6b70bfd70b9070b2370ab670a4b709df709,
        0x757090b708a170838707d070768707017069a70633705ce70568705037049f70,
        0x43b703d87037570313702b170250701ef7018e7012e700cf70070700116ffb36,
        0xff556fef86fe9b6fe3f6fde36fd876fd2c6fcd16fc776fc1d6fbc46fb6b6fb12,
        0x6faba6fa626fa0b6f9b46f95d6f9076f8b16f85b6f8066f7b16f75d6f7096f6b,
        0x56f6626f60f6f5bd6f56a6f5196f4c76f4766f4256f3d56f3856f3356f2e56f2,
        0x966f2476f1f96f1ab6f15d6f1106f0c26f0766f0296efdd6ef916ef456eefa6e,
        0xeaf6ee646ee1a6edd06ed866ed3d6ecf36ecaa6ec626ec196ebd16eb8a6eb426,
        0xeafb6eab46ea6d6ea276e9e16e99b6e9556e9106e8cb6e8866e8426e7fd6e7b9,
        0x6e7766e7326e6ef6e6ac6e6696e6276e5e46e5a26e5606e51f6e4de6e49d6e45,
        0xc6e41b6e3db6e39b6e35b6e31b6e2dc6e29d6e25e6e21f6e1e06e1a26e1646e1,
        0x266e0e86e0ab6e06e6e0316dff46dfb76df7b6df3f6df036dec76de8c6de506d,
        0xe156ddda6dda06dd656dd2b6dcf16dcb76dc7d6dc446dc0a6dbd16db986db5f6,
        0xdb276daee6dab66da7e6da466da0f6d9d76d9a06d9696d9326d8fb6d8c56d88e,
        0x6d8586d8226d7ec6d7b76d7816d74c6d7176d6e26d6ad6d6786d6446d60f6d5d,
        0xb6d5a76d5746d5406d50c6d4d96d4a66d4736d4406d40d6d3db6d3a96d3766d3,
        0x446d3126d2e16d2af6d27e6d24c6d21b6d1ea6d1ba6d1896d1586d1286d0f86d,
        0x0c86d0986d0686d0386d0096cfda6cfaa6cf7b6cf4c6cf1e6ceef6cec06ce926,
        0xce646ce366ce086cdda6cdac6cd7f6cd516cd246ccf76ccca6cc9d6cc716cc44,
        0x6cc176cbeb6cbbf6cb936cb676cb3b6cb0f6cae46cab86ca8d6ca626ca376ca0,
        0xc6c9e16c9b66c98c6c9616c9376c90d6c8e36c8b96c88f6c8656c83c6c8126c7,
        0xe96c7c06c7976c76e6c7456c71c6c6f36c6cb6c6a26c67a6c6526c62a6c6026c,
        0x5da6c5b26c58b6c5636c53c6c5156c4ed6c4c66c49f6c4786c4526c42b6c4056,
        0xc3de6c3b86c3926c36c6c3466c3206c2fa6c2d46c2af6c2896c2646c23f6c219,
        0x6c1f46c1cf6c1ab6c1866c1616c13d6c1186c0f46c0d06c0ac6c0876c0646c04,
        0x06c01c6bff86bfd56bfb16bf8e6bf6b6bf486bf246bf026bedf6bebc6be996be,
        0x776be546be326be0f6bded6bdcb6bda96bd876bd656bd446bd226bd006bcdf6b,
        0xcbd6bc9c6bc7b6bc5a6bc396bc186bbf76bbd66bbb66bb956bb756bb546bb346,
        0xbb146baf36bad36bab36ba946ba746ba546ba346ba156b9f56b9d66b9b76b998,
        0x6b9796b9596b93b6b91c6b8fd6b8de6b8c06b8a16b8836b8646b8466b8286b80,
        0xa6b7ec6b7ce6b7b06b7926b7746b7576b7396b71c6b6fe6b6e16b6c46b6a76b6,
        0x896b66c6b6506b6336b6166b5f96b5dd6b5c06b5a46b5876b56b6b54f6b5336b,
        0x5176b4fb6b4df6b4c36b4a76b48b6b4706b4546b4396b41d6b4026b3e76b3cc6,
        0xb3b06b3956b37a6b3606b3456b32a6b30f6b2f56b2da6b2c06b2a56b28b6b271,
        0x6b2576b23d6b2236b2096b1ef6b1d56b1bb6b1a26b1886b16f6b1556b13c6b12,
        0x26b1096b0f06b0d76b0be6b0a56b08c6b0736b05b6b0426b0296b0116aff86af,
        0xe06afc76afaf6af976af7f6af676af4f6af376af1f6af076aeef6aed86aec06a,
        0xea96ae916ae7a6ae626ae4b6ae346ae1d6ae066adef6add86adc16adaa6ad936,
        0xad7d6ad666ad506ad396ad236ad0c6acf66ace06acca6acb36ac9d6ac876ac71,
        0x6ac5c6ac466ac306ac1a6ac056abef6abda6abc46abaf6ab9a6ab856ab6f6ab5,
        0xa6ab456ab306ab1b6ab076aaf26aadd6aac86aab46aa9f6aa8b6aa766aa626aa,
        0x4e6aa396aa256aa116a9fd6a9e96a9d56a9c16a9ad6a99a6a9866a9726a95f6a,
        0x94b6a9386a9246a9116a8fe6a8eb6a8d76a8c46a8b16a89e6a88b6a8786a8666,
        0xa8536a8406a82e6a81b6a8096a7f66a7e46a7d16a7bf6a7ad6a79b6a7896a777,
        0x6a7656a7536a7416a72f6a71d6a70b6a6fa6a6e86a6d76a6c56a6b46a6a26a69,
        0x16a6806a66f6a65e6a64d6a63c6a62b6a61a6a6096a5f86a5e76a5d76a5c66a5,
        0xb66a5a56a5956a5846a5746a5646a5536a5436a5336a5236a5136a5036a4f36a,
        0x4e36a4d46a4c46a4b46a4a56a4956a4866a4766a4676a4576a4486a4396a42a6,
        0xa41b6a40c6a3fd6a3ee6a3df6a3d06a3c16a3b26a3a46a3956a3876a3786a36a,
        0x6a35b6a34d6a33f6a3306a3226a3146a3066a2f86a2ea6a2dc6a2ce6a2c06a2b,
        0x36a2a56a2976a28a6a27c6a26f6a2616a2546a2476a23a6a22c6a21f6a2126a2,
        0x056a1f86a1eb6a1de6a1d26a1c56a1b86a1ab6a19f6a1926a1866a1796a16d6a,
        0x1616a1546a1486a13c6a1306a1246a1186a10c6a1006a0f46a0e86a0dd6a0d16,
        0xa0c56a0ba6a0ae6a0a36a0976a08c6a0816a0756a06a6a05f6a0546a0496a03e,
        0x6a0336a0286a01d6a0126a00869ffd69ff269fe869fdd69fd369fc969fbe69fb,
        0x469faa69fa069f9569f8b69f8169f7769f6d69f6469f5a69f5069f4669f3d69f,
        0x3369f2a69f2069f1769f0d69f0469efb69ef169ee869edf69ed669ecd69ec469,
        0xebb69eb369eaa69ea169e9869e9069e8769e7f69e7669e6e69e6569e5d69e556,
        0x9e4d69e4569e3d69e3569e2d69e2569e1d69e1569e0d69e0669dfe69df669def,
        0x69de769de069dd969dd169dca69dc369dbc69db569dad69da769da069d9969d9,
        0x269d8b69d8469d7e69d7769d7169d6a69d6469d5d69d5769d5169d4b69d4469d,
        0x3e69d3869d3269d2c69d2669d2169d1b69d1569d1069d0a69d0469cff69cfa69,
        0xcf469cef69cea69ce469cdf69cda69cd569cd069ccb69cc669cc269cbd69cb86,
        0x9cb469caf69caa69ca669ca269c9d69c9969c9569c9169c8c69c8869c8469c80,
        0x69c7d69c7969c7569c7169c6e69c6a69c6669c6369c6069c5c69c5969c5669c5,
        0x269c4f69c4c69c4969c4669c4369c4169c3e69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 183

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
        checkHeight grid (reachTick 135 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 183 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 183 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 183 :=
    (Slice.join 138687
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 183 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 183 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 183 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P183
