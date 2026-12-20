import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bee86bba86b6386aeb86a54869a3868d4867f1866f7865eb864cf863a,
        0x7862738613685ff185ea885d5b85c0c85abb8596985818856ca8557d85431852,
        0xe9851a48506284f2584dea84cb484b8384a558492c84807846e5845c9844b184,
        0x39c8428c841808407883f7383e7483d7783c7e83b8983a98839aa838bf837d88,
        0x36f483613835368345b83384832b0831de8310f8304382f7a82eb382def82d2e,
        0x82c6e82bb282af782a3f82989828d68282482775826c88261d82573824cc8242,
        0x682383822e182241821a3821068206b81fd281f3b81ea581e1081d7d81cec81c,
        0x5c81bcd81b4081ab581a2a819a181919818938180e8178a81707816868160581,
        0x586815088148b8140f813958131b812a28122b811b48113f810ca8105680fe48,
        0x0f7280f0180e9180e2280db480d4780cdb80c6f80c0480b9b80b3180ac980a62,
        0x809fb8099580930808cb8086880805807a280741806e08067f80620805c18056,
        0x380505804a88044c803f0803958033b802e1802888022f801d78017f80128800,
        0xd28007c800277ffd27ff7e7ff2a7fed77fe847fe327fde07fd8f7fd3e7fcee7f,
        0xc9e7fc4f7fc007fbb27fb647fb177faca7fa7d7fa317f9e67f99a7f9507f9057,
        0xf8bb7f8727f8297f7e07f7987f7507f7087f6c17f67a7f6347f5ee7f5a87f563,
        0x7f51e7f4da7f4957f4527f40e7f3cb7f3887f3467f3047f2c27f2817f2407f1f,
        0xf7f1be7f17e7f13e7f0ff7f0c07f0817f0427f0047efc67ef897ef4b7ef0e7ee,
        0xd17ee957ee597ee1d7ede17eda67ed6b7ed307ecf57ecbb7ec817ec477ec0e7e,
        0xbd57eb9c7eb637eb2b7eaf27eabb7ea837ea4b7ea147e9dd7e9a77e9707e93a7,
        0xe9047e8ce7e8997e8637e82e7e7f97e7c57e7907e75c7e7287e6f57e6c17e68e,
        0x7e65b7e6287e5f57e5c37e5917e55e7e52d7e4fb7e4ca7e4987e4677e4377e40,
        0x67e3d57e3a57e3757e3457e3167e2e67e2b77e2887e2597e22a7e1fc7e1cd7e1,
        0x9f7e1717e1437e1157e0e87e0bb7e08e7e0617e0347e0077dfdb7dfae7df827d,
        0xf567df2b7deff7ded37dea87de7d7de527de277ddfc7ddd27dda87dd7d7dd537,
        0xdd297dd007dcd67dcad7dc837dc5a7dc317dc087dbe07dbb77db8f7db667db3e,
        0x7db167daee7dac77da9f7da787da507da297da027d9db7d9b57d98e7d9687d94,
        0x17d91b7d8f57d8cf7d8a97d8837d85e7d8387d8137d7ee7d7c97d7a47d77f7d7,
        0x5a7d7367d7117d6ed7d6c97d6a57d6817d65d7d6397d6167d5f27d5cf7d5ab7d,
        0x5887d5657d5427d5207d4fd7d4da7d4b87d4957d4737d4517d42f7d40d7d3eb7,
        0xd3ca7d3a87d3877d3657d3447d3237d3027d2e17d2c07d29f7d27f7d25e7d23e,
        0x7d21d7d1fd7d1dd7d1bd7d19d7d17d7d15d7d13e7d11e7d0ff7d0e07d0c07d0a,
        0x17d0827d0637d0447d0267d0077cfe87cfca7cfab7cf8d7cf6f7cf517cf337cf,
        0x157cef77ced97cebc7ce9e7ce817ce637ce467ce297ce0c7cdef7cdd27cdb57c,
        0xd987cd7b7cd5f7cd427cd267cd0a7cced7ccd17ccb57cc997cc7d7cc617cc457,
        0xcc2a7cc0e7cbf37cbd77cbbc7cba17cb857cb6a7cb4f7cb347cb1a7caff7cae4,
        0x7cac97caaf7ca947ca7a7ca607ca457ca2b7ca117c9f77c9dd7c9c37c9a97c99,
        0x07c9767c95c7c9437c92a7c9107c8f77c8de7c8c57c8ac7c8937c87a7c8617c8,
        0x487c82f7c8177c7fe7c7e67c7cd7c7b57c79d7c7847c76c7c7547c73c7c7247c,
        0x70c7c6f47c6dd7c6c57c6ad7c6967c67e7c6677c6507c6387c6217c60a7c5f37,
        0xc5dc7c5c57c5ae7c5977c5817c56a7c5537c53d7c5267c5107c4fa7c4e37c4cd,
        0x7c4b77c4a17c48b7c4757c45f7c4497c4337c41d7c4087c3f27c3dd7c3c77c3b,
        0x27c39c7c3877c3727c35d7c3477c3327c31d7c3087c2f37c2df7c2ca7c2b57c2,
        0xa07c28c7c2777c2637c24e7c23a7c2267c2117c1fd7c1e97c1d57c1c17c1ad7c,
        0x1997c1857c1717c15e7c14a7c1367c1237c10f7c0fc7c0e87c0d57c0c27c0ae7,
        0xc09b7c0887c0757c0627c04f7c03c7c0297c0167c0047bff17bfde7bfcc7bfb9,
        0x7bfa67bf947bf827bf6f7bf5d7bf4b7bf397bf267bf147bf027bef07bede7bec,
        0xc7bebb7bea97be977be857be747be627be517be3f7be2e7be1c7be0b7bdfa7bd,
        0xe97bdd77bdc67bdb57bda47bd937bd827bd717bd617bd507bd3f7bd2e7bd1e7b,
        0xd0d7bcfd7bcec7bcdc7bccb7bcbb7bcaa7bc9a7bc8a7bc7a7bc6a7bc5a7bc4a7,
        0xbc3a7bc2a7bc1a7bc0a7bbfa7bbea7bbdb7bbcb7bbbc7bbac7bb9c7bb8d7bb7e,
        0x7bb6e7bb5f7bb507bb407bb317bb227bb137bb047baf57bae67bad77bac87bab,
        0x97baab7ba9c7ba8d7ba7e7ba707ba617ba537ba447ba367ba277ba197ba0b7b9,
        0xfd7b9ee7b9e07b9d27b9c47b9b67b9a87b99a7b98c7b97e7b9707b9637b9557b,
        0x9477b93a7b92c7b91e7b9117b9037b8f67b8e97b8db7b8ce7b8c17b8b37b8a67,
        0xb8997b88c7b87f7b8727b8657b8587b84b7b83e7b8327b8257b8187b80b7b7ff,
        0x7b7f27b7e67b7d97b7cd7b7c07b7b47b7a77b79b7b78f7b7837b7767b76a7b75,
        0xe7b7527b7467b73a7b72e7b7227b7167b70b7b6ff7b6f37b6e77b6dc7b6d07b6,
        0xc57b6b97b6ad7b6a27b6977b68b7b6807b6757b6697b65e7b6537b6487b63d7b,
        0x6327b6277b61c7b6117b6067b5fb7b5f07b5e57b5db7b5d07b5c57b5bb7b5b07,
        0xb5a57b59b7b5907b5867b57c7b5717b5677b55d7b5527b5487b53e7b5347b52a,
        0x7b5207b5167b50c7b5027b4f87b4ee7b4e47b4db7b4d17b4c77b4be7b4b47b4a,
        0xa7b4a17b4977b48e7b4847b47b7b4727b4687b45f7b4567b44d7b4437b43a7b4,
        0x317b4287b41f7b4167b40d7b4047b3fc7b3f37b3ea7b3e17b3d97b3d07b3c77b,
        0x3bf7b3b67b3ae7b3a57b39d7b3947b38c7b3847b37b7b3737b36b7b3637b35b7,
        0xb3527b34a7b3427b33a7b3327b32b7b3237b31b7b3137b30b7b3047b2fc7b2f4,
        0x7b2ed7b2e57b2dd7b2d67b2cf7b2c77b2c07b2b87b2b17b2aa7b2a37b29b7b29,
        0x47b28d7b2867b27f7b2787b2717b26a7b2637b25c7b2557b24f7b2487b2417b2,
        0x3b7b2347b22d7b2277b2207b21a7b2137b20d7b2077b2007b1fa7b1f47b1ed7b,
        0x1e77b1e17b1db7b1d57b1cf7b1c97b1c37b1bd7b1b77b1b17b1ac7b1a67b1a07,
        0xb19a7b1957b18f7b18a7b1847b17f7b1797b1747b16e7b1697b1647b15e7b159,
        0x7b1547b14f7b14a7b1457b13f7b13a7b1357b1317b12c7b1277b1227b11d7b11,
        0x87b1147b10f7b10a7b1067b1017b0fd7b0f87b0f47b0f07b0eb7b0e77b0e37b0,
        0xde7b0da7b0d67b0d27b0ce7b0ca7b0c67b0c27b0be7b0ba7b0b67b0b27b0af7b,
        0x0ab7b0a77b0a37b0a07b09c7b0997b0957b0927b08e7b08b7b0887b0847b0817,
        0xb07e7b07b7b0777b0747b0717b06e7b06b7b0687b0657b0637b0607b05d7b05a,
        0x7b0577b0557b0527b0507b04d7b04b7b0487b0467b0437b0417b03f7b03c7b03,
        0xa7b0387b0367b0347b0327b0307b02e7b02c7b02a7b0287b0267b0247b0237b0,
        0x217b01f7b01e7b01c7b01b7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bf786bd486b8e86b2686a9f869fb8693b8686286773866708655b864398630,
        0xb861d38609185f4a85dff85cb185b6185a10858bf8576f85621854d58538b852,
        0x448510184fc284e8684d4d84c1a84aea849bf8489884775846568453b8442584,
        0x31384205840fb83ff483ef283df483cf983c0283b0f83a20839338384b837658,
        0x3683835a4834c8833ef833198324683176830a882fde82f1682e5182d8e82ccd,
        0x82c0f82b5482a9b829e48292f8287d827cc8271e82672825c78251f82479823d,
        0x48233182291821f282154820b88201e81f8681eef81e5a81dc681d3481ca481c,
        0x1481b8681afa81a6f819e58195d818d681850817cb81748816c681645815c581,
        0x547814c98144d813d281357812de81266811ef8117981104810908101d80fab8,
        0x0f3980ec980e5a80deb80d7d80d1180ca580c3a80bcf80b6680afd80a9580a2e,
        0x809c880962808fd8089980836807d38077180710806af80650805f0805928053,
        0x4804d78047a8041e803c3803688030e802b48025b80203801ab80154800fd800,
        0xa7800517fffc7ffa87ff547ff007fead7fe5b7fe097fdb87fd677fd167fcc67f,
        0xc777fc287fbd97fb8b7fb3d7faf07faa47fa577fa0b7f9c07f9757f92a7f8e07,
        0xf8977f84d7f8047f7bc7f7747f72c7f6e57f69e7f6577f6117f5cb7f5867f541,
        0x7f4fc7f4b77f4737f4307f3ed7f3aa7f3677f3257f2e37f2a17f2607f21f7f1d,
        0xf7f19e7f15e7f11f7f0df7f0a07f0627f0237efe57efa77ef6a7ef2d7eef07ee,
        0xb37ee777ee3b7edff7edc37ed887ed4d7ed137ecd87ec9e7ec647ec2b7ebf17e,
        0xbb87eb7f7eb477eb0e7ead67ea9f7ea677ea307e9f97e9c27e98b7e9557e91f7,
        0xe8e97e8b37e87e7e8497e8147e7df7e7ab7e7767e7427e70e7e6db7e6a77e674,
        0x7e6417e60e7e5dc7e5aa7e5777e5467e5147e4e27e4b17e4807e44f7e41e7e3e,
        0xe7e3bd7e38d7e35d7e32d7e2fe7e2ce7e29f7e2707e2417e2137e1e47e1b67e1,
        0x887e15a7e12c7e0ff7e0d17e0a47e0777e04a7e01d7dff17dfc47df987df6c7d,
        0xf407df157dee97debe7de927de677de3d7de127dde77ddbd7dd927dd687dd3e7,
        0xdd157dceb7dcc17dc987dc6f7dc467dc1d7dbf47dbcb7dba37db7b7db527db2a,
        0x7db027dadb7dab37da8b7da647da3d7da167d9ef7d9c87d9a17d97b7d9547d92,
        0xe7d9087d8e27d8bc7d8967d8717d84b7d8267d8007d7db7d7b67d7917d76d7d7,
        0x487d7247d6ff7d6db7d6b77d6937d66f7d64b7d6277d6047d5e07d5bd7d59a7d,
        0x5777d5547d5317d50e7d4ec7d4c97d4a77d4847d4627d4407d41e7d3fc7d3da7,
        0xd3b97d3977d3767d3557d3337d3127d2f17d2d07d2b07d28f7d26e7d24e7d22d,
        0x7d20d7d1ed7d1cd7d1ad7d18d7d16d7d14e7d12e7d10f7d0ef7d0d07d0b17d09,
        0x27d0737d0547d0357d0167cff87cfd97cfbb7cf9c7cf7e7cf607cf427cf247cf,
        0x067cee87cecb7cead7ce8f7ce727ce557ce377ce1a7cdfd7cde07cdc37cda67c,
        0xd8a7cd6d7cd517cd347cd187ccfb7ccdf7ccc37cca77cc8b7cc6f7cc537cc387,
        0xcc1c7cc007cbe57cbca7cbae7cb937cb787cb5d7cb427cb277cb0c7caf17cad7,
        0x7cabc7caa27ca877ca6d7ca527ca387ca1e7ca047c9ea7c9d07c9b67c99d7c98,
        0x37c9697c9507c9367c91d7c9047c8ea7c8d17c8b87c89f7c8867c86d7c8547c8,
        0x3c7c8237c80a7c7f27c7d97c7c17c7a97c7907c7787c7607c7487c7307c7187c,
        0x7007c6e97c6d17c6b97c6a27c68a7c6737c65b7c6447c62d7c6167c5ff7c5e87,
        0xc5d17c5ba7c5a37c58c7c5757c55f7c5487c5327c51b7c5057c4ee7c4d87c4c2,
        0x7c4ac7c4967c4807c46a7c4547c43e7c4287c4137c3fd7c3e77c3d27c3bc7c3a,
        0x77c3927c37c7c3677c3527c33d7c3287c3137c2fe7c2e97c2d47c2bf7c2ab7c2,
        0x967c2827c26d7c2597c2447c2307c21c7c2077c1f37c1df7c1cb7c1b77c1a37c,
        0x18f7c17b7c1687c1547c1407c12d7c1197c1057c0f27c0df7c0cb7c0b87c0a57,
        0xc0927c07e7c06b7c0587c0457c0337c0207c00d7bffa7bfe77bfd57bfc27bfb0,
        0x7bf9d7bf8b7bf787bf667bf547bf427bf2f7bf1d7bf0b7bef97bee77bed57bec,
        0x47beb27bea07be8e7be7d7be6b7be597be487be367be257be147be027bdf17bd,
        0xe07bdcf7bdbe7bdad7bd9c7bd8b7bd7a7bd697bd587bd477bd377bd267bd157b,
        0xd057bcf47bce47bcd37bcc37bcb37bca27bc927bc827bc727bc627bc527bc427,
        0xbc327bc227bc127bc027bbf27bbe37bbd37bbc37bbb47bba47bb957bb857bb76,
        0x7bb677bb577bb487bb397bb2a7bb1a7bb0b7bafc7baed7bade7bad07bac17bab,
        0x27baa37ba947ba867ba777ba697ba5a7ba4b7ba3d7ba2f7ba207ba127ba047b9,
        0xf57b9e77b9d97b9cb7b9bd7b9af7b9a17b9937b9857b9777b96a7b95c7b94e7b,
        0x9407b9337b9257b9187b90a7b8fd7b8ef7b8e27b8d57b8c77b8ba7b8ad7b8a07,
        0xb8937b8857b8787b86b7b85f7b8527b8457b8387b82b7b81e7b8127b8057b7f8,
        0x7b7ec7b7df7b7d37b7c67b7ba7b7ae7b7a17b7957b7897b77d7b7707b7647b75,
        0x87b74c7b7407b7347b7287b71c7b7107b7057b6f97b6ed7b6e27b6d67b6ca7b6,
        0xbf7b6b37b6a87b69c7b6917b6867b67a7b66f7b6647b6597b64d7b6427b6377b,
        0x62c7b6217b6167b60b7b6007b5f67b5eb7b5e07b5d57b5cb7b5c07b5b57b5ab7,
        0xb5a07b5967b58b7b5817b5767b56c7b5627b5587b54d7b5437b5397b52f7b525,
        0x7b51b7b5117b5077b4fd7b4f37b4e97b4e07b4d67b4cc7b4c27b4b97b4af7b4a,
        0x67b49c7b4937b4897b4807b4767b46d7b4647b45a7b4517b4487b43f7b4367b4,
        0x2d7b4247b41b7b4127b4097b4007b3f77b3ee7b3e67b3dd7b3d47b3cc7b3c37b,
        0x3ba7b3b27b3a97b3a17b3987b3907b3887b37f7b3777b36f7b3677b35f7b3567,
        0xb34e7b3467b33e7b3367b32e7b3277b31f7b3177b30f7b3077b3007b2f87b2f0,
        0x7b2e97b2e17b2da7b2d27b2cb7b2c37b2bc7b2b57b2ad7b2a67b29f7b2987b29,
        0x17b28a7b2827b27b7b2747b26e7b2677b2607b2597b2527b24b7b2457b23e7b2,
        0x377b2317b22a7b2247b21d7b2177b2107b20a7b2037b1fd7b1f77b1f17b1ea7b,
        0x1e47b1de7b1d87b1d27b1cc7b1c67b1c07b1ba7b1b47b1ae7b1a97b1a37b19d7,
        0xb1987b1927b18c7b1877b1817b17c7b1767b1717b16c7b1667b1617b15c7b156,
        0x7b1517b14c7b1477b1427b13d7b1387b1337b12e7b1297b1247b1207b11b7b11,
        0x67b1117b10d7b1087b1047b0ff7b0fb7b0f67b0f27b0ed7b0e97b0e57b0e07b0,
        0xdc7b0d87b0d47b0d07b0cc7b0c87b0c47b0c07b0bc7b0b87b0b47b0b07b0ad7b,
        0x0a97b0a57b0a27b09e7b09a7b0977b0937b0907b08d7b0897b0867b0837b07f7,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05e7b05c7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0337b0317b02f7b02d7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0087b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 251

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
        checkHeight grid (reachTick 204 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P251
