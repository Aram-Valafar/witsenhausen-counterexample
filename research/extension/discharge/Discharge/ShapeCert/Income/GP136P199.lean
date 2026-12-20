import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079be979ba379b3079a92799ca798e1797d1796a57955e793fe7928a7910,
        0x778f7578dd778c3078a84788d3787207856b783b5782017805077ea177cf477b,
        0x4c779a9778097766f774d977349771bf7703a76eba76d4076bcb76a5b768f276,
        0x78d7662e764d37637e7622e760e375f9d75e5b75d1e75be675ab275982758577,
        0x57307560c754ee753d2752bb751a87509774f8b74e8274d7d74c7b74b7c74a80,
        0x74987748927479f746b0745c3744d9743f27430d7422b7414b7406e73f9473eb,
        0xc73de673d1373c4173b7273aa6739db739127384c73787736c57360473545734,
        0x88733cd733147325c731a6730f27304072f8f72ee072e3272d8672cdc72c3372,
        0xb8b72ae572a407299d728fb7285a727bb7271d72680725e57254b724b27241a7,
        0x2384722ef7225a721c872136720a57201571f8771ef971e6d71de171d5771ccd,
        0x71c4571bbd71b3771ab171a2d719a971926718a471823717a371724716a57162,
        0x8715ab7152f714b47143a713c071348712cf71258711e27116c710f771083710,
        0x0f70f9c70f2a70eb970e4870dd870d6970cfa70c8c70c1e70bb170b4570ada70,
        0xa6f70a047099b70931708c970861707fa707937072c706c770662705fd705997,
        0x0536704d3704707040e703ad7034c702eb7028c7022c701cd7016f70111700b3,
        0x700576fffa6ff9e6ff426fee76fe8d6fe326fdd96fd7f6fd266fcce6fc766fc1,
        0xe6fbc76fb706fb1a6fac46fa6e6fa196f9c46f9706f91c6f8c86f8756f8226f7,
        0xd06f77e6f72c6f6db6f68a6f6396f5e96f5996f54a6f4fa6f4ac6f45d6f40f6f,
        0x3c16f3746f3276f2da6f28d6f2416f1f56f1aa6f15f6f1146f0c96f07f6f0356,
        0xefec6efa26ef596ef116eec86ee806ee386edf16eda96ed636ed1c6ecd56ec8f,
        0x6ec4a6ec046ebbf6eb7a6eb356eaf16eaac6ea696ea256e9e26e99e6e95c6e91,
        0x96e8d76e8956e8536e8116e7d06e78f6e74e6e70d6e6cd6e68d6e64d6e60d6e5,
        0xce6e58f6e5506e5116e4d36e4946e4566e4196e3db6e39e6e3616e3246e2e76e,
        0x2ab6e26e6e2326e1f76e1bb6e1806e1446e1096e0cf6e0946e05a6e0206dfe66,
        0xdfac6df726df396df006dec76de8e6de566de1d6dde56ddad6dd756dd3e6dd06,
        0x6dccf6dc986dc616dc2b6dbf46dbbe6db886db526db1c6dae76dab16da7c6da4,
        0x76da126d9dd6d9a96d9746d9406d90c6d8d86d8a56d8716d83e6d80b6d7d86d7,
        0xa56d7726d7406d70d6d6db6d6a96d6776d6466d6146d5e36d5b16d5806d54f6d,
        0x51f6d4ee6d4bd6d48d6d45d6d42d6d3fd6d3cd6d39e6d36e6d33f6d3106d2e16,
        0xd2b26d2836d2556d2266d1f86d1ca6d19c6d16e6d1406d1136d0e56d0b86d08b,
        0x6d05e6d0316d0046cfd86cfab6cf7f6cf536cf276cefb6cecf6cea36ce786ce4,
        0xc6ce216cdf66cdcb6cda06cd756cd4a6cd206ccf56cccb6cca16cc776cc4d6cc,
        0x236cbf96cbd06cba66cb7d6cb546cb2b6cb026cad96cab06ca886ca5f6ca376c,
        0xa0f6c9e76c9bf6c9976c96f6c9476c9206c8f86c8d16c8aa6c8836c85c6c8356,
        0xc80e6c7e76c7c16c79a6c7746c74e6c7286c7026c6dc6c6b66c6906c66b6c645,
        0x6c6206c5fa6c5d56c5b06c58b6c5666c5426c51d6c4f96c4d46c4b06c48b6c46,
        0x76c4436c41f6c3fc6c3d86c3b46c3916c36d6c34a6c3276c3046c2e16c2be6c2,
        0x9b6c2786c2556c2336c2106c1ee6c1cc6c1a96c1876c1656c1436c1226c1006c,
        0x0de6c0bd6c09b6c07a6c0596c0386c0176bff66bfd56bfb46bf936bf736bf526,
        0xbf326bf116bef16bed16beb16be916be716be516be316be126bdf26bdd36bdb3,
        0x6bd946bd756bd566bd376bd186bcf96bcda6bcbb6bc9d6bc7e6bc606bc416bc2,
        0x36bc056bbe76bbc96bbab6bb8d6bb6f6bb516bb346bb166baf96badb6babe6ba,
        0xa16ba836ba666ba496ba2c6ba106b9f36b9d66b9ba6b99d6b9816b9646b9486b,
        0x92c6b9106b8f46b8d86b8bc6b8a06b8846b8686b84d6b8316b8166b7fa6b7df6,
        0xb7c46b7a96b78e6b7736b7586b73d6b7226b7076b6ed6b6d26b6b86b69d6b683,
        0x6b6696b64f6b6346b61a6b6006b5e76b5cd6b5b36b5996b5806b5666b54d6b53,
        0x36b51a6b5016b4e76b4ce6b4b56b49c6b4836b46a6b4526b4396b4206b4086b3,
        0xef6b3d76b3be6b3a66b38e6b3766b35e6b3466b32e6b3166b2fe6b2e66b2cf6b,
        0x2b76b29f6b2886b2706b2596b2426b22b6b2136b1fc6b1e56b1ce6b1b76b1a16,
        0xb18a6b1736b15d6b1466b12f6b1196b1036b0ec6b0d66b0c06b0aa6b0946b07e,
        0x6b0686b0526b03c6b0266b0116affb6afe66afd06afbb6afa56af906af7b6af6,
        0x66af516af3c6af276af126aefd6aee86aed36aebf6aeaa6ae966ae816ae6d6ae,
        0x586ae446ae306ae1c6ae076adf36addf6adcb6adb86ada46ad906ad7c6ad696a,
        0xd556ad426ad2e6ad1b6ad076acf46ace16acce6acbb6aca86ac956ac826ac6f6,
        0xac5c6ac496ac376ac246ac126abff6abed6abda6abc86abb66aba46ab916ab7f,
        0x6ab6d6ab5b6ab496ab376ab266ab146ab026aaf16aadf6aace6aabc6aaab6aa9,
        0x96aa886aa776aa666aa556aa446aa336aa226aa116aa006a9ef6a9de6a9ce6a9,
        0xbd6a9ad6a99c6a98c6a97b6a96b6a95b6a94b6a93a6a92a6a91a6a90a6a8fa6a,
        0x8eb6a8db6a8cb6a8bb6a8ac6a89c6a88d6a87d6a86e6a85e6a84f6a8406a8316,
        0xa8216a8126a8036a7f46a7e56a7d76a7c86a7b96a7aa6a79c6a78d6a77f6a770,
        0x6a7626a7536a7456a7376a7286a71a6a70c6a6fe6a6f06a6e26a6d46a6c76a6b,
        0x96a6ab6a69d6a6906a6826a6756a6676a65a6a64d6a63f6a6326a6256a6186a6,
        0x0b6a5fe6a5f16a5e46a5d76a5ca6a5be6a5b16a5a46a5986a58b6a57f6a5726a,
        0x5666a55a6a54d6a5416a5356a5296a51d6a5116a5056a4f96a4ed6a4e26a4d66,
        0xa4ca6a4bf6a4b36a4a86a49c6a4916a4856a47a6a46f6a4646a4596a44e6a443,
        0x6a4386a42d6a4226a4176a40c6a4026a3f76a3ec6a3e26a3d76a3cd6a3c36a3b,
        0x86a3ae6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3546a34b6a3416a3,
        0x376a32e6a3246a31b6a3116a3086a2ff6a2f66a2ec6a2e36a2da6a2d16a2c86a,
        0x2bf6a2b66a2ae6a2a56a29c6a2946a28b6a2826a27a6a2716a2696a2616a2596,
        0xa2506a2486a2406a2386a2306a2286a2206a2186a2116a2096a2016a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d46a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1876a1816a17a6a1746a16d6a1676a1606a15a6a1546a14d6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11e6a1186a1126a10d6a1076a1016a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dc6a0d76a0d26a0cd6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ad6a0a86a0a46a09f6a09b6a0976a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf479bc679b6979ae079a2d79955798587973a79600794ac79342791c67903,
        0xb78ea378d0178b57789a8787f6786437848d782d87812677f7677dc877c1e77a,
        0x78778d77773a775a27740f77282770fa76f7876dfb76c8376b11769a57683d76,
        0x6db7657f76427762d4761877603e75efa75dbb75c8075b4a75a19758eb757c27,
        0x569d7557c7545f75346752307511e7501074f0674dff74cfb74bfa74afd74a03,
        0x7490c7481874727746387454d744647437e7429b741ba740dc7400173f2773e5,
        0x073d7c73ca973bd973b0b73a4073976738ae737e97372573664735a4734e6734,
        0x2a73370732b8732017314c7309972fe772f3772e8972ddc72d3072c8772bde72,
        0xb3772a92729ee7294b728aa7280a7276c726ce7263272598724fe72466723cf7,
        0x2339722a4722117217e720ed7205d71fce71f4071eb371e2771d9c71d1271c89,
        0x71c0171b7a71af471a6f719eb71967718e571864717e371763716e471666715e,
        0x97156d714f171477713fd713847130b712947121d711a771131710bd7104970f,
        0xd670f6370ef170e8070e1070da070d3170cc370c5570be870b7b70b0f70aa470,
        0xa39709cf70966708fd708957082d707c67075f706f9706947062f705cb705677,
        0x0504704a17043f703dd7037c7031c702bb7025c701fd7019e70140700e270085,
        0x700286ffcc6ff706ff156feba6fe5f6fe056fdac6fd536fcfa6fca26fc4a6fbf,
        0x26fb9b6fb456faef6fa996fa446f9ef6f99a6f9466f8f26f89f6f84c6f7f96f7,
        0xa76f7556f7036f6b26f6616f6116f5c16f5716f5226f4d36f4846f4366f3e86f,
        0x39a6f34d6f3006f2b36f2676f21b6f1d06f1846f1396f0ee6f0a46f05a6f0106,
        0xefc76ef7e6ef356eeec6eea46ee5c6ee146edcd6ed866ed3f6ecf96ecb26ec6c,
        0x6ec276ebe16eb9c6eb576eb136eacf6ea8a6ea476ea036e9c06e97d6e93a6e8f,
        0x86e8b66e8746e8326e7f06e7af6e76e6e72e6e6ed6e6ad6e66d6e62d6e5ee6e5,
        0xae6e56f6e5306e4f26e4b36e4756e4376e3fa6e3bc6e37f6e3426e3056e2c96e,
        0x28c6e2506e2146e1d96e19d6e1626e1276e0ec6e0b16e0776e03d6e0036dfc96,
        0xdf8f6df566df1c6dee36deab6de726de396de016ddc96dd916dd5a6dd226dceb,
        0x6dcb46dc7d6dc466dc0f6dbd96dba36db6d6db376db016dacc6da966da616da2,
        0xc6d9f86d9c36d98f6d95a6d9266d8f26d8bf6d88b6d8586d8246d7f16d7be6d7,
        0x8c6d7596d7266d6f46d6c26d6906d65e6d62d6d5fb6d5ca6d5996d5686d5376d,
        0x5066d4d66d4a56d4756d4456d4156d3e56d3b56d3866d3576d3276d2f86d2c96,
        0xd29b6d26c6d23e6d20f6d1e16d1b36d1856d1576d12a6d0fc6d0cf6d0a26d074,
        0x6d0476d01b6cfee6cfc16cf956cf696cf3d6cf116cee56ceb96ce8d6ce626ce3,
        0x66ce0b6cde06cdb56cd8a6cd606cd356cd0a6cce06ccb66cc8c6cc626cc386cc,
        0x0e6cbe56cbbb6cb926cb686cb3f6cb166caed6cac56ca9c6ca736ca4b6ca236c,
        0x9fb6c9d36c9ab6c9836c95b6c9336c90c6c8e46c8bd6c8966c86f6c8486c8216,
        0xc7fb6c7d46c7ad6c7876c7616c73b6c7156c6ef6c6c96c6a36c67d6c6586c632,
        0x6c60d6c5e86c5c36c59e6c5796c5546c52f6c50b6c4e66c4c26c49e6c4796c45,
        0x56c4316c40d6c3ea6c3c66c3a26c37f6c35c6c3386c3156c2f26c2cf6c2ac6c2,
        0x896c2676c2446c2226c1ff6c1dd6c1bb6c1986c1766c1546c1336c1116c0ef6c,
        0x0ce6c0ac6c08b6c0696c0486c0276c0066bfe56bfc46bfa46bf836bf626bf426,
        0xbf216bf016bee16bec16bea16be816be616be416be226be026bde26bdc36bda4,
        0x6bd846bd656bd466bd276bd086bce96bccb6bcac6bc8d6bc6f6bc506bc326bc1,
        0x46bbf66bbd86bbba6bb9c6bb7e6bb606bb426bb256bb076baea6bacc6baaf6ba,
        0x926ba756ba586ba3b6ba1e6ba016b9e56b9c86b9ab6b98f6b9726b9566b93a6b,
        0x91e6b9026b8e66b8ca6b8ae6b8926b8766b85b6b83f6b8246b8086b7ed6b7d26,
        0xb7b66b79b6b7806b7656b74a6b7306b7156b6fa6b6e06b6c56b6ab6b6906b676,
        0x6b65c6b6416b6276b60d6b5f36b5da6b5c06b5a66b58c6b5736b5596b5406b52,
        0x66b50d6b4f46b4db6b4c26b4a96b4906b4776b45e6b4456b42d6b4146b3fb6b3,
        0xe36b3cb6b3b26b39a6b3826b36a6b3526b33a6b3226b30a6b2f26b2da6b2c36b,
        0x2ab6b2946b27c6b2656b24d6b2366b21f6b2086b1f16b1da6b1c36b1ac6b1956,
        0xb17f6b1686b1516b13b6b1246b10e6b0f86b0e16b0cb6b0b56b09f6b0896b073,
        0x6b05d6b0476b0316b01c6b0066aff06afdb6afc56afb06af9b6af866af706af5,
        0xb6af466af316af1c6af076aef26aede6aec96aeb46aea06ae8b6ae776ae626ae,
        0x4e6ae3a6ae266ae126adfd6ade96add56adc26adae6ad9a6ad866ad736ad5f6a,
        0xd4b6ad386ad256ad116acfe6aceb6acd76acc46acb16ac9e6ac8b6ac786ac666,
        0xac536ac406ac2d6ac1b6ac086abf66abe36abd16abbf6abad6ab9a6ab886ab76,
        0x6ab646ab526ab406ab2f6ab1d6ab0b6aaf96aae86aad66aac56aab36aaa26aa9,
        0x16aa7f6aa6e6aa5d6aa4c6aa3b6aa2a6aa196aa086a9f86a9e76a9d66a9c56a9,
        0xb56a9a46a9946a9846a9736a9636a9536a9436a9326a9226a9126a9026a8f26a,
        0x8e36a8d36a8c36a8b36a8a46a8946a8856a8756a8666a8576a8476a8386a8296,
        0xa81a6a80b6a7fc6a7ed6a7de6a7cf6a7c06a7b26a7a36a7946a7866a7776a769,
        0x6a75a6a74c6a73e6a7306a7216a7136a7056a6f76a6e96a6db6a6cd6a6c06a6b,
        0x26a6a46a6976a6896a67c6a66e6a6616a6536a6466a6396a62c6a61e6a6116a6,
        0x046a5f76a5ea6a5de6a5d16a5c46a5b76a5ab6a59e6a5916a5856a5796a56c6a,
        0x5606a5546a5476a53b6a52f6a5236a5176a50b6a4ff6a4f36a4e86a4dc6a4d06,
        0xa4c46a4b96a4ad6a4a26a4966a48b6a4806a4756a4696a45e6a4536a4486a43d,
        0x6a4326a4276a41d6a4126a4076a3fc6a3f26a3e76a3dd6a3d26a3c86a3be6a3b,
        0x36a3a96a39f6a3956a38b6a3816a3776a36d6a3636a3596a34f6a3466a33c6a3,
        0x326a3296a31f6a3166a30d6a3036a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2a96a2a06a2986a28f6a2876a27e6a2766a26d6a2656a25d6a2546,
        0xa24c6a2446a23c6a2346a22c6a2246a21c6a2156a20d6a2056a1fd6a1f66a1ee,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x26a18b6a1846a17d6a1776a1706a16a6a1636a15d6a1576a1506a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1206a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 199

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
        checkHeight grid (reachTick 136 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 199 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 199 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 199 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 199 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 199 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 199 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P199
