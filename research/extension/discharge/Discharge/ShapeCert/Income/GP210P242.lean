import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fe847f8847ee847e1847cf847ba847a184784847648474084718846e,
        0xd846bf8468d8465884620845e5845a78456684522844dc8449384447843f9843,
        0xa98435784302842ac84253841f98419d8413f840e0840808401d83fba83f5683,
        0xef083e8a83e2283db983d5083ce683c7b83c0f83ba383b3683ac983a5c839ee8,
        0x397f83911838a283833837c483755836e583676836078359783528834b98344a,
        0x833db8336c832fd8328f83221831b383145830d88306b82ffe82f9182f2582eb,
        0xa82e4e82de382d7882d0e82ca482c3b82bd282b6982b0182a9982a32829cb829,
        0x65828ff8289982834827d08276c82708826a582642825e08257e8251d824bc82,
        0x45c823fc8239d8233e822df8228282224821c78216b8210f820b38205881ffd8,
        0x1fa381f4981ef081e9781e3f81de781d9081d3981ce281c8c81c3681be181b8c,
        0x81b3881ae481a9181a3e819eb8199981947818f6818a58185481804817b48176,
        0x581716816c8816798162c815de8159181545814f9814ad8146281417813cc813,
        0x8281338812ee812a58125c81214811cc811848113c810f5810af810688102280,
        0xfdc80f9780f5280f0d80ec980e8580e4180dfe80dbb80d7880d3580cf380cb18,
        0x0c7080c2f80bee80bad80b6d80b2d80aed80aae80a6e80a30809f1809b380975,
        0x80937808f9808bc8087f8084380806807ca8078e8075380717806dc806a28066,
        0x78062d805f3805b98057f805468050d804d48049c804638042b803f4803bc803,
        0x858034e80317802e0802aa802738023d80208801d28019d8016880133800fe80,
        0x0ca80095800618002d7fffa7ffc67ff937ff607ff2d7fefb7fec97fe967fe647,
        0xfe337fe017fdd07fd9e7fd6d7fd3d7fd0c7fcdb7fcab7fc7b7fc4b7fc1c7fbec,
        0x7fbbd7fb8e7fb5f7fb307fb017fad37faa47fa767fa487fa1b7f9ed7f9c07f99,
        0x27f9657f9397f90c7f8df7f8b37f8877f85a7f82f7f8037f7d77f7ac7f7807f7,
        0x557f72a7f7007f6d57f6aa7f6807f6567f62c7f6027f5d87f5ae7f5857f55c7f,
        0x5337f50a7f4e17f4b87f48f7f4677f43f7f4167f3ee7f3c67f39f7f3777f3507,
        0xf3287f3017f2da7f2b37f28c7f2657f23f7f2187f1f27f1cc7f1a67f1807f15a,
        0x7f1357f10f7f0ea7f0c47f09f7f07a7f0557f0317f00c7efe77efc37ef9f7ef7,
        0xa7ef567ef327ef0f7eeeb7eec77eea47ee807ee5d7ee3a7ee177edf47edd17ed,
        0xaf7ed8c7ed6a7ed477ed257ed037ece17ecbf7ec9d7ec7b7ec5a7ec387ec177e,
        0xbf67ebd47ebb37eb927eb727eb517eb307eb107eaef7eacf7eaae7ea8e7ea6e7,
        0xea4e7ea2e7ea0f7e9ef7e9cf7e9b07e9917e9717e9527e9337e9147e8f57e8d6,
        0x7e8b87e8997e87b7e85c7e83e7e8207e8017e7e37e7c57e7a77e78a7e76c7e74,
        0xe7e7317e7137e6f67e6d97e6bc7e69e7e6817e6657e6487e62b7e60e7e5f27e5,
        0xd57e5b97e59d7e5807e5647e5487e52c7e5107e4f47e4d97e4bd7e4a17e4867e,
        0x46a7e44f7e4347e4197e3fe7e3e37e3c87e3ad7e3927e3777e35d7e3427e3287,
        0xe30d7e2f37e2d97e2be7e2a47e28a7e2707e2567e23d7e2237e2097e1f07e1d6,
        0x7e1bd7e1a37e18a7e1717e1587e13f7e1267e10d7e0f47e0db7e0c27e0aa7e09,
        0x17e0797e0607e0487e02f7e0177dfff7dfe77dfcf7dfb77df9f7df877df6f7df,
        0x587df407df297df117defa7dee27decb7deb47de9d7de857de6e7de577de417d,
        0xe2a7de137ddfc7dde67ddcf7ddb87dda27dd8c7dd757dd5f7dd497dd337dd1c7,
        0xdd067dcf07dcdb7dcc57dcaf7dc997dc847dc6e7dc587dc437dc2e7dc187dc03,
        0x7dbee7dbd87dbc37dbae7db997db847db6f7db5b7db467db317db1c7db087daf,
        0x37dadf7daca7dab67daa27da8d7da797da657da517da3d7da297da157da017d9,
        0xed7d9d97d9c67d9b27d99f7d98b7d9777d9647d9517d93d7d92a7d9177d9047d,
        0x8f17d8de7d8ca7d8b87d8a57d8927d87f7d86c7d85a7d8477d8347d8227d80f7,
        0xd7fd7d7ea7d7d87d7c67d7b47d7a17d78f7d77d7d76b7d7597d7477d7357d724,
        0x7d7127d7007d6ef7d6dd7d6cb7d6ba7d6a87d6977d6867d6747d6637d6527d64,
        0x07d62f7d61e7d60d7d5fc7d5eb7d5da7d5ca7d5b97d5a87d5977d5877d5767d5,
        0x667d5557d5457d5347d5247d5137d5037d4f37d4e37d4d37d4c27d4b27d4a27d,
        0x4937d4837d4737d4637d4537d4437d4347d4247d4157d4057d3f57d3e67d3d77,
        0xd3c77d3b87d3a97d3997d38a7d37b7d36c7d35d7d34e7d33f7d3307d3217d312,
        0x7d3047d2f57d2e67d2d77d2c97d2ba7d2ac7d29d7d28f7d2807d2727d2647d25,
        0x67d2477d2397d22b7d21d7d20f7d2017d1f37d1e57d1d77d1c97d1bb7d1ae7d1,
        0xa07d1927d1857d1777d1697d15c7d14e7d1417d1347d1267d1197d10c7d0ff7d,
        0x0f17d0e47d0d77d0ca7d0bd7d0b07d0a37d0967d0897d07d7d0707d0637d0567,
        0xd04a7d03d7d0317d0247d0187d00b7cfff7cff27cfe67cfda7cfcd7cfc17cfb5,
        0x7cfa97cf9d7cf917cf857cf797cf6d7cf617cf557cf497cf3e7cf327cf267cf1,
        0xa7cf0f7cf037cef87ceec7cee17ced57ceca7cebf7ceb37cea87ce9d7ce927ce,
        0x867ce7b7ce707ce657ce5a7ce4f7ce447ce397ce2f7ce247ce197ce0e7ce047c,
        0xdf97cdee7cde47cdd97cdcf7cdc47cdba7cdaf7cda57cd9b7cd907cd867cd7c7,
        0xcd727cd687cd5e7cd547cd4a7cd407cd367cd2c7cd227cd187cd0e7cd057ccfb,
        0x7ccf17cce77ccde7ccd47cccb7ccc17ccb87ccae7cca57cc9c7cc927cc897cc8,
        0x07cc777cc6e7cc647cc5b7cc527cc497cc407cc377cc2e7cc267cc1d7cc147cc,
        0x0b7cc027cbfa7cbf17cbe97cbe07cbd77cbcf7cbc67cbbe7cbb67cbad7cba57c,
        0xb9d7cb947cb8c7cb847cb7c7cb747cb6c7cb647cb5c7cb547cb4c7cb447cb3c7,
        0xcb347cb2d7cb257cb1d7cb157cb0e7cb067caff7caf77caf07cae87cae17cad9,
        0x7cad27cacb7cac47cabc7cab57caae7caa77caa07ca997ca927ca8b7ca847ca7,
        0xd7ca767ca6f7ca687ca627ca5b7ca547ca4e7ca477ca407ca3a7ca337ca2d7ca,
        0x267ca207ca1a7ca137ca0d7ca077ca017c9fa7c9f47c9ee7c9e87c9e27c9dc7c,
        0x9d67c9d07c9ca7c9c47c9bf7c9b97c9b37c9ad7c9a87c9a27c99d7c9977c9917,
        0xc98c7c9867c9817c97c7c9767c9717c96c7c9677c9617c95c7c9577c9527c94d,
        0x7c9487c9437c93e7c9397c9347c92f7c92b7c9267c9217c91c7c9187c9137c90,
        0xf7c90a7c9067c9017c8fd7c8f87c8f47c8f07c8eb7c8e77c8e37c8df7c8db7c8,
        0xd77c8d27c8ce7c8ca7c8c77c8c37c8bf7c8bb7c8b77c8b37c8b07c8ac7c8a87c,
        0x8a57c8a17c89e7c89a7c8977c8937c8907c88d7c8897c8867c8837c8807c87c7,
        0xc8797c8767c8737c8707c86d7c86a7c8677c8657c8627c85f7c85c7c85a7c857,
        0x7c8547c8527c84f7c84d7c84a7c8487c8467c8437c8417c83f7c83c7c83a7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8287c8277c8257c8237c8217c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8157c8147c8137c8127c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847ff847fb847f3847e7847d8847c5847ad8479284774847528472c84703846d,
        0x6846a6846728463c84602845c68458684544844ff844b78446d84420843d1843,
        0x808432c842d78427f84226841cb8416e84110840b08404e83fec83f8883f2383,
        0xebd83e5583ded83d8483d1b83cb083c4583bd983b6c83b0083a9283a24839b68,
        0x3948838d98386a837fb8378c8371d836ad8363e835cf8355f834f08348183412,
        0x833a383334832c683258831e98317c8310e830a18303482fc782f5b82eef82e8,
        0x482e1882dae82d4382cd982c6f82c0682b9d82b3582acd82a66829fe82998829,
        0x32828cc82867828028279e8273a826d68267382611825af8254e824ed8248c82,
        0x42c823cc8236d8230f822b082253821f5821998213c820e1820858202a81fd08,
        0x1f7681f1c81ec381e6b81e1381dbb81d6481d0d81cb781c6181c0c81bb781b62,
        0x81b0e81aba81a6781a14819c2819708191e818cd8187c8182c817dc8178c8173,
        0xd816ef816a08165281605815b88156b8151f814d3814878143c813f1813a7813,
        0x5d81313812c98128081238811ef811a88116081119810d28108b8104580fff80,
        0xfba80f7480f3080eeb80ea780e6380e1f80ddc80d9980d5780d1480cd280c918,
        0x0c4f80c0e80bcd80b8d80b4d80b0d80acd80a8e80a4f80a10809d28099480956,
        0x80918808db8089e8086180824807e8807ac8077180735806fa806bf806848064,
        0xa80610805d68059c805638052a804f1804b880480804478040f803d8803a0803,
        0x6980332802fb802c58028e8025880222801ed801b7801828014d80118800e480,
        0x0af8007b80047800147ffe07ffad7ff7a7ff477ff147fee27feaf7fe7d7fe4b7,
        0xfe1a7fde87fdb77fd867fd557fd247fcf47fcc37fc937fc637fc337fc047fbd4,
        0x7fba57fb767fb477fb187faea7fabc7fa8d7fa5f7fa327fa047f9d67f9a97f97,
        0xc7f94f7f9227f8f57f8c97f89d7f8707f8447f8197f7ed7f7c17f7967f76b7f7,
        0x407f7157f6ea7f6c07f6957f66b7f6417f6177f5ed7f5c37f59a7f5707f5477f,
        0x51e7f4f57f4cc7f4a47f47b7f4537f42a7f4027f3da7f3b27f38b7f3637f33c7,
        0xf3157f2ed7f2c67f29f7f2797f2527f22c7f2057f1df7f1b97f1937f16d7f147,
        0x7f1227f0fc7f0d77f0b27f08d7f0687f0437f01e7effa7efd57efb17ef8c7ef6,
        0x87ef447ef207eefd7eed97eeb57ee927ee6f7ee4c7ee287ee067ede37edc07ed,
        0x9d7ed7b7ed587ed367ed147ecf27ecd07ecae7ec8c7ec6b7ec497ec287ec067e,
        0xbe57ebc47eba37eb827eb617eb407eb207eaff7eadf7eabf7ea9e7ea7e7ea5e7,
        0xea3e7ea1f7e9ff7e9df7e9c07e9a07e9817e9627e9437e9247e9057e8e67e8c7,
        0x7e8a87e88a7e86b7e84d7e82f7e8107e7f27e7d47e7b67e7997e77b7e75d7e74,
        0x07e7227e7057e6e77e6ca7e6ad7e6907e6737e6567e6397e61d7e6007e5e47e5,
        0xc77e5ab7e58e7e5727e5567e53a7e51e7e5027e4e67e4cb7e4af7e4947e4787e,
        0x45d7e4417e4267e40b7e3f07e3d57e3ba7e39f7e3857e36a7e34f7e3357e31a7,
        0xe3007e2e67e2cb7e2b17e2977e27d7e2637e24a7e2307e2167e1fc7e1e37e1c9,
        0x7e1b07e1977e17d7e1647e14b7e1327e1197e1007e0e77e0cf7e0b67e09d7e08,
        0x57e06c7e0547e03c7e0237e00b7dff37dfdb7dfc37dfab7df937df7b7df647df,
        0x4c7df347df1d7df057deee7ded77debf7dea87de917de7a7de637de4c7de357d,
        0xe1e7de087ddf17ddda7ddc47ddad7dd977dd807dd6a7dd547dd3e7dd287dd117,
        0xdcfb7dce67dcd07dcba7dca47dc8e7dc797dc637dc4e7dc387dc237dc0d7dbf8,
        0x7dbe37dbce7dbb97dba47db8f7db7a7db657db507db3b7db277db127dafd7dae,
        0x97dad57dac07daac7da977da837da6f7da5b7da477da337da1f7da0b7d9f77d9,
        0xe37d9d07d9bc7d9a87d9957d9817d96e7d95a7d9477d9347d9207d90d7d8fa7d,
        0x8e77d8d47d8c17d8ae7d89b7d8887d8767d8637d8507d83e7d82b7d8197d8067,
        0xd7f47d7e17d7cf7d7bd7d7ab7d7987d7867d7747d7627d7507d73e7d72d7d71b,
        0x7d7097d6f77d6e67d6d47d6c37d6b17d6a07d68e7d67d7d66c7d65a7d6497d63,
        0x87d6277d6167d6057d5f47d5e37d5d27d5c17d5b07d5a07d58f7d57e7d56e7d5,
        0x5d7d54d7d53c7d52c7d51c7d50b7d4fb7d4eb7d4db7d4cb7d4ba7d4aa7d49a7d,
        0x48b7d47b7d46b7d45b7d44b7d43c7d42c7d41c7d40d7d3fd7d3ee7d3de7d3cf7,
        0xd3c07d3b07d3a17d3927d3837d3747d3647d3557d3467d3387d3297d31a7d30b,
        0x7d2fc7d2ed7d2df7d2d07d2c27d2b37d2a57d2967d2887d2797d26b7d25d7d24,
        0xe7d2407d2327d2247d2167d2087d1fa7d1ec7d1de7d1d07d1c27d1b47d1a77d1,
        0x997d18b7d17e7d1707d1637d1557d1487d13a7d12d7d1207d1127d1057d0f87d,
        0x0eb7d0de7d0d17d0c47d0b77d0aa7d09d7d0907d0837d0767d0697d05d7d0507,
        0xd0437d0377d02a7d01e7d0117d0057cff97cfec7cfe07cfd47cfc77cfbb7cfaf,
        0x7cfa37cf977cf8b7cf7f7cf737cf677cf5b7cf4f7cf437cf387cf2c7cf207cf1,
        0x57cf097cefe7cef27cee67cedb7ced07cec47ceb97ceae7cea27ce977ce8c7ce,
        0x817ce767ce6b7ce607ce557ce4a7ce3f7ce347ce297ce1e7ce147ce097cdfe7c,
        0xdf47cde97cdde7cdd47cdc97cdbf7cdb57cdaa7cda07cd967cd8b7cd817cd777,
        0xcd6d7cd637cd597cd4f7cd457cd3b7cd317cd277cd1d7cd137cd097cd007ccf6,
        0x7ccec7cce37ccd97ccd07ccc67ccbd7ccb37ccaa7cca07cc977cc8e7cc847cc7,
        0xb7cc727cc697cc607cc577cc4e7cc457cc3c7cc337cc2a7cc217cc187cc107cc,
        0x077cbfe7cbf57cbed7cbe47cbdc7cbd37cbcb7cbc27cbba7cbb17cba97cba17c,
        0xb997cb907cb887cb807cb787cb707cb687cb607cb587cb507cb487cb407cb387,
        0xcb307cb297cb217cb197cb127cb0a7cb027cafb7caf37caec7cae57cadd7cad6,
        0x7cace7cac77cac07cab97cab27caaa7caa37ca9c7ca957ca8e7ca877ca807ca7,
        0x97ca737ca6c7ca657ca5e7ca587ca517ca4a7ca447ca3d7ca377ca307ca2a7ca,
        0x237ca1d7ca177ca107ca0a7ca047c9fe7c9f77c9f17c9eb7c9e57c9df7c9d97c,
        0x9d37c9cd7c9c77c9c27c9bc7c9b67c9b07c9ab7c9a57c99f7c99a7c9947c98f7,
        0xc9897c9847c97e7c9797c9747c96e7c9697c9647c95f7c95a7c9557c94f7c94a,
        0x7c9457c9407c93c7c9377c9327c92d7c9287c9237c91f7c91a7c9157c9117c90,
        0xc7c9087c9037c8ff7c8fb7c8f67c8f27c8ee7c8e97c8e57c8e17c8dd7c8d97c8,
        0xd57c8d07c8cc7c8c97c8c57c8c17c8bd7c8b97c8b57c8b27c8ae7c8aa7c8a77c,
        0x8a37c89f7c89c7c8987c8957c8927c88e7c88b7c8887c8847c8817c87e7c87b7,
        0xc8787c8757c8727c86f7c86c7c8697c8667c8637c8607c85e7c85b7c8587c856,
        0x7c8537c8517c84e7c84c7c8497c8477c8447c8427c8407c83e7c83b7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8277c8267c8247c8227c8217c8,
        0x1f7c81d7c81c7c81a7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8067c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 242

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
        checkHeight grid (reachTick 210 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P242
