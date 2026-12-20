import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffa83fea83fcf83fa883f7883f3d83ef883eaa83e5283df283d8883d1,
        0x783c9e83c1e83b9783b0a83a77839df839418389f837f983750836a3835f2835,
        0x3f8348a833d38331a83260831a4830e88302b82f6d82eaf82df082d3282c7482,
        0xbb582af882a3b8297e828c2828078274c82693825da825238246c823b7823038,
        0x22508219e820ed8203e81f9081ee381e3781d8d81ce481c3d81b9781af281a4e,
        0x819ac8190b8186b817cd8173081694815f981560814c8814328139c813088127,
        0x5811e381153810c38103580fa880f1d80e9280e0880d8080cf980c7280bed80b,
        0x6980ae680a64809e380963808e480866807ea8076e806f380679805ff8058780,
        0x5108049a80424803b08033c802c980257801e68017680106800988002a7ffbd7,
        0xff507fee57fe7a7fe107fda77fd3e7fcd67fc6f7fc097fba37fb3e7fada7fa76,
        0x7fa137f9b17f94f7f8ee7f88e7f82e7f7cf7f7707f7137f6b57f6597f5fc7f5a,
        0x17f5467f4ec7f4927f4397f3e07f3887f3307f2d97f2827f22c7f1d77f1827f1,
        0x2d7f0d97f0867f0337efe07ef8e7ef3d7eeec7ee9b7ee4b7edfb7edac7ed5d7e,
        0xd0f7ecc17ec737ec267ebd97eb8d7eb417eaf67eaab7ea607ea167e9cc7e9837,
        0xe93a7e8f17e8a97e8617e81a7e7d37e78c7e7457e6ff7e6ba7e6747e6307e5eb,
        0x7e5a77e5637e51f7e4dc7e4997e4567e4147e3d27e3917e34f7e30e7e2ce7e28,
        0xd7e24d7e20e7e1ce7e18f7e1507e1127e0d37e0957e0587e01a7dfdd7dfa17df,
        0x647df287deec7deb07de757de397ddff7ddc47dd8a7dd4f7dd167dcdc7dca37d,
        0xc6a7dc317dbf87dbc07db887db507db187dae17daaa7da737da3c7da067d9cf7,
        0xd9997d9647d92e7d8f97d8c47d88f7d85a7d8267d7f27d7be7d78a7d7567d723,
        0x7d6f07d6bd7d68a7d6577d6257d5f37d5c17d58f7d55e7d52c7d4fb7d4ca7d49,
        0xa7d4697d4397d4087d3d87d3a97d3797d34a7d31a7d2eb7d2bc7d28e7d25f7d2,
        0x317d2027d1d47d1a77d1797d14b7d11e7d0f17d0c47d0977d06a7d03e7d0117c,
        0xfe57cfb97cf8d7cf627cf367cf0b7cee07ceb57ce8a7ce5f7ce347ce0a7cde07,
        0xcdb57cd8b7cd627cd387cd0e7cce57ccbc7cc937cc6a7cc417cc187cbf07cbc7,
        0x7cb9f7cb777cb4f7cb277caff7cad87cab07ca897ca627ca3b7ca147c9ed7c9c,
        0x67c9a07c97a7c9537c92d7c9077c8e17c8bc7c8967c8707c84b7c8267c8017c7,
        0xdc7c7b77c7927c76e7c7497c7257c7007c6dc7c6b87c6947c6717c64d7c6297c,
        0x6067c5e27c5bf7c59c7c5797c5567c5347c5117c4ee7c4cc7c4aa7c4877c4657,
        0xc4437c4217c4007c3de7c3bc7c39b7c3797c3587c3377c3167c2f57c2d47c2b3,
        0x7c2937c2727c2527c2317c2117c1f17c1d17c1b17c1917c1727c1527c1327c11,
        0x37c0f37c0d47c0b57c0967c0777c0587c0397c01b7bffc7bfde7bfbf7bfa17bf,
        0x837bf647bf467bf287bf0a7beed7becf7beb17be947be767be597be3c7be1f7b,
        0xe027bde57bdc87bdab7bd8e7bd717bd557bd387bd1c7bd007bce37bcc77bcab7,
        0xbc8f7bc737bc577bc3c7bc207bc047bbe97bbce7bbb27bb977bb7c7bb617bb46,
        0x7bb2b7bb107baf57bada7bac07baa57ba8b7ba707ba567ba3c7ba217ba077b9e,
        0xd7b9d37b9b97b9a07b9867b96c7b9537b9397b9207b9067b8ed7b8d47b8bb7b8,
        0xa27b8897b8707b8577b83e7b8257b80d7b7f47b7dc7b7c37b7ab7b7927b77a7b,
        0x7627b74a7b7327b71a7b7027b6ea7b6d27b6bb7b6a37b68c7b6747b65d7b6457,
        0xb62e7b6177b6007b5e87b5d17b5ba7b5a47b58d7b5767b55f7b5497b5327b51b,
        0x7b5057b4ef7b4d87b4c27b4ac7b4967b4807b46a7b4547b43e7b4287b4127b3f,
        0xc7b3e77b3d17b3bc7b3a67b3917b37b7b3667b3517b33c7b3267b3117b2fc7b2,
        0xe77b2d37b2be7b2a97b2947b2807b26b7b2577b2427b22e7b2197b2057b1f17b,
        0x1dd7b1c87b1b47b1a07b18c7b1787b1657b1517b13d7b1297b1167b1027b0ef7,
        0xb0db7b0c87b0b47b0a17b08e7b07b7b0687b0547b0417b02e7b01c7b0097aff6,
        0x7afe37afd07afbe7afab7af997af867af747af617af4f7af3d7af2a7af187af0,
        0x67aef47aee27aed07aebe7aeac7ae9a7ae897ae777ae657ae547ae427ae307ae,
        0x1f7ae0e7adfc7adeb7adda7adc87adb77ada67ad957ad847ad737ad627ad517a,
        0xd407ad2f7ad1f7ad0e7acfd7aced7acdc7accc7acbb7acab7ac9b7ac8a7ac7a7,
        0xac6a7ac5a7ac4a7ac3a7ac297ac1a7ac0a7abfa7abea7abda7abca7abbb7abab,
        0x7ab9b7ab8c7ab7c7ab6d7ab5e7ab4e7ab3f7ab307ab207ab117ab027aaf37aae,
        0x47aad57aac67aab77aaa87aa997aa8b7aa7c7aa6d7aa5e7aa507aa417aa337aa,
        0x247aa167aa087a9f97a9eb7a9dd7a9ce7a9c07a9b27a9a47a9967a9887a97a7a,
        0x96c7a95e7a9517a9437a9357a9277a91a7a90c7a8ff7a8f17a8e47a8d67a8c97,
        0xa8bc7a8ae7a8a17a8947a8877a87a7a86c7a85f7a8527a8457a8397a82c7a81f,
        0x7a8127a8057a7f97a7ec7a7df7a7d37a7c67a7ba7a7ad7a7a17a7947a7887a77,
        0xc7a7707a7637a7577a74b7a73f7a7337a7277a71b7a70f7a7037a6f77a6ec7a6,
        0xe07a6d47a6c87a6bd7a6b17a6a67a69a7a68f7a6837a6787a66d7a6617a6567a,
        0x64b7a6407a6347a6297a61e7a6137a6087a5fd7a5f27a5e77a5dd7a5d27a5c77,
        0xa5bc7a5b27a5a77a59c7a5927a5877a57d7a5727a5687a55e7a5537a5497a53f,
        0x7a5357a52b7a5207a5167a50c7a5027a4f87a4ee7a4e57a4db7a4d17a4c77a4b,
        0xd7a4b47a4aa7a4a07a4977a48d7a4847a47a7a4717a4687a45e7a4557a44c7a4,
        0x427a4397a4307a4277a41e7a4157a40c7a4037a3fa7a3f17a3e87a3df7a3d77a,
        0x3ce7a3c57a3bd7a3b47a3ab7a3a37a39a7a3927a38a7a3817a3797a3717a3687,
        0xa3607a3587a3507a3487a3407a3377a32f7a3287a3207a3187a3107a3087a300,
        0x7a2f97a2f17a2e97a2e27a2da7a2d37a2cb7a2c47a2bc7a2b57a2ad7a2a67a29,
        0xf7a2987a2907a2897a2827a27b7a2747a26d7a2667a25f7a2587a2517a24b7a2,
        0x447a23d7a2367a2307a2297a2227a21c7a2157a20f7a2087a2027a1fc7a1f57a,
        0x1ef7a1e97a1e37a1dd7a1d67a1d07a1ca7a1c47a1be7a1b87a1b27a1ad7a1a77,
        0xa1a17a19b7a1967a1907a18a7a1857a17f7a17a7a1747a16f7a1697a1647a15f,
        0x7a1597a1547a14f7a14a7a1457a1407a13a7a1357a1317a12c7a1277a1227a11,
        0xd7a1187a1137a10f7a10a7a1067a1017a0fc7a0f87a0f37a0ef7a0eb7a0e67a0,
        0xe27a0de7a0d97a0d57a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b17a,
        0x0ae7a0aa7a0a67a0a27a09f7a09b7a0987a0947a0917a08d7a08a7a0867a0837,
        0xa0807a07d7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05c,
        0x7a0597a0567a0537a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0327a0307a02e7a02c7a02a7a0297a0277a0257a0237a0,
        0x217a0207a01e7a01d7a01b7a0197a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83ffd83ff283fdc83fbb83f9083f5a83f1b83ed183e7e83e2283dbd83d4f83cd,
        0xa83c5e83bda83b5083ac083a2a8398f838f08384b837a4836f98364a83598834,
        0xe48342e83376832bd83201831458308982fcb82f0d82e4f82d9082cd282c1482,
        0xb5682a99829dc8291f82864827a9826ef826368257e824c7824118235c822a98,
        0x21f6821458209581fe681f3981e8d81de281d3881c9081be981b4481a9f819fc,
        0x8195b818ba8181b8177e816e181646815ac815148147d813e781352812be8122,
        0xc8119b8110b8107c80fee80f6280ed780e4d80dc480d3c80cb580c2f80bab80b,
        0x2780aa580a23809a380924808a580828807ab80730806b58063c805c38054b80,
        0x4d58045f803ea8037680302802908021e801ae8013e800cf800607fff37ff867,
        0xff1a7feaf7fe457fddb7fd727fd0a7fca37fc3c7fbd67fb707fb0c7faa87fa44,
        0x7f9e27f9807f91f7f8be7f85e7f7fe7f7a07f7417f6e47f6877f62a7f5cf7f57,
        0x37f5197f4bf7f4657f40c7f3b47f35c7f3047f2ae7f2577f2027f1ac7f1587f1,
        0x037f0b07f05c7f00a7efb77ef657ef147eec37ee737ee237edd37ed847ed367e,
        0xce87ec9a7ec4d7ec007ebb37eb677eb1c7ead07ea867ea3b7e9f17e9a87e95e7,
        0xe9167e8cd7e8857e83d7e7f67e7af7e7697e7227e6dd7e6977e6527e60d7e5c9,
        0x7e5857e5417e4fd7e4ba7e4787e4357e3f37e3b17e3707e32f7e2ee7e2ad7e26,
        0xd7e22d7e1ee7e1af7e1707e1317e0f37e0b47e0777e0397dffc7dfbf7df827df,
        0x467df0a7dece7de927de577de1c7dde17dda77dd6c7dd327dcf97dcbf7dc867d,
        0xc4d7dc147dbdc7dba47db6c7db347dafc7dac57da8e7da577da217d9ea7d9b47,
        0xd97e7d9497d9137d8de7d8a97d8747d8407d80c7d7d87d7a47d7707d73c7d709,
        0x7d6d67d6a37d6717d63e7d60c7d5da7d5a87d5767d5457d5147d4e37d4b27d48,
        0x17d4517d4207d3f07d3c07d3917d3617d3327d3037d2d47d2a57d2767d2487d2,
        0x197d1eb7d1bd7d1907d1627d1357d1077d0da7d0ad7d0817d0547d0287cffb7c,
        0xfcf7cfa37cf787cf4c7cf207cef57ceca7ce9f7ce747ce4a7ce1f7cdf57cdca7,
        0xcda07cd767cd4d7cd237ccfa7ccd07cca77cc7e7cc557cc2c7cc047cbdb7cbb3,
        0x7cb8b7cb637cb3b7cb137caeb7cac47ca9d7ca757ca4e7ca277ca007c9da7c9b,
        0x37c98d7c9667c9407c91a7c8f47c8ce7c8a97c8837c85e7c8387c8137c7ee7c7,
        0xc97c7a57c7807c75b7c7377c7137c6ee7c6ca7c6a67c6827c65f7c63b7c6187c,
        0x5f47c5d17c5ae7c58b7c5687c5457c5227c5007c4dd7c4bb7c4987c4767c4547,
        0xc4327c4107c3ef7c3cd7c3ac7c38a7c3697c3487c3267c3057c2e57c2c47c2a3,
        0x7c2837c2627c2427c2217c2017c1e17c1c17c1a17c1817c1627c1427c1237c10,
        0x37c0e47c0c57c0a67c0867c0687c0497c02a7c00b7bfed7bfce7bfb07bf927bf,
        0x737bf557bf377bf197befc7bede7bec07bea37be857be687be4a7be2d7be107b,
        0xdf37bdd67bdb97bd9c7bd807bd637bd477bd2a7bd0e7bcf27bcd57bcb97bc9d7,
        0xbc817bc657bc4a7bc2e7bc127bbf77bbdb7bbc07bba57bb897bb6e7bb537bb38,
        0x7bb1d7bb027bae87bacd7bab27ba987ba7d7ba637ba497ba2f7ba147b9fa7b9e,
        0x07b9c67b9ad7b9937b9797b95f7b9467b92c7b9137b8fa7b8e07b8c77b8ae7b8,
        0x957b87c7b8637b84a7b8327b8197b8007b7e87b7cf7b7b77b79f7b7867b76e7b,
        0x7567b73e7b7267b70e7b6f67b6de7b6c77b6af7b6977b6807b6687b6517b63a7,
        0xb6227b60b7b5f47b5dd7b5c67b5af7b5987b5817b56b7b5547b53d7b5277b510,
        0x7b4fa7b4e37b4cd7b4b77b4a17b48b7b4757b45f7b4497b4337b41d7b4077b3f,
        0x17b3dc7b3c67b3b17b39b7b3867b3717b35b7b3467b3317b31c7b3077b2f27b2,
        0xdd7b2c87b2b37b29f7b28a7b2757b2617b24c7b2387b2237b20f7b1fb7b1e77b,
        0x1d37b1be7b1aa7b1967b1827b16f7b15b7b1477b1337b1207b10c7b0f87b0e57,
        0xb0d27b0be7b0ab7b0987b0847b0717b05e7b04b7b0387b0257b0127afff7afec,
        0x7afda7afc77afb47afa27af8f7af7d7af6a7af587af467af337af217af0f7aef,
        0xd7aeeb7aed97aec77aeb57aea37ae917ae807ae6e7ae5c7ae4b7ae397ae287ae,
        0x167ae057adf37ade27add17adc07adaf7ad9d7ad8c7ad7b7ad6a7ad5a7ad497a,
        0xd387ad277ad167ad067acf57ace57acd47acc47acb37aca37ac927ac827ac727,
        0xac627ac527ac427ac317ac227ac127ac027abf27abe27abd27abc37abb37aba3,
        0x7ab947ab847ab757ab657ab567ab467ab377ab287ab197ab0a7aafa7aaeb7aad,
        0xc7aacd7aabe7aab07aaa17aa927aa837aa747aa667aa577aa497aa3a7aa2c7aa,
        0x1d7aa0f7aa007a9f27a9e47a9d67a9c77a9b97a9ab7a99d7a98f7a9817a9737a,
        0x9657a9587a94a7a93c7a92e7a9217a9137a9057a8f87a8ea7a8dd7a8d07a8c27,
        0xa8b57a8a87a89a7a88d7a8807a8737a8667a8597a84c7a83f7a8327a8257a818,
        0x7a80c7a7ff7a7f27a7e67a7d97a7cc7a7c07a7b37a7a77a79b7a78e7a7827a77,
        0x67a7697a75d7a7517a7457a7397a72d7a7217a7157a7097a6fd7a6f17a6e67a6,
        0xda7a6ce7a6c37a6b77a6ab7a6a07a6947a6897a67e7a6727a6677a65c7a6507a,
        0x6457a63a7a62f7a6247a6197a60e7a6037a5f87a5ed7a5e27a5d77a5cc7a5c27,
        0xa5b77a5ac7a5a27a5977a58d7a5827a5787a56d7a5637a5597a54e7a5447a53a,
        0x7a5307a5257a51b7a5117a5077a4fd7a4f37a4e97a4e07a4d67a4cc7a4c27a4b,
        0x97a4af7a4a57a49c7a4927a4897a47f7a4767a46c7a4637a45a7a4507a4477a4,
        0x3e7a4357a42c7a4227a4197a4107a4077a3fe7a3f67a3ed7a3e47a3db7a3d27a,
        0x3ca7a3c17a3b87a3b07a3a77a39f7a3967a38e7a3857a37d7a3757a36c7a3647,
        0xa35c7a3547a34c7a3447a33c7a3337a32c7a3247a31c7a3147a30c7a3047a2fc,
        0x7a2f57a2ed7a2e57a2de7a2d67a2cf7a2c77a2c07a2b87a2b17a2aa7a2a27a29,
        0xb7a2947a28d7a2867a27f7a2787a2707a2697a2637a25c7a2557a24e7a2477a2,
        0x407a23a7a2337a22c7a2267a21f7a2197a2127a20c7a2057a1ff7a1f97a1f27a,
        0x1ec7a1e67a1e07a1d97a1d37a1cd7a1c77a1c17a1bb7a1b57a1b07a1aa7a1a47,
        0xa19e7a1987a1937a18d7a1877a1827a17c7a1777a1717a16c7a1677a1617a15c,
        0x7a1577a1527a14c7a1477a1427a13d7a1387a1337a12e7a1297a1247a11f7a11,
        0xb7a1167a1117a10c7a1087a1037a0ff7a0fa7a0f67a0f17a0ed7a0e87a0e47a0,
        0xe07a0dc7a0d77a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0af7a,
        0x0ac7a0a87a0a47a0a17a09d7a0997a0967a0927a08f7a08b7a0887a0857a0817,
        0xa07e7a07b7a0787a0757a0727a06f7a06b7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04a7a0487a0467a0437a0417a03e7a03c7a03,
        0xa7a0387a0367a0337a0317a02f7a02d7a02b7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 240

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
        checkHeight grid (reachTick 200 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P240
