import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fe763f6763ea763d9763c2763a876388763647633b7630e762dc762a,
        0x67626b7622c761e9761a37615876109760b7760617600875fac75f4d75eea75e,
        0x8475e1c75db175d4375cd375c6075beb75b7475afb75a8175a04759857590675,
        0x884758017577d756f775671755e975561754d77544d753c275336752aa7521c7,
        0x518f751017507374fe574f5674ec774e3874da874d1974c8a74bfb74b6b74adc,
        0x74a4d749be7492f748a17481274784746f674669745db7454f744c274436743a,
        0xa7431f742947420a74180740f67406d73fe573f5c73ed573e4e73dc773d4173c,
        0xbc73c3773bb373b2f73aac73a29739a773925738a473824737a473725736a673,
        0x628735ab7352e734b173435733ba73340732c67324c731d37315b730e37306c7,
        0x2ff672f7f72f0a72e9572e2172dad72d3a72cc772c5572be472b7372b0272a92,
        0x72a23729b472946728d87286b727fe7279272727726bc72651725e77257d7251,
        0x4724ac72444723dc723757230f722a972243721de7217972115720b17204e71f,
        0xec71f8971f2771ec671e6571e0571da571d4571ce671c8771c2971bcb71b6e71,
        0xb1171ab571a59719fd719a271947718ec7189271839717df717877172e716d67,
        0x167f71627715d07157a71524714ce7147971424713cf7137b71327712d471280,
        0x7122e711db7118971137710e6710957104470ff470fa470f5470f0570eb670e6,
        0x770e1970dcb70d7d70d2f70ce270c9670c4970bfd70bb170b6670b1a70acf70a,
        0x8570a3a709f0709a77095d70914708cb708837083a707f2707ab707637071c70,
        0x6d57068f7064870602705bd7057770532704ed704a8704647041f703db703987,
        0x035470311702ce7028c7024970207701c5701837014270101700c07007f7003f,
        0x6fffe6ffbe6ff7f6ff3f6ff006fec16fe826fe436fe056fdc76fd896fd4b6fd0,
        0xd6fcd06fc936fc566fc196fbdd6fba16fb656fb296faed6fab26fa776fa3c6fa,
        0x016f9c76f98c6f9526f9186f8de6f8a56f86b6f8326f7f96f7c06f7886f74f6f,
        0x7176f6df6f6a76f6706f6386f6016f5ca6f5936f55c6f5266f4ef6f4b96f4836,
        0xf44d6f4186f3e26f3ad6f3786f3436f30e6f2d96f2a56f2716f23d6f2096f1d5,
        0x6f1a16f16e6f13a6f1076f0d46f0a26f06f6f03d6f00a6efd86efa66ef746ef4,
        0x36ef116eee06eeaf6ee7e6ee4d6ee1c6edeb6edbb6ed8b6ed5a6ed2a6ecfb6ec,
        0xcb6ec9b6ec6c6ec3d6ec0e6ebdf6ebb06eb816eb536eb246eaf66eac86ea9a6e,
        0xa6c6ea3e6ea116e9e36e9b66e9896e95c6e92f6e9026e8d66e8a96e87d6e8516,
        0xe8256e7f96e7cd6e7a16e7766e74a6e71f6e6f46e6c96e69e6e6736e6486e61e,
        0x6e5f36e5c96e59f6e5756e54b6e5216e4f76e4ce6e4a46e47b6e4526e4296e40,
        0x06e3d76e3ae6e3866e35d6e3356e30c6e2e46e2bc6e2946e26d6e2456e21d6e1,
        0xf66e1ce6e1a76e1806e1596e1326e10b6e0e56e0be6e0986e0716e04b6e0256d,
        0xfff6dfd96dfb36df8d6df686df426df1d6def86ded26dead6de886de636de3f6,
        0xde1a6ddf56ddd16ddac6dd886dd646dd406dd1c6dcf86dcd46dcb16dc8d6dc6a,
        0x6dc466dc236dc006dbdd6dbba6db976db746db516db2f6db0c6daea6dac76daa,
        0x56da836da616da3f6da1d6d9fb6d9da6d9b86d9976d9756d9546d9336d9126d8,
        0xf16d8d06d8af6d88e6d86d6d84d6d82c6d80c6d7ec6d7cb6d7ab6d78b6d76b6d,
        0x74b6d72b6d70c6d6ec6d6cd6d6ad6d68e6d66e6d64f6d6306d6116d5f26d5d36,
        0xd5b56d5966d5776d5596d53a6d51c6d4fe6d4df6d4c16d4a36d4856d4676d44a,
        0x6d42c6d40e6d3f16d3d36d3b66d3986d37b6d35e6d3416d3246d3076d2ea6d2c,
        0xd6d2b16d2946d2786d25b6d23f6d2226d2066d1ea6d1ce6d1b26d1966d17a6d1,
        0x5e6d1436d1276d10b6d0f06d0d56d0b96d09e6d0836d0686d04d6d0326d0176c,
        0xffc6cfe16cfc66cfac6cf916cf776cf5c6cf426cf286cf0e6cef46ceda6cec06,
        0xcea66ce8c6ce726ce596ce3f6ce256ce0c6cdf36cdd96cdc06cda76cd8e6cd75,
        0x6cd5c6cd436cd2a6cd116ccf86cce06ccc76ccaf6cc966cc7e6cc656cc4d6cc3,
        0x56cc1d6cc056cbed6cbd56cbbd6cba56cb8e6cb766cb5e6cb476cb2f6cb186cb,
        0x016cae96cad26cabb6caa46ca8d6ca766ca5f6ca486ca326ca1b6ca046c9ee6c,
        0x9d76c9c16c9ab6c9946c97e6c9686c9526c93c6c9266c9106c8fa6c8e46c8ce6,
        0xc8b96c8a36c88e6c8786c8636c84d6c8386c8236c80e6c7f96c7e36c7ce6c7ba,
        0x6c7a56c7906c77b6c7666c7526c73d6c7296c7146c7006c6eb6c6d76c6c36c6a,
        0xf6c69b6c6876c6736c65f6c64b6c6376c6236c6106c5fc6c5e86c5d56c5c16c5,
        0xae6c59b6c5876c5746c5616c54e6c53b6c5286c5156c5026c4ef6c4dd6c4ca6c,
        0x4b76c4a56c4926c4806c46d6c45b6c4486c4366c4246c4126c4006c3ee6c3dc6,
        0xc3ca6c3b86c3a66c3956c3836c3716c3606c34e6c33d6c32b6c31a6c3096c2f7,
        0x6c2e66c2d56c2c46c2b36c2a26c2916c2806c26f6c25f6c24e6c23d6c22d6c21,
        0xc6c20c6c1fb6c1eb6c1db6c1ca6c1ba6c1aa6c19a6c18a6c17a6c16a6c15a6c1,
        0x4a6c13b6c12b6c11b6c10c6c0fc6c0ec6c0dd6c0ce6c0be6c0af6c0a06c0916c,
        0x0816c0726c0636c0546c0456c0376c0286c0196c00a6bffc6bfed6bfdf6bfd06,
        0xbfc26bfb36bfa56bf976bf886bf7a6bf6c6bf5e6bf506bf426bf346bf266bf19,
        0x6bf0b6befd6beef6bee26bed46bec76beb96beac6be9f6be916be846be776be6,
        0xa6be5d6be506be436be366be296be1c6be0f6be036bdf66bde96bddd6bdd06bd,
        0xc46bdb76bdab6bd9f6bd936bd866bd7a6bd6e6bd626bd566bd4a6bd3e6bd326b,
        0xd276bd1b6bd0f6bd046bcf86bcec6bce16bcd66bcca6bcbf6bcb46bca86bc9d6,
        0xbc926bc876bc7c6bc716bc666bc5b6bc506bc466bc3b6bc306bc266bc1b6bc11,
        0x6bc066bbfc6bbf16bbe76bbdd6bbd36bbc96bbbe6bbb46bbaa6bba06bb976bb8,
        0xd6bb836bb796bb706bb666bb5c6bb536bb496bb406bb376bb2d6bb246bb1b6bb,
        0x126bb086baff6baf66baed6bae56badc6bad36baca6bac16bab96bab06baa86b,
        0xa9f6ba976ba8e6ba866ba7e6ba756ba6d6ba656ba5d6ba556ba4d6ba456ba3d6,
        0xba356ba2d6ba266ba1e6ba166ba0f6ba076ba006b9f86b9f16b9ea6b9e36b9db,
        0x6b9d46b9cd6b9c66b9bf6b9b86b9b16b9aa6b9a46b99d6b9966b9906b9896b98,
        0x26b97c6b9766b96f6b9696b9636b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91c6b9166b9106b90b6b9066b9006b8fb6b8f66b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8ce6b8c96b8c46b8bf6b8bb6b8b66b8b26,
        0xb8ad6b8a96b8a56b8a06b89c6b8986b8946b8906b88c6b8886b8846b8806b87c,
        0x6b8796b8756b8716b86e6b86a6b8676b8636b8606b85d6b8596b8566b8536b85,
        0x06b84d6b84a6b8476b8446b8426b83f6b83c6b83a6b8376b8356b8326b8306b8,
        0x2d6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763ff763fa763f0763e1763cd763b576398763767634f76324762f5762c17628,
        0x87624c7620b761c67617d76130760e07608c7603575fda75f7c75f1b75eb775e,
        0x5075de675d7a75d0b75c9975c2575bb075b3875abe75a42759c475945758c475,
        0x842757bf7573a756b47562d755a57551c75492754077537c752ef75263751d67,
        0x5148750ba7502c74f9d74f0e74e7f74df074d6174cd174c4274bb374b2374a94,
        0x74a0574976748e874859747cb7473d746af7462274595745087447c743f07436,
        0x4742d97424f741c47413b740b17402973fa073f1873e9173e0a73d8473cfe73c,
        0x7973bf573b7173aed73a6a739e873966738e573864737e473764736e57366773,
        0x5e97356c734ef73473733f87337d733027328973210731977311f730a7730317,
        0x2fba72f4572ecf72e5b72de772d7372d0072c8e72c1c72bab72b3a72aca72a5b,
        0x729ec7297d7290f728a272835727c87275c726f1726867261c725b272549724e,
        0x07247872410723a972342722db7227672210721ab72147720e3720807201d71f,
        0xba71f5871ef771e9671e3571dd571d7571d1671cb771c5871bfa71b9d71b3f71,
        0xae371a8671a2b719cf7197471919718bf718657180c717b37175a71702716aa7,
        0x1653715fc715a57154f714f9714a37144e713f9713a571351712fd712aa71257,
        0x71204711b2711607110f710bd7106c7101c70fcc70f7c70f2c70edd70e8e70e4,
        0x070df170da470d5670d0970cbc70c6f70c2370bd770b8b70b4070af570aaa70a,
        0x6070a15709cc7098270939708f0708a77085f70816707cf7078770740706f970,
        0x6b27066b70625705df7059a705547050f704ca7048670441703fd703ba703767,
        0x0333702f0702ad7026a70228701e6701a47016370121700e07009f7005f7001e,
        0x6ffde6ff9e6ff5f6ff1f6fee06fea16fe626fe246fde66fda86fd6a6fd2c6fce,
        0xf6fcb16fc756fc386fbfb6fbbf6fb836fb476fb0b6fad06fa946fa596fa1e6f9,
        0xe46f9a96f96f6f9356f8fb6f8c16f8886f84f6f8166f7dd6f7a46f76c6f7336f,
        0x6fb6f6c36f68b6f6546f61d6f5e56f5ae6f5776f5416f50a6f4d46f49e6f4686,
        0xf4326f3fd6f3c76f3926f35d6f3286f2f46f2bf6f28b6f2576f2236f1ef6f1bb,
        0x6f1876f1546f1216f0ee6f0bb6f0886f0566f0236eff16efbf6ef8d6ef5b6ef2,
        0xa6eef86eec76ee966ee656ee346ee046edd36eda36ed736ed426ed136ece36ec,
        0xb36ec846ec546ec256ebf66ebc76eb996eb6a6eb3b6eb0d6eadf6eab16ea836e,
        0xa556ea286e9fa6e9cd6e9a06e9726e9466e9196e8ec6e8bf6e8936e8676e83b6,
        0xe80f6e7e36e7b76e78b6e7606e7356e7096e6de6e6b36e6886e65e6e6336e608,
        0x6e5de6e5b46e58a6e5606e5366e50c6e4e36e4b96e4906e4666e43d6e4146e3e,
        0xb6e3c36e39a6e3716e3496e3216e2f86e2d06e2a86e2806e2596e2316e20a6e1,
        0xe26e1bb6e1946e16d6e1466e11f6e0f86e0d16e0ab6e0846e05e6e0386e0126d,
        0xfec6dfc66dfa06df7b6df556df2f6df0a6dee56dec06de9b6de766de516de2c6,
        0xde086dde36ddbf6dd9a6dd766dd526dd2e6dd0a6dce66dcc26dc9f6dc7b6dc58,
        0x6dc356dc116dbee6dbcb6dba86db856db636db406db1d6dafb6dad96dab66da9,
        0x46da726da506da2e6da0c6d9eb6d9c96d9a76d9866d9656d9436d9226d9016d8,
        0xe06d8bf6d89e6d87e6d85d6d83d6d81c6d7fc6d7db6d7bb6d79b6d77b6d75b6d,
        0x73b6d71c6d6fc6d6dc6d6bd6d69d6d67e6d65f6d6406d6216d6026d5e36d5c46,
        0xd5a56d5876d5686d5496d52b6d50d6d4ee6d4d06d4b26d4946d4766d4586d43b,
        0x6d41d6d3ff6d3e26d3c46d3a76d38a6d36d6d34f6d3326d3156d2f96d2dc6d2b,
        0xf6d2a26d2866d2696d24d6d2306d2146d1f86d1dc6d1c06d1a46d1886d16c6d1,
        0x506d1356d1196d0fe6d0e26d0c76d0ac6d0906d0756d05a6d03f6d0246d0096c,
        0xfef6cfd46cfb96cf9f6cf846cf6a6cf4f6cf356cf1b6cf016cee76cecd6ceb36,
        0xce996ce7f6ce656ce4c6ce326ce196cdff6cde66cdcd6cdb36cd9a6cd816cd68,
        0x6cd4f6cd366cd1d6cd056ccec6ccd36ccbb6cca26cc8a6cc726cc596cc416cc2,
        0x96cc116cbf96cbe16cbc96cbb16cb996cb826cb6a6cb536cb3b6cb246cb0c6ca,
        0xf56cade6cac76cab06ca996ca826ca6b6ca546ca3d6ca266ca106c9f96c9e36c,
        0x9cc6c9b66c99f6c9896c9736c95d6c9476c9316c91b6c9056c8ef6c8d96c8c46,
        0xc8ae6c8986c8836c86d6c8586c8436c82d6c8186c8036c7ee6c7d96c7c46c7af,
        0x6c79a6c7856c7716c75c6c7476c7336c71e6c70a6c6f66c6e16c6cd6c6b96c6a,
        0x56c6916c67d6c6696c6556c6416c62d6c6196c6066c5f26c5df6c5cb6c5b86c5,
        0xa46c5916c57e6c56b6c5576c5446c5316c51e6c50c6c4f96c4e66c4d36c4c06c,
        0x4ae6c49b6c4896c4766c4646c4526c43f6c42d6c41b6c4096c3f76c3e56c3d36,
        0xc3c16c3af6c39d6c38c6c37a6c3686c3576c3456c3346c3236c3116c3006c2ef,
        0x6c2de6c2cc6c2bb6c2aa6c29a6c2896c2786c2676c2566c2466c2356c2246c21,
        0x46c2046c1f36c1e36c1d36c1c26c1b26c1a26c1926c1826c1726c1626c1526c1,
        0x426c1336c1236c1136c1046c0f46c0e56c0d56c0c66c0b76c0a76c0986c0896c,
        0x07a6c06b6c05c6c04d6c03e6c02f6c0206c0126c0036bff46bfe66bfd76bfc96,
        0xbfba6bfac6bf9e6bf906bf816bf736bf656bf576bf496bf3b6bf2d6bf1f6bf12,
        0x6bf046bef66bee96bedb6bece6bec06beb36bea56be986be8b6be7d6be706be6,
        0x36be566be496be3c6be2f6be226be166be096bdfc6bdf06bde36bdd76bdca6bd,
        0xbe6bdb16bda56bd996bd8c6bd806bd746bd686bd5c6bd506bd446bd386bd2c6b,
        0xd216bd156bd096bcfe6bcf26bce76bcdb6bcd06bcc46bcb96bcae6bca36bc986,
        0xbc8d6bc816bc766bc6c6bc616bc566bc4b6bc406bc366bc2b6bc206bc166bc0b,
        0x6bc016bbf76bbec6bbe26bbd86bbce6bbc46bbb96bbaf6bba56bb9c6bb926bb8,
        0x86bb7e6bb746bb6b6bb616bb586bb4e6bb456bb3b6bb326bb296bb1f6bb166bb,
        0x0d6bb046bafb6baf26bae96bae06bad76bace6bac66babd6bab46baac6baa36b,
        0xa9b6ba926ba8a6ba826ba796ba716ba696ba616ba596ba516ba496ba416ba396,
        0xba316ba2a6ba226ba1a6ba136ba0b6ba046b9fc6b9f56b9ed6b9e66b9df6b9d8,
        0x6b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a06b99a6b9936b98c6b9866b97,
        0xf6b9796b9726b96c6b9666b9606b9596b9536b94d6b9476b9416b93b6b9356b9,
        0x306b92a6b9246b91e6b9196b9136b90e6b9086b9036b8fe6b8f86b8f36b8ee6b,
        0x8e96b8e46b8df6b8da6b8d56b8d06b8cb6b8c66b8c26b8bd6b8b96b8b46b8b06,
        0xb8ab6b8a76b8a26b89e6b89a6b8966b8926b88e6b88a6b8866b8826b87e6b87a,
        0x6b8776b8736b86f6b86c6b8686b8656b8626b85e6b85b6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8406b83e6b83b6b8386b8366b8336b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80b6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 185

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
        checkHeight grid (reachTick 142 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 185 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 185 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 185 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 185 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 185 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 185 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P185
