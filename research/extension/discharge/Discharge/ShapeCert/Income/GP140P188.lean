import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffc76fef76fda76fbc76f9676f6976f3376ef576eb076e6376e0f76db,
        0x476d5376cea76c7c76c0776b8d76b0e76a89769ff76971768df76848767ad767,
        0x0f7666d765c97652176477763ca7631c7626b761b8761047604e75f9875ee075,
        0xe2675d6d75cb275bf775b3b75a7f759c3759077584a7578e756d2756167555a7,
        0x549e753e3753297526f751b5750fc7504474f8c74ed574e1f74d6a74cb574c02,
        0x74b4f74a9d749ec7493b7488c747de7473074684745d87452e74484743dc7433,
        0x47428e741e874144740a073ffd73f5c73ebb73e1c73d7d73cdf73c4373ba773b,
        0x0c73a73739da73942738ab7381573780736ec73659735c773536734a57341673,
        0x387732f97326d731e173156730cc7304272fba72f3272eac72e2672da072d1c7,
        0x2c9972c1672b9472b1372a9372a137299472916728997281c727a072725726ab,
        0x72631725b872540724c972452723dc72366722f17227d7220a7219772125720b,
        0x37204271fd271f6271ef371e8571e1771daa71d3d71cd171c6671bfb71b9071b,
        0x2771abe71a55719ed719857191e718b871852717ed7178871724716c07165c71,
        0x5fa7159771536714d47147371413713b371354712f57129771239711db7117e7,
        0x1122710c57106a7100f70fb470f5970eff70ea670e4d70df470d9c70d4470ced,
        0x70c9670c3f70be970b9370b3d70ae870a9470a3f709eb7099870945708f2708a,
        0x07084e707fc707ab7075a70709706b97066970619705ca7057b7052d704df704,
        0x9170443703f6703a97035d70310702c4702797022e701e3701987014e7010470,
        0x0ba70070700276ffdf6ff966ff4e6ff066febe6fe776fe306fde96fda26fd5c6,
        0xfd166fcd16fc8b6fc466fc016fbbd6fb786fb346faf06faad6fa696fa266f9e4,
        0x6f9a16f95f6f91d6f8db6f89a6f8586f8176f7d76f7966f7566f7166f6d66f69,
        0x66f6576f6186f5d96f59a6f55c6f51e6f4e06f4a26f4656f4276f3ea6f3ad6f3,
        0x716f3346f2f86f2bc6f2806f2456f2096f1ce6f1936f1596f11e6f0e46f0aa6f,
        0x0706f0366effc6efc36ef8a6ef516ef186eee06eea86ee6f6ee376ee006edc86,
        0xed916ed596ed226ecec6ecb56ec7f6ec486ec126ebdc6eba76eb716eb3c6eb06,
        0x6ead16ea9c6ea686ea336e9ff6e9cb6e9976e9636e92f6e8fc6e8c86e8956e86,
        0x26e82f6e7fd6e7ca6e7986e7666e7346e7026e6d06e69f6e66d6e63c6e60b6e5,
        0xda6e5a96e5796e5486e5186e4e86e4b86e4886e4586e4286e3f96e3ca6e39b6e,
        0x36c6e33d6e30e6e2e06e2b16e2836e2556e2276e1f96e1cb6e19e6e1706e1436,
        0xe1166e0e96e0bc6e08f6e0636e0366e00a6dfdd6dfb16df856df5a6df2e6df02,
        0x6ded76deac6de816de556de2b6de006ddd56ddab6dd806dd566dd2c6dd026dcd,
        0x86dcae6dc846dc5b6dc316dc086dbdf6dbb66db8d6db646db3b6db136daea6da,
        0xc26da9a6da726da4a6da226d9fa6d9d26d9ab6d9836d95c6d9356d90e6d8e76d,
        0x8c06d8996d8726d84c6d8256d7ff6d7d96d7b36d78d6d7676d7416d71b6d6f66,
        0xd6d06d6ab6d6866d6606d63b6d6166d5f26d5cd6d5a86d5846d55f6d53b6d517,
        0x6d4f26d4ce6d4ab6d4876d4636d43f6d41c6d3f86d3d56d3b26d38f6d36c6d34,
        0x96d3266d3036d2e06d2be6d29b6d2796d2576d2356d2126d1f06d1cf6d1ad6d1,
        0x8b6d1696d1486d1266d1056d0e46d0c36d0a26d0816d0606d03f6d01e6cffe6c,
        0xfdd6cfbd6cf9c6cf7c6cf5c6cf3c6cf1c6cefc6cedc6cebc6ce9d6ce7d6ce5e6,
        0xce3e6ce1f6ce006cde06cdc16cda26cd846cd656cd466cd276cd096ccea6cccc,
        0x6ccae6cc8f6cc716cc536cc356cc176cbfa6cbdc6cbbe6cba16cb836cb666cb4,
        0x86cb2b6cb0e6caf16cad46cab76ca9a6ca7d6ca616ca446ca276ca0b6c9ee6c9,
        0xd26c9b66c99a6c97e6c9626c9466c92a6c90e6c8f26c8d76c8bb6c8a06c8846c,
        0x8696c84e6c8336c8176c7fc6c7e16c7c76c7ac6c7916c7766c75c6c7416c7276,
        0xc70c6c6f26c6d86c6be6c6a46c68a6c6706c6566c63c6c6226c6096c5ef6c5d5,
        0x6c5bc6c5a36c5896c5706c5576c53e6c5256c50c6c4f36c4da6c4c16c4a96c49,
        0x06c4776c45f6c4466c42e6c4166c3fe6c3e56c3cd6c3b56c39d6c3856c36e6c3,
        0x566c33e6c3276c30f6c2f86c2e06c2c96c2b26c29a6c2836c26c6c2556c23e6c,
        0x2276c2106c1fa6c1e36c1cc6c1b66c19f6c1896c1726c15c6c1466c1306c1196,
        0xc1036c0ed6c0d76c0c16c0ac6c0966c0806c06b6c0556c0406c02a6c0156bfff,
        0x6bfea6bfd56bfc06bfab6bf966bf816bf6c6bf576bf426bf2e6bf196bf046bef,
        0x06bedb6bec76beb36be9e6be8a6be766be626be4e6be3a6be266be126bdfe6bd,
        0xeb6bdd76bdc36bdb06bd9c6bd896bd756bd626bd4f6bd3c6bd286bd156bd026b,
        0xcef6bcdc6bcc96bcb76bca46bc916bc7f6bc6c6bc5a6bc476bc356bc226bc106,
        0xbbfe6bbec6bbda6bbc76bbb56bba46bb926bb806bb6e6bb5c6bb4b6bb396bb28,
        0x6bb166bb056baf36bae26bad16babf6baae6ba9d6ba8c6ba7b6ba6a6ba596ba4,
        0x96ba386ba276ba166ba066b9f56b9e56b9d46b9c46b9b46b9a36b9936b9836b9,
        0x736b9636b9536b9436b9336b9236b9146b9046b8f46b8e56b8d56b8c56b8b66b,
        0x8a76b8976b8886b8796b86a6b85b6b84b6b83c6b82d6b81f6b8106b8016b7f26,
        0xb7e46b7d56b7c66b7b86b7a96b79b6b78d6b77e6b7706b7626b7546b7456b737,
        0x6b7296b71c6b70e6b7006b6f26b6e46b6d76b6c96b6bb6b6ae6b6a06b6936b68,
        0x66b6786b66b6b65e6b6516b6446b6376b62a6b61d6b6106b6036b5f66b5ea6b5,
        0xdd6b5d06b5c46b5b76b5ab6b59e6b5926b5866b5796b56d6b5616b5556b5496b,
        0x53d6b5316b5256b5196b50e6b5026b4f66b4ea6b4df6b4d36b4c86b4bd6b4b16,
        0xb4a66b49b6b48f6b4846b4796b46e6b4636b4586b44d6b4426b4386b42d6b422,
        0x6b4186b40d6b4036b3f86b3ee6b3e36b3d96b3cf6b3c46b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3756b36b6b3616b3586b34e6b3446b33b6b3326b3286b3,
        0x1f6b3166b30c6b3036b2fa6b2f16b2e86b2df6b2d66b2cd6b2c46b2bc6b2b36b,
        0x2aa6b2a26b2996b2916b2886b2806b2786b26f6b2676b25f6b2576b24f6b2476,
        0xb23f6b2376b22f6b2276b21f6b2186b2106b2096b2016b1fa6b1f26b1eb6b1e3,
        0x6b1dc6b1d56b1ce6b1c76b1c06b1b96b1b26b1ab6b1a46b19d6b1966b1906b18,
        0x96b1826b17c6b1756b16f6b1696b1626b15c6b1566b1506b14a6b1436b13e6b1,
        0x386b1326b12c6b1266b1206b11b6b1156b1106b10a6b1056b0ff6b0fa6b0f56b,
        0x0ef6b0ea6b0e56b0e06b0db6b0d66b0d16b0cc6b0c76b0c36b0be6b0b96b0b56,
        0xb0b06b0ac6b0a76b0a36b09f6b09b6b0966b0926b08e6b08a6b0866b0826b07e,
        0x6b07b6b0776b0736b0706b06c6b0686b0656b0626b05e6b05b6b0586b0556b05,
        0x16b04e6b04b6b0486b0466b0436b0406b03d6b03b6b0386b0356b0336b0316b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffe76ff576fe476fcb76fa976f8076f4e76f1476ed376e8976e3976de276d8,
        0x376d1e76cb376c4176bca76b4d76acb76a44769b87692776893767fa7675d766,
        0xbe7661b76575764cc7642076373762c3762117615e760a975ff275f3b75e8375,
        0xdc975d0f75c5475b9875add75a2175964758a8757ec7572f75673755b7754fb7,
        0x544075385752cb75211751587509f74fe774f3074e7a74dc474d0f74c5b74ba8,
        0x74af574a4474993748e37483474787746da7462e74583744d97443074388742e,
        0x17423b74196740f17404e73fac73f0b73e6b73dcc73d2e73c9173bf473b5973a,
        0xbf73a267398e738f673860737ca73736736a2736107357e734ed7345d733ce73,
        0x340732b3732277319b731107308772ffe72f7672eef72e6872de372d5e72cda7,
        0x2c5772bd572b5372ad372a53729d372955728d77285a727de72763726e87266e,
        0x725f57257c725047248d72416723a17232c722b772243721d07215e720ec7207,
        0xa7200a71f9a71f2b71ebc71e4e71de071d7371d0771c9b71c3071bc571b5b71a,
        0xf271a8971a21719b971952718eb718857181f717ba71756716f17168e7162b71,
        0x5c87156671505714a471443713e37138471324712c6712687120a711ad711507,
        0x10f3710987103c70fe170f8670f2c70ed370e7970e2070dc870d7070d1870cc1,
        0x70c6a70c1470bbe70b6870b1370abe70a6970a15709c27096e7091b708c97087,
        0x770825707d37078270731706e17069170641705f2705a37055470506704b8704,
        0x6a7041c703cf7038370336702ea7029f7025370208701bd7017370129700df70,
        0x0957004c700036ffba6ff726ff2a6fee26fe9a6fe536fe0c6fdc66fd7f6fd396,
        0xfcf36fcae6fc686fc236fbdf6fb9a6fb566fb126face6fa8b6fa486fa056f9c2,
        0x6f9806f93e6f8fc6f8ba6f8796f8386f7f76f7b66f7766f7366f6f66f6b66f67,
        0x76f6376f5f86f5ba6f57b6f53d6f4ff6f4c16f4836f4466f4096f3cc6f38f6f3,
        0x526f3166f2da6f29e6f2626f2276f1ec6f1b16f1766f13b6f1016f0c76f08d6f,
        0x0536f0196efe06efa76ef6e6ef356eefc6eec46ee8b6ee536ee1b6ede46edac6,
        0xed756ed3e6ed076ecd06ec9a6ec636ec2d6ebf76ebc16eb8c6eb566eb216eaec,
        0x6eab76ea826ea4d6ea196e9e56e9b16e97d6e9496e9156e8e26e8af6e87c6e84,
        0x96e8166e7e36e7b16e77f6e74d6e71b6e6e96e6b76e6866e6556e6236e5f26e5,
        0xc26e5916e5606e5306e5006e4d06e4a06e4706e4406e4116e3e16e3b26e3836e,
        0x3546e3256e2f76e2c86e29a6e26c6e23e6e2106e1e26e1b46e1876e15a6e12c6,
        0xe0ff6e0d26e0a56e0796e04c6e0206dff46dfc76df9b6df706df446df186deed,
        0x6dec16de966de6b6de406de156ddea6ddc06dd956dd6b6dd416dd176dced6dcc,
        0x36dc996dc706dc466dc1d6dbf36dbca6dba16db786db506db276dafe6dad66da,
        0xae6da866da5e6da366da0e6d9e66d9be6d9976d9706d9486d9216d8fa6d8d36d,
        0x8ac6d8866d85f6d8386d8126d7ec6d7c66d7a06d77a6d7546d72e6d7086d6e36,
        0xd6bd6d6986d6736d64e6d6296d6046d5df6d5ba6d5966d5716d54d6d5296d505,
        0x6d4e06d4bc6d4996d4756d4516d42e6d40a6d3e76d3c36d3a06d37d6d35a6d33,
        0x76d3146d2f26d2cf6d2ad6d28a6d2686d2466d2246d2016d1e06d1be6d19c6d1,
        0x7a6d1596d1376d1166d0f46d0d36d0b26d0916d0706d04f6d02f6d00e6cfed6c,
        0xfcd6cfac6cf8c6cf6c6cf4c6cf2c6cf0c6ceec6cecc6ceac6ce8d6ce6d6ce4e6,
        0xce2f6ce0f6cdf06cdd16cdb26cd936cd746cd556cd376cd186ccfa6ccdb6ccbd,
        0x6cc9f6cc806cc626cc446cc266cc086cbeb6cbcd6cbaf6cb926cb746cb576cb3,
        0xa6cb1c6caff6cae26cac56caa86ca8c6ca6f6ca526ca366ca196c9fd6c9e06c9,
        0xc46c9a86c98c6c9706c9546c9386c91c6c9006c8e56c8c96c8ad6c8926c8776c,
        0x85b6c8406c8256c80a6c7ef6c7d46c7b96c79e6c7846c7696c74e6c7346c71a6,
        0xc6ff6c6e56c6cb6c6b16c6976c67d6c6636c6496c62f6c6156c5fc6c5e26c5c9,
        0x6c5af6c5966c57d6c5636c54a6c5316c5186c4ff6c4e66c4ce6c4b56c49c6c48,
        0x46c46b6c4536c43a6c4226c40a6c3f16c3d96c3c16c3a96c3916c37a6c3626c3,
        0x4a6c3326c31b6c3036c2ec6c2d46c2bd6c2a66c28f6c2786c2616c24a6c2336c,
        0x21c6c2056c1ee6c1d86c1c16c1aa6c1946c17d6c1676c1516c13b6c1246c10e6,
        0xc0f86c0e26c0cc6c0b76c0a16c08b6c0756c0606c04a6c0356c01f6c00a6bff5,
        0x6bfe06bfca6bfb56bfa06bf8b6bf766bf616bf4d6bf386bf236bf0f6befa6bee,
        0x66bed16bebd6bea96be946be806be6c6be586be446be306be1c6be086bdf46bd,
        0xe16bdcd6bdb96bda66bd926bd7f6bd6c6bd586bd456bd326bd1f6bd0c6bcf96b,
        0xce66bcd36bcc06bcad6bc9b6bc886bc756bc636bc506bc3e6bc2b6bc196bc076,
        0xbbf56bbe36bbd16bbbe6bbad6bb9b6bb896bb776bb656bb546bb426bb306bb1f,
        0x6bb0d6bafc6baeb6bad96bac86bab76baa66ba956ba846ba736ba626ba516ba4,
        0x06ba2f6ba1f6ba0e6b9fe6b9ed6b9dd6b9cc6b9bc6b9ac6b99b6b98b6b97b6b9,
        0x6b6b95b6b94b6b93b6b92b6b91b6b90c6b8fc6b8ec6b8dd6b8cd6b8be6b8ae6b,
        0x89f6b8906b8806b8716b8626b8536b8446b8356b8266b8176b8086b7fa6b7eb6,
        0xb7dc6b7ce6b7bf6b7b16b7a26b7946b7856b7776b7696b75b6b74d6b73e6b730,
        0x6b7226b7156b7076b6f96b6eb6b6dd6b6d06b6c26b6b56b6a76b69a6b68c6b67,
        0xf6b6726b6656b6576b64a6b63d6b6306b6236b6166b6096b5fd6b5f06b5e36b5,
        0xd76b5ca6b5bd6b5b16b5a56b5986b58c6b5806b5736b5676b55b6b54f6b5436b,
        0x5376b52b6b51f6b5136b5086b4fc6b4f06b4e56b4d96b4ce6b4c26b4b76b4ac6,
        0xb4a06b4956b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4326b4286b41d,
        0x6b4126b4086b3fd6b3f36b3e86b3de6b3d46b3ca6b3bf6b3b56b3ab6b3a16b39,
        0x76b38d6b3836b37a6b3706b3666b35c6b3536b3496b3406b3366b32d6b3246b3,
        0x1a6b3116b3086b2ff6b2f66b2ed6b2e46b2db6b2d26b2c96b2c06b2b76b2af6b,
        0x2a66b29e6b2956b28d6b2846b27c6b2736b26b6b2636b25b6b2536b24b6b2436,
        0xb23b6b2336b22b6b2236b21c6b2146b20c6b2056b1fd6b1f66b1ee6b1e76b1e0,
        0x6b1d86b1d16b1ca6b1c36b1bc6b1b56b1ae6b1a76b1a06b19a6b1936b18c6b18,
        0x66b17f6b1796b1726b16c6b1656b15f6b1596b1536b14d6b1476b1416b13b6b1,
        0x356b12f6b1296b1236b11e6b1186b1126b10d6b1076b1026b0fc6b0f76b0f26b,
        0x0ed6b0e86b0e26b0dd6b0d86b0d46b0cf6b0ca6b0c56b0c06b0bc6b0b76b0b36,
        0xb0ae6b0aa6b0a56b0a16b09d6b0986b0946b0906b08c6b0886b0846b0806b07c,
        0x6b0796b0756b0716b06e6b06a6b0676b0636b0606b05d6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0286b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0156b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 188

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
        checkHeight grid (reachTick 140 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 188 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 188 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 188 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 188 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 188 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 188 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P188
