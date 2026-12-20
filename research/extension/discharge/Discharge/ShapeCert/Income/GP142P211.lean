import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbc27cb0b7c9e27c8567c6737c4547c1f67bf777bcdc7ba2f7b7787b4c,
        0x37b20f7af617acbc7aa247a7997a51d7a2ae7a04d79dfb79bb9799857975d795,
        0x44793387913978f4678d5e78b83789b2787ed7863178481782d87813977fa377,
        0xe1577c9077b127799c7782d776c5775647740a772b5771687701f76edd76da07,
        0x6c6876b3676a08768e0767bc7669c765817646b763587624a7613f7603875f36,
        0x75e3675d3a75c4275b4d75a5a7596c7588075797756b2755cf754ef754117533,
        0x67525e75189750b574fe474f1674e4a74d8074cb874bf374b3074a6e749af748,
        0xf2748367477d746c57460f7455b744a9743f97434a7429d741f1741477409f73,
        0xff873f5373eaf73e0d73d6c73ccd73c2e73b9273af673a5c739c37392c738967,
        0x38017376d736da73649735b8735297349b7340e73382732f87326e731e57315e,
        0x730d77305172fcd72f4972ec672e4472dc372d4372cc472c4672bc972b4c72ad,
        0x172a56729dc72963728ea72873727fc72786727117269d72629725b672544724,
        0xd272462723f17238272313722a572238721cb7215f720f4720897201f71fb671,
        0xf4d71ee471e7d71e1671daf71d4971ce471c7f71c1b71bb871b5571af271a907,
        0x1a2f719ce7196e7190e718ae71850717f17179471736716d97167d71621715c6,
        0x7156b71511714b77145d71404713ab71353712fc712a47124d711f7711a17114,
        0xb710f6710a17104d70ff970fa670f5270f0070ead70e5b70e0a70db970d6870d,
        0x1770cc770c7870c2870bd970b8b70b3c70aee70aa170a5470a07709ba7096e70,
        0x922708d77088b70841707f6707ac7076270718706cf706867063e705f5705ad7,
        0x05657051e704d7704907044a70403703bd7037870332702ed702a97026470220,
        0x701dc701987015570112700cf7008c7004a700086ffc66ff846ff436ff026fec,
        0x16fe816fe406fe006fdc06fd816fd416fd026fcc46fc856fc476fc096fbcb6fb,
        0x8d6fb506fb126fad56fa996fa5c6fa206f9e46f9a86f96c6f9316f8f66f8bb6f,
        0x8806f8456f80b6f7d16f7976f75d6f7246f6ea6f6b16f6796f6406f6076f5cf6,
        0xf5976f55f6f5276f4f06f4b96f4816f44a6f4146f3dd6f3a76f3716f33b6f305,
        0x6f2cf6f29a6f2656f22f6f1fb6f1c66f1916f15d6f1296f0f56f0c16f08d6f05,
        0xa6f0266eff36efc06ef8e6ef5b6ef286eef66eec46ee926ee606ee2e6edfd6ed,
        0xcc6ed9a6ed696ed396ed086ecd76eca76ec776ec476ec176ebe76ebb76eb886e,
        0xb596eb296eafa6eacc6ea9d6ea6e6ea406ea116e9e36e9b56e9886e95a6e92c6,
        0xe8ff6e8d26e8a46e8776e84b6e81e6e7f16e7c56e7986e76c6e7406e7146e6e9,
        0x6e6bd6e6916e6666e63b6e6106e5e56e5ba6e58f6e5646e53a6e5106e4e56e4b,
        0xb6e4916e4686e43e6e4146e3eb6e3c16e3986e36f6e3466e31d6e2f56e2cc6e2,
        0xa46e27b6e2536e22b6e2036e1db6e1b36e18b6e1646e13c6e1156e0ee6e0c76e,
        0x0a06e0796e0526e02c6e0056dfdf6dfb86df926df6c6df466df206defa6ded56,
        0xdeaf6de8a6de646de3f6de1a6ddf56ddd06ddab6dd876dd626dd3e6dd196dcf5,
        0x6dcd16dcad6dc896dc656dc416dc1d6dbfa6dbd66dbb36db906db6d6db4a6db2,
        0x76db046dae16dabe6da9c6da796da576da356da126d9f06d9ce6d9ac6d98b6d9,
        0x696d9476d9266d9046d8e36d8c26d8a06d87f6d85e6d83e6d81d6d7fc6d7db6d,
        0x7bb6d79a6d77a6d75a6d73a6d71a6d6fa6d6da6d6ba6d69a6d67b6d65b6d63c6,
        0xd61c6d5fd6d5de6d5bf6d5a06d5816d5626d5436d5246d5066d4e76d4c96d4aa,
        0x6d48c6d46e6d4506d4326d4146d3f66d3d86d3bb6d39d6d3806d3626d3456d32,
        0x76d30a6d2ed6d2d06d2b36d2966d2796d25d6d2406d2236d2076d1eb6d1ce6d1,
        0xb26d1966d17a6d15e6d1426d1266d10a6d0ee6d0d36d0b76d09c6d0806d0656d,
        0x04a6d02e6d0136cff86cfdd6cfc26cfa86cf8d6cf726cf586cf3d6cf236cf086,
        0xceee6ced46ceb96ce9f6ce856ce6b6ce526ce386ce1e6ce046cdeb6cdd16cdb8,
        0x6cd9e6cd856cd6c6cd536cd3a6cd216cd086ccef6ccd66ccbd6cca56cc8c6cc7,
        0x36cc5b6cc426cc2a6cc126cbfa6cbe26cbc96cbb16cb9a6cb826cb6a6cb526cb,
        0x3a6cb236cb0b6caf46cadc6cac56caae6ca976ca806ca686ca516ca3b6ca246c,
        0xa0d6c9f66c9df6c9c96c9b26c99c6c9856c96f6c9596c9426c92c6c9166c9006,
        0xc8ea6c8d46c8be6c8a96c8936c87d6c8686c8526c83d6c8276c8126c7fd6c7e7,
        0x6c7d26c7bd6c7a86c7936c77e6c7696c7556c7406c72b6c7176c7026c6ed6c6d,
        0x96c6c56c6b06c69c6c6886c6746c6606c64c6c6386c6246c6106c5fc6c5e96c5,
        0xd56c5c16c5ae6c59a6c5876c5746c5606c54d6c53a6c5276c5146c5016c4ee6c,
        0x4db6c4c86c4b56c4a36c4906c47d6c46b6c4586c4466c4346c4216c40f6c3fd6,
        0xc3eb6c3d96c3c76c3b56c3a36c3916c37f6c36d6c35c6c34a6c3386c3276c316,
        0x6c3046c2f36c2e26c2d06c2bf6c2ae6c29d6c28c6c27b6c26a6c2596c2486c23,
        0x86c2276c2166c2066c1f56c1e56c1d56c1c46c1b46c1a46c1946c1836c1736c1,
        0x636c1536c1446c1346c1246c1146c1046c0f56c0e56c0d66c0c66c0b76c0a86c,
        0x0986c0896c07a6c06b6c05c6c04d6c03e6c02f6c0206c0116c0026bff36bfe56,
        0xbfd66bfc86bfb96bfab6bf9c6bf8e6bf806bf726bf636bf556bf476bf396bf2b,
        0x6bf1d6bf0f6bf026bef46bee66bed96becb6bebd6beb06bea26be956be886be7,
        0xb6be6d6be606be536be466be396be2c6be1f6be126be056bdf96bdec6bddf6bd,
        0xd36bdc66bdba6bdad6bda16bd956bd886bd7c6bd706bd646bd586bd4c6bd406b,
        0xd346bd286bd1c6bd106bd056bcf96bced6bce26bcd66bccb6bcc06bcb46bca96,
        0xbc9e6bc936bc876bc7c6bc716bc666bc5b6bc516bc466bc3b6bc306bc266bc1b,
        0x6bc106bc066bbfb6bbf16bbe76bbdc6bbd26bbc86bbbe6bbb46bbaa6bba06bb9,
        0x66bb8c6bb826bb786bb6f6bb656bb5b6bb526bb486bb3f6bb356bb2c6bb236bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86bac06bab76baae6b,
        0xaa66ba9d6ba956ba8c6ba846ba7b6ba736ba6b6ba636ba5b6ba536ba4b6ba436,
        0xba3b6ba336ba2b6ba236ba1c6ba146ba0c6ba056b9fd6b9f66b9ef6b9e76b9e0,
        0x6b9d96b9d26b9ca6b9c36b9bc6b9b56b9af6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b95a6b9536b94d6b9476b9416b93b6b9,
        0x356b9306b92a6b9246b91e6b9196b9136b90e6b9086b9036b8fd6b8f86b8f36b,
        0x8ee6b8e86b8e36b8de6b8d96b8d46b8d06b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8ab6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82c6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbe17cb667ca757c9197c7617c55f7c31f7c0b07be227bb7e7b8cb7b6167b36,
        0x17b0b17ae077ab697a8d87a6557a3df7a17879f1e79cd579a9a7986c7964c794,
        0x3a792357903c78e4f78c6d78a97788cd7870c78556783a9782067806c77eda77,
        0xd5077bcf77a55778e27777777613774b57735e7720d770c276f7d76e3d76d027,
        0x6bcd76a9e769737684c7672b7660e764f5763e0762d0761c4760bb75fb675eb5,
        0x75db775cbd75bc675ad3759e2758f57580b75724756407555e7547f753a3752c,
        0xa751f37511e7504c74f7d74eaf74de574d1c74c5574b9174ace74a0e74950748,
        0x94747d9747217466a745b57450274451743a1742f3742477419c740f37404b73,
        0xfa573f0173e5e73dbc73d1c73c7d73be073b4473aa973a1073977738e07384b7,
        0x37b673723736917360073571734e273454733c87333d732b373229731a17311a,
        0x730947300f72f8a72f0772e8572e0472d8372d0472c8572c0772b8a72b0e72a9,
        0x372a197299f72926728af72837727c17274b726d772663725ef7257d7250b724,
        0x9a72429723ba7234b722dc7226f72202721957212a720be7205471fea71f8171,
        0xf1871eb171e4971de271d7c71d1771cb271c4d71be971b8671b2371ac171a5f7,
        0x19fe7199e7193e718de7187f71820717c27176571708716ab7164f715f471598,
        0x7153e714e37148a71430713d87137f71327712d07127971222711cc711767112,
        0x1710cc710777102370fcf70f7c70f2970ed670e8470e3270de170d9070d3f70c,
        0xef70c9f70c5070c0170bb270b6370b1570ac870a7a70a2d709e0709947094870,
        0x8fc708b1708667081b707d1707877073d706f4706ab7066270619705d1705897,
        0x0542704fa704b37046d70426703e07039b7035570310702cb7028670242701fe,
        0x701ba7017670133700f0700ad7006b700296ffe76ffa56ff646ff226fee16fea,
        0x16fe606fe206fde06fda16fd616fd226fce36fca46fc666fc286fbea6fbac6fb,
        0x6e6fb316faf46fab76fa7a6fa3e6fa026f9c66f98a6f94f6f9136f8d86f89d6f,
        0x8636f8286f7ee6f7b46f77a6f7416f7076f6ce6f6956f65c6f6246f5eb6f5b36,
        0xf57b6f5436f50c6f4d46f49d6f4666f42f6f3f86f3c26f38c6f3566f3206f2ea,
        0x6f2b46f27f6f24a6f2156f1e06f1ac6f1776f1436f10f6f0db6f0a76f0736f04,
        0x06f00d6efda6efa76ef746ef426ef0f6eedd6eeab6ee796ee476ee166ede46ed,
        0xb36ed826ed516ed206ecf06ecbf6ec8f6ec5f6ec2f6ebff6ebcf6eba06eb706e,
        0xb416eb126eae36eab46ea856ea576ea296e9fa6e9cc6e99e6e9716e9436e9166,
        0xe8e86e8bb6e88e6e8616e8346e8076e7db6e7af6e7826e7566e72a6e6fe6e6d3,
        0x6e6a76e67c6e6506e6256e5fa6e5cf6e5a46e57a6e54f6e5256e4fb6e4d06e4a,
        0x66e47c6e4536e4296e4006e3d66e3ad6e3846e35b6e3326e3096e2e06e2b86e2,
        0x8f6e2676e23f6e2176e1ef6e1c76e19f6e1786e1506e1296e1016e0da6e0b36e,
        0x08c6e0666e03f6e0186dff26dfcb6dfa56df7f6df596df336df0d6dee86dec26,
        0xde9c6de776de526de2d6de086dde36ddbe6dd996dd746dd506dd2b6dd076dce3,
        0x6dcbf6dc9b6dc776dc536dc2f6dc0c6dbe86dbc56dba16db7e6db5b6db386db1,
        0x56daf26dad06daad6da8a6da686da466da236da016d9df6d9bd6d99b6d97a6d9,
        0x586d9366d9156d8f46d8d26d8b16d8906d86f6d84e6d82d6d80c6d7ec6d7cb6d,
        0x7ab6d78a6d76a6d74a6d72a6d70a6d6ea6d6ca6d6aa6d68a6d66b6d64b6d62c6,
        0xd60d6d5ed6d5ce6d5af6d5906d5716d5526d5346d5156d4f66d4d86d4ba6d49b,
        0x6d47d6d45f6d4416d4236d4056d3e76d3c96d3ac6d38e6d3716d3536d3366d31,
        0x96d2fc6d2df6d2c26d2a56d2886d26b6d24e6d2326d2156d1f96d1dc6d1c06d1,
        0xa46d1886d16c6d1506d1346d1186d0fc6d0e06d0c56d0a96d08e6d0726d0576d,
        0x03c6d0216d0066cfeb6cfd06cfb56cf9a6cf7f6cf656cf4a6cf306cf156cefb6,
        0xcee16cec76ceac6ce926ce786ce5e6ce456ce2b6ce116cdf86cdde6cdc56cdab,
        0x6cd926cd786cd5f6cd466cd2d6cd146ccfb6cce26ccca6ccb16cc986cc806cc6,
        0x76cc4f6cc366cc1e6cc066cbee6cbd56cbbd6cba56cb8e6cb766cb5e6cb466cb,
        0x2f6cb176cb006cae86cad16caba6caa26ca8b6ca746ca5d6ca466ca2f6ca186c,
        0xa016c9eb6c9d46c9be6c9a76c9916c97a6c9646c94e6c9376c9216c90b6c8f56,
        0xc8df6c8c96c8b46c89e6c8886c8726c85d6c8476c8326c81d6c8076c7f26c7dd,
        0x6c7c86c7b36c79e6c7896c7746c75f6c74a6c7356c7216c70c6c6f86c6e36c6c,
        0xf6c6bb6c6a66c6926c67e6c66a6c6566c6426c62e6c61a6c6066c5f26c5df6c5,
        0xcb6c5b86c5a46c5916c57d6c56a6c5576c5446c5306c51d6c50a6c4f76c4e46c,
        0x4d26c4bf6c4ac6c4996c4876c4746c4626c44f6c43d6c42a6c4186c4066c3f46,
        0xc3e26c3d06c3be6c3ac6c39a6c3886c3766c3656c3536c3416c3306c31e6c30d,
        0x6c2fb6c2ea6c2d96c2c86c2b76c2a56c2946c2836c2736c2626c2516c2406c22,
        0xf6c21f6c20e6c1fe6c1ed6c1dd6c1cc6c1bc6c1ac6c19c6c18b6c17b6c16b6c1,
        0x5b6c14b6c13c6c12c6c11c6c10c6c0fd6c0ed6c0de6c0ce6c0bf6c0af6c0a06c,
        0x0916c0816c0726c0636c0546c0456c0366c0276c0186c00a6bffb6bfec6bfde6,
        0xbfcf6bfc06bfb26bfa46bf956bf876bf796bf6a6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf096befb6beed6bedf6bed26bec46beb76bea96be9c6be8e6be816be7,
        0x46be676be5a6be4c6be3f6be326be266be196be0c6bdff6bdf26bde66bdd96bd,
        0xcc6bdc06bdb36bda76bd9b6bd8e6bd826bd766bd6a6bd5e6bd526bd466bd3a6b,
        0xd2e6bd226bd166bd0b6bcff6bcf36bce86bcdc6bcd16bcc56bcba6bcaf6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc366bc2b6bc206bc16,
        0x6bc0b6bc016bbf66bbec6bbe26bbd76bbcd6bbc36bbb96bbaf6bba56bb9b6bb9,
        0x16bb876bb7d6bb736bb6a6bb606bb566bb4d6bb436bb3a6bb316bb276bb1e6bb,
        0x156bb0b6bb026baf96baf06bae76bade6bad56bacd6bac46babb6bab36baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba1f6ba186ba106ba096ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b9706b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8716b86d6b8696b8666b8636b85f6b85c6b8596b8566b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 211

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
        checkHeight grid (reachTick 142 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 211 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 211 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 211 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 211 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 211 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P211
