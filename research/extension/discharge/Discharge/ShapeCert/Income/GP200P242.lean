import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847f9847e2847bd8478a84748846fa8469d84635845c184541844b78442,
        0x384386842e0842328417e840c38400383f3d83e7383da583cd483c0083b2983a,
        0x50839778389b837bf836e183604835278344a8336d83291831b5830db8300182,
        0xf2982e5282d7c82ca782bd482b0382a338296582899827ce827058263e825788,
        0x24b4823f28233282274821b7820fc8204381f8c81ed681e2381d7181cc081c12,
        0x81b6581ab981a1081968818c18181c81779816d78163781599814fb81460813c,
        0x58132d81295811ff8116b810d78104580fb580f2580e9880e0b80d7f80cf580c,
        0x6c80be480b5d80ad880a53809d08094e808cd8084d807ce80750806d38065880,
        0x5dd80563804ea80472803fb80385803108029c80229801b780145800d5800657,
        0xfff67ff887ff1a7feae7fe427fdd87fd6d7fd047fc9c7fc347fbcd7fb667fb01,
        0x7fa9c7fa387f9d47f9717f90f7f8ad7f84d7f7ec7f78d7f72e7f6d07f6727f61,
        0x57f5b87f55d7f5017f4a77f44c7f3f37f39a7f3427f2ea7f2927f23c7f1e57f1,
        0x907f13b7f0e67f0927f03e7efeb7ef987ef467eef47eea37ee527ee027edb27e,
        0xd637ed147ecc67ec787ec2a7ebdd7eb907eb447eaf87eaad7ea627ea177e9cd7,
        0xe9837e93a7e8f17e8a87e8607e8187e7d07e7897e7437e6fc7e6b67e6717e62b,
        0x7e5e77e5a27e55e7e51a7e4d67e4937e4507e40e7e3cc7e38a7e3487e3077e2c,
        0x67e2867e2457e2057e1c67e1867e1477e1097e0ca7e08c7e04e7e0117dfd37df,
        0x967df5a7df1d7dee17dea57de6a7de2e7ddf37ddb87dd7e7dd447dd0a7dcd07d,
        0xc967dc5d7dc247dbeb7dbb37db7b7db437db0b7dad37da9c7da657da2e7d9f87,
        0xd9c27d98b7d9567d9207d8eb7d8b57d8807d84c7d8177d7e37d7af7d77b7d747,
        0x7d7147d6e17d6ae7d67b7d6487d6167d5e37d5b17d5807d54e7d51d7d4eb7d4b,
        0xa7d48a7d4597d4297d3f87d3c87d3987d3697d3397d30a7d2db7d2ac7d27d7d2,
        0x4e7d2207d1f27d1c47d1967d1687d13a7d10d7d0e07d0b37d0867d0597d02d7d,
        0x0007cfd47cfa87cf7c7cf507cf257cefa7cece7cea37ce787ce4d7ce237cdf87,
        0xcdce7cda47cd7a7cd507cd267ccfd7ccd37ccaa7cc817cc587cc2f7cc067cbde,
        0x7cbb57cb8d7cb657cb3d7cb157caed7cac67ca9e7ca777ca507ca297ca027c9d,
        0xb7c9b57c98e7c9687c9417c91b7c8f57c8cf7c8aa7c8847c85f7c8397c8147c7,
        0xef7c7ca7c7a57c7807c75c7c7377c7137c6ef7c6ca7c6a67c6827c65f7c63b7c,
        0x6177c5f47c5d17c5ad7c58a7c5677c5447c5227c4ff7c4dc7c4ba7c4987c4757,
        0xc4537c4317c40f7c3ee7c3cc7c3aa7c3897c3687c3467c3257c3047c2e37c2c2,
        0x7c2a27c2817c2617c2407c2207c2007c1df7c1bf7c19f7c1807c1607c1407c12,
        0x17c1017c0e27c0c37c0a47c0847c0657c0477c0287c0097bfeb7bfcc7bfae7bf,
        0x8f7bf717bf537bf357bf177bef97bedb7bebe7bea07be837be657be487be2b7b,
        0xe0d7bdf07bdd37bdb67bd9a7bd7d7bd607bd447bd277bd0b7bcef7bcd27bcb67,
        0xbc9a7bc7e7bc627bc467bc2b7bc0f7bbf47bbd87bbbd7bba17bb867bb6b7bb50,
        0x7bb357bb1a7baff7bae47baca7baaf7ba947ba7a7ba607ba457ba2b7ba117b9f,
        0x77b9dd7b9c37b9a97b98f7b9757b95c7b9427b9297b90f7b8f67b8dd7b8c47b8,
        0xaa7b8917b8787b85f7b8477b82e7b8157b7fd7b7e47b7cb7b7b37b79b7b7827b,
        0x76a7b7527b73a7b7227b70a7b6f27b6da7b6c37b6ab7b6937b67c7b6647b64d7,
        0xb6367b61e7b6077b5f07b5d97b5c27b5ab7b5947b57d7b5667b5507b5397b523,
        0x7b50c7b4f67b4df7b4c97b4b37b49c7b4867b4707b45a7b4447b42e7b4197b40,
        0x37b3ed7b3d87b3c27b3ac7b3977b3827b36c7b3577b3427b32d7b3187b3037b2,
        0xee7b2d97b2c47b2af7b29a7b2867b2717b25c7b2487b2337b21f7b20b7b1f67b,
        0x1e27b1ce7b1ba7b1a67b1927b17e7b16a7b1567b1427b12f7b11b7b1087b0f47,
        0xb0e07b0cd7b0ba7b0a67b0937b0807b06d7b05a7b0467b0337b0217b00e7affb,
        0x7afe87afd57afc37afb07af9d7af8b7af787af667af547af417af2f7af1d7af0,
        0xb7aef87aee67aed47aec27aeb17ae9f7ae8d7ae7b7ae697ae587ae467ae357ae,
        0x237ae127ae007adef7adde7adcc7adbb7adaa7ad997ad887ad777ad667ad557a,
        0xd447ad337ad237ad127ad017acf17ace07acd07acbf7acaf7ac9e7ac8e7ac7e7,
        0xac6d7ac5d7ac4d7ac3d7ac2d7ac1d7ac0d7abfd7abed7abdd7abce7abbe7abae,
        0x7ab9f7ab8f7ab807ab707ab617ab517ab427ab337ab237ab147ab057aaf67aae,
        0x77aad87aac97aaba7aaab7aa9c7aa8d7aa7f7aa707aa617aa537aa447aa367aa,
        0x277aa197aa0a7a9fc7a9ee7a9df7a9d17a9c37a9b57a9a77a9997a98b7a97d7a,
        0x96f7a9617a9537a9457a9387a92a7a91c7a90f7a9017a8f47a8e67a8d97a8cb7,
        0xa8be7a8b17a8a37a8967a8897a87c7a86f7a8627a8557a8487a83b7a82e7a821,
        0x7a8147a8077a7fb7a7ee7a7e17a7d57a7c87a7bc7a7af7a7a37a7967a78a7a77,
        0xe7a7727a7657a7597a74d7a7417a7357a7297a71d7a7117a7057a6f97a6ed7a6,
        0xe27a6d67a6ca7a6bf7a6b37a6a77a69c7a6907a6857a67a7a66e7a6637a6587a,
        0x64c7a6417a6367a62b7a6207a6157a60a7a5ff7a5f47a5e97a5de7a5d37a5c97,
        0xa5be7a5b37a5a87a59e7a5937a5897a57e7a5747a5697a55f7a5557a54a7a540,
        0x7a5367a52c7a5227a5187a50e7a5047a4fa7a4f07a4e67a4dc7a4d27a4c87a4b,
        0xf7a4b57a4ab7a4a27a4987a48e7a4857a47b7a4727a4697a45f7a4567a44d7a4,
        0x437a43a7a4317a4287a41f7a4167a40d7a4047a3fb7a3f27a3e97a3e07a3d87a,
        0x3cf7a3c67a3be7a3b57a3ac7a3a47a39b7a3937a38a7a3827a37a7a3717a3697,
        0xa3617a3597a3517a3487a3407a3387a3307a3287a3207a3187a3117a3097a301,
        0x7a2f97a2f27a2ea7a2e27a2db7a2d37a2cc7a2c47a2bd7a2b57a2ae7a2a77a29,
        0xf7a2987a2917a28a7a2837a27c7a2757a26e7a2677a2607a2597a2527a24b7a2,
        0x447a23e7a2377a2307a22a7a2237a21c7a2167a20f7a2097a2037a1fc7a1f67a,
        0x1f07a1e97a1e37a1dd7a1d77a1d17a1cb7a1c57a1bf7a1b97a1b37a1ad7a1a77,
        0xa1a17a19c7a1967a1907a18b7a1857a17f7a17a7a1747a16f7a16a7a1647a15f,
        0x7a15a7a1547a14f7a14a7a1457a1407a13b7a1367a1317a12c7a1277a1227a11,
        0xd7a1187a1147a10f7a10a7a1067a1017a0fd7a0f87a0f47a0ef7a0eb7a0e67a0,
        0xe27a0de7a0da7a0d57a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b17a,
        0x0ae7a0aa7a0a67a0a37a09f7a09b7a0987a0947a0917a08d7a08a7a0877a0837,
        0xa0807a07d7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0327a0307a02e7a02c7a02a7a0297a0277a0257a0237a0,
        0x217a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fc847ed847d0847a38476984721846cc84669845fb84581844fc8446d843d,
        0x48433384289841d8841208406283fa083ed783e0b83d3c83c6983b9483abc839,
        0xe3839088382c8374f8367283594834b7833da832fe83222831478306d82f9482,
        0xebc82de682d1182c3d82b6b82a9b829cc828fe8283382769826a1825da825158,
        0x245382392822d282215821598209f81fe781f3181e7c81dc981d1881c6881bbb,
        0x81b0e81a64819bb819148186e817ca8172881687815e78154a814ad814128137,
        0x9812e08124a811b5811218108e80ffd80f6d80ede80e5180dc580d3a80cb080c,
        0x2880ba080b1a80a9580a118098f8090d8088d8080d8078f80712806958061a80,
        0x5a080526804ae80437803c08034b802d680262801f08017e8010d8009c8002d7,
        0xffbf7ff517fee47fe787fe0d7fda27fd397fcd07fc677fc007fb997fb337face,
        0x7fa697fa067f9a27f9407f8de7f87d7f81c7f7bc7f75d7f6ff7f6a17f6437f5e,
        0x67f58a7f52f7f4d47f4797f4207f3c67f36e7f3167f2be7f2677f2107f1ba7f1,
        0x657f1107f0bc7f0687f0147efc17ef6f7ef1d7eecc7ee7b7ee2a7edda7ed8a7e,
        0xd3b7eced7ec9f7ec517ec037ebb67eb6a7eb1e7ead27ea877ea3c7e9f27e9a87,
        0xe95e7e9157e8cc7e8847e83c7e7f47e7ad7e7667e71f7e6d97e6937e64e7e609,
        0x7e5c47e5807e53c7e4f87e4b57e4727e42f7e3ed7e3ab7e3697e3287e2e77e2a,
        0x67e2657e2257e1e57e1a67e1677e1287e0e97e0ab7e06d7e02f7dff27dfb57df,
        0x787df3b7deff7dec37de877de4c7de117ddd67dd9b7dd617dd277dced7dcb37d,
        0xc7a7dc417dc087dbcf7db977db5f7db277daef7dab87da817da4a7da137d9dd7,
        0xd9a67d9707d93b7d9057d8d07d89b7d8667d8317d7fd7d7c97d7957d7617d72d,
        0x7d6fa7d6c77d6947d6617d62f7d5fd7d5ca7d5997d5677d5357d5047d4d37d4a,
        0x27d4717d4417d4107d3e07d3b07d3807d3517d3217d2f27d2c37d2947d2667d2,
        0x377d2097d1db7d1ad7d17f7d1517d1247d0f67d0c97d09c7d0707d0437d0167c,
        0xfea7cfbe7cf927cf667cf3b7cf0f7cee47ceb97ce8e7ce637ce387ce0e7cde37,
        0xcdb97cd8f7cd657cd3b7cd117cce87ccbf7cc957cc6c7cc437cc1b7cbf27cbca,
        0x7cba17cb797cb517cb297cb017cada7cab27ca8b7ca637ca3c7ca157c9ef7c9c,
        0x87c9a17c97b7c9557c92e7c9087c8e27c8bd7c8977c8717c84c7c8277c8017c7,
        0xdc7c7b77c7937c76e7c7497c7257c7017c6dc7c6b87c6947c6707c64d7c6297c,
        0x6067c5e27c5bf7c59c7c5797c5567c5337c5107c4ee7c4cb7c4a97c4877c4647,
        0xc4427c4207c3ff7c3dd7c3bb7c39a7c3787c3577c3367c3157c2f47c2d37c2b2,
        0x7c2917c2717c2507c2307c2107c1ef7c1cf7c1af7c1907c1707c1507c1307c11,
        0x17c0f27c0d27c0b37c0947c0757c0567c0377c0187bffa7bfdb7bfbd7bf9e7bf,
        0x807bf627bf447bf267bf087beea7becc7beaf7be917be747be567be397be1c7b,
        0xdff7bde27bdc57bda87bd8b7bd6f7bd527bd357bd197bcfd7bce07bcc47bca87,
        0xbc8c7bc707bc547bc397bc1d7bc017bbe67bbca7bbaf7bb947bb797bb5d7bb42,
        0x7bb277bb0c7baf27bad77babc7baa27ba877ba6d7ba527ba387ba1e7ba047b9e,
        0xa7b9d07b9b67b99c7b9827b9697b94f7b9367b91c7b9037b8e97b8d07b8b77b8,
        0x9e7b8857b86c7b8537b83a7b8217b8097b7f07b7d87b7bf7b7a77b78f7b7767b,
        0x75e7b7467b72e7b7167b6fe7b6e67b6ce7b6b77b69f7b6887b6707b6597b6417,
        0xb62a7b6137b5fb7b5e47b5cd7b5b67b59f7b5897b5727b55b7b5447b52e7b517,
        0x7b5017b4ea7b4d47b4be7b4a87b4917b47b7b4657b44f7b4397b4247b40e7b3f,
        0x87b3e27b3cd7b3b77b3a27b38c7b3777b3627b34c7b3377b3227b30d7b2f87b2,
        0xe37b2ce7b2b97b2a57b2907b27b7b2677b2527b23e7b2297b2157b2017b1ec7b,
        0x1d87b1c47b1b07b19c7b1887b1747b1607b14c7b1397b1257b1117b0fe7b0ea7,
        0xb0d77b0c37b0b07b09d7b0897b0767b0637b0507b03d7b02a7b0177b0047aff1,
        0x7afdf7afcc7afb97afa77af947af827af6f7af5d7af4a7af387af267af147af0,
        0x27aeef7aedd7aecb7aeb97aea87ae967ae847ae727ae617ae4f7ae3d7ae2c7ae,
        0x1a7ae097adf87ade67add57adc47adb37ada17ad907ad7f7ad6e7ad5d7ad4d7a,
        0xd3c7ad2b7ad1a7ad0a7acf97ace87acd87acc77acb77aca67ac967ac867ac767,
        0xac657ac557ac457ac357ac257ac157ac057abf57abe57abd67abc67abb67aba7,
        0x7ab977ab877ab787ab687ab597ab4a7ab3a7ab2b7ab1c7ab0d7aafe7aaee7aad,
        0xf7aad07aac17aab37aaa47aa957aa867aa777aa697aa5a7aa4b7aa3d7aa2e7aa,
        0x207aa117aa037a9f57a9e67a9d87a9ca7a9bc7a9ae7a9a07a9927a9847a9767a,
        0x9687a95a7a94c7a93e7a9317a9237a9157a9087a8fa7a8ed7a8df7a8d27a8c57,
        0xa8b77a8aa7a89d7a8907a8827a8757a8687a85b7a84e7a8417a8347a8277a81b,
        0x7a80e7a8017a7f47a7e87a7db7a7cf7a7c27a7b67a7a97a79d7a7907a7847a77,
        0x87a76b7a75f7a7537a7477a73b7a72f7a7237a7177a70b7a6ff7a6f37a6e87a6,
        0xdc7a6d07a6c47a6b97a6ad7a6a27a6967a68b7a67f7a6747a6697a65d7a6527a,
        0x6477a63c7a6307a6257a61a7a60f7a6047a5f97a5ee7a5e47a5d97a5ce7a5c37,
        0xa5b87a5ae7a5a37a5997a58e7a5847a5797a56f7a5647a55a7a5507a5457a53b,
        0x7a5317a5277a51d7a5137a5097a4ff7a4f57a4eb7a4e17a4d77a4cd7a4c37a4b,
        0xa7a4b07a4a67a49d7a4937a48a7a4807a4777a46d7a4647a45b7a4517a4487a4,
        0x3f7a4367a42d7a4237a41a7a4117a4087a3ff7a3f77a3ee7a3e57a3dc7a3d37a,
        0x3cb7a3c27a3b97a3b17a3a87a3a07a3977a38f7a3867a37e7a3767a36d7a3657,
        0xa35d7a3557a34c7a3447a33c7a3347a32c7a3247a31c7a3157a30d7a3057a2fd,
        0x7a2f57a2ee7a2e67a2df7a2d77a2cf7a2c87a2c17a2b97a2b27a2aa7a2a37a29,
        0xc7a2957a28d7a2867a27f7a2787a2717a26a7a2637a25c7a2557a24e7a2487a2,
        0x417a23a7a2347a22d7a2267a2207a2197a2137a20c7a2067a1ff7a1f97a1f37a,
        0x1ec7a1e67a1e07a1da7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b07a1aa7a1a47,
        0xa19f7a1997a1937a18d7a1887a1827a17d7a1777a1727a16c7a1677a1627a15c,
        0x7a1577a1527a14d7a1477a1427a13d7a1387a1337a12e7a1297a1257a1207a11,
        0xb7a1167a1117a10d7a1087a1037a0ff7a0fa7a0f67a0f17a0ed7a0e97a0e47a0,
        0xe07a0dc7a0d87a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0b07a,
        0x0ac7a0a87a0a47a0a17a09d7a09a7a0967a0927a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0317a02f7a02d7a02b7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 242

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
        checkHeight grid (reachTick 200 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P242
