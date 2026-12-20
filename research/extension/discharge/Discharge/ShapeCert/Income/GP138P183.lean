import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfd75bf575be675bd275bb975b9a75b7575b4c75b1c75ae875aae75a7,
        0x075a2d759e57599875946758f17589775839757d775772757097569c7562c755,
        0xb875542754c97544d753ce7534d752ca75244751bc75133750a77501a74f8c74,
        0xefb74e6a74dd774d4374cae74c1874b8174ae974a51749b87491f74885747ea7,
        0x474f746b4746197457e744e274447743ab7431074274741d97413e740a374008,
        0x73f6e73ed473e3a73da173d0873c6f73bd773b3f73aa873a117397b738e57385,
        0x0737bb7372773694736017356f734dd7344c733bc7332c7329d7320e73180730,
        0xf37306672fda72f4f72ec572e3b72db172d2972ca172c1a72b9372b0d72a8872,
        0xa037297f728fc72879727f772776726f672676725f672578724fa7247c724007,
        0x2384723087228d722137219a72121720a97203171fba71f4371ece71e5871de4,
        0x71d7071cfc71c8971c1771ba571b3471ac471a54719e571976719077189a7182,
        0xd717c071754716e87167d71613715a971540714d77146e714067139f71338712,
        0xd27126c71207711a27113d710da710767101370fb170f4f70eed70e8c70e2c70,
        0xdcb70d6c70d0c70cae70c4f70bf170b9470b3770ada70a7e70a22709c77096c7,
        0x0911708b77085d70804707ab70753706fb706a37064c705f57059e70548704f2,
        0x7049d70448703f37039f7034b702f7702a470251701fe701ac7015a70109700b,
        0x870067700176ffc76ff776ff276fed86fe896fe3b6fded6fd9f6fd526fd046fc,
        0xb86fc6b6fc1f6fbd36fb876fb3c6faf16faa66fa5c6fa126f9c86f97e6f9356f,
        0x8ec6f8a46f85b6f8136f7cb6f7846f73d6f6f66f6af6f6696f6226f5dd6f5976,
        0xf5526f50c6f4c86f4836f43f6f3fb6f3b76f3736f3306f2ed6f2aa6f2686f225,
        0x6f1e36f1a26f1606f11f6f0de6f09d6f05c6f01c6efdc6ef9c6ef5c6ef1d6eed,
        0xd6ee9e6ee606ee216ede36eda56ed676ed296ecec6ecaf6ec726ec356ebf86eb,
        0xbc6eb806eb446eb086eacc6ea916ea566ea1b6e9e06e9a66e96b6e9316e8f76e,
        0x8be6e8846e84b6e8126e7d96e7a06e7676e72f6e6f76e6bf6e6876e64f6e6186,
        0xe5e06e5a96e5726e53c6e5056e4cf6e4996e4636e42d6e3f76e3c26e38c6e357,
        0x6e3226e2ed6e2b96e2846e2506e21c6e1e86e1b46e1806e14d6e11a6e0e76e0b,
        0x46e0816e04e6e01c6dfe96dfb76df856df536df216def06debf6de8d6de5c6de,
        0x2b6ddfa6ddca6dd996dd696dd396dd096dcd96dca96dc796dc4a6dc1b6dbeb6d,
        0xbbc6db8e6db5f6db306db026dad36daa56da776da496da1b6d9ee6d9c06d9936,
        0xd9666d9396d90c6d8df6d8b26d8866d8596d82d6d8016d7d56d7a96d77d6d751,
        0x6d7266d6fa6d6cf6d6a46d6796d64e6d6236d5f96d5ce6d5a46d57a6d54f6d52,
        0x56d4fb6d4d26d4a86d47e6d4556d42c6d4036d3d96d3b06d3886d35f6d3366d3,
        0x0e6d2e56d2bd6d2956d26d6d2456d21d6d1f66d1ce6d1a76d17f6d1586d1316d,
        0x10a6d0e36d0bc6d0956d06f6d0486d0226cffc6cfd66cfb06cf8a6cf646cf3e6,
        0xcf186cef36cecd6cea86ce836ce5e6ce396ce146cdef6cdca6cda66cd816cd5d,
        0x6cd396cd146ccf06cccc6cca86cc856cc616cc3d6cc1a6cbf66cbd36cbb06cb8,
        0xd6cb6a6cb476cb246cb016cadf6cabc6ca9a6ca776ca556ca336ca116c9ef6c9,
        0xcd6c9ab6c98a6c9686c9466c9256c9046c8e26c8c16c8a06c87f6c85e6c83e6c,
        0x81d6c7fc6c7dc6c7bb6c79b6c77b6c75a6c73a6c71a6c6fa6c6db6c6bb6c69b6,
        0xc67c6c65c6c63d6c61d6c5fe6c5df6c5c06c5a16c5826c5636c5446c5266c507,
        0x6c4e96c4ca6c4ac6c48e6c4706c4516c4336c4166c3f86c3da6c3bc6c39f6c38,
        0x16c3646c3466c3296c30c6c2ef6c2d26c2b56c2986c27b6c25e6c2426c2256c2,
        0x096c1ec6c1d06c1b46c1976c17b6c15f6c1436c1276c10c6c0f06c0d46c0b96c,
        0x09d6c0826c0666c04b6c0306c0156bffa6bfdf6bfc46bfa96bf8e6bf736bf596,
        0xbf3e6bf246bf096beef6bed56beba6bea06be866be6c6be526be386be1f6be05,
        0x6bdeb6bdd26bdb86bd9f6bd856bd6c6bd536bd3a6bd216bd086bcef6bcd66bcb,
        0xd6bca46bc8c6bc736bc5b6bc426bc2a6bc116bbf96bbe16bbc96bbb16bb996bb,
        0x816bb696bb516bb396bb226bb0a6baf36badb6bac46baac6ba956ba7e6ba676b,
        0xa506ba396ba226ba0b6b9f46b9dd6b9c76b9b06b99a6b9836b96d6b9566b9406,
        0xb92a6b9146b8fd6b8e76b8d16b8bb6b8a66b8906b87a6b8646b84f6b8396b824,
        0x6b80e6b7f96b7e46b7ce6b7b96b7a46b78f6b77a6b7656b7506b73b6b7276b71,
        0x26b6fd6b6e96b6d46b6c06b6ac6b6976b6836b66f6b65b6b6466b6326b61f6b6,
        0x0b6b5f76b5e36b5cf6b5bc6b5a86b5946b5816b56e6b55a6b5476b5346b5206b,
        0x50d6b4fa6b4e76b4d46b4c16b4ae6b49c6b4896b4766b4646b4516b43f6b42c6,
        0xb41a6b4076b3f56b3e36b3d16b3bf6b3ad6b39b6b3896b3776b3656b3536b342,
        0x6b3306b31e6b30d6b2fb6b2ea6b2d96b2c76b2b66b2a56b2946b2836b2726b26,
        0x16b2506b23f6b22e6b21d6b20d6b1fc6b1ec6b1db6b1cb6b1ba6b1aa6b19a6b1,
        0x896b1796b1696b1596b1496b1396b1296b1196b1096b0fa6b0ea6b0da6b0cb6b,
        0x0bb6b0ac6b09c6b08d6b07e6b06e6b05f6b0506b0416b0326b0236b0146b0056,
        0xaff66afe86afd96afca6afbc6afad6af9f6af906af826af736af656af576af49,
        0x6af3b6af2d6af1f6af116af036aef56aee76aed96aecc6aebe6aeb06aea36ae9,
        0x56ae886ae7b6ae6d6ae606ae536ae466ae396ae2c6ae1f6ae126ae056adf86ad,
        0xeb6adde6add26adc56adb86adac6ad9f6ad936ad876ad7a6ad6e6ad626ad566a,
        0xd4a6ad3e6ad326ad266ad1a6ad0e6ad026acf66aceb6acdf6acd46acc86acbd6,
        0xacb16aca66ac9b6ac8f6ac846ac796ac6e6ac636ac586ac4d6ac426ac376ac2c,
        0x6ac226ac176ac0c6ac026abf76abed6abe26abd86abce6abc36abb96abaf6aba,
        0x56ab9b6ab916ab876ab7d6ab736ab6a6ab606ab566ab4c6ab436ab396ab306ab,
        0x276ab1d6ab146ab0b6ab016aaf86aaef6aae66aadd6aad46aacb6aac26aaba6a,
        0xab16aaa86aaa06aa976aa8f6aa866aa7e6aa756aa6d6aa656aa5d6aa546aa4c6,
        0xaa446aa3c6aa346aa2d6aa256aa1d6aa156aa0e6aa066a9fe6a9f76a9ef6a9e8,
        0x6a9e16a9d96a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a9806a9796a9736a96c6a9666a95f6a9596a9536a94d6a9476a9416a9,
        0x3b6a9356a92f6a9296a9236a91d6a9186a9126a90d6a9076a9026a8fc6a8f76a,
        0x8f26a8ec6a8e76a8e26a8dd6a8d86a8d36a8ce6a8c96a8c56a8c06a8bb6a8b76,
        0xa8b26a8ad6a8a96a8a56a8a06a89c6a8986a8946a88f6a88b6a8876a8836a880,
        0x6a87c6a8786a8746a8716a86d6a8696a8666a8636a85f6a85c6a8596a8556a85,
        0x26a84f6a84c6a8496a8466a8436a8416a83e6a83b6a8396a8366a8336a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8216a81f6a81e6a81c6a81a6a8186a8166a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bff75bf975bed75bdc75bc575ba975b8875b6075b3475b0275acb75a8f75a4,
        0xe75a09759be7596f7591b758c47586875808757a47573d756d275664755f2755,
        0x7d755057548b7540d7538d7530b752877520075177750ed7506074fd374f4374,
        0xeb274e2074d8d74cf874c6374bcc74b3574a9d74a047496b748d1748377479c7,
        0x470274667745cb7453074494743f97435d742c2742267418b740f07405573fbb,
        0x73f2173e8773ded73d5473cbb73c2373b8b73af373a5c739c6739307389a7380,
        0x573771736dd7364a735b873526734947340473373732e473255731c773139730,
        0xac7302072f9572f0a72e7f72df672d6d72ce572c5d72bd672b5072aca72a4572,
        0x9c17293d728ba72838727b772736726b572636725b772538724bb7243e723c17,
        0x2346722cb72250721d67215d720e47206d71ff571f7e71f0871e9371e1e71daa,
        0x71d3671cc371c5071bde71b6d71afc71a8c71a1c719ad7193e718d071863717f,
        0x67178a7171e716b371648715de715747150b714a27143a713d37136c71305712,
        0x9f71239711d4711707110b710a87104570fe270f8070f1e70ebd70e5c70dfb70,
        0xd9b70d3c70cdd70c7e70c2070bc270b6570b0870aac70a50709f4709997093e7,
        0x08e47088a70831707d87077f70727706cf7067770620705c9705737051d704c7,
        0x704727041d703c97037570321702cd7027a70228701d57018370132700e07008,
        0xf7003f6ffef6ff9f6ff4f6ff006feb16fe626fe146fdc66fd786fd2b6fcde6fc,
        0x916fc456fbf96fbad6fb626fb166facc6fa816fa376f9ed6f9a36f95a6f9116f,
        0x8c86f87f6f8376f7ef6f7a86f7606f7196f6d26f68c6f6456f5ff6f5ba6f5746,
        0xf52f6f4ea6f4a56f4616f41d6f3d96f3956f3526f30f6f2cc6f2896f2476f204,
        0x6f1c26f1816f13f6f0fe6f0bd6f07c6f03c6effc6efbc6ef7c6ef3c6eefd6eeb,
        0xe6ee7f6ee406ee026edc46ed866ed486ed0a6eccd6ec906ec536ec166ebda6eb,
        0x9e6eb626eb266eaea6eaaf6ea736ea386e9fe6e9c36e9886e94e6e9146e8da6e,
        0x8a16e8676e82e6e7f56e7bc6e7836e74b6e7136e6db6e6a36e66b6e6336e5fc6,
        0xe5c56e58e6e5576e5206e4ea6e4b46e47e6e4486e4126e3dc6e3a76e3726e33d,
        0x6e3086e2d36e29e6e26a6e2366e2026e1ce6e19a6e1676e1336e1006e0cd6e09,
        0xa6e0676e0356e0026dfd06df9e6df6c6df3a6df096ded76dea66de756de446de,
        0x136dde26ddb26dd816dd516dd216dcf16dcc16dc916dc626dc326dc036dbd46d,
        0xba56db766db476db196daeb6dabc6da8e6da606da326da056d9d76d9aa6d97c6,
        0xd94f6d9226d8f56d8c96d89c6d86f6d8436d8176d7eb6d7bf6d7936d7676d73c,
        0x6d7106d6e56d6ba6d68e6d6646d6396d60e6d5e36d5b96d58f6d5646d53a6d51,
        0x06d4e76d4bd6d4936d46a6d4406d4176d3ee6d3c56d39c6d3736d34b6d3226d2,
        0xfa6d2d16d2a96d2816d2596d2316d2096d1e26d1ba6d1936d16c6d1446d11d6d,
        0x0f66d0cf6d0a96d0826d05c6d0356d00f6cfe96cfc36cf9d6cf776cf516cf2b6,
        0xcf066cee06cebb6ce966ce706ce4b6ce266ce026cddd6cdb86cd946cd6f6cd4b,
        0x6cd276cd026ccde6ccba6cc976cc736cc4f6cc2c6cc086cbe56cbc26cb9e6cb7,
        0xb6cb586cb356cb136caf06cacd6caab6ca896ca666ca446ca226ca006c9de6c9,
        0xbc6c99a6c9796c9576c9366c9146c8f36c8d26c8b16c8906c86f6c84e6c82d6c,
        0x80c6c7ec6c7cb6c7ab6c78b6c76a6c74a6c72a6c70a6c6ea6c6cb6c6ab6c68b6,
        0xc66c6c64c6c62d6c60e6c5ee6c5cf6c5b06c5916c5736c5546c5356c5166c4f8,
        0x6c4d96c4bb6c49d6c47f6c4616c4426c4256c4076c3e96c3cb6c3ad6c3906c37,
        0x26c3556c3386c31a6c2fd6c2e06c2c36c2a66c2896c26d6c2506c2336c2176c1,
        0xfa6c1de6c1c26c1a56c1896c16d6c1516c1356c1196c0fe6c0e26c0c66c0ab6c,
        0x08f6c0746c0596c03d6c0226c0076bfec6bfd16bfb66bf9b6bf816bf666bf4b6,
        0xbf316bf166befc6bee26bec76bead6be936be796be5f6be456be2c6be126bdf8,
        0x6bddf6bdc56bdac6bd926bd796bd606bd466bd2d6bd146bcfb6bce26bcc96bcb,
        0x16bc986bc7f6bc676bc4e6bc366bc1e6bc056bbed6bbd56bbbd6bba56bb8d6bb,
        0x756bb5d6bb456bb2e6bb166bafe6bae76bacf6bab86baa16ba8a6ba726ba5b6b,
        0xa446ba2d6ba166ba006b9e96b9d26b9bb6b9a56b98e6b9786b9616b94b6b9356,
        0xb91f6b9086b8f26b8dc6b8c66b8b16b89b6b8856b86f6b85a6b8446b82e6b819,
        0x6b8046b7ee6b7d96b7c46b7af6b79a6b7856b7706b75b6b7466b7316b71c6b70,
        0x86b6f36b6df6b6ca6b6b66b6a16b68d6b6796b6656b6516b63c6b6286b6156b6,
        0x016b5ed6b5d96b5c56b5b26b59e6b58b6b5776b5646b5506b53d6b52a6b5176b,
        0x5046b4f16b4de6b4cb6b4b86b4a56b4926b4806b46d6b45a6b4486b4356b4236,
        0xb4116b3fe6b3ec6b3da6b3c86b3b66b3a46b3926b3806b36e6b35c6b34b6b339,
        0x6b3276b3166b3046b2f36b2e16b2d06b2bf6b2ae6b29c6b28b6b27a6b2696b25,
        0x86b2476b2376b2266b2156b2046b1f46b1e36b1d36b1c26b1b26b1a26b1916b1,
        0x816b1716b1616b1516b1416b1316b1216b1116b1026b0f26b0e26b0d36b0c36b,
        0x0b46b0a46b0956b0856b0766b0676b0586b0496b0396b02a6b01c6b00d6affe6,
        0xafef6afe06afd26afc36afb46afa66af976af896af7b6af6c6af5e6af506af42,
        0x6af346af266af186af0a6aefc6aeee6aee06aed26aec56aeb76aeaa6ae9c6ae8,
        0xf6ae816ae746ae676ae596ae4c6ae3f6ae326ae256ae186ae0b6adfe6adf16ad,
        0xe56add86adcb6adbf6adb26ada66ad996ad8d6ad816ad746ad686ad5c6ad506a,
        0xd446ad386ad2c6ad206ad146ad086acfc6acf16ace56acd96acce6acc26acb76,
        0xacac6aca06ac956ac8a6ac7e6ac736ac686ac5d6ac526ac476ac3d6ac326ac27,
        0x6ac1c6ac126ac076abfc6abf26abe86abdd6abd36abc96abbe6abb46abaa6aba,
        0x06ab966ab8c6ab826ab786ab6e6ab656ab5b6ab516ab486ab3e6ab356ab2b6ab,
        0x226ab196ab0f6ab066aafd6aaf46aaeb6aae26aad96aad06aac76aabe6aab56a,
        0xaad6aaa46aa9b6aa936aa8a6aa826aa7a6aa716aa696aa616aa596aa506aa486,
        0xaa406aa386aa306aa296aa216aa196aa116aa0a6aa026a9fb6a9f36a9ec6a9e4,
        0x6a9dd6a9d66a9cf6a9c76a9c06a9b96a9b26a9ab6a9a46a99e6a9976a9906a98,
        0x96a9836a97c6a9766a96f6a9696a9636a95c6a9566a9506a94a6a9446a93e6a9,
        0x386a9326a92c6a9266a9206a91b6a9156a90f6a90a6a9046a8ff6a8fa6a8f46a,
        0x8ef6a8ea6a8e56a8e06a8db6a8d66a8d16a8cc6a8c76a8c26a8bd6a8b96a8b46,
        0xa8b06a8ab6a8a76a8a26a89e6a89a6a8966a8926a88d6a8896a8856a8826a87e,
        0x6a87a6a8766a8726a86f6a86b6a8686a8646a8616a85e6a85a6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83c6a83a6a8376a8356a8326a8306a8,
        0x2d6a82b6a8296a8276a8256a8226a8206a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 183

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
        checkHeight grid (reachTick 138 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 183 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 183 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 183 :=
    (Slice.join 141759
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 183 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 183 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 183 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P183
