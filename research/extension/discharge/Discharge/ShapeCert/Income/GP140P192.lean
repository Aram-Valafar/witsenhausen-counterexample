import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ff977fe577fc277f9377f5677f0e77eb777e5677de977d7177ced77c6,
        0x177bca77b2a77a82779d27791b7785d77799776cf776007752d7745577379772,
        0x9a771b8770d376fed76f0376e1976d2e76c4176b5476a67769787688a7679c76,
        0x6ae765c0764d3763e7762fb76211761277603e75f5675e7075d8b75ca775bc57,
        0x5ae475a04759267584a7576f75695755bd754e7754127533f7526d7519d750cf,
        0x7500274f3774e6d74da574cde74c1a74b5674a95749d474916748597479d746e,
        0x37462a74573744bd7440974356742a5741f5741467409973fed73f4273e9973d,
        0xf173d4a73ca573c0173b5e73abc73a1c7397d738df73842737a67370c7367273,
        0x5da73543734ad7341873384732f273260731cf7313f730b17302372f9672f0b7,
        0x2e8072df672d6d72ce572c5e72bd872b5372acf72a4b729c972947728c672846,
        0x727c772749726cb7264e725d272557724dd72463723ea72372722fb722847220,
        0xe7219972124720b07203d71fcb71f5971ee871e7771e0871d9971d2a71cbc71c,
        0x4f71be271b7671b0b71aa071a36719cc71963718fb718937182c717c57175f71,
        0x6f97169471630715cc7156871505714a371441713e07137f7131f712bf7125f7,
        0x1200711a271144710e77108a7102d70fd170f7570f1a70ec070e6570e0b70db2,
        0x70d5970d0170ca870c5170bfa70ba370b4c70af670aa170a4b709f7709a27094,
        0xe708fb708a77085470802707b07075e7070d706bc7066b7061b705cb7057b705,
        0x2c704dd7048e70440703f2703a5703587030b702be7027270226701db7019070,
        0x145700fa700b0700667001c6ffd36ff8a6ff416fef96feb06fe696fe216fdda6,
        0xfd936fd4c6fd066fcc06fc7a6fc346fbef6fbaa6fb656fb216fadd6fa996fa55,
        0x6fa126f9cf6f98c6f9496f9076f8c56f8836f8416f8006f7bf6f77e6f73d6f6f,
        0xd6f6bd6f67d6f63d6f5fe6f5bf6f5806f5416f5036f4c56f4876f4496f40b6f3,
        0xce6f3916f3546f3176f2db6f29f6f2636f2276f1eb6f1b06f1756f13a6f0ff6f,
        0x0c56f08a6f0506f0166efdd6efa36ef6a6ef316eef86eebf6ee876ee4e6ee166,
        0xedde6eda76ed6f6ed386ed016ecca6ec936ec5c6ec266ebf06ebb96eb846eb4e,
        0x6eb186eae36eaae6ea796ea446ea106e9db6e9a76e9736e93f6e90b6e8d76e8a,
        0x46e8716e83e6e80b6e7d86e7a56e7736e7416e70f6e6dd6e6ab6e6796e6486e6,
        0x166e5e56e5b46e5836e5536e5226e4f26e4c26e4916e4626e4326e4026e3d36e,
        0x3a36e3746e3456e3166e2e76e2b96e28a6e25c6e22e6e2006e1d26e1a46e1776,
        0xe1496e11c6e0ef6e0c26e0956e0686e03b6e00f6dfe26dfb66df8a6df5e6df32,
        0x6df066dedb6deaf6de846de596de2e6de036ddd86ddad6dd836dd586dd2e6dd0,
        0x46dcda6dcb06dc866dc5c6dc336dc096dbe06dbb76db8e6db656db3c6db136da,
        0xeb6dac26da9a6da726da4a6da226d9fa6d9d26d9aa6d9836d95b6d9346d90d6d,
        0x8e66d8bf6d8986d8716d84a6d8246d7fd6d7d76d7b16d78b6d7656d73f6d7196,
        0xd6f36d6ce6d6a86d6836d65e6d6396d6136d5ef6d5ca6d5a56d5806d55c6d537,
        0x6d5136d4ef6d4cb6d4a76d4836d45f6d43b6d4186d3f46d3d16d3ad6d38a6d36,
        0x76d3446d3216d2fe6d2dc6d2b96d2966d2746d2526d22f6d20d6d1eb6d1c96d1,
        0xa76d1866d1646d1426d1216d0ff6d0de6d0bd6d09c6d07b6d05a6d0396d0186c,
        0xff76cfd76cfb66cf966cf766cf556cf356cf156cef56ced56ceb56ce966ce766,
        0xce576ce376ce186cdf86cdd96cdba6cd9b6cd7c6cd5d6cd3f6cd206cd016cce3,
        0x6ccc46cca66cc886cc6a6cc4b6cc2d6cc0f6cbf26cbd46cbb66cb996cb7b6cb5,
        0xe6cb406cb236cb066cae96cacb6caae6ca926ca756ca586ca3b6ca1f6ca026c9,
        0xe66c9ca6c9ad6c9916c9756c9596c93d6c9216c9056c8e96c8ce6c8b26c8976c,
        0x87b6c8606c8456c8296c80e6c7f36c7d86c7bd6c7a26c7886c76d6c7526c7386,
        0xc71d6c7036c6e96c6ce6c6b46c69a6c6806c6666c64c6c6326c6196c5ff6c5e5,
        0x6c5cc6c5b26c5996c57f6c5666c54d6c5346c51b6c5026c4e96c4d06c4b76c49,
        0xf6c4866c46d6c4556c43c6c4246c40c6c3f46c3db6c3c36c3ab6c3936c37b6c3,
        0x646c34c6c3346c31c6c3056c2ed6c2d66c2bf6c2a76c2906c2796c2626c24b6c,
        0x2346c21d6c2066c1ef6c1d86c1c26c1ab6c1956c17e6c1686c1526c13b6c1256,
        0xc10f6c0f96c0e36c0cd6c0b76c0a16c08b6c0766c0606c04b6c0356c0206c00a,
        0x6bff56bfe06bfca6bfb56bfa06bf8b6bf766bf616bf4d6bf386bf236bf0e6bef,
        0xa6bee56bed16bebc6bea86be946be806be6b6be576be436be2f6be1b6be086bd,
        0xf46bde06bdcc6bdb96bda56bd926bd7e6bd6b6bd576bd446bd316bd1e6bd0b6b,
        0xcf86bce56bcd26bcbf6bcac6bc996bc876bc746bc626bc4f6bc3d6bc2a6bc186,
        0xbc066bbf36bbe16bbcf6bbbd6bbab6bb996bb876bb756bb646bb526bb406bb2f,
        0x6bb1d6bb0c6bafa6bae96bad86bac66bab56baa46ba936ba826ba716ba606ba4,
        0xf6ba3e6ba2d6ba1d6ba0c6b9fc6b9eb6b9db6b9ca6b9ba6b9a96b9996b9896b9,
        0x796b9696b9596b9496b9396b9296b9196b9096b8fa6b8ea6b8da6b8cb6b8bb6b,
        0x8ac6b89d6b88d6b87e6b86f6b8606b8516b8426b8336b8246b8156b8066b7f76,
        0xb7e86b7da6b7cb6b7bc6b7ae6b7a06b7916b7836b7746b7666b7586b74a6b73c,
        0x6b72e6b7206b7126b7046b6f66b6e86b6db6b6cd6b6bf6b6b26b6a46b6976b68,
        0xa6b67c6b66f6b6626b6556b6476b63a6b62d6b6206b6146b6076b5fa6b5ed6b5,
        0xe06b5d46b5c76b5bb6b5ae6b5a26b5956b5896b57d6b5706b5646b5586b54c6b,
        0x5406b5346b5286b51c6b5116b5056b4f96b4ed6b4e26b4d66b4cb6b4bf6b4b46,
        0xb4a96b49d6b4926b4876b47c6b4716b4666b45b6b4506b4456b43a6b42f6b425,
        0x6b41a6b40f6b4056b3fa6b3f06b3e66b3db6b3d16b3c76b3bc6b3b26b3a86b39,
        0xe6b3946b38a6b3806b3776b36d6b3636b35a6b3506b3466b33d6b3336b32a6b3,
        0x216b3176b30e6b3056b2fc6b2f36b2ea6b2e16b2d86b2cf6b2c66b2bd6b2b56b,
        0x2ac6b2a36b29b6b2926b28a6b2816b2796b2716b2696b2606b2586b2506b2486,
        0xb2406b2386b2306b2286b2216b2196b2116b20a6b2026b1fb6b1f36b1ec6b1e4,
        0x6b1dd6b1d66b1cf6b1c86b1c16b1ba6b1b36b1ac6b1a56b19e6b1976b1906b18,
        0xa6b1836b17d6b1766b1706b1696b1636b15d6b1576b1506b14a6b1446b13e6b1,
        0x386b1326b12d6b1276b1216b11b6b1166b1106b10b6b1056b1006b0fa6b0f56b,
        0x0f06b0eb6b0e66b0e06b0db6b0d66b0d26b0cd6b0c86b0c36b0be6b0ba6b0b56,
        0xb0b16b0ac6b0a86b0a36b09f6b09b6b0976b0936b08e6b08a6b0866b0836b07f,
        0x6b07b6b0776b0736b0706b06c6b0696b0656b0626b05e6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffd77fef77fd477fab77f7577f3277ee277e8777e1f77dad77d2f77ca777c1,
        0x577b7a77ad677a2a77976778bc777fb777337766777596774c0773e677309772,
        0x28771457705f76f7776e8e76da376cb776bca76adc769ee76900768127672476,
        0x636765497645c76370762857619b760b275fca75ee375dfd75d1975c3575b547,
        0x5a7375995758b7757db7570175628755517547c753a8752d5752057513575068,
        0x74f9c74ed174e0874d4174c7c74bb774af574a3474975748b7747fa7473f7468,
        0x6745ce7451874463743af742fd7424c7419d740ef7404273f9773eed73e4473d,
        0x9d73cf773c5273baf73b0d73a6c739cc7392d73890737f473759736bf7362673,
        0x58e734f873462733ce7333b732a87321773187730f87306a72fdd72f5072ec57,
        0x2e3b72db272d2972ca272c1b72b9672b1172a8d72a0a72988729077288672806,
        0x727887270a7268d72610725957251a724a072427723ae72336722bf72249721d,
        0x37215e720ea720777200471f9271f2071eb071e3f71dd071d6171cf371c8571c,
        0x1971bac71b4171ad571a6b71a01719987192f718c77185f717f8717927172c71,
        0x6c771662715fe7159a71537714d47147271410713af7134f712ef7128f712307,
        0x11d17117371115710b87105b70fff70fa370f4870eed70e9270e3870ddf70d85,
        0x70d2d70cd470c7d70c2570bce70b7770b2170acb70a7670a21709cc709787092,
        0x4708d17087e7082b707d97078770735706e47069370643705f3705a370553705,
        0x04704b67046770419703cc7037e70331702e5702987024c70200701b57016a70,
        0x11f700d57008b700416fff76ffae6ff656ff1d6fed46fe8c6fe456fdfd6fdb66,
        0xfd6f6fd296fce36fc9d6fc576fc126fbcc6fb886fb436faff6fabb6fa776fa33,
        0x6f9f06f9ad6f96a6f9286f8e66f8a46f8626f8206f7df6f79e6f75e6f71d6f6d,
        0xd6f69d6f65d6f61e6f5de6f59f6f5606f5226f4e46f4a56f4686f42a6f3ed6f3,
        0xaf6f3726f3366f2f96f2bd6f2816f2456f2096f1ce6f1926f1576f11c6f0e26f,
        0x0a76f06d6f0336eff96efc06ef866ef4d6ef146eedb6eea36ee6a6ee326edfa6,
        0xedc26ed8b6ed536ed1c6ece56ecae6ec776ec416ec0b6ebd46eb9f6eb696eb33,
        0x6eafe6eac86ea936ea5f6ea2a6e9f56e9c16e98d6e9596e9256e8f16e8be6e88,
        0xa6e8576e8246e7f16e7bf6e78c6e75a6e7286e6f66e6c46e6926e6606e62f6e5,
        0xfe6e5cd6e59c6e56b6e53a6e50a6e4da6e4a96e4796e44a6e41a6e3ea6e3bb6e,
        0x38c6e35d6e32e6e2ff6e2d06e2a26e2736e2456e2176e1e96e1bb6e18d6e1606,
        0xe1326e1056e0d86e0ab6e07e6e0516e0256dff86dfcc6dfa06df746df486df1c,
        0x6def16dec56de9a6de6e6de436de186dded6ddc36dd986dd6e6dd436dd196dce,
        0xf6dcc56dc9b6dc716dc486dc1e6dbf56dbcc6dba26db796db506db286daff6da,
        0xd76daae6da866da5e6da366da0e6d9e66d9be6d9966d96f6d9486d9206d8f96d,
        0x8d26d8ab6d8846d85e6d8376d8116d7ea6d7c46d79e6d7786d7526d72c6d7066,
        0xd6e16d6bb6d6966d6706d64b6d6266d6016d5dc6d5b76d5936d56e6d54a6d525,
        0x6d5016d4dd6d4b96d4956d4716d44d6d42a6d4066d3e26d3bf6d39c6d3796d35,
        0x66d3336d3106d2ed6d2ca6d2a86d2856d2636d2416d21e6d1fc6d1da6d1b86d1,
        0x966d1756d1536d1326d1106d0ef6d0cd6d0ac6d08b6d06a6d0496d0286d0086c,
        0xfe76cfc76cfa66cf866cf656cf456cf256cf056cee56cec56cea66ce866ce666,
        0xce476ce276ce086cde96cdca6cdab6cd8c6cd6d6cd4e6cd2f6cd116ccf26ccd4,
        0x6ccb56cc976cc796cc5a6cc3c6cc1e6cc016cbe36cbc56cba76cb8a6cb6c6cb4,
        0xf6cb326cb146caf76cada6cabd6caa06ca836ca666ca4a6ca2d6ca116c9f46c9,
        0xd86c9bb6c99f6c9836c9676c94b6c92f6c9136c8f76c8dc6c8c06c8a46c8896c,
        0x86e6c8526c8376c81c6c8016c7e66c7cb6c7b06c7956c77a6c7606c7456c72b6,
        0xc7106c6f66c6db6c6c16c6a76c68d6c6736c6596c63f6c6256c60c6c5f26c5d8,
        0x6c5bf6c5a56c58c6c5736c55a6c5406c5276c50e6c4f56c4dc6c4c46c4ab6c49,
        0x26c47a6c4616c4496c4306c4186c4006c3e76c3cf6c3b76c39f6c3876c36f6c3,
        0x586c3406c3286c3116c2f96c2e26c2ca6c2b36c29c6c2846c26d6c2566c23f6c,
        0x2286c2116c1fb6c1e46c1cd6c1b76c1a06c1896c1736c15d6c1466c1306c11a6,
        0xc1046c0ee6c0d86c0c26c0ac6c0966c0816c06b6c0556c0406c02a6c0156c000,
        0x6bfea6bfd56bfc06bfab6bf966bf816bf6c6bf576bf426bf2d6bf196bf046bef,
        0x06bedb6bec76beb26be9e6be8a6be766be616be4d6be396be256be116bdfe6bd,
        0xea6bdd66bdc26bdaf6bd9b6bd886bd746bd616bd4e6bd3b6bd276bd146bd016b,
        0xcee6bcdb6bcc86bcb66bca36bc906bc7d6bc6b6bc586bc466bc336bc216bc0f6,
        0xbbfc6bbea6bbd86bbc66bbb46bba26bb906bb7e6bb6c6bb5b6bb496bb376bb26,
        0x6bb146bb036baf26bae06bacf6babe6baac6ba9b6ba8a6ba796ba686ba576ba4,
        0x76ba366ba256ba146ba046b9f36b9e36b9d26b9c26b9b26b9a16b9916b9816b9,
        0x716b9616b9516b9416b9316b9216b9116b9026b8f26b8e26b8d36b8c36b8b46b,
        0x8a46b8956b8866b8766b8676b8586b8496b83a6b82b6b81c6b80d6b7fe6b7f06,
        0xb7e16b7d26b7c46b7b56b7a76b7986b78a6b77c6b76d6b75f6b7516b7436b735,
        0x6b7276b7196b70b6b6fd6b6ef6b6e26b6d46b6c66b6b96b6ab6b69e6b6906b68,
        0x36b6766b6686b65b6b64e6b6416b6346b6276b61a6b60d6b6006b5f36b5e76b5,
        0xda6b5cd6b5c16b5b46b5a86b59b6b58f6b5836b5776b56a6b55e6b5526b5466b,
        0x53a6b52e6b5226b5166b50b6b4ff6b4f36b4e86b4dc6b4d16b4c56b4ba6b4ae6,
        0xb4a36b4986b48d6b4816b4766b46b6b4606b4556b44a6b4406b4356b42a6b41f,
        0x6b4156b40a6b4006b3f56b3eb6b3e06b3d66b3cc6b3c26b3b76b3ad6b3a36b39,
        0x96b38f6b3856b37c6b3726b3686b35e6b3556b34b6b3426b3386b32f6b3256b3,
        0x1c6b3136b30a6b3006b2f76b2ee6b2e56b2dc6b2d36b2ca6b2c26b2b96b2b06b,
        0x2a86b29f6b2976b28e6b2866b27d6b2756b26d6b2646b25c6b2546b24c6b2446,
        0xb23c6b2346b22c6b2256b21d6b2156b20e6b2066b1fe6b1f76b1ef6b1e86b1e1,
        0x6b1da6b1d26b1cb6b1c46b1bd6b1b66b1af6b1a86b1a16b19b6b1946b18d6b18,
        0x76b1806b1796b1736b16d6b1666b1606b15a6b1536b14d6b1476b1416b13b6b1,
        0x356b12f6b12a6b1246b11e6b1196b1136b10d6b1086b1026b0fd6b0f86b0f26b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c56b0c16b0bc6b0b76b0b36,
        0xb0ae6b0aa6b0a66b0a16b09d6b0996b0956b0906b08c6b0886b0846b0816b07d,
        0x6b0796b0756b0726b06e6b06a6b0676b0646b0606b05d6b05a6b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 192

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
        checkHeight grid (reachTick 140 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 192 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 192 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 192 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 192 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 192 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 192 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P192
