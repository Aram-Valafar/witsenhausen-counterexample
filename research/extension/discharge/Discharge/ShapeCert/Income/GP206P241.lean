import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fd843f4843e6843d2843b884399843748434a8431a842e6842ac8426,
        0xe8422b841e38419784146840f2840998403d83fdd83f7a83f1483eab83e3f83d,
        0xd083d5f83ceb83c7583bfd83b8383b0783a8a83a0b8398b83909838868380383,
        0x77e836f983673835ec83565834de83456833cd83345832bd83234831ab831238,
        0x309a8301282f8a82f0282e7a82df382d6c82ce582c5f82bda82b5482ad082a4b,
        0x829c882944828c282840827be8273e826be8263e825bf82541824c382447823c,
        0xa8234f822d48225a821e182168820f0820788200281f8c81f1781ea281e2e81d,
        0xbb81d4981cd781c6681bf581b8681b1781aa881a3b819ce81961818f68188b81,
        0x820817b78174e816e58167d81616815b08154a814e5814808141c813b9813568,
        0x12f48129281231811d18117181112810b38105580ff780f9a80f3e80ee280e86,
        0x80e2c80dd180d7880d1e80cc680c6d80c1680bbe80b6880b1180abc80a6780a1,
        0x2809be8096a80916808c4808718081f807ce8077d8072c806dc8068c8063d805,
        0xee805a08055280504804b78046a8041e803d2803878033c802f1802a68025d80,
        0x213801ca8018180139800f0800a9800628001b7ffd47ff8e7ff487ff027febd7,
        0xfe787fe347fdf07fdac7fd687fd257fce27fca07fc5d7fc1c7fbda7fb997fb58,
        0x7fb177fad77fa977fa577fa187f9d97f99a7f95b7f91d7f8df7f8a17f8647f82,
        0x77f7ea7f7ae7f7717f7357f6fa7f6be7f6837f6487f60d7f5d37f5997f55f7f5,
        0x257f4ec7f4b37f47a7f4417f4097f3d17f3997f3617f32a7f2f37f2bc7f2857f,
        0x24e7f2187f1e27f1ac7f1777f1417f10c7f0d77f0a37f06e7f03a7f0067efd27,
        0xef9e7ef6b7ef387ef057eed27eea07ee6d7ee3b7ee097edd77eda67ed747ed43,
        0x7ed127ece17ecb17ec807ec507ec207ebf07ebc07eb917eb627eb337eb047ead,
        0x57eaa67ea787ea4a7ea1c7e9ee7e9c07e9927e9657e9387e90b7e8de7e8b17e8,
        0x857e8587e82c7e8007e7d47e7a97e77d7e7527e7267e6fb7e6d07e6a67e67b7e,
        0x6517e6267e5fc7e5d27e5a87e57f7e5557e52c7e5027e4d97e4b07e4877e45f7,
        0xe4367e40e7e3e57e3bd7e3957e36e7e3467e31e7e2f77e2d07e2a87e2817e25a,
        0x7e2347e20d7e1e77e1c07e19a7e1747e14e7e1287e1027e0dd7e0b77e0927e06,
        0xd7e0477e0237dffe7dfd97dfb47df907df6b7df477df237deff7dedb7deb77de,
        0x947de707de4d7de297de067dde37ddc07dd9d7dd7b7dd587dd357dd137dcf17d,
        0xcce7dcac7dc8a7dc697dc477dc257dc047dbe27dbc17dba07db7e7db5d7db3c7,
        0xdb1c7dafb7dada7daba7da997da797da597da397da197d9f97d9d97d9b97d99a,
        0x7d97a7d95b7d93b7d91c7d8fd7d8de7d8bf7d8a07d8827d8637d8447d8267d80,
        0x77d7e97d7cb7d7ad7d78f7d7717d7537d7357d7187d6fa7d6dd7d6bf7d6a27d6,
        0x857d6687d64a7d62e7d6117d5f47d5d77d5bb7d59e7d5827d5657d5497d52d7d,
        0x5117d4f57d4d97d4bd7d4a17d4857d46a7d44e7d4337d4177d3fc7d3e17d3c67,
        0xd3ab7d3907d3757d35a7d33f7d3247d30a7d2ef7d2d57d2ba7d2a07d2867d26c,
        0x7d2527d2387d21e7d2047d1ea7d1d17d1b77d19d7d1847d16b7d1517d1387d11,
        0xf7d1067d0ed7d0d47d0bb7d0a27d0897d0707d0587d03f7d0277d00e7cff67cf,
        0xde7cfc67cfae7cf957cf7d7cf667cf4e7cf367cf1e7cf077ceef7ced77cec07c,
        0xea97ce917ce7a7ce637ce4c7ce357ce1e7ce077cdf07cdd97cdc27cdac7cd957,
        0xcd7e7cd687cd517cd3b7cd257cd0f7ccf87cce27cccc7ccb67cca07cc8a7cc75,
        0x7cc5f7cc497cc347cc1e7cc097cbf37cbde7cbc87cbb37cb9e7cb897cb747cb5,
        0xf7cb4a7cb357cb207cb0b7caf67cae27cacd7cab97caa47ca907ca7b7ca677ca,
        0x537ca3e7ca2a7ca167ca027c9ee7c9da7c9c67c9b27c99f7c98b7c9777c9647c,
        0x9507c93d7c9297c9167c9027c8ef7c8dc7c8c97c8b67c8a37c8907c87d7c86a7,
        0xc8577c8447c8317c81f7c80c7c7f97c7e77c7d47c7c27c7b07c79d7c78b7c779,
        0x7c7667c7547c7427c7307c71e7c70c7c6fa7c6e97c6d77c6c57c6b47c6a27c69,
        0x07c67f7c66d7c65c7c64b7c6397c6287c6177c6067c5f47c5e37c5d27c5c17c5,
        0xb07c5a07c58f7c57e7c56d7c55c7c54c7c53b7c52b7c51a7c50a7c4f97c4e97c,
        0x4d97c4c87c4b87c4a87c4987c4887c4787c4687c4587c4487c4387c4287c4197,
        0xc4097c3f97c3ea7c3da7c3ca7c3bb7c3ac7c39c7c38d7c37e7c36e7c35f7c350,
        0x7c3417c3327c3237c3147c3057c2f67c2e77c2d87c2c97c2bb7c2ac7c29d7c28,
        0xf7c2807c2727c2637c2557c2477c2387c22a7c21c7c20e7c1ff7c1f17c1e37c1,
        0xd57c1c77c1b97c1ab7c19e7c1907c1827c1747c1677c1597c14b7c13e7c1307c,
        0x1237c1157c1087c0fb7c0ed7c0e07c0d37c0c67c0b97c0ac7c09e7c0917c0857,
        0xc0787c06b7c05e7c0517c0447c0387c02b7c01e7c0127c0057bff97bfec7bfe0,
        0x7bfd37bfc77bfbb7bfae7bfa27bf967bf8a7bf7e7bf727bf667bf5a7bf4e7bf4,
        0x27bf367bf2a7bf1e7bf127bf077befb7beef7bee47bed87becd7bec17beb67be,
        0xaa7be9f7be947be887be7d7be727be677be5c7be517be467be3b7be307be257b,
        0xe1a7be0f7be047bdf97bdef7bde47bdd97bdcf7bdc47bdba7bdaf7bda57bd9a7,
        0xbd907bd857bd7b7bd717bd677bd5c7bd527bd487bd3e7bd347bd2a7bd207bd16,
        0x7bd0c7bd027bcf97bcef7bce57bcdb7bcd27bcc87bcbf7bcb57bcab7bca27bc9,
        0x97bc8f7bc867bc7d7bc737bc6a7bc617bc587bc4e7bc457bc3c7bc337bc2a7bc,
        0x217bc187bc107bc077bbfe7bbf57bbec7bbe47bbdb7bbd37bbca7bbc17bbb97b,
        0xbb07bba87bba07bb977bb8f7bb877bb7f7bb767bb6e7bb667bb5e7bb567bb4e7,
        0xbb467bb3e7bb367bb2e7bb267bb1f7bb177bb0f7bb077bb007baf87baf17bae9,
        0x7bae27bada7bad37bacb7bac47babd7bab57baae7baa77baa07ba997ba927ba8,
        0xb7ba837ba7d7ba767ba6f7ba687ba617ba5a7ba537ba4d7ba467ba3f7ba397ba,
        0x327ba2c7ba257ba1f7ba187ba127ba0c7ba057b9ff7b9f97b9f37b9ec7b9e67b,
        0x9e07b9da7b9d47b9ce7b9c87b9c27b9bc7b9b77b9b17b9ab7b9a57b9a07b99a7,
        0xb9947b98f7b9897b9847b97e7b9797b9747b96e7b9697b9647b95e7b9597b954,
        0x7b94f7b94a7b9457b9407b93b7b9367b9317b92c7b9277b9237b91e7b9197b91,
        0x47b9107b90b7b9077b9027b8fe7b8f97b8f57b8f07b8ec7b8e87b8e47b8df7b8,
        0xdb7b8d77b8d37b8cf7b8cb7b8c77b8c37b8bf7b8bb7b8b77b8b37b8b07b8ac7b,
        0x8a87b8a57b8a17b89d7b89a7b8967b8937b8907b88c7b8897b8867b8827b87f7,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8617b85e7b85c7b859,
        0x7b8567b8547b8517b84e7b84c7b8497b8477b8457b8427b8407b83e7b83b7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x207b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843ff843f9843ed843dc843c5843a8843868435f8433284300842c98428d8424,
        0xc84207841bd8416e8411c840c58406b8400d83fac83f4783ee083e7583e0783d,
        0x9783d2583cb083c3883bbf83b4483ac883a4a839ca83949838c783844837c083,
        0x73b836b68362f835a8835218349983411833898330083278831ef83167830de8,
        0x305682fcd82f4582ebe82e3682daf82d2882ca282c1c82b9782b1282a8d82a09,
        0x829868290382881827ff8277e826fd8267e825fe825808250282485824088238,
        0xc82311822978221d821a48212c820b48203d81fc781f5181edc81e6881df481d,
        0x8281d0f81c9e81c2d81bbd81b4e81adf81a7181a04819978192b818c08185581,
        0x7eb8178281719816b18164a815e38157d81517814b28144e813ea81387813258,
        0x12c38126181201811a181141810e2810848102680fc980f6c80f1080eb480e59,
        0x80dfe80da480d4b80cf280c9980c4180bea80b9380b3c80ae680a9180a3c809e,
        0x88099480940808ed8089a80848807f6807a58075480704806b48066580616805,
        0xc7805798052b804de8049180444803f8803ac8036180316802cc802818023880,
        0x1ee801a58015d80114800cd800858003e7fff77ffb17ff6b7ff257fee07fe9b7,
        0xfe567fe127fdce7fd8a7fd477fd047fcc17fc7e7fc3c7fbfb7fbb97fb787fb37,
        0x7faf77fab77fa777fa377f9f87f9b97f97a7f93c7f8fe7f8c07f8837f8457f80,
        0x87f7cc7f78f7f7537f7177f6dc7f6a07f6657f62b7f5f07f5b67f57c7f5427f5,
        0x097f4cf7f4967f45e7f4257f3ed7f3b57f37d7f3457f30e7f2d77f2a07f26a7f,
        0x2337f1fd7f1c77f1917f15c7f1277f0f27f0bd7f0887f0547f0207efec7efb87,
        0xef857ef517ef1e7eeeb7eeb97ee867ee547ee227edf07edbe7ed8d7ed5c7ed2b,
        0x7ecfa7ecc97ec987ec687ec387ec087ebd87eba97eb797eb4a7eb1b7eaec7eab,
        0xe7ea8f7ea617ea337ea057e9d77e9a97e97c7e94e7e9217e8f47e8c87e89b7e8,
        0x6f7e8427e8167e7ea7e7be7e7937e7677e73c7e7117e6e67e6bb7e6907e6667e,
        0x63b7e6117e5e77e5bd7e5937e56a7e5407e5177e4ee7e4c57e49c7e4737e44a7,
        0xe4227e3fa7e3d17e3a97e3817e35a7e3327e30a7e2e37e2bc7e2957e26e7e247,
        0x7e2207e1fa7e1d37e1ad7e1877e1617e13b7e1157e0ef7e0ca7e0a47e07f7e05,
        0xa7e0357e0107dfeb7dfc77dfa27df7e7df597df357df117deed7dec97dea67de,
        0x827de5e7de3b7de187ddf57ddd27ddaf7dd8c7dd697dd477dd247dd027dce07d,
        0xcbd7dc9b7dc797dc587dc367dc147dbf37dbd17dbb07db8f7db6e7db4d7db2c7,
        0xdb0b7daeb7daca7daaa7da897da697da497da297da097d9e97d9c97d9aa7d98a,
        0x7d96a7d94b7d92c7d90d7d8ee7d8cf7d8b07d8917d8727d8547d8357d8177d7f,
        0x87d7da7d7bc7d79e7d7807d7627d7447d7267d7097d6eb7d6ce7d6b17d6937d6,
        0x767d6597d63c7d61f7d6027d5e57d5c97d5ac7d5907d5737d5577d53b7d51f7d,
        0x5037d4e77d4cb7d4af7d4937d4777d45c7d4407d4257d40a7d3ee7d3d37d3b87,
        0xd39d7d3827d3677d34c7d3327d3177d2fd7d2e27d2c87d2ad7d2937d2797d25f,
        0x7d2457d22b7d2117d1f77d1dd7d1c47d1aa7d1917d1777d15e7d1457d12b7d11,
        0x27d0f97d0e07d0c77d0ae7d0967d07d7d0647d04c7d0337d01b7d0027cfea7cf,
        0xd27cfba7cfa17cf897cf717cf5a7cf427cf2a7cf127cefb7cee37cecc7ceb47c,
        0xe9d7ce867ce6e7ce577ce407ce297ce127cdfb7cde47cdce7cdb77cda07cd8a7,
        0xcd737cd5d7cd467cd307cd1a7cd037cced7ccd77ccc17ccab7cc957cc807cc6a,
        0x7cc547cc3e7cc297cc137cbfe7cbe87cbd37cbbe7cba97cb937cb7e7cb697cb5,
        0x47cb3f7cb2a7cb167cb017caec7cad77cac37caae7ca9a7ca857ca717ca5d7ca,
        0x487ca347ca207ca0c7c9f87c9e47c9d07c9bc7c9a97c9957c9817c96d7c95a7c,
        0x9467c9337c91f7c90c7c8f97c8e67c8d27c8bf7c8ac7c8997c8867c8737c8607,
        0xc84d7c83b7c8287c8157c8037c7f07c7de7c7cb7c7b97c7a67c7947c7827c770,
        0x7c75d7c74b7c7397c7277c7157c7037c6f27c6e07c6ce7c6bc7c6ab7c6997c68,
        0x87c6767c6657c6537c6427c6317c61f7c60e7c5fd7c5ec7c5db7c5ca7c5b97c5,
        0xa87c5977c5867c5767c5657c5547c5447c5337c5227c5127c5027c4f17c4e17c,
        0x4d17c4c07c4b07c4a07c4907c4807c4707c4607c4507c4407c4307c4207c4117,
        0xc4017c3f17c3e27c3d27c3c37c3b37c3a47c3957c3857c3767c3677c3587c348,
        0x7c3397c32a7c31b7c30c7c2fd7c2ee7c2e07c2d17c2c27c2b37c2a57c2967c28,
        0x87c2797c26b7c25c7c24e7c23f7c2317c2237c2157c2077c1f87c1ea7c1dc7c1,
        0xce7c1c07c1b27c1a57c1977c1897c17b7c16d7c1607c1527c1457c1377c12a7c,
        0x11c7c10f7c1017c0f47c0e77c0da7c0cc7c0bf7c0b27c0a57c0987c08b7c07e7,
        0xc0717c0647c0577c04b7c03e7c0317c0257c0187c00b7bfff7bff27bfe67bfd9,
        0x7bfcd7bfc17bfb47bfa87bf9c7bf907bf847bf787bf6c7bf607bf547bf487bf3,
        0xc7bf307bf247bf187bf0d7bf017bef57beea7bede7bed27bec77bebc7beb07be,
        0xa57be997be8e7be837be787be6c7be617be567be4b7be407be357be2a7be1f7b,
        0xe147be0a7bdff7bdf47bde97bddf7bdd47bdc97bdbf7bdb47bdaa7bd9f7bd957,
        0xbd8b7bd807bd767bd6c7bd627bd577bd4d7bd437bd397bd2f7bd257bd1b7bd11,
        0x7bd077bcfe7bcf47bcea7bce07bcd77bccd7bcc37bcba7bcb07bca77bc9d7bc9,
        0x47bc8b7bc817bc787bc6f7bc657bc5c7bc537bc4a7bc417bc387bc2f7bc267bc,
        0x1d7bc147bc0b7bc027bbfa7bbf17bbe87bbdf7bbd77bbce7bbc67bbbd7bbb57b,
        0xbac7bba47bb9b7bb937bb8b7bb837bb7a7bb727bb6a7bb627bb5a7bb527bb4a7,
        0xbb427bb3a7bb327bb2a7bb227bb1b7bb137bb0b7bb047bafc7baf47baed7bae5,
        0x7bade7bad67bacf7bac87bac07bab97bab27baab7baa37ba9c7ba957ba8e7ba8,
        0x77ba807ba797ba727ba6b7ba647ba5e7ba577ba507ba497ba437ba3c7ba367ba,
        0x2f7ba287ba227ba1c7ba157ba0f7ba087ba027b9fc7b9f67b9ef7b9e97b9e37b,
        0x9dd7b9d77b9d17b9cb7b9c57b9bf7b9ba7b9b47b9ae7b9a87b9a27b99d7b9977,
        0xb9927b98c7b9877b9817b97c7b9767b9717b96c7b9667b9617b95c7b9577b951,
        0x7b94c7b9477b9427b93d7b9387b9337b92f7b92a7b9257b9207b91b7b9177b91,
        0x27b90d7b9097b9047b9007b8fb7b8f77b8f37b8ee7b8ea7b8e67b8e17b8dd7b8,
        0xd97b8d57b8d17b8cd7b8c97b8c57b8c17b8bd7b8b97b8b57b8b27b8ae7b8aa7b,
        0x8a67b8a37b89f7b89c7b8987b8957b8917b88e7b88b7b8877b8847b8817b87e7,
        0xb87a7b8777b8747b8717b86e7b86b7b8687b8657b8637b8607b85d7b85a7b858,
        0x7b8557b8527b8507b84d7b84b7b8487b8467b8437b8417b83f7b83d7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8267b8257b8237b8217b8,
        0x207b81e7b81c7b81b7b8197b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 241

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
        checkHeight grid (reachTick 206 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P241
