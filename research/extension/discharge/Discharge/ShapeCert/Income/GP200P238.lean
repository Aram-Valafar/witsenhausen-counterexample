import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fc837f0837db837bf8379b8376f8373c83701836bf8367683626835d,
        0x08357483512834aa8343d833ca83353832d883258831d48314d830c28303482f,
        0xa382f1082e7a82de282d4882cad82c1082b7182ad182a318298f828ed8284a82,
        0x7a7827038265f825bb8251782474823d08232d82289821e782144820a3820018,
        0x1f6181ec181e2281d8381ce681c4981bad81b1181a77819de81945818ad81817,
        0x81781816ec81658815c581533814a28141281383812f581268811dc81151810c,
        0x78103d80fb580f2e80ea880e2380d9e80d1b80c9880c1780b9680b1680a9880a,
        0x1a8099d80921808a68082b807b280739806c18064b805d58055f804eb8047780,
        0x4058039380321802b180241801d380165800f78008b8001f7ffb47ff497fedf7,
        0xfe777fe0e7fda77fd407fcda7fc747fc0f7fbab7fb477fae47fa827fa207f9bf,
        0x7f95f7f8ff7f8a07f8417f7e37f7867f7297f6cc7f6717f6167f5bb7f5617f50,
        0x77f4ae7f4567f3fe7f3a77f3507f2f97f2a47f24e7f1f97f1a57f1517f0fe7f0,
        0xab7f0587f0067efb57ef647ef137eec37ee737ee247edd57ed877ed397eceb7e,
        0xc9e7ec527ec057ebb97eb6e7eb237ead87ea8e7ea447e9fb7e9b27e9697e9207,
        0xe8d87e8917e84a7e8037e7bc7e7767e7307e6eb7e6a67e6617e61d7e5d87e595,
        0x7e5517e50e7e4cb7e4897e4477e4057e3c47e3837e3427e3017e2c17e2817e24,
        0x17e2027e1c37e1847e1467e1087e0ca7e08c7e04f7e0127dfd57df997df5d7df,
        0x217dee57deaa7de6f7de347ddf97ddbf7dd857dd4b7dd117dcd87dc9f7dc667d,
        0xc2d7dbf57dbbd7db857db4e7db167dadf7daa87da727da3b7da057d9cf7d9997,
        0xd9647d92e7d8f97d8c47d8907d85b7d8277d7f37d7bf7d78c7d7587d7257d6f2,
        0x7d6bf7d68d7d65a7d6287d5f67d5c47d5937d5617d5307d4ff7d4ce7d49e7d46,
        0xd7d43d7d40d7d3dd7d3ae7d37e7d34f7d3207d2f17d2c27d2937d2657d2377d2,
        0x097d1db7d1ad7d17f7d1527d1257d0f87d0cb7d09e7d0727d0457d0197cfed7c,
        0xfc17cf957cf6a7cf3e7cf137cee87cebd7ce927ce677ce3d7ce127cde87cdbe7,
        0xcd947cd6a7cd417cd177ccee7ccc57cc9c7cc737cc4a7cc227cbf97cbd17cba9,
        0x7cb817cb597cb317cb097cae27caba7ca937ca6c7ca457ca1e7c9f77c9d17c9a,
        0xa7c9847c95e7c9387c9127c8ec7c8c67c8a17c87b7c8567c8317c80c7c7e77c7,
        0xc27c79d7c7797c7547c7307c70c7c6e87c6c47c6a07c67c7c6587c6357c6117c,
        0x5ee7c5cb7c5a87c5857c5627c53f7c51d7c4fa7c4d87c4b67c4937c4717c44f7,
        0xc42d7c40c7c3ea7c3c87c3a77c3867c3647c3437c3227c3017c2e17c2c07c29f,
        0x7c27f7c25e7c23e7c21e7c1fe7c1de7c1be7c19e7c17e7c15f7c13f7c1207c10,
        0x07c0e17c0c27c0a37c0847c0657c0467c0277c0097bfea7bfcc7bfae7bf8f7bf,
        0x717bf537bf357bf177befa7bedc7bebe7bea17be837be667be497be2c7be0f7b,
        0xdf27bdd57bdb87bd9b7bd7e7bd627bd457bd297bd0d7bcf07bcd47bcb87bc9c7,
        0xbc807bc657bc497bc2d7bc127bbf67bbdb7bbbf7bba47bb897bb6e7bb537bb38,
        0x7bb1d7bb027bae77bacd7bab27ba987ba7d7ba637ba497ba2f7ba147b9fa7b9e,
        0x17b9c77b9ad7b9937b9797b9607b9467b92d7b9147b8fa7b8e17b8c87b8af7b8,
        0x967b87d7b8647b84b7b8327b81a7b8017b7e97b7d07b7b87b7a07b7877b76f7b,
        0x7577b73f7b7277b70f7b6f77b6df7b6c87b6b07b6997b6817b66a7b6527b63b7,
        0xb6247b60d7b5f57b5de7b5c77b5b17b59a7b5837b56c7b5567b53f7b5287b512,
        0x7b4fc7b4e57b4cf7b4b97b4a37b48c7b4767b4607b44b7b4357b41f7b4097b3f,
        0x37b3de7b3c87b3b37b39d7b3887b3737b35e7b3487b3337b31e7b3097b2f47b2,
        0xdf7b2ca7b2b67b2a17b28c7b2787b2637b24f7b23a7b2267b2127b1fd7b1e97b,
        0x1d57b1c17b1ad7b1997b1857b1717b15d7b14a7b1367b1227b10f7b0fb7b0e87,
        0xb0d47b0c17b0ad7b09a7b0877b0747b0617b04e7b03b7b0287b0157b0027afef,
        0x7afdd7afca7afb77afa57af927af807af6d7af5b7af497af367af247af127af0,
        0x07aeee7aedc7aeca7aeb87aea67ae947ae837ae717ae5f7ae4e7ae3c7ae2b7ae,
        0x197ae087adf77ade57add47adc37adb27ada17ad907ad7f7ad6e7ad5d7ad4c7a,
        0xd3b7ad2a7ad1a7ad097acf87ace87acd77acc77acb67aca67ac967ac857ac757,
        0xac657ac557ac457ac357ac257ac157ac057abf57abe57abd67abc67abb67aba7,
        0x7ab977ab877ab787ab697ab597ab4a7ab3b7ab2b7ab1c7ab0d7aafe7aaef7aae,
        0x07aad17aac27aab37aaa47aa957aa877aa787aa697aa5b7aa4c7aa3d7aa2f7aa,
        0x217aa127aa047a9f57a9e77a9d97a9cb7a9bd7a9af7a9a17a9937a9857a9777a,
        0x9697a95b7a94d7a93f7a9327a9247a9167a9097a8fb7a8ee7a8e07a8d37a8c67,
        0xa8b87a8ab7a89e7a8917a8847a8767a8697a85c7a84f7a8427a8367a8297a81c,
        0x7a80f7a8027a7f67a7e97a7dc7a7d07a7c37a7b77a7aa7a79e7a7927a7857a77,
        0x97a76d7a7617a7557a7497a73c7a7307a7247a7197a70d7a7017a6f57a6e97a6,
        0xdd7a6d27a6c67a6ba7a6af7a6a37a6987a68c7a6817a6767a66a7a65f7a6547a,
        0x6487a63d7a6327a6277a61c7a6117a6067a5fb7a5f07a5e57a5db7a5d07a5c57,
        0xa5ba7a5b07a5a57a59b7a5907a5857a57b7a5717a5667a55c7a5527a5477a53d,
        0x7a5337a5297a51f7a5157a50b7a5017a4f77a4ed7a4e37a4d97a4cf7a4c57a4b,
        0xc7a4b27a4a87a49f7a4957a48c7a4827a4797a46f7a4667a45d7a4537a44a7a4,
        0x417a4387a42f7a4267a41c7a4137a40a7a4027a3f97a3f07a3e77a3de7a3d57a,
        0x3cd7a3c47a3bb7a3b37a3aa7a3a27a3997a3917a3887a3807a3787a36f7a3677,
        0xa35f7a3577a34f7a3477a33e7a3367a32e7a3267a31f7a3177a30f7a3077a2ff,
        0x7a2f87a2f07a2e87a2e17a2d97a2d27a2ca7a2c37a2bb7a2b47a2ad7a2a57a29,
        0xe7a2977a2907a2887a2817a27a7a2737a26c7a2657a25e7a2577a2517a24a7a2,
        0x437a23c7a2367a22f7a2287a2227a21b7a2157a20e7a2087a2017a1fb7a1f57a,
        0x1ef7a1e87a1e27a1dc7a1d67a1d07a1ca7a1c47a1be7a1b87a1b27a1ac7a1a67,
        0xa1a07a19b7a1957a18f7a18a7a1847a17f7a1797a1747a16e7a1697a1647a15e,
        0x7a1597a1547a14e7a1497a1447a13f7a13a7a1357a1307a12b7a1267a1217a11,
        0xd7a1187a1137a10e7a10a7a1057a1017a0fc7a0f87a0f37a0ef7a0ea7a0e67a0,
        0xe27a0dd7a0d97a0d57a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b17a,
        0x0ad7a0aa7a0a67a0a27a09f7a09b7a0977a0947a0907a08d7a08a7a0867a0837,
        0xa0807a07c7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05c,
        0x7a0597a0567a0537a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0347a0327a0307a02e7a02c7a02a7a0297a0277a0257a0237a0,
        0x217a0207a01e7a01d7a01b7a0197a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837fe837f6837e6837cd837ad83785837558371e836e08369a8364e835fb835a,
        0x283543834de83473834038338e83315832978321683190831078307b82feb82f,
        0x5982ec582e2e82d9582cfa82c5e82bc082b2182a81829e08293d8289b827f882,
        0x754826b18260d82569824c5824218237e822da8223882195820f38205281fb18,
        0x1f1181e7181dd281d3481c9781bfa81b5f81ac481a2a81991818f981862817cb,
        0x81736816a28160e8157c814ea8145a813ca8133c812ae81222811968110b8108,
        0x280ff980f7180eeb80e6580de080d5c80cd980c5780bd680b5680ad780a58809,
        0xdb8095f808e380868807ee80775806fd806868060f8059a80525804b18043e80,
        0x3cb8035a802e9802798020a8019b8012e800c1800547ffe97ff7e7ff147feab7,
        0xfe427fdda7fd737fd0c7fca77fc417fbdd7fb797fb167fab37fa517f9f07f98f,
        0x7f92f7f8cf7f8707f8127f7b47f7577f6fa7f69e7f6437f5e87f58e7f5347f4d,
        0xb7f4827f42a7f3d27f37b7f3247f2ce7f2797f2247f1cf7f17b7f1277f0d47f0,
        0x817f02f7efdd7ef8c7ef3b7eeeb7ee9b7ee4c7edfd7edae7ed607ed127ecc57e,
        0xc787ec2b7ebdf7eb947eb487eafd7eab37ea697ea1f7e9d67e98d7e9457e8fc7,
        0xe8b57e86d7e8267e7df7e7997e7537e70d7e6c87e6837e63f7e5fa7e5b77e573,
        0x7e5307e4ed7e4aa7e4687e4267e3e47e3a37e3627e3217e2e17e2a17e2617e22,
        0x27e1e37e1a47e1657e1277e0e97e0ab7e06e7e0307dff47dfb77df7b7df3f7df,
        0x037dec77de8c7de517de167dddc7dda27dd687dd2e7dcf57dcbb7dc827dc4a7d,
        0xc117dbd97dba17db697db327dafb7dac47da8d7da567da207d9ea7d9b47d97e7,
        0xd9497d9147d8df7d8aa7d8757d8417d80d7d7d97d7a57d7727d73f7d70b7d6d9,
        0x7d6a67d6737d6417d60f7d5dd7d5ac7d57a7d5497d5187d4e77d4b67d4867d45,
        0x57d4257d3f57d3c57d3967d3667d3377d3087d2d97d2ab7d27c7d24e7d2207d1,
        0xf27d1c47d1967d1697d13b7d10e7d0e17d0b47d0887d05b7d02f7d0037cfd77c,
        0xfab7cf7f7cf547cf287cefd7ced27cea77ce7d7ce527ce287cdfd7cdd37cda97,
        0xcd7f7cd567cd2c7cd037ccd97ccb07cc877cc5f7cc367cc0d7cbe57cbbd7cb95,
        0x7cb6d7cb457cb1d7caf57cace7caa77ca7f7ca587ca327ca0b7c9e47c9be7c99,
        0x77c9717c94b7c9257c8ff7c8d97c8b47c88e7c8697c8447c81e7c7f97c7d47c7,
        0xb07c78b7c7677c7427c71e7c6fa7c6d67c6b27c68e7c66a7c6477c6237c6007c,
        0x5dd7c5b97c5967c5747c5517c52e7c50c7c4e97c4c77c4a47c4827c4607c43e7,
        0xc41d7c3fb7c3d97c3b87c3967c3757c3547c3337c3127c2f17c2d07c2b07c28f,
        0x7c26e7c24e7c22e7c20e7c1ee7c1ce7c1ae7c18e7c16e7c14f7c12f7c1107c0f,
        0x17c0d17c0b27c0937c0747c0557c0377c0187bffa7bfdb7bfbd7bf9e7bf807bf,
        0x627bf447bf267bf097beeb7becd7beb07be927be757be577be3a7be1d7be007b,
        0xde37bdc67bda97bd8d7bd707bd547bd377bd1b7bcff7bce27bcc67bcaa7bc8e7,
        0xbc727bc577bc3b7bc1f7bc047bbe87bbcd7bbb27bb967bb7b7bb607bb457bb2a,
        0x7bb107baf57bada7bac07baa57ba8b7ba707ba567ba3c7ba227ba077b9ed7b9d,
        0x47b9ba7b9a07b9867b96d7b9537b93a7b9207b9077b8ee7b8d47b8bb7b8a27b8,
        0x897b8707b8587b83f7b8267b80d7b7f57b7dc7b7c47b7ac7b7937b77b7b7637b,
        0x74b7b7337b71b7b7037b6eb7b6d47b6bc7b6a47b68d7b6757b65e7b6477b62f7,
        0xb6187b6017b5ea7b5d37b5bc7b5a57b58e7b5787b5617b54a7b5347b51d7b507,
        0x7b4f07b4da7b4c47b4ae7b4977b4817b46b7b4557b4407b42a7b4147b3fe7b3e,
        0x97b3d37b3be7b3a87b3937b37d7b3687b3537b33e7b3297b3147b2ff7b2ea7b2,
        0xd57b2c07b2ab7b2977b2827b26d7b2597b2447b2307b21c7b2077b1f37b1df7b,
        0x1cb7b1b77b1a37b18f7b17b7b1677b1537b1407b12c7b1187b1057b0f17b0de7,
        0xb0ca7b0b77b0a47b0917b07d7b06a7b0577b0447b0317b01e7b00b7aff97afe6,
        0x7afd37afc17afae7af9b7af897af777af647af527af407af2d7af1b7af097aef,
        0x77aee57aed37aec17aeaf7ae9d7ae8c7ae7a7ae687ae577ae457ae337ae227ae,
        0x117adff7adee7addd7adcb7adba7ada97ad987ad877ad767ad657ad547ad437a,
        0xd337ad227ad117ad017acf07ace07accf7acbf7acae7ac9e7ac8e7ac7d7ac6d7,
        0xac5d7ac4d7ac3d7ac2d7ac1d7ac0d7abfd7abed7abdd7abce7abbe7abae7ab9f,
        0x7ab8f7ab807ab707ab617ab517ab427ab337ab247ab147ab057aaf67aae77aad,
        0x87aac97aaba7aaac7aa9d7aa8e7aa7f7aa707aa627aa537aa457aa367aa287aa,
        0x197aa0b7a9fd7a9ee7a9e07a9d27a9c47a9b67a9a87a99a7a98c7a97e7a9707a,
        0x9627a9547a9467a9397a92b7a91d7a9107a9027a8f57a8e77a8da7a8cc7a8bf7,
        0xa8b27a8a47a8977a88a7a87d7a8707a8637a8567a8497a83c7a82f7a8227a816,
        0x7a8097a7fc7a7ef7a7e37a7d67a7ca7a7bd7a7b17a7a47a7987a78c7a77f7a77,
        0x37a7677a75b7a74f7a7427a7367a72a7a71e7a7137a7077a6fb7a6ef7a6e37a6,
        0xd87a6cc7a6c07a6b57a6a97a69e7a6927a6877a67b7a6707a6657a6597a64e7a,
        0x6437a6387a62d7a6227a6177a60c7a6017a5f67a5eb7a5e07a5d57a5ca7a5c07,
        0xa5b57a5aa7a5a07a5957a58b7a5807a5767a56b7a5617a5577a54c7a5427a538,
        0x7a52e7a5247a51a7a5107a5067a4fc7a4f27a4e87a4de7a4d47a4ca7a4c17a4b,
        0x77a4ad7a4a47a49a7a4907a4877a47e7a4747a46b7a4617a4587a44f7a4467a4,
        0x3c7a4337a42a7a4217a4187a40f7a4067a3fd7a3f47a3eb7a3e37a3da7a3d17a,
        0x3c87a3c07a3b77a3af7a3a67a39d7a3957a38d7a3847a37c7a3747a36b7a3637,
        0xa35b7a3537a34b7a3427a33a7a3327a32a7a3237a31b7a3137a30b7a3037a2fb,
        0x7a2f47a2ec7a2e47a2dd7a2d57a2ce7a2c67a2bf7a2b87a2b07a2a97a2a27a29,
        0xa7a2937a28c7a2857a27e7a2777a2707a2697a2627a25b7a2547a24d7a2467a2,
        0x407a2397a2327a22c7a2257a21e7a2187a2117a20b7a2057a1fe7a1f87a1f27a,
        0x1eb7a1e57a1df7a1d97a1d37a1cd7a1c77a1c17a1bb7a1b57a1af7a1a97a1a37,
        0xa19e7a1987a1927a18d7a1877a1817a17c7a1767a1717a16c7a1667a1617a15c,
        0x7a1567a1517a14c7a1477a1427a13d7a1387a1337a12e7a1297a1247a11f7a11,
        0xa7a1167a1117a10c7a1077a1037a0fe7a0fa7a0f57a0f17a0ed7a0e87a0e47a0,
        0xe07a0db7a0d77a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0af7a,
        0x0ab7a0a87a0a47a0a07a09d7a0997a0967a0927a08f7a08b7a0887a0857a0817,
        0xa07e7a07b7a0787a0757a0717a06e7a06b7a0687a0657a0637a0607a05d7a05a,
        0x7a0577a0557a0527a04f7a04d7a04a7a0487a0457a0437a0417a03e7a03c7a03,
        0xa7a0387a0367a0337a0317a02f7a02d7a02b7a0297a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 238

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
        checkHeight grid (reachTick 200 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P238
