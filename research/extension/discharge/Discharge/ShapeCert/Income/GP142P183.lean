import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfe75bf875bee75be175bcf75bba75ba175b8475b6475b3f75b1775ae,
        0xc75abe75a8b75a5675a1d759e1759a17595f7591a758d17588775839757e8757,
        0x9575740756e87568e75631755d2755717550f754aa75444753db753717530675,
        0x2997522a751ba75149750d67506374fee74f7974f0274e8a74e1274d9974d1e7,
        0x4ca474c2874bad74b3074ab374a36749b87493a748bb7483d747be7473f746c0,
        0x74640745c174541744c174442743c274343742c374244741c474145740c67404,
        0x773fc973f4a73ecc73e4e73dd073d5373cd673c5973bdc73b6073ae473a69739,
        0xee73973738f87387e738057378b737127369a73622735aa73533734bc7344673,
        0x3d07335a732e573270731fc7318873115730a27303072fbe72f4c72edb72e6b7,
        0x2dfb72d8b72d1c72cad72c3f72bd172b6472af772a8a72a1e729b372948728dd,
        0x7287372809727a072737726cf72667726007259972532724cc72467724017239,
        0xd72338722d4722717220e721ab72149720e7720867202571fc571f6571f0571e,
        0xa671e4771de971d8b71d2d71cd071c7371c1771bbb71b5f71b0471aa971a4f71,
        0x9f57199b71942718e97189071838717e17178971732716db716857162f715da7,
        0x158471530714db7148771433713e07138d7133a712e77129571244711f2711a1,
        0x7115071100710b0710607101070fc170f7370f2470ed670e8870e3a70ded70da,
        0x070d5470d0770cbb70c7070c2470bd970b8e70b4470af970aaf70a6670a1c709,
        0xd37098a70942708f9708b17086a70822707db707947074e70707706c17067b70,
        0x636705f0705ab7056670522704de7049a7045670412703cf7038c70349703077,
        0x02c47028270241701ff701be7017c7013c700fb700bb7007a7003a6fffb6ffbb,
        0x6ff7c6ff3d6fefe6fec06fe816fe436fe056fdc76fd8a6fd4d6fd106fcd36fc9,
        0x66fc5a6fc1d6fbe16fba66fb6a6fb2f6faf36fab86fa7e6fa436fa096f9ce6f9,
        0x946f95b6f9216f8e86f8ae6f8756f83c6f8046f7cb6f7936f75b6f7236f6eb6f,
        0x6b46f67d6f6456f60e6f5d86f5a16f56b6f5346f4fe6f4c86f4936f45d6f4286,
        0xf3f26f3bd6f3886f3546f31f6f2eb6f2b76f2836f24f6f21b6f1e76f1b46f181,
        0x6f14e6f11b6f0e86f0b66f0836f0516f01f6efed6efbb6ef896ef586ef276eef,
        0x66eec46ee946ee636ee326ee026edd26eda26ed726ed426ed126ece36ecb36ec,
        0x846ec556ec266ebf76ebc86eb9a6eb6b6eb3d6eb0f6eae16eab36ea866ea586e,
        0xa2b6e9fd6e9d06e9a36e9766e9496e91d6e8f06e8c46e8986e86c6e8406e8146,
        0xe7e86e7bc6e7916e7666e73a6e70f6e6e46e6ba6e68f6e6646e63a6e6106e5e5,
        0x6e5bb6e5916e5676e53e6e5146e4eb6e4c16e4986e46f6e4466e41d6e3f46e3c,
        0xc6e3a36e37b6e3526e32a6e3026e2da6e2b26e28a6e2636e23b6e2146e1ed6e1,
        0xc56e19e6e1776e1516e12a6e1036e0dd6e0b66e0906e06a6e0446e01e6dff86d,
        0xfd26dfac6df876df616df3c6df176def16decc6dea76de836de5e6de396de156,
        0xddf06ddcc6dda86dd846dd606dd3c6dd186dcf46dcd06dcad6dc896dc666dc43,
        0x6dc206dbfd6dbda6dbb76db946db716db4f6db2c6db0a6dae76dac56daa36da8,
        0x16da5f6da3d6da1c6d9fa6d9d86d9b76d9956d9746d9536d9326d9116d8f06d8,
        0xcf6d8ae6d88e6d86d6d84d6d82c6d80c6d7ec6d7cc6d7ab6d78b6d76c6d74c6d,
        0x72c6d70c6d6ed6d6cd6d6ae6d68f6d6706d6506d6316d6136d5f46d5d56d5b66,
        0xd5986d5796d55b6d53c6d51e6d5006d4e26d4c36d4a66d4886d46a6d44c6d42e,
        0x6d4116d3f36d3d66d3b96d39b6d37e6d3616d3446d3276d30a6d2ee6d2d16d2b,
        0x46d2986d27b6d25f6d2426d2266d20a6d1ee6d1d26d1b66d19a6d17e6d1636d1,
        0x476d12b6d1106d0f46d0d96d0be6d0a36d0876d06c6d0516d0366d01c6d0016c,
        0xfe66cfcc6cfb16cf966cf7c6cf626cf476cf2d6cf136cef96cedf6cec56ceab6,
        0xce926ce786ce5e6ce456ce2b6ce126cdf86cddf6cdc66cdad6cd946cd7b6cd62,
        0x6cd496cd306cd176ccff6cce66cccd6ccb56cc9d6cc846cc6c6cc546cc3c6cc2,
        0x46cc0c6cbf46cbdc6cbc46cbac6cb946cb7d6cb656cb4e6cb366cb1f6cb086ca,
        0xf16cad96cac26caab6ca946ca7d6ca676ca506ca396ca226ca0c6c9f56c9df6c,
        0x9c86c9b26c99c6c9866c96f6c9596c9436c92d6c9186c9026c8ec6c8d66c8c16,
        0xc8ab6c8956c8806c86b6c8556c8406c82b6c8166c8006c7eb6c7d66c7c26c7ad,
        0x6c7986c7836c76e6c75a6c7456c7316c71c6c7086c6f46c6df6c6cb6c6b76c6a,
        0x36c68f6c67b6c6676c6536c63f6c62c6c6186c6046c5f16c5dd6c5ca6c5b66c5,
        0xa36c5906c57d6c56a6c5566c5436c5306c51d6c50b6c4f86c4e56c4d26c4c06c,
        0x4ad6c49b6c4886c4766c4636c4516c43f6c42d6c41b6c4086c3f66c3e46c3d36,
        0xc3c16c3af6c39d6c38c6c37a6c3686c3576c3456c3346c3236c3116c3006c2ef,
        0x6c2de6c2cd6c2bc6c2ab6c29a6c2896c2786c2676c2576c2466c2356c2256c21,
        0x46c2046c1f46c1e36c1d36c1c36c1b36c1a36c1936c1836c1736c1636c1536c1,
        0x436c1346c1246c1146c1056c0f56c0e66c0d66c0c76c0b86c0a86c0996c08a6c,
        0x07b6c06c6c05d6c04e6c03f6c0306c0226c0136c0046bff66bfe76bfd96bfca6,
        0xbfbc6bfae6bf9f6bf916bf836bf756bf676bf596bf4b6bf3d6bf2f6bf216bf13,
        0x6bf066bef86beea6bedd6becf6bec26beb46bea76be9a6be8c6be7f6be726be6,
        0x56be586be4b6be3e6be316be246be186be0b6bdfe6bdf26bde56bdd96bdcc6bd,
        0xc06bdb36bda76bd9b6bd8e6bd826bd766bd6a6bd5e6bd526bd466bd3a6bd2f6b,
        0xd236bd176bd0c6bd006bcf46bce96bcdd6bcd26bcc76bcbb6bcb06bca56bc9a6,
        0xbc8f6bc846bc796bc6e6bc636bc586bc4d6bc436bc386bc2d6bc236bc186bc0e,
        0x6bc036bbf96bbef6bbe46bbda6bbd06bbc66bbbc6bbb26bba86bb9e6bb946bb8,
        0xa6bb806bb776bb6d6bb646bb5a6bb506bb476bb3e6bb346bb2b6bb226bb196bb,
        0x0f6bb066bafd6baf46baeb6bae26bada6bad16bac86babf6bab76baae6baa66b,
        0xa9d6ba956ba8c6ba846ba7c6ba746ba6b6ba636ba5b6ba536ba4b6ba436ba3c6,
        0xba346ba2c6ba246ba1d6ba156ba0d6ba066b9ff6b9f76b9f06b9e86b9e16b9da,
        0x6b9d36b9cc6b9c56b9be6b9b76b9b06b9a96b9a26b99c6b9956b98e6b9886b98,
        0x16b97b6b9756b96e6b9686b9626b95b6b9556b94f6b9496b9436b93d6b9376b9,
        0x326b92c6b9266b9206b91b6b9156b9106b90a6b9056b9006b8fa6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a96b8a46b8a06b89c6b8986b8936b88f6b88b6b8876b8846b8806b87c,
        0x6b8786b8756b8716b86d6b86a6b8666b8636b8606b85c6b8596b8566b8536b85,
        0x06b84d6b84a6b8476b8446b8416b83f6b83c6b8396b8376b8346b8326b8306b8,
        0x2d6b82b6b8296b8276b8256b8226b8216b81f6b81d6b81b6b8196b8176b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bff75bfb75bf375be875bd875bc575bad75b9275b7475b5175b2b75b0275ad,
        0x575aa475a7075a39759ff759c1759807593c758f6758ac7586075810757bf757,
        0x6a75714756bb7565f75601755a275540754dc754777540f753a67533b752cf75,
        0x261751f275181751107509d7502874fb374f3d74ec674e4e74dd574d5b74ce17,
        0x4c6674bea74b6e74af174a74749f774979748fa7487c747fd7477e746ff74680,
        0x7460074581745017448174402743827430374283742047418574106740877400,
        0x873f8973f0b73e8d73e0f73d9273d1473c9773c1b73b9e73b2273aa673a2b739,
        0xb073935738bb73841737c87374f736d67365e735e67356e734f7734817340a73,
        0x3957331f732aa73236731c27314e730db7306972ff772f8572f1472ea372e337,
        0x2dc372d5372ce472c7672c0872b9a72b2d72ac072a54729e87297d72912728a8,
        0x7283e727d57276c727037269b72633725cc72565724ff7249972434723cf7236,
        0xa72306722a37223f721dd7217a72118720b77205671ff571f9571f3571ed571e,
        0x7671e1871dba71d5c71cfe71ca171c4571be971b8d71b3271ad771a7c71a2271,
        0x9c87196e71915718bd718647180c717b57175e71707716b07165a71604715af7,
        0x155a71505714b17145d71409713b67136371311712be7126c7121b711c971179,
        0x71128710d8710887103870fe970f9a70f4b70efd70eaf70e6170e1470dc770d7,
        0xa70d2d70ce170c9570c4a70bfe70bb370b6970b1e70ad470a8a70a41709f8709,
        0xaf709667091e708d57088e70846707ff707b8707717072a706e47069e7065870,
        0x613705ce705897054470500704bc7047870434703f1703ad7036b70328702e57,
        0x02a37026170220701de7019d7015c7011b700db7009a7005a7001b6ffdb6ff9c,
        0x6ff5c6ff1e6fedf6fea06fe626fe246fde66fda96fd6b6fd2e6fcf16fcb46fc7,
        0x86fc3b6fbff6fbc36fb886fb4c6fb116fad66fa9b6fa606fa266f9eb6f9b16f9,
        0x776f93e6f9046f8cb6f8926f8596f8206f7e86f7af6f7776f73f6f7076f6d06f,
        0x6986f6616f62a6f5f36f5bc6f5866f54f6f5196f4e36f4ad6f4786f4426f40d6,
        0xf3d86f3a36f36e6f3396f3056f2d16f29d6f2696f2356f2016f1ce6f19a6f167,
        0x6f1346f1026f0cf6f09c6f06a6f0386f0066efd46efa26ef716ef3f6ef0e6eed,
        0xd6eeac6ee7b6ee4b6ee1a6edea6edba6ed8a6ed5a6ed2a6ecfa6eccb6ec9b6ec,
        0x6c6ec3d6ec0e6ebe06ebb16eb836eb546eb266eaf86eaca6ea9c6ea6f6ea416e,
        0xa146e9e76e9ba6e98d6e9606e9336e9066e8da6e8ae6e8826e8566e82a6e7fe6,
        0xe7d26e7a76e77b6e7506e7256e6fa6e6cf6e6a46e67a6e64f6e6256e5fa6e5d0,
        0x6e5a66e57c6e5536e5296e4ff6e4d66e4ad6e4836e45a6e4316e4096e3e06e3b,
        0x76e38f6e3666e33e6e3166e2ee6e2c66e29e6e2776e24f6e2286e2006e1d96e1,
        0xb26e18b6e1646e13d6e1166e0f06e0c96e0a36e07d6e0576e0316e00b6dfe56d,
        0xfbf6df996df746df4f6df296df046dedf6deba6de956de706de4c6de276de026,
        0xddde6ddba6dd966dd726dd4e6dd2a6dd066dce26dcbf6dc9b6dc786dc546dc31,
        0x6dc0e6dbeb6dbc86dba56db836db606db3d6db1b6daf96dad66dab46da926da7,
        0x06da4e6da2c6da0b6d9e96d9c86d9a66d9856d9646d9426d9216d9006d8df6d8,
        0xbf6d89e6d87d6d85d6d83c6d81c6d7fc6d7dc6d7bb6d79b6d77c6d75c6d73c6d,
        0x71c6d6fd6d6dd6d6be6d69e6d67f6d6606d6416d6226d6036d5e46d5c56d5a76,
        0xd5886d56a6d54b6d52d6d50f6d4f16d4d26d4b46d4976d4796d45b6d43d6d420,
        0x6d4026d3e56d3c76d3aa6d38d6d3706d3536d3366d3196d2fc6d2df6d2c26d2a,
        0x66d2896d26d6d2516d2346d2186d1fc6d1e06d1c46d1a86d18c6d1706d1556d1,
        0x396d11e6d1026d0e76d0cb6d0b06d0956d07a6d05f6d0446d0296d00e6cff36c,
        0xfd96cfbe6cfa46cf896cf6f6cf556cf3a6cf206cf066ceec6ced26ceb86ce9e6,
        0xce856ce6b6ce516ce386ce1e6ce056cdec6cdd26cdb96cda06cd876cd6e6cd55,
        0x6cd3c6cd246cd0b6ccf26ccda6ccc16cca96cc906cc786cc606cc486cc306cc1,
        0x86cc006cbe86cbd06cbb86cba06cb896cb716cb5a6cb426cb2b6cb136cafc6ca,
        0xe56cace6cab76caa06ca896ca726ca5b6ca446ca2e6ca176ca016c9ea6c9d46c,
        0x9bd6c9a76c9916c97b6c9646c94e6c9386c9226c90d6c8f76c8e16c8cb6c8b66,
        0xc8a06c88b6c8756c8606c84b6c8356c8206c80b6c7f66c7e16c7cc6c7b76c7a2,
        0x6c78d6c7796c7646c7506c73b6c7276c7126c6fe6c6e96c6d56c6c16c6ad6c69,
        0x96c6856c6716c65d6c6496c6366c6226c60e6c5fb6c5e76c5d46c5c06c5ad6c5,
        0x9a6c5866c5736c5606c54d6c53a6c5276c5146c5016c4ee6c4dc6c4c96c4b66c,
        0x4a46c4916c47f6c46d6c45a6c4486c4366c4246c4116c3ff6c3ed6c3dc6c3ca6,
        0xc3b86c3a66c3946c3836c3716c3606c34e6c33d6c32b6c31a6c3096c2f76c2e6,
        0x6c2d56c2c46c2b36c2a26c2916c2816c2706c25f6c24e6c23e6c22d6c21d6c20,
        0xc6c1fc6c1ec6c1db6c1cb6c1bb6c1ab6c19b6c18b6c17b6c16b6c15b6c14b6c1,
        0x3b6c12c6c11c6c10c6c0fd6c0ed6c0de6c0cf6c0bf6c0b06c0a16c0926c0836c,
        0x0746c0656c0566c0476c0386c0296c01a6c00c6bffd6bfee6bfe06bfd16bfc36,
        0xbfb56bfa66bf986bf8a6bf7c6bf6e6bf606bf526bf446bf366bf286bf1a6bf0c,
        0x6beff6bef16bee46bed66bec86bebb6beae6bea06be936be866be796be6c6be5,
        0xf6be526be456be386be2b6be1e6be116be056bdf86bdeb6bddf6bdd26bdc66bd,
        0xb96bdad6bda16bd956bd886bd7c6bd706bd646bd586bd4c6bd406bd356bd296b,
        0xd1d6bd116bd066bcfa6bcef6bce36bcd86bccc6bcc16bcb66bcab6bc9f6bc946,
        0xbc896bc7e6bc736bc686bc5e6bc536bc486bc3d6bc336bc286bc1d6bc136bc09,
        0x6bbfe6bbf46bbe96bbdf6bbd56bbcb6bbc16bbb76bbad6bba36bb996bb8f6bb8,
        0x56bb7c6bb726bb686bb5f6bb556bb4c6bb426bb396bb306bb266bb1d6bb146bb,
        0x0b6bb026baf96baf06bae76bade6bad56bacc6bac46babb6bab36baaa6baa16b,
        0xa996ba916ba886ba806ba786ba706ba676ba5f6ba576ba4f6ba476ba3f6ba386,
        0xba306ba286ba206ba196ba116ba0a6ba026b9fb6b9f36b9ec6b9e56b9de6b9d7,
        0x6b9cf6b9c86b9c16b9ba6b9b36b9ad6b9a66b99f6b9986b9926b98b6b9856b97,
        0xe6b9786b9716b96b6b9656b95f6b9586b9526b94c6b9466b9406b93a6b9346b9,
        0x2f6b9296b9236b91e6b9186b9136b90d6b9086b9026b8fd6b8f86b8f26b8ed6b,
        0x8e86b8e36b8de6b8d96b8d46b8cf6b8cb6b8c66b8c16b8bd6b8b86b8b46b8af6,
        0xb8ab6b8a66b8a26b89e6b89a6b8956b8916b88d6b8896b8866b8826b87e6b87a,
        0x6b8766b8736b86f6b86c6b8686b8656b8616b85e6b85b6b8586b8546b8516b84,
        0xe6b84b6b8486b8466b8436b8406b83d6b83b6b8386b8366b8336b8316b82e6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80b6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 183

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
        checkHeight grid (reachTick 142 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 142 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 142 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 142 183 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 142 183 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 142 183 :=
    (Slice.join 145855
        range330_0
        range330_1)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 183 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 183 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 183 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P183
