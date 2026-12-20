import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7a47d6957d4e77d2b27d0137cd337ca127c6db7c3947c0487bd017b9c,
        0xc7b6a57b38f7b08e7ada57aad07a8137a56a7a2d47a05379de779b8c79942797,
        0x09794e2792c8790be78ec078cd078aee789187874c7858d783d77822c7808a77,
        0xef277d6377bdb77a5c778e5777767760e774ad77352771fe770b076f6976e267,
        0x6cea76bb376a81769547682d7670a765eb764d1763bb762aa7619d7609375f8d,
        0x75e8b75d8d75c9275b9b75aa7759b6758c8757de756f67561275530754517537,
        0x47529b751c4750ef7501d74f4d74e8074db574cec74c2574b6174a9e749de749,
        0x2074864747a9746f17463a74585744d27442174371742c4742177416d740c474,
        0x01c73f7673ed273e2f73d8d73ced73c4f73bb173b1573a7b739e173949738b37,
        0x381d73789736f673664735d373544734b5734287339c7331073286731fd73175,
        0x730ee7306872fe372f5f72edc72e5a72dd972d5872cd972c5b72bdd72b6072ae,
        0x472a69729ef72976728fd728857280e7279872723726ae7263a725c772555724,
        0xe372472724027239272323722b572247721db7216e72103720987202e71fc471,
        0xf5b71ef371e8b71e2471dbd71d5771cf271c8d71c2871bc571b6171aff71a9d7,
        0x1a3b719da7197a7191a718ba7185b717fd7179f71742716e5716887162c715d1,
        0x715767151b714c1714677140e713b67135d71306712ae7125771201711ab7115,
        0x571100710ab710567100270faf70f5b70f0970eb670e6470e1270dc170d7070d,
        0x2070cd070c8070c3070be170b9370b4470af670aa970a5b70a0e709c27097670,
        0x92a708de7089370848707fd707b3707697071f706d67068d70644705fc705b47,
        0x056c70525704de70497704507040a703c47037e70339702f4702af7026a70226,
        0x701e27019e7015b70117700d5700927004f7000d6ffcb6ff8a6ff496ff076fec,
        0x76fe866fe466fe066fdc66fd866fd476fd086fcc96fc8a6fc4c6fc0e6fbd06fb,
        0x926fb556fb176fada6fa9d6fa616fa256f9e96f9ad6f9716f9366f8fa6f8bf6f,
        0x8846f84a6f8106f7d56f79b6f7626f7286f6ef6f6b66f67d6f6446f60c6f5d36,
        0xf59b6f5636f52b6f4f46f4bd6f4856f44e6f4186f3e16f3ab6f3756f33f6f309,
        0x6f2d36f29e6f2686f2336f1fe6f1ca6f1956f1616f12c6f0f86f0c46f0916f05,
        0xd6f02a6eff76efc46ef916ef5e6ef2c6eef96eec76ee956ee636ee326ee006ed,
        0xcf6ed9e6ed6d6ed3c6ed0b6ecda6ecaa6ec7a6ec4a6ec1a6ebea6ebba6eb8b6e,
        0xb5c6eb2c6eafd6eace6eaa06ea716ea436ea146e9e66e9b86e98a6e95d6e92f6,
        0xe9026e8d46e8a76e87a6e84d6e8206e7f46e7c76e79b6e76f6e7436e7176e6eb,
        0x6e6bf6e6946e6696e63d6e6126e5e76e5bc6e5926e5676e53c6e5126e4e86e4b,
        0xe6e4946e46a6e4406e4176e3ed6e3c46e39b6e3716e3486e3206e2f76e2ce6e2,
        0xa66e27d6e2556e22d6e2056e1dd6e1b56e18d6e1666e13e6e1176e0f06e0c96e,
        0x0a26e07b6e0546e02e6e0076dfe16dfba6df946df6e6df486df226defc6ded76,
        0xdeb16de8c6de666de416de1c6ddf76ddd26ddad6dd886dd646dd3f6dd1b6dcf7,
        0x6dcd36dcae6dc8a6dc676dc436dc1f6dbfc6dbd86dbb56db916db6e6db4b6db2,
        0x86db056dae36dac06da9d6da7b6da586da366da146d9f26d9d06d9ae6d98c6d9,
        0x6a6d9496d9276d9066d8e46d8c36d8a26d8816d8606d83f6d81e6d7fd6d7dd6d,
        0x7bc6d79c6d77c6d75b6d73b6d71b6d6fb6d6db6d6bb6d69c6d67c6d65c6d63d6,
        0xd61e6d5fe6d5df6d5c06d5a16d5826d5636d5446d5266d5076d4e86d4ca6d4ac,
        0x6d48d6d46f6d4516d4336d4156d3f76d3d96d3bc6d39e6d3816d3636d3466d32,
        0x96d30b6d2ee6d2d16d2b46d2976d27a6d25e6d2416d2246d2086d1ec6d1cf6d1,
        0xb36d1976d17b6d15f6d1436d1276d10b6d0ef6d0d46d0b86d09d6d0816d0666d,
        0x04b6d02f6d0146cff96cfde6cfc36cfa86cf8e6cf736cf586cf3e6cf236cf096,
        0xceef6ced56ceba6cea06ce866ce6c6ce526ce396ce1f6ce056cdec6cdd26cdb9,
        0x6cd9f6cd866cd6d6cd546cd3a6cd216cd086ccf06ccd76ccbe6cca56cc8d6cc7,
        0x46cc5c6cc436cc2b6cc136cbfa6cbe26cbca6cbb26cb9a6cb826cb6b6cb536cb,
        0x3b6cb246cb0c6caf56cadd6cac66caaf6ca976ca806ca696ca526ca3b6ca246c,
        0xa0e6c9f76c9e06c9c96c9b36c99c6c9866c9706c9596c9436c92d6c9176c9016,
        0xc8eb6c8d56c8bf6c8a96c8946c87e6c8686c8536c83d6c8286c8126c7fd6c7e8,
        0x6c7d36c7be6c7a96c7946c77f6c76a6c7556c7406c72c6c7176c7036c6ee6c6d,
        0xa6c6c56c6b16c69d6c6886c6746c6606c64c6c6386c6246c6116c5fd6c5e96c5,
        0xd56c5c26c5ae6c59b6c5876c5746c5616c54e6c53a6c5276c5146c5016c4ee6c,
        0x4db6c4c96c4b66c4a36c4906c47e6c46b6c4596c4466c4346c4226c40f6c3fd6,
        0xc3eb6c3d96c3c76c3b56c3a36c3916c37f6c36e6c35c6c34a6c3396c3276c316,
        0x6c3056c2f36c2e26c2d16c2bf6c2ae6c29d6c28c6c27b6c26a6c25a6c2496c23,
        0x86c2276c2176c2066c1f66c1e56c1d56c1c56c1b46c1a46c1946c1846c1746c1,
        0x646c1546c1446c1346c1246c1146c1056c0f56c0e66c0d66c0c76c0b76c0a86c,
        0x0986c0896c07a6c06b6c05c6c04d6c03e6c02f6c0206c0116c0026bff46bfe56,
        0xbfd66bfc86bfb96bfab6bf9d6bf8e6bf806bf726bf646bf556bf476bf396bf2b,
        0x6bf1d6bf106bf026bef46bee66bed96becb6bebe6beb06bea36be956be886be7,
        0xb6be6d6be606be536be466be396be2c6be1f6be126be066bdf96bdec6bde06bd,
        0xd36bdc66bdba6bdad6bda16bd956bd886bd7c6bd706bd646bd586bd4c6bd406b,
        0xd346bd286bd1c6bd116bd056bcf96bcee6bce26bcd76bccb6bcc06bcb46bca96,
        0xbc9e6bc936bc886bc7c6bc716bc666bc5c6bc516bc466bc3b6bc306bc266bc1b,
        0x6bc116bc066bbfc6bbf16bbe76bbdd6bbd26bbc86bbbe6bbb46bbaa6bba06bb9,
        0x66bb8c6bb826bb786bb6f6bb656bb5b6bb526bb486bb3f6bb356bb2c6bb236bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86bac06bab76baae6b,
        0xaa66ba9d6ba956ba8c6ba846ba7c6ba736ba6b6ba636ba5b6ba536ba4b6ba436,
        0xba3b6ba336ba2b6ba236ba1c6ba146ba0c6ba056b9fd6b9f66b9ef6b9e76b9e0,
        0x6b9d96b9d26b9cb6b9c36b9bc6b9b56b9af6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b95a6b9536b94d6b9476b9416b93b6b9,
        0x356b9306b92a6b9246b91e6b9196b9136b90e6b9086b9036b8fd6b8f86b8f36b,
        0x8ee6b8e86b8e36b8de6b8d96b8d46b8d06b8cb6b8c66b8c16b8bd6b8b86b8b46,
        0xb8af6b8ab6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82c6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8126b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7d27d71b7d5bb7d3c77d15b7ce9a7cb987c86c7c52c7c1e37be9a7bb5c7b82,
        0xe7b5107b2057af117ac327a96a7a6b77a4187a18d79f1879cb479a6279821795,
        0xf1793d0791bf78fbb78dc578bdc78a007882f7866a784af782ff7815977fbc77,
        0xe2877c9d77b1a7799f7782c776c07755b773fd772a6771567700b76ec676d867,
        0x6c4d76b19769ea768bf7679a766797655d764457633276222761177600f75f0c,
        0x75e0b75d0f75c1675b2075a2e7593e758527576975683755a0754c0753e27530,
        0x77522f751597508574fb474ee674e1a74d5074c8874bc374aff74a3e7497f748,
        0xc1748067474c74695745df7452b74479743c97431a7426d741c1741187407073,
        0xfc973f2473e8073dde73d3d73c9e73c0073b6373ac873a2e73995738fe738687,
        0x37d37373f736ad7361b7358b734fc7346e733e173356732cb73242731b973131,
        0x730ab7302672fa172f1d72e9b72e1972d9872d1972c9a72c1c72b9e72b2272aa,
        0x772a2c729b272939728c17284a727d37275d726e872674726007258e7251c724,
        0xaa7243a723ca7235b722ec7227e72211721a472138720cd7206371ff971f8f71,
        0xf2771ebf71e5771df071d8a71d2471cbf71c5a71bf671b9371b3071ace71a6c7,
        0x1a0b719aa7194a718ea7188b7182c717ce7177071713716b67165a715fe715a3,
        0x71548714ee714947143b713e27138971331712da712837122c711d6711807112,
        0xa710d5710807102c70fd870f8570f3270edf70e8d70e3b70dea70d9970d4870c,
        0xf870ca870c5870c0970bba70b6b70b1d70acf70a8270a35709e87099c7095070,
        0x904708b87086d70823707d87078e70744706fb706b27066970620705d8705907,
        0x054870501704ba704737042d703e7703a17035b70316702d17028c7024870204,
        0x701c07017c70139700f6700b3700717002e6ffec6ffab6ff696ff286fee76fea,
        0x66fe666fe266fde66fda66fd666fd276fce86fca96fc6b6fc2d6fbef6fbb16fb,
        0x736fb366faf96fabc6fa7f6fa436fa076f9cb6f98f6f9536f9186f8dd6f8a26f,
        0x8676f82d6f7f26f7b86f77f6f7456f70b6f6d26f6996f6606f6286f5ef6f5b76,
        0xf57f6f5476f5106f4d86f4a16f46a6f4336f3fc6f3c66f3906f3596f3246f2ee,
        0x6f2b86f2836f24e6f2196f1e46f1af6f17b6f1466f1126f0de6f0ab6f0776f04,
        0x46f0106efdd6efaa6ef786ef456ef136eee06eeae6ee7c6ee4b6ee196ede86ed,
        0xb66ed856ed546ed236ecf36ecc26ec926ec626ec326ec026ebd26eba36eb736e,
        0xb446eb156eae66eab76ea886ea5a6ea2b6e9fd6e9cf6e9a16e9736e9466e9186,
        0xe8eb6e8be6e8916e8646e8376e80a6e7de6e7b16e7856e7596e72d6e7016e6d5,
        0x6e6aa6e67e6e6536e6286e5fd6e5d26e5a76e57c6e5526e5276e4fd6e4d36e4a,
        0x96e47f6e4556e42b6e4026e3d86e3af6e3866e35d6e3346e30b6e2e26e2ba6e2,
        0x916e2696e2416e2196e1f16e1c96e1a16e17a6e1526e12b6e1036e0dc6e0b56e,
        0x08e6e0686e0416e01a6dff46dfcd6dfa76df816df5b6df356df0f6dee96dec46,
        0xde9e6de796de546de2e6de096dde46ddc06dd9b6dd766dd526dd2d6dd096dce5,
        0x6dcc06dc9c6dc796dc556dc316dc0d6dbea6dbc66dba36db806db5d6db3a6db1,
        0x76daf46dad16daaf6da8c6da6a6da476da256da036d9e16d9bf6d99d6d97b6d9,
        0x596d9386d9166d8f56d8d46d8b26d8916d8706d84f6d82f6d80e6d7ed6d7cd6d,
        0x7ac6d78c6d76b6d74b6d72b6d70b6d6eb6d6cb6d6ab6d68c6d66c6d64d6d62d6,
        0xd60e6d5ef6d5cf6d5b06d5916d5726d5546d5356d5166d4f86d4d96d4bb6d49d,
        0x6d47e6d4606d4426d4246d4066d3e86d3cb6d3ad6d38f6d3726d3546d3376d31,
        0xa6d2fd6d2e06d2c36d2a66d2896d26c6d24f6d2336d2166d1fa6d1dd6d1c16d1,
        0xa56d1896d16d6d1516d1356d1196d0fd6d0e16d0c66d0aa6d08f6d0736d0586d,
        0x03d6d0226d0076cfec6cfd16cfb66cf9b6cf806cf666cf4b6cf316cf166cefc6,
        0xcee26cec76cead6ce936ce796ce5f6ce456ce2c6ce126cdf86cddf6cdc56cdac,
        0x6cd936cd796cd606cd476cd2e6cd156ccfc6cce36ccca6ccb26cc996cc806cc6,
        0x86cc4f6cc376cc1f6cc076cbee6cbd66cbbe6cba66cb8e6cb766cb5f6cb476cb,
        0x2f6cb186cb006cae96cad26caba6caa36ca8c6ca756ca5e6ca476ca306ca196c,
        0xa026c9eb6c9d56c9be6c9a86c9916c97b6c9646c94e6c9386c9226c90c6c8f66,
        0xc8e06c8ca6c8b46c89e6c8896c8736c85d6c8486c8336c81d6c8086c7f36c7dd,
        0x6c7c86c7b36c79e6c7896c7746c75f6c74b6c7366c7216c70d6c6f86c6e46c6c,
        0xf6c6bb6c6a76c6936c67e6c66a6c6566c6426c62e6c61b6c6076c5f36c5df6c5,
        0xcc6c5b86c5a56c5916c57e6c56a6c5576c5446c5316c51e6c50b6c4f86c4e56c,
        0x4d26c4bf6c4ac6c49a6c4876c4756c4626c4506c43d6c42b6c4196c4066c3f46,
        0xc3e26c3d06c3be6c3ac6c39a6c3886c3776c3656c3536c3426c3306c31f6c30d,
        0x6c2fc6c2eb6c2d96c2c86c2b76c2a66c2956c2846c2736c2626c2516c2406c23,
        0x06c21f6c20f6c1fe6c1ee6c1dd6c1cd6c1bc6c1ac6c19c6c18c6c17c6c16c6c1,
        0x5c6c14c6c13c6c12c6c11c6c10d6c0fd6c0ed6c0de6c0ce6c0bf6c0af6c0a06c,
        0x0916c0826c0726c0636c0546c0456c0366c0276c0196c00a6bffb6bfec6bfde6,
        0xbfcf6bfc16bfb26bfa46bf956bf876bf796bf6b6bf5d6bf4e6bf406bf326bf24,
        0x6bf176bf096befb6beed6bee06bed26bec46beb76bea96be9c6be8f6be816be7,
        0x46be676be5a6be4d6be406be336be266be196be0c6bdff6bdf36bde66bdd96bd,
        0xcd6bdc06bdb46bda76bd9b6bd8f6bd826bd766bd6a6bd5e6bd526bd466bd3a6b,
        0xd2e6bd226bd166bd0b6bcff6bcf36bce86bcdc6bcd16bcc56bcba6bcaf6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc366bc2b6bc206bc16,
        0x6bc0b6bc016bbf66bbec6bbe26bbd76bbcd6bbc36bbb96bbaf6bba56bb9b6bb9,
        0x16bb876bb7d6bb736bb6a6bb606bb576bb4d6bb436bb3a6bb316bb276bb1e6bb,
        0x156bb0c6bb026baf96baf06bae76bade6bad66bacd6bac46babb6bab36baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba206ba186ba106ba096ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99e6b9976b9906b98a6b98,
        0x36b97c6b9766b9706b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91c6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89c6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8716b86d6b8696b8666b8636b85f6b85c6b8596b8566b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 214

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
        checkHeight grid (reachTick 142 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 214 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 214 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P214
