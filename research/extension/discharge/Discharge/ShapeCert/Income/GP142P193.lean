import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fa783e6783c77839a783617831e782cd782727820c7819b7811f7809,
        0xb7800e77f7877ed977e3377d8677cd377c1977b5a77a96779cd779007782f777,
        0x5a77683775a9774cd773ee7730d7722c771497706576f8176e9c76db776cd176,
        0xbec76b0776a227693e7685a7677776695765b3764d3763f376315762387615c7,
        0x608175fa875ed075df975d2375c4f75b7d75aac759dc7590e7584275776756ad,
        0x755e57551e7545975395752d375212751537509574fd974f1e74e6574dad74cf,
        0x674c4174b8d74adb74a2a7497b748cc7482074774746ca7462174579744d3744,
        0x2e7438a742e774246741a6741077406973fcc73f3173e9773dfd73d6573ccf73,
        0xc3973ba473b1073a7e739ec7395b738cc7383d737b073723736977360d735837,
        0x34fa73473733ec73366732e17325c731d973157730d57305472fd472f5572ed7,
        0x72e5972ddd72d6172ce672c6b72bf272b7972b0172a8a72a137299d72928728b,
        0x472840727cd7275b726e972678726087259872529724bb7244d723e072373723,
        0x087229c72232721c87215e720f57208d7202571fbe71f5871ef271e8c71e2771,
        0xdc371d5f71cfc71c9971c3771bd571b7471b1371ab371a53719f471995719377,
        0x18d97187c7181f717c3717677170c716b171656715fc715a271549714f071498,
        0x71440713e9713927133b712e57128f7123a711e5711907113c710e8710947104,
        0x170fef70f9c70f4a70ef970ea870e5770e0770db670d6770d1770cc870c7a70c,
        0x2b70bdd70b9070b4370af670aa970a5d70a11709c57097a7092f708e47089a70,
        0x85070806707bd707737072b706e27069a706527060a705c37057c70535704ef7,
        0x04a9704637041d703d8703937034e7030a702c5702827023e701fa701b770174,
        0x70132700ef700ad7006c7002a6ffe96ffa76ff676ff266fee66fea66fe666fe2,
        0x66fde76fda86fd696fd2a6fcec6fcad6fc6f6fc326fbf46fbb76fb7a6fb3d6fb,
        0x006fac46fa886fa4c6fa106f9d56f9996f95e6f9236f8e96f8ae6f8746f83a6f,
        0x8006f7c66f78d6f7546f71b6f6e26f6a96f6716f6386f6006f5c96f5916f5596,
        0xf5226f4eb6f4b46f47d6f4476f4116f3da6f3a46f36f6f3396f3046f2ce6f299,
        0x6f2646f2306f1fb6f1c76f1926f15e6f12b6f0f76f0c36f0906f05d6f02a6eff,
        0x76efc46ef926ef606ef2d6eefb6eec96ee986ee666ee356ee046edd36eda26ed,
        0x716ed406ed106ece06ecaf6ec7f6ec506ec206ebf06ebc16eb926eb636eb346e,
        0xb056ead66eaa86ea7a6ea4b6ea1d6e9ef6e9c26e9946e9666e9396e90c6e8df6,
        0xe8b26e8856e8586e82c6e7ff6e7d36e7a76e77b6e74f6e7236e6f86e6cc6e6a1,
        0x6e6766e64b6e6206e5f56e5ca6e5a06e5756e54b6e5216e4f76e4cd6e4a36e47,
        0x96e4506e4266e3fd6e3d46e3ab6e3826e3596e3306e3076e2df6e2b76e28e6e2,
        0x666e23e6e2166e1ef6e1c76e19f6e1786e1516e1296e1026e0db6e0b46e08e6e,
        0x0676e0416e01a6dff46dfce6dfa76df816df5c6df366df106deeb6dec56dea06,
        0xde7b6de556de306de0c6dde76ddc26dd9d6dd796dd546dd306dd0c6dce86dcc4,
        0x6dca06dc7c6dc596dc356dc116dbee6dbcb6dba86db846db616db3f6db1c6daf,
        0x96dad66dab46da916da6f6da4d6da2b6da096d9e76d9c56d9a36d9826d9606d9,
        0x3f6d91d6d8fc6d8db6d8ba6d8996d8786d8576d8366d8156d7f56d7d46d7b46d,
        0x7946d7736d7536d7336d7136d6f36d6d46d6b46d6946d6756d6566d6366d6176,
        0xd5f86d5d96d5ba6d59b6d57c6d55d6d53f6d5206d5026d4e36d4c56d4a76d488,
        0x6d46a6d44c6d42e6d4116d3f36d3d56d3b86d39a6d37d6d35f6d3426d3256d30,
        0x86d2eb6d2ce6d2b16d2946d2776d25b6d23e6d2226d2056d1e96d1cd6d1b16d1,
        0x956d1796d15d6d1416d1256d1096d0ee6d0d26d0b76d09b6d0806d0656d0496d,
        0x02e6d0136cff86cfdd6cfc36cfa86cf8d6cf736cf586cf3e6cf236cf096ceef6,
        0xced56ceba6cea06ce866ce6d6ce536ce396ce1f6ce066cdec6cdd36cdb96cda0,
        0x6cd876cd6e6cd556cd3c6cd236cd0a6ccf16ccd86ccc06cca76cc8e6cc766cc5,
        0xd6cc456cc2d6cc156cbfc6cbe46cbcc6cbb46cb9d6cb856cb6d6cb556cb3e6cb,
        0x266cb0f6caf76cae06cac96cab16ca9a6ca836ca6c6ca556ca3e6ca286ca116c,
        0x9fa6c9e36c9cd6c9b66c9a06c98a6c9736c95d6c9476c9316c91b6c9056c8ef6,
        0xc8d96c8c36c8ad6c8986c8826c86c6c8576c8426c82c6c8176c8026c7ec6c7d7,
        0x6c7c26c7ad6c7986c7836c76f6c75a6c7456c7306c71c6c7076c6f36c6df6c6c,
        0xa6c6b66c6a26c68e6c6796c6656c6516c63e6c62a6c6166c6026c5ee6c5db6c5,
        0xc76c5b46c5a06c58d6c57a6c5666c5536c5406c52d6c51a6c5076c4f46c4e16c,
        0x4ce6c4bc6c4a96c4966c4846c4716c45f6c44c6c43a6c4286c4166c4036c3f16,
        0xc3df6c3cd6c3bb6c3a96c3986c3866c3746c3626c3516c33f6c32e6c31c6c30b,
        0x6c2fa6c2e86c2d76c2c66c2b56c2a46c2936c2826c2716c2606c24f6c23f6c22,
        0xe6c21d6c20d6c1fc6c1ec6c1dc6c1cb6c1bb6c1ab6c19b6c18b6c17b6c16b6c1,
        0x5b6c14b6c13b6c12b6c11b6c10c6c0fc6c0ec6c0dd6c0ce6c0be6c0af6c09f6c,
        0x0906c0816c0726c0636c0546c0456c0366c0276c0186c0096bffb6bfec6bfde6,
        0xbfcf6bfc16bfb26bfa46bf956bf876bf796bf6b6bf5d6bf4f6bf406bf336bf25,
        0x6bf176bf096befb6beee6bee06bed26bec56beb76beaa6be9c6be8f6be826be7,
        0x56be676be5a6be4d6be406be336be266be1a6be0d6be006bdf36bde76bdda6bd,
        0xcd6bdc16bdb56bda86bd9c6bd906bd836bd776bd6b6bd5f6bd536bd476bd3b6b,
        0xd2f6bd236bd186bd0c6bd006bcf56bce96bcde6bcd26bcc76bcbb6bcb06bca56,
        0xbc9a6bc8e6bc836bc786bc6d6bc626bc586bc4d6bc426bc376bc2d6bc226bc17,
        0x6bc0d6bc026bbf86bbee6bbe36bbd96bbcf6bbc56bbbb6bbb06bba66bb9c6bb9,
        0x36bb896bb7f6bb756bb6c6bb626bb586bb4f6bb456bb3c6bb326bb296bb206bb,
        0x176bb0d6bb046bafb6baf26bae96bae06bad76bacf6bac66babd6bab46baac6b,
        0xaa36ba9b6ba926ba8a6ba826ba796ba716ba696ba616ba596ba516ba496ba416,
        0xba396ba316ba296ba216ba1a6ba126ba0b6ba036b9fc6b9f46b9ed6b9e66b9de,
        0x6b9d76b9d06b9c96b9c26b9bb6b9b46b9ad6b9a66b99f6b9996b9926b98b6b98,
        0x56b97e6b9786b9716b96b6b9656b95f6b9586b9526b94c6b9466b9406b93a6b9,
        0x346b92e6b9296b9236b91d6b9186b9126b90d6b9076b9026b8fd6b8f76b8f26b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c56b8c16b8bc6b8b76b8b36,
        0xb8ae6b8aa6b8a66b8a16b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b8796b8766b8726b86e6b86b6b8676b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fd783f0783d6783b07837e7833f782f57829f7823f781d37815d780dd7805,
        0x477fc277f2877e8677ddc77d2c77c7677bb977af777a317796677897777c4776,
        0xee776157753a7745d7737d7729c771ba770d776ff376f0e76e2876d4376c5e76,
        0xb7976a94769af768cb767e87670576623765427646276383762a6761c9760ee7,
        0x601475f3b75e6475d8d75cb975be675b1475a4375975758a7757db7571175648,
        0x75581754bb753f67533375272751b2750f47503674f7b74ec174e0874d5174c9,
        0xb74be774b3474a82749d27492374876747c97471e74675745cd7452674480743,
        0xdc7433874296741f674156740b87401a73f7e73ee473e4a73db173d1a73c8373,
        0xbee73b5a73ac773a34739a37391373884737f673769736dd73652735c87353f7,
        0x34b67342f733a8733237329e7321a7319873116730947301472f9572f1672e98,
        0x72e1b72d9f72d2372ca872c2f72bb572b3d72ac572a4e729d872963728ee7287,
        0xa728067279472722726b072640725d072560724f27248472416723a97233d722,
        0xd272267721fc721937212a720c17205971ff271f8b71f2571ebf71e5a71df571,
        0xd9171d2d71cca71c6871c0671ba471b4371ae371a8371a23719c571966719087,
        0x18ab7184d717f17179571739716de7168371629715cf715767151d714c47146c,
        0x71414713bd7136671310712ba712647120f711ba7116671112710be7106b7101,
        0x870fc570f7370f2270ed070e7f70e2f70dde70d8f70d3f70cf070ca170c5270c,
        0x0470bb770b6970b1c70acf70a8370a37709eb7099f7095470909708bf7087570,
        0x82b707e1707987074f70706706be706767062e705e7705a07055970512704cc7,
        0x048670440703fb703b5703707032c702e8702a3702607021c701d97019670153,
        0x70111700ce7008c7004b700096ffc86ff876ff466ff066fec66fe866fe466fe0,
        0x66fdc76fd886fd496fd0b6fccc6fc8e6fc516fc136fbd56fb986fb5b6fb1f6fa,
        0xe26faa66fa6a6fa2e6f9f26f9b76f97c6f9416f9066f8cb6f8916f8576f81d6f,
        0x7e36f7aa6f7706f7376f6fe6f6c56f68d6f6556f61c6f5e46f5ad6f5756f53e6,
        0xf5076f4d06f4996f4626f42c6f3f56f3bf6f3896f3546f31e6f2e96f2b46f27f,
        0x6f24a6f2156f1e16f1ad6f1786f1446f1116f0dd6f0aa6f0766f0436f0106efd,
        0xe6efab6ef796ef466ef146eee26eeb16ee7f6ee4d6ee1c6edeb6edba6ed896ed,
        0x596ed286ecf86ecc76ec976ec686ec386ec086ebd96eba96eb7a6eb4b6eb1c6e,
        0xaee6eabf6ea916ea626ea346ea066e9d86e9ab6e97d6e9506e9226e8f56e8c86,
        0xe89b6e86f6e8426e8166e7e96e7bd6e7916e7656e7396e70e6e6e26e6b76e68b,
        0x6e6606e6356e60a6e5e06e5b56e58a6e5606e5366e50c6e4e26e4b86e48e6e46,
        0x46e43b6e4126e3e86e3bf6e3966e36d6e3446e31c6e2f36e2cb6e2a26e27a6e2,
        0x526e22a6e2026e1db6e1b36e18c6e1646e13d6e1166e0ef6e0c86e0a16e07a6e,
        0x0546e02d6e0076dfe16dfbb6df946df6f6df496df236defd6ded86deb26de8d6,
        0xde686de436de1e6ddf96ddd46ddb06dd8b6dd676dd426dd1e6dcfa6dcd66dcb2,
        0x6dc8e6dc6a6dc476dc236dc006dbdc6dbb96db966db736db506db2d6db0a6dae,
        0x86dac56daa36da806da5e6da3c6da1a6d9f86d9d66d9b46d9926d9716d94f6d9,
        0x2e6d90c6d8eb6d8ca6d8a96d8886d8676d8466d8266d8056d7e56d7c46d7a46d,
        0x7846d7636d7436d7236d7036d6e46d6c46d6a46d6856d6656d6466d6276d6076,
        0xd5e86d5c96d5aa6d58b6d56d6d54e6d52f6d5116d4f26d4d46d4b66d4976d479,
        0x6d45b6d43d6d41f6d4026d3e46d3c66d3a96d38b6d36e6d3516d3336d3166d2f,
        0x96d2dc6d2bf6d2a26d2866d2696d24c6d2306d2146d1f76d1db6d1bf6d1a36d1,
        0x876d16b6d14f6d1336d1176d0fb6d0e06d0c46d0a96d08d6d0726d0576d03c6d,
        0x0216d0066cfeb6cfd06cfb56cf9a6cf806cf656cf4b6cf306cf166cefc6cee26,
        0xcec76cead6ce936ce7a6ce606ce466ce2c6ce136cdf96cde06cdc66cdad6cd94,
        0x6cd7a6cd616cd486cd2f6cd166ccfd6cce56cccc6ccb36cc9b6cc826cc6a6cc5,
        0x16cc396cc216cc096cbf06cbd86cbc06cba86cb916cb796cb616cb4a6cb326cb,
        0x1a6cb036caec6cad46cabd6caa66ca8f6ca786ca616ca4a6ca336ca1c6ca056c,
        0x9ef6c9d86c9c26c9ab6c9956c97e6c9686c9526c93c6c9266c9106c8fa6c8e46,
        0xc8ce6c8b86c8a26c88d6c8776c8626c84c6c8376c8216c80c6c7f76c7e26c7cd,
        0x6c7b86c7a36c78e6c7796c7646c74f6c73b6c7266c7126c6fd6c6e96c6d46c6c,
        0x06c6ac6c6986c6846c66f6c65b6c6486c6346c6206c60c6c5f86c5e56c5d16c5,
        0xbe6c5aa6c5976c5836c5706c55d6c54a6c5366c5236c5106c4fd6c4eb6c4d86c,
        0x4c56c4b26c4a06c48d6c47a6c4686c4566c4436c4316c41f6c40c6c3fa6c3e86,
        0xc3d66c3c46c3b26c3a06c38f6c37d6c36b6c35a6c3486c3366c3256c3146c302,
        0x6c2f16c2e06c2cf6c2bd6c2ac6c29b6c28a6c2796c2696c2586c2476c2366c22,
        0x66c2156c2056c1f46c1e46c1d36c1c36c1b36c1a36c1936c1836c1726c1636c1,
        0x536c1436c1336c1236c1136c1046c0f46c0e56c0d56c0c66c0b66c0a76c0986c,
        0x0896c0796c06a6c05b6c04c6c03d6c02e6c0206c0116c0026bff36bfe56bfd66,
        0xbfc86bfb96bfab6bf9d6bf8e6bf806bf726bf646bf566bf476bf3a6bf2c6bf1e,
        0x6bf106bf026bef46bee76bed96becc6bebe6beb16bea36be966be886be7b6be6,
        0xe6be616be546be476be3a6be2d6be206be136be066bdfa6bded6bde06bdd46bd,
        0xc76bdbb6bdae6bda26bd966bd896bd7d6bd716bd656bd596bd4d6bd416bd356b,
        0xd296bd1d6bd126bd066bcfa6bcef6bce36bcd86bccc6bcc16bcb66bcaa6bc9f6,
        0xbc946bc896bc7e6bc736bc686bc5d6bc526bc476bc3d6bc326bc276bc1d6bc12,
        0x6bc086bbfd6bbf36bbe86bbde6bbd46bbca6bbc06bbb56bbab6bba16bb986bb8,
        0xe6bb846bb7a6bb706bb676bb5d6bb546bb4a6bb416bb376bb2e6bb246bb1b6bb,
        0x126bb096bb006baf76baee6bae56badc6bad36baca6bac16bab96bab06baa86b,
        0xa9f6ba976ba8e6ba866ba7d6ba756ba6d6ba656ba5d6ba556ba4d6ba456ba3d6,
        0xba356ba2d6ba256ba1e6ba166ba0e6ba076b9ff6b9f86b9f16b9e96b9e26b9db,
        0x6b9d46b9cc6b9c56b9be6b9b76b9b06b9aa6b9a36b99c6b9956b98f6b9886b98,
        0x26b97b6b9756b96e6b9686b9626b95b6b9556b94f6b9496b9436b93d6b9376b9,
        0x316b92c6b9266b9206b91b6b9156b90f6b90a6b9056b8ff6b8fa6b8f56b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cc6b8c86b8c36b8be6b8ba6b8b56b8b16,
        0xb8ac6b8a86b8a36b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8776b8746b8706b86d6b8696b8666b8626b85f6b85c6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 193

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
        checkHeight grid (reachTick 142 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 193 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 193 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 193 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 193 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 193 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 193 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P193
