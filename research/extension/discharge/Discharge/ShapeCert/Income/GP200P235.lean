import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P235

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082bfd82bf682be982bd682bbf82ba382b8282b5c82b3182b0182acd82a9,
        0x482a5882a16829d1829888293b828ea828968283e827e38278582724826c1826,
        0x5a825f18258682519824a982437823c48234f822d882260821e78216c820f082,
        0x07381ff581f7681ef781e7781df681d7581cf381c7181bef81b6c81ae981a668,
        0x19e381960818dd8185a817d781754816d281650815ce8154c814cb8144a813c9,
        0x81349812c98124a811cb8114c810ce8105180fd480f5880edc80e6180de680d6,
        0xc80cf280c7980c0180b8980b1280a9c80a26809b08093c808c880854807e2807,
        0x6f806fe8068d8061d805ad8053e804d080462803f5803888031c802b18024780,
        0x1dc801738010a800a28003a7ffd37ff6d7ff077fea27fe3d7fdd97fd767fd137,
        0xfcb07fc4e7fbed7fb8d7fb2c7facd7fa6e7fa0f7f9b17f9547f8f77f89b7f83f,
        0x7f7e47f7897f72e7f6d57f67b7f6237f5ca7f5727f51b7f4c47f46e7f4187f3c,
        0x37f36e7f3197f2c57f2717f21e7f1cc7f1797f1287f0d67f0857f0357efe57ef,
        0x957ef467eef77eea97ee5b7ee0d7edc07ed737ed277ecdb7ec8f7ec447ebf97e,
        0xbaf7eb657eb1b7ead17ea887ea407e9f87e9b07e9687e9217e8da7e8947e84e7,
        0xe8087e7c27e77d7e7387e6f47e6b07e66c7e6287e5e57e5a27e5607e51e7e4dc,
        0x7e49a7e4597e4187e3d77e3977e3577e3177e2d77e2987e2597e21b7e1dc7e19,
        0xe7e1607e1237e0e57e0a97e06c7e02f7dff37dfb77df7c7df407df057deca7de,
        0x907de557de1b7dde17dda87dd6e7dd357dcfc7dcc47dc8b7dc537dc1b7dbe37d,
        0xbac7db757db3e7db077dad07da9a7da647da2e7d9f87d9c37d98e7d9597d9247,
        0xd8ef7d8bb7d8877d8537d81f7d7ec7d7b87d7857d7527d71f7d6ed7d6bb7d688,
        0x7d6567d6257d5f37d5c27d5917d5607d52f7d4fe7d4ce7d49e7d46e7d43e7d40,
        0xe7d3de7d3af7d3807d3517d3227d2f47d2c57d2977d2697d23b7d20d7d1df7d1,
        0xb27d1857d1587d12b7d0fe7d0d17d0a57d0787d04c7d0207cff57cfc97cf9d7c,
        0xf727cf477cf1c7cef17cec67ce9c7ce717ce477ce1d7cdf37cdc97cd9f7cd767,
        0xcd4c7cd237ccfa7ccd17cca87cc7f7cc577cc2e7cc067cbde7cbb67cb8e7cb66,
        0x7cb3f7cb177caf07cac97caa27ca7b7ca547ca2d7ca077c9e07c9ba7c9947c96,
        0xe7c9487c9227c8fc7c8d77c8b17c88c7c8677c8427c81d7c7f87c7d37c7af7c7,
        0x8a7c7667c7427c71e7c6fa7c6d67c6b27c68e7c66b7c6477c6247c6017c5de7c,
        0x5bb7c5987c5757c5537c5307c50e7c4eb7c4c97c4a77c4857c4637c4417c4207,
        0xc3fe7c3dd7c3bb7c39a7c3797c3587c3377c3167c2f57c2d57c2b47c2947c273,
        0x7c2537c2337c2137c1f37c1d37c1b37c1947c1747c1557c1357c1167c0f77c0d,
        0x87c0b97c09a7c07b7c05c7c03d7c01f7c0007bfe27bfc47bfa67bf887bf6a7bf,
        0x4c7bf2e7bf107bef37bed57beb77be9a7be7d7be607be427be257be087bdec7b,
        0xdcf7bdb27bd967bd797bd5d7bd407bd247bd087bcec7bcd07bcb47bc987bc7c7,
        0xbc607bc457bc297bc0e7bbf27bbd77bbbc7bba07bb857bb6a7bb4f7bb357bb1a,
        0x7baff7bae47baca7baaf7ba957ba7b7ba617ba467ba2c7ba127b9f87b9de7b9c,
        0x57b9ab7b9917b9787b95e7b9457b92b7b9127b8f97b8e07b8c77b8ae7b8957b8,
        0x7c7b8637b84a7b8327b8197b8017b7e87b7d07b7b87b79f7b7877b76f7b7577b,
        0x73f7b7277b70f7b6f77b6e07b6c87b6b17b6997b6827b66a7b6537b63c7b6257,
        0xb60d7b5f67b5df7b5c97b5b27b59b7b5847b56d7b5577b5407b52a7b5137b4fd,
        0x7b4e77b4d17b4ba7b4a47b48e7b4787b4627b44d7b4377b4217b40b7b3f67b3e,
        0x07b3cb7b3b57b3a07b38b7b3757b3607b34b7b3367b3217b30c7b2f77b2e27b2,
        0xcd7b2b97b2a47b28f7b27b7b2667b2527b23d7b2297b2157b2017b1ec7b1d87b,
        0x1c47b1b07b19c7b1897b1757b1617b14d7b13a7b1267b1127b0ff7b0eb7b0d87,
        0xb0c57b0b17b09e7b08b7b0787b0657b0527b03f7b02c7b0197b0067aff47afe1,
        0x7afce7afbc7afa97af977af847af727af607af4d7af3b7af297af177af057aef,
        0x37aee17aecf7aebd7aeab7ae997ae887ae767ae647ae537ae417ae307ae1e7ae,
        0x0d7adfc7adea7add97adc87adb77ada67ad957ad847ad737ad627ad517ad407a,
        0xd307ad1f7ad0e7acfe7aced7acdd7accc7acbc7acac7ac9b7ac8b7ac7b7ac6b7,
        0xac5b7ac4a7ac3a7ac2a7ac1b7ac0b7abfb7abeb7abdb7abcc7abbc7abac7ab9d,
        0x7ab8d7ab7e7ab6e7ab5f7ab507ab407ab317ab227ab137ab047aaf57aae67aad,
        0x77aac87aab97aaaa7aa9b7aa8d7aa7e7aa6f7aa617aa527aa447aa357aa277aa,
        0x187aa0a7a9fc7a9ed7a9df7a9d17a9c37a9b57a9a77a9997a98b7a97d7a96f7a,
        0x9617a9537a9467a9387a92a7a91d7a90f7a9027a8f47a8e77a8d97a8cc7a8bf7,
        0xa8b17a8a47a8977a88a7a87d7a8707a8637a8567a8497a83c7a82f7a8227a815,
        0x7a8097a7fc7a7ef7a7e37a7d67a7ca7a7bd7a7b17a7a47a7987a78c7a7807a77,
        0x37a7677a75b7a74f7a7437a7377a72b7a71f7a7137a7077a6fb7a6f07a6e47a6,
        0xd87a6cc7a6c17a6b57a6aa7a69e7a6937a6877a67c7a6717a6657a65a7a64f7a,
        0x6447a6397a62d7a6227a6177a60c7a6017a5f77a5ec7a5e17a5d67a5cb7a5c17,
        0xa5b67a5ab7a5a17a5967a58c7a5817a5777a56c7a5627a5587a54e7a5437a539,
        0x7a52f7a5257a51b7a5117a5077a4fd7a4f37a4e97a4df7a4d57a4cc7a4c27a4b,
        0x87a4af7a4a57a49b7a4927a4887a47f7a4757a46c7a4637a4597a4507a4477a4,
        0x3e7a4357a42c7a4227a4197a4107a4077a3ff7a3f67a3ed7a3e47a3db7a3d37a,
        0x3ca7a3c17a3b97a3b07a3a87a39f7a3977a38e7a3867a37d7a3757a36d7a3657,
        0xa35c7a3547a34c7a3447a33c7a3347a32c7a3247a31c7a3147a30d7a3057a2fd,
        0x7a2f57a2ee7a2e67a2df7a2d77a2d07a2c87a2c17a2b97a2b27a2ab7a2a37a29,
        0xc7a2957a28e7a2877a27f7a2787a2717a26a7a2637a25d7a2567a24f7a2487a2,
        0x417a23b7a2347a22d7a2277a2207a21a7a2137a20d7a2067a2007a1fa7a1f37a,
        0x1ed7a1e77a1e17a1db7a1d57a1ce7a1c87a1c27a1bc7a1b77a1b17a1ab7a1a57,
        0xa19f7a19a7a1947a18e7a1897a1837a17e7a1787a1737a16d7a1687a1637a15d,
        0x7a1587a1537a14e7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1217a11,
        0xc7a1177a1127a10e7a1097a1047a1007a0fb7a0f77a0f27a0ee7a0ea7a0e57a0,
        0xe17a0dd7a0d97a0d47a0d07a0cc7a0c87a0c47a0c07a0bc7a0b87a0b47a0b17a,
        0x0ad7a0a97a0a57a0a27a09e7a09b7a0977a0937a0907a08d7a0897a0867a0837,
        0xa07f7a07c7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05b,
        0x7a0597a0567a0537a0517a04e7a04b7a0497a0467a0447a0427a03f7a03d7a03,
        0xb7a0397a0367a0347a0327a0307a02e7a02c7a02a7a0287a0277a0257a0237a0,
        0x217a0207a01e7a01c7a01b7a0197a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82bff82bf982bef82bdf82bcb82bb182b9282b6f82b4682b1982ae782ab182a7,
        0x682a37829f3829ac8296182912828c08286a82810827b482755826f28268d826,
        0x26825bc8254f824e182470823fd82389823138229c82223821a98212e820b182,
        0x03481fb681f3681eb681e3681db581d3481cb281c2f81bad81b2a81aa781a248,
        0x19a18191e8189b818188179581713816908160e8158d8150b8148a8140981389,
        0x81309812898120a8118b8110d8108f8101280f9680f1980e9e80e2380da980d2,
        0xf80cb580c3d80bc580b4d80ad780a60809eb80976809028088e8081b807a8807,
        0x36806c580655805e58057580507804998042b803be80352802e78027c8021180,
        0x1a88013e800d68006e800077ffa07ff3a7fed47fe6f7fe0b7fda77fd447fce17,
        0xfc7f7fc1e7fbbd7fb5c7fafc7fa9d7fa3e7f9e07f9827f9257f8c97f86d7f811,
        0x7f7b67f75b7f7017f6a87f64f7f5f67f59e7f5477f4f07f4997f4437f3ed7f39,
        0x87f3437f2ef7f29b7f2487f1f57f1a27f1507f0ff7f0ae7f05d7f00d7efbd7ef,
        0x6d7ef1e7eed07ee827ee347ede67ed997ed4d7ed017ecb57ec697ec1e7ebd47e,
        0xb897eb407eaf67eaad7ea647ea1c7e9d47e98c7e9457e8fe7e8b77e8717e82b7,
        0xe7e57e7a07e75b7e7167e6d27e68e7e64a7e6077e5c47e5817e53f7e4fd7e4bb,
        0x7e4797e4387e3f77e3b77e3777e3377e2f77e2b87e2797e23a7e1fb7e1bd7e17,
        0xf7e1417e1047e0c77e08a7e04e7e0117dfd57df997df5e7df237dee87dead7de,
        0x727de387ddfe7ddc47dd8b7dd527dd197dce07dca77dc6f7dc377dbff7dbc87d,
        0xb907db597db227daec7dab57da7f7da497da137d9de7d9a87d9737d93e7d90a7,
        0xd8d57d8a17d86d7d8397d8057d7d27d79f7d76c7d7397d7067d6d47d6a17d66f,
        0x7d63e7d60c7d5da7d5a97d5787d5477d5167d4e67d4b67d4857d4567d4267d3f,
        0x67d3c77d3977d3687d33a7d30b7d2dc7d2ae7d2807d2527d2247d1f67d1c97d1,
        0x9b7d16e7d1417d1147d0e77d0bb7d08f7d0627d0367d00a7cfdf7cfb37cf887c,
        0xf5c7cf317cf067cedb7ceb17ce867ce5c7ce327ce087cdde7cdb47cd8a7cd617,
        0xcd387cd0e7cce57ccbc7cc947cc6b7cc427cc1a7cbf27cbca7cba27cb7a7cb52,
        0x7cb2b7cb037cadc7cab57ca8e7ca677ca407ca1a7c9f37c9cd7c9a77c9817c95,
        0xb7c9357c90f7c8e97c8c47c89f7c8797c8547c82f7c80a7c7e67c7c17c79c7c7,
        0x787c7547c7307c70c7c6e87c6c47c6a07c67d7c6597c6367c6127c5ef7c5cc7c,
        0x5a97c5877c5647c5417c51f7c4fc7c4da7c4b87c4967c4747c4527c4307c40f7,
        0xc3ed7c3cc7c3ab7c3897c3687c3477c3267c3067c2e57c2c47c2a47c2837c263,
        0x7c2437c2237c2037c1e37c1c37c1a37c1847c1647c1457c1257c1067c0e77c0c,
        0x87c0a97c08a7c06b7c04d7c02e7c0107bff17bfd37bfb57bf977bf797bf5b7bf,
        0x3d7bf1f7bf017bee47bec67bea97be8b7be6e7be517be347be177bdfa7bddd7b,
        0xdc07bda47bd877bd6b7bd4e7bd327bd167bcfa7bcde7bcc27bca67bc8a7bc6e7,
        0xbc527bc377bc1b7bc007bbe47bbc97bbae7bb937bb787bb5d7bb427bb277bb0c,
        0x7baf27bad77babd7baa27ba887ba6e7ba537ba397ba1f7ba057b9eb7b9d27b9b,
        0x87b99e7b9847b96b7b9517b9387b91f7b9067b8ec7b8d37b8ba7b8a17b8887b8,
        0x6f7b8577b83e7b8257b80d7b7f47b7dc7b7c47b7ab7b7937b77b7b7637b74b7b,
        0x7337b71b7b7037b6ec7b6d47b6bc7b6a57b68d7b6767b65f7b6477b6307b6197,
        0xb6027b5eb7b5d47b5bd7b5a67b5907b5797b5627b54c7b5357b51f7b5087b4f2,
        0x7b4dc7b4c67b4af7b4997b4837b46d7b4577b4427b42c7b4167b4017b3eb7b3d,
        0x57b3c07b3ab7b3957b3807b36b7b3567b3407b32b7b3167b3017b2ed7b2d87b2,
        0xc37b2ae7b29a7b2857b2717b25c7b2487b2337b21f7b20b7b1f77b1e27b1ce7b,
        0x1ba7b1a67b1927b17f7b16b7b1577b1437b1307b11c7b1097b0f57b0e27b0ce7,
        0xb0bb7b0a87b0957b0817b06e7b05b7b0487b0357b0237b0107affd7afea7afd8,
        0x7afc57afb27afa07af8d7af7b7af697af567af447af327af207af0e7aefc7aee,
        0xa7aed87aec67aeb47aea27ae907ae7f7ae6d7ae5c7ae4a7ae387ae277ae167ae,
        0x047adf37ade27add17adbf7adae7ad9d7ad8c7ad7b7ad6a7ad5a7ad497ad387a,
        0xd277ad177ad067acf57ace57acd57acc47acb47aca37ac937ac837ac737ac637,
        0xac527ac427ac327ac227ac137ac037abf37abe37abd37abc47abb47aba57ab95,
        0x7ab867ab767ab677ab577ab487ab397ab2a7ab1a7ab0b7aafc7aaed7aade7aac,
        0xf7aac07aab27aaa37aa947aa857aa777aa687aa597aa4b7aa3c7aa2e7aa1f7aa,
        0x117aa037a9f47a9e67a9d87a9ca7a9bc7a9ae7a9a07a9927a9847a9767a9687a,
        0x95a7a94d7a93f7a9317a9247a9167a9087a8fb7a8ed7a8e07a8d37a8c57a8b87,
        0xa8ab7a89e7a8907a8837a8767a8697a85c7a84f7a8427a8357a8297a81c7a80f,
        0x7a8027a7f67a7e97a7dd7a7d07a7c47a7b77a7ab7a79e7a7927a7867a7797a76,
        0xd7a7617a7557a7497a73d7a7317a7257a7197a70d7a7017a6f57a6ea7a6de7a6,
        0xd27a6c77a6bb7a6af7a6a47a6987a68d7a6827a6767a66b7a6607a6547a6497a,
        0x63e7a6337a6287a61d7a6127a6077a5fc7a5f17a5e67a5db7a5d17a5c67a5bb7,
        0xa5b17a5a67a59c7a5917a5877a57c7a5727a5677a55d7a5537a5487a53e7a534,
        0x7a52a7a5207a5167a50c7a5027a4f87a4ee7a4e47a4da7a4d07a4c77a4bd7a4b,
        0x37a4aa7a4a07a4977a48d7a4847a47a7a4717a4677a45e7a4557a44c7a4427a4,
        0x397a4307a4277a41e7a4157a40c7a4037a3fa7a3f17a3e87a3e07a3d77a3ce7a,
        0x3c67a3bd7a3b47a3ac7a3a37a39b7a3927a38a7a3827a3797a3717a3697a3617,
        0xa3587a3507a3487a3407a3387a3307a3287a3207a3187a3117a3097a3017a2f9,
        0x7a2f27a2ea7a2e27a2db7a2d37a2cc7a2c47a2bd7a2b67a2ae7a2a77a2a07a29,
        0x87a2917a28a7a2837a27c7a2757a26e7a2677a2607a2597a2527a24c7a2457a2,
        0x3e7a2377a2317a22a7a2237a21d7a2167a2107a20a7a2037a1fd7a1f77a1f07a,
        0x1ea7a1e47a1de7a1d87a1d17a1cb7a1c57a1bf7a1ba7a1b47a1ae7a1a87a1a27,
        0xa19c7a1977a1917a18b7a1867a1807a17b7a1757a1707a16b7a1657a1607a15b,
        0x7a1557a1507a14b7a1467a1417a13c7a1377a1327a12d7a1287a1237a11e7a11,
        0x97a1157a1107a10b7a1077a1027a0fe7a0f97a0f57a0f07a0ec7a0e87a0e37a0,
        0xdf7a0db7a0d67a0d27a0ce7a0ca7a0c67a0c27a0be7a0ba7a0b67a0b37a0af7a,
        0x0ab7a0a77a0a47a0a07a09c7a0997a0957a0927a08e7a08b7a0887a0847a0817,
        0xa07e7a07a7a0777a0747a0717a06e7a06b7a0687a0657a0627a05f7a05d7a05a,
        0x7a0577a0547a0527a04f7a04d7a04a7a0487a0457a0437a0417a03e7a03c7a03,
        0xa7a0387a0357a0337a0317a02f7a02d7a02b7a0297a0277a0267a0247a0227a0,
        0x207a01f7a01d7a01c7a01a7a0197a0177a0167a0147a0137a0127a0117a00f7a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 235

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
        checkHeight grid (reachTick 200 235) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 235 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 235 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P235
