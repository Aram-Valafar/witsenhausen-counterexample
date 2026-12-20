import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f3793ce7938f79339792ca79248791ae791017904278f7178e8f78da,
        0x178ca578b9c78a897896e7884a78721785f1784bc78383782487810b77fcb77e,
        0x8a77d4a77c0977ac8779887784a7770d775d277498773617722b770f976fc976,
        0xe9b76d7176c4976b2476a01768e2767c6766ac76596764837637276264761597,
        0x605175f4c75e4a75d4b75c4e75b5475a5d7596975877757887569b755b1754c9,
        0x753e47530175221751437506774f8d74eb674de174d0e74c3d74b6f74aa2749d,
        0x77490f7484874783746c0746007454074483743c77430e742557419f740ea740,
        0x3773f8573ed573e2773d7a73ccf73c2573b7c73ad573a307398b738e97384773,
        0x7a7737087366b735ce73533734997340173369732d37323e731aa73117730867,
        0x2ff572f6672ed772e4a72dbe72d3272ca872c1f72b9772b0f72a8972a037297f,
        0x728fb72879727f772776726f672677725f97257b724ff72483724087238e7231,
        0x47229c72224721ad72136720c17204c71fd871f6471ef271e8071e0e71d9e71d,
        0x2e71cbf71c5071be271b7571b0871a9c71a31719c67195c718f2718897182171,
        0x7b971752716eb7168571620715bb71556714f27148f7142c713ca71369713077,
        0x12a771247711e77118871129710cb7106d7101070fb370f5770efb70ea070e45,
        0x70deb70d9170d3770cde70c8670c2d70bd670b7e70b2770ad170a7b70a25709d,
        0x07097b70927708d27087f7082c707d97078670734706e27069170640705ef705,
        0x9f7054f70500704b07046270413703c5703777032a702dd7029070243701f770,
        0x1ab7016070115700ca70080700356ffec6ffa26ff596ff106fec76fe7f6fe376,
        0xfdef6fda86fd606fd1a6fcd36fc8d6fc476fc016fbbc6fb776fb326faed6faa9,
        0x6fa656fa216f9dd6f99a6f9576f9156f8d26f8906f84e6f80c6f7cb6f78a6f74,
        0x96f7086f6c86f6876f6476f6086f5c86f5896f54a6f50b6f4cd6f48f6f4506f4,
        0x136f3d56f3986f35b6f31e6f2e16f2a46f2686f22c6f1f06f1b56f1796f13e6f,
        0x1036f0c96f08e6f0546f01a6efe06efa66ef6c6ef336eefa6eec16ee886ee506,
        0xee186eddf6eda76ed706ed386ed016ecca6ec936ec5c6ec256ebef6ebb96eb83,
        0x6eb4d6eb176eae26eaac6ea776ea426ea0d6e9d96e9a46e9706e93c6e9086e8d,
        0x46e8a16e86d6e83a6e8076e7d46e7a16e76f6e73c6e70a6e6d86e6a66e6746e6,
        0x436e6116e5e06e5af6e57e6e54d6e51d6e4ec6e4bc6e48b6e45b6e42c6e3fc6e,
        0x3cc6e39d6e36d6e33e6e30f6e2e06e2b26e2836e2556e2276e1f86e1ca6e19d6,
        0xe16f6e1416e1146e0e76e0b96e08c6e0606e0336e0066dfda6dfad6df816df55,
        0x6df296defe6ded26dea66de7b6de506de256ddfa6ddcf6dda46dd796dd4f6dd2,
        0x46dcfa6dcd06dca66dc7c6dc526dc296dbff6dbd66dbad6db846db5a6db326db,
        0x096dae06dab86da8f6da676da3f6da176d9ef6d9c76d99f6d9786d9506d9296d,
        0x9016d8da6d8b36d88c6d8656d83f6d8186d7f26d7cb6d7a56d77f6d7596d7336,
        0xd70d6d6e76d6c26d69c6d6776d6526d62c6d6076d5e26d5bd6d5996d5746d54f,
        0x6d52b6d5076d4e26d4be6d49a6d4766d4526d42f6d40b6d3e86d3c46d3a16d37,
        0xd6d35a6d3376d3146d2f16d2cf6d2ac6d2896d2676d2456d2226d2006d1de6d1,
        0xbc6d19a6d1786d1576d1356d1146d0f26d0d16d0b06d08e6d06d6d04c6d02b6d,
        0x00b6cfea6cfc96cfa96cf886cf686cf486cf286cf086cee86cec86cea86ce886,
        0xce686ce496ce296ce0a6cdeb6cdcc6cdac6cd8d6cd6e6cd506cd316cd126ccf4,
        0x6ccd56ccb76cc986cc7a6cc5c6cc3e6cc206cc026cbe46cbc66cba86cb8b6cb6,
        0xd6cb506cb326cb156caf86cadb6cabe6caa16ca846ca676ca4a6ca2d6ca116c9,
        0xf46c9d86c9bc6c99f6c9836c9676c94b6c92f6c9136c8f76c8db6c8c06c8a46c,
        0x8896c86d6c8526c8376c81b6c8006c7e56c7ca6c7af6c7946c77a6c75f6c7446,
        0xc72a6c70f6c6f56c6db6c6c06c6a66c68c6c6726c6586c63e6c6246c60b6c5f1,
        0x6c5d76c5be6c5a46c58b6c5716c5586c53f6c5266c50d6c4f46c4db6c4c26c4a,
        0x96c4916c4786c45f6c4476c42e6c4166c3fe6c3e66c3cd6c3b56c39d6c3856c3,
        0x6d6c3566c33e6c3266c30f6c2f76c2e06c2c86c2b16c2996c2826c26b6c2546c,
        0x23d6c2266c20f6c1f86c1e16c1cb6c1b46c19e6c1876c1716c15a6c1446c12e6,
        0xc1176c1016c0eb6c0d56c0bf6c0a96c0946c07e6c0686c0536c03d6c0286c012,
        0x6bffd6bfe76bfd26bfbd6bfa86bf936bf7e6bf696bf546bf3f6bf2a6bf166bf0,
        0x16beed6bed86bec46beaf6be9b6be876be726be5e6be4a6be366be226be0e6bd,
        0xfa6bde76bdd36bdbf6bdac6bd986bd856bd716bd5e6bd4b6bd376bd246bd116b,
        0xcfe6bceb6bcd86bcc56bcb26bc9f6bc8d6bc7a6bc676bc556bc426bc306bc1e6,
        0xbc0b6bbf96bbe76bbd56bbc26bbb06bb9e6bb8d6bb7b6bb696bb576bb456bb34,
        0x6bb226bb116baff6baee6badd6bacb6baba6baa96ba986ba876ba766ba656ba5,
        0x46ba436ba326ba216ba116ba006b9f06b9df6b9cf6b9be6b9ae6b99e6b98d6b9,
        0x7d6b96d6b95d6b94d6b93d6b92d6b91d6b90e6b8fe6b8ee6b8de6b8cf6b8bf6b,
        0x8b06b8a16b8916b8826b8736b8636b8546b8456b8366b8276b8186b8096b7fb6,
        0xb7ec6b7dd6b7cf6b7c06b7b16b7a36b7956b7866b7786b76a6b75b6b74d6b73f,
        0x6b7316b7236b7156b7076b6f96b6ec6b6de6b6d06b6c26b6b56b6a76b69a6b68,
        0xd6b67f6b6726b6656b6576b64a6b63d6b6306b6236b6166b6096b5fc6b5f06b5,
        0xe36b5d66b5ca6b5bd6b5b16b5a46b5986b58b6b57f6b5736b5676b55a6b54e6b,
        0x5426b5366b52a6b51f6b5136b5076b4fb6b4f06b4e46b4d86b4cd6b4c16b4b66,
        0xb4ab6b49f6b4946b4896b47e6b4736b4686b45d6b4526b4476b43c6b4316b426,
        0x6b41c6b4116b4076b3fc6b3f26b3e76b3dd6b3d36b3c86b3be6b3b46b3aa6b3a,
        0x06b3966b38c6b3826b3786b36e6b3656b35b6b3516b3486b33e6b3356b32b6b3,
        0x226b3196b30f6b3066b2fd6b2f46b2eb6b2e26b2d96b2d06b2c76b2be6b2b66b,
        0x2ad6b2a46b29c6b2936b28b6b2826b27a6b2726b26a6b2616b2596b2516b2496,
        0xb2416b2396b2316b2296b2226b21a6b2126b20b6b2036b1fb6b1f46b1ed6b1e5,
        0x6b1de6b1d76b1d06b1c86b1c16b1ba6b1b36b1ac6b1a56b19f6b1986b1916b18,
        0xa6b1846b17d6b1776b1706b16a6b1646b15d6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1276b1216b11c6b1166b1116b10b6b1066b1006b0fb6b0f56b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c36b0bf6b0ba6b0b56,
        0xb0b16b0ac6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fa793e1793ae793647930179289791fa79157790a178fd978eff78e1778d2,
        0x278c1f78b12789fa788db787b478687785557841e782e4781a87806977f2977d,
        0xe977ca877b6777a27778e7777aa7766e77533773fb772c5771917706076f3176,
        0xe0576cdc76bb576a91769717685376738766207650b763f9762ea761de760d47,
        0x5fce75eca75dca75ccc75bd075ad8759e2758ef757fe75711756257553c75456,
        0x7537275290751b1750d474ff974f2174e4b74d7774ca574bd574b0874a3c7497,
        0x3748ab747e5747217465f7459f744e1744257436a742b1741fa741447409073f,
        0xde73f2d73e7e73dd073d2473c7973bd073b2873a82739dd7393a73897737f773,
        0x757736b97361c73580734e67344d733b57331e73288731f473161730ce7303d7,
        0x2fad72f1e72e9072e0472d7872ced72c6372bda72b5372acc72a46729c17293d,
        0x728ba72838727b672736726b672638725ba7253d724c072445723ca72351722d,
        0x87225f721e872171720fb720867201271f9e71f2b71eb871e4771dd671d6671c,
        0xf671c8771c1971bab71b3e71ad271a66719fb7199171927718bd71855717ed71,
        0x7857171e716b871652715ed7158871524714c17145e713fb7139971338712d77,
        0x127771217711b771158710fa7109c7103f70fe270f8570f2970ece70e7270e18,
        0x70dbe70d6470d0b70cb270c5970c0170baa70b5370afc70aa670a50709fa709a,
        0x570951708fc708a97085570802707af7075d7070b706ba7066870618705c7705,
        0x7770527704d8704897043a703ec7039e7035070303702b6702697021d701d170,
        0x1867013a700ef700a57005a700106ffc76ff7d6ff346feeb6fea36fe5b6fe136,
        0xfdcb6fd846fd3d6fcf66fcb06fc6a6fc246fbde6fb996fb546fb0f6facb6fa87,
        0x6fa436f9ff6f9bc6f9796f9366f8f36f8b16f86f6f82d6f7eb6f7aa6f7696f72,
        0x86f6e86f6a76f6676f6286f5e86f5a96f56a6f52b6f4ec6f4ae6f46f6f4326f3,
        0xf46f3b66f3796f33c6f2ff6f2c36f2866f24a6f20e6f1d36f1976f15c6f1216f,
        0x0e66f0ab6f0716f0376effd6efc36ef896ef506ef166eedd6eea56ee6c6ee346,
        0xedfb6edc36ed8c6ed546ed1c6ece56ecae6ec776ec416ec0a6ebd46eb9e6eb68,
        0x6eb326eafc6eac76ea926ea5d6ea286e9f36e9bf6e98a6e9566e9226e8ee6e8b,
        0xb6e8876e8546e8216e7ee6e7bb6e7886e7566e7236e6f16e6bf6e68d6e65c6e6,
        0x2a6e5f96e5c76e5966e5666e5356e5046e4d46e4a46e4736e4436e4146e3e46e,
        0x3b46e3856e3566e3276e2f86e2c96e29a6e26c6e23e6e20f6e1e16e1b36e1866,
        0xe1586e12b6e0fd6e0d06e0a36e0766e0496e01d6dff06dfc46df976df6b6df3f,
        0x6df136dee86debc6de916de656de3a6de0f6dde46ddb96dd8f6dd646dd3a6dd0,
        0xf6dce56dcbb6dc916dc676dc3e6dc146dbeb6dbc16db986db6f6db466db1d6da,
        0xf46dacc6daa36da7b6da536da2b6da036d9db6d9b36d98b6d9646d93c6d9156d,
        0x8ee6d8c76d8a06d8796d8526d82b6d8056d7de6d7b86d7926d76c6d7466d7206,
        0xd6fa6d6d56d6af6d68a6d6646d63f6d61a6d5f56d5d06d5ab6d5866d5626d53d,
        0x6d5196d4f56d4d06d4ac6d4886d4646d4416d41d6d3f96d3d66d3b26d38f6d36,
        0xc6d3496d3266d3036d2e06d2bd6d29b6d2786d2566d2336d2116d1ef6d1cd6d1,
        0xab6d1896d1686d1466d1246d1036d0e16d0c06d09f6d07e6d05d6d03c6d01b6c,
        0xffa6cfda6cfb96cf996cf786cf586cf386cf186cef86ced86ceb86ce986ce786,
        0xce596ce396ce1a6cdfa6cddb6cdbc6cd9d6cd7e6cd5f6cd406cd216cd036cce4,
        0x6ccc66cca76cc896cc6b6cc4d6cc2f6cc116cbf36cbd56cbb76cb996cb7c6cb5,
        0xe6cb416cb246cb066cae96cacc6caaf6ca926ca756ca586ca3c6ca1f6ca036c9,
        0xe66c9ca6c9ad6c9916c9756c9596c93d6c9216c9056c8e96c8ce6c8b26c8966c,
        0x87b6c8606c8446c8296c80e6c7f36c7d86c7bd6c7a26c7876c76c6c7526c7376,
        0xc71d6c7026c6e86c6cd6c6b36c6996c67f6c6656c64b6c6316c6176c5fe6c5e4,
        0x6c5ca6c5b16c5976c57e6c5656c54c6c5326c5196c5006c4e76c4cf6c4b66c49,
        0xd6c4846c46c6c4536c43b6c4226c40a6c3f26c3da6c3c16c3a96c3916c3796c3,
        0x626c34a6c3326c31a6c3036c2eb6c2d46c2bc6c2a56c28e6c2776c2606c2486c,
        0x2316c21b6c2046c1ed6c1d66c1bf6c1a96c1926c17c6c1656c14f6c1396c1236,
        0xc10c6c0f66c0e06c0ca6c0b46c09f6c0896c0736c05d6c0486c0326c01d6c007,
        0x6bff26bfdd6bfc86bfb26bf9d6bf886bf736bf5e6bf4a6bf356bf206bf0b6bef,
        0x76bee26bece6beb96bea56be916be7d6be686be546be406be2c6be186be046bd,
        0xf16bddd6bdc96bdb56bda26bd8e6bd7b6bd676bd546bd416bd2e6bd1a6bd076b,
        0xcf46bce16bcce6bcbc6bca96bc966bc836bc716bc5e6bc4c6bc396bc276bc146,
        0xbc026bbf06bbde6bbcc6bbb96bba76bb966bb846bb726bb606bb4e6bb3d6bb2b,
        0x6bb1a6bb086baf76bae56bad46bac36bab16baa06ba8f6ba7e6ba6d6ba5c6ba4,
        0xb6ba3b6ba2a6ba196ba086b9f86b9e76b9d76b9c66b9b66b9a66b9956b9856b9,
        0x756b9656b9556b9456b9356b9256b9156b9066b8f66b8e66b8d76b8c76b8b86b,
        0x8a86b8996b88a6b87a6b86b6b85c6b84d6b83e6b82f6b8206b8116b8026b7f36,
        0xb7e56b7d66b7c76b7b96b7aa6b79c6b78d6b77f6b7716b7626b7546b7466b738,
        0x6b72a6b71c6b70e6b7006b6f26b6e56b6d76b6c96b6bc6b6ae6b6a16b6936b68,
        0x66b6786b66b6b65e6b6516b6446b6376b62a6b61d6b6106b6036b5f66b5e96b5,
        0xdd6b5d06b5c36b5b76b5aa6b59e6b5926b5856b5796b56d6b5616b5546b5486b,
        0x53c6b5306b5246b5196b50d6b5016b4f56b4ea6b4de6b4d36b4c76b4bc6b4b06,
        0xb4a56b49a6b48e6b4836b4786b46d6b4626b4576b44c6b4416b4376b42c6b421,
        0x6b4166b40c6b4016b3f76b3ec6b3e26b3d86b3cd6b3c36b3b96b3af6b3a56b39,
        0xb6b3916b3876b37d6b3736b3696b3606b3566b34d6b3436b33a6b3306b3276b3,
        0x1d6b3146b30b6b3026b2f96b2ef6b2e66b2dd6b2d56b2cc6b2c36b2ba6b2b16b,
        0x2a96b2a06b2986b28f6b2876b27e6b2766b26e6b2656b25d6b2556b24d6b2456,
        0xb23d6b2356b22d6b2256b21e6b2166b20e6b2076b1ff6b1f86b1f06b1e96b1e2,
        0x6b1da6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19b6b1946b18e6b18,
        0x76b1816b17a6b1746b16d6b1676b1606b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1246b11f6b1196b1136b10e6b1086b1036b0fd6b0f86b0f36b,
        0x0ee6b0e86b0e36b0de6b0d96b0d46b0cf6b0cb6b0c66b0c16b0bc6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0756b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b0396b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 197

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
        checkHeight grid (reachTick 140 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 197 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 197 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 197 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 197 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 197 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 197 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P197
