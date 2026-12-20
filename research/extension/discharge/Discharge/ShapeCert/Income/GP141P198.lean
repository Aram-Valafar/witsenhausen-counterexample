import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f3797cc7978c79733796c17963b7959d794ec79427793517926a7917,
        0x57907378f6578e4c78d2b78c0278ad37899d7886378725785e6784a37835f782,
        0x1a780d677f9177e4d77d0977bc777a87779497780d776d47759b774677733577,
        0x205770d976faf76e8876d6476c4476b2776a0c768f4767e0766ce765c0764b47,
        0x63ab762a6761a3760a375fa675eac75db475cbf75bcd75ade759f1759067581f,
        0x75739756567557675498753bc752e27520b751367506374f9374ec474df874d2,
        0xd74c6574b9e74ada74a177495674897747da7471f74665745ae744f774443743,
        0x90742df7422f74181740d47402973f8073ed873e3173d8c73ce873c4573ba473,
        0xb0473a66739c97392d73892737f973761736ca736347359f7350c73479733e87,
        0x3358732c97323b731ae73122730977300d72f8472efc72e7672df072d6b72ce6,
        0x72c6372be172b6072adf72a60729e172963728e67286a727ee72774726fa7268,
        0x172609725927251b724a572430723bb72348722d572262721f17218072110720,
        0xa07203171fc371f5671ee971e7c71e1171da671d3b71cd271c6871c0071b9871,
        0xb3171aca71a64719fe7199971934718d07186d7180a717a871746716e5716847,
        0x1624715c47156471506714a77144a713ec7139071333712d77127c71221711c7,
        0x7116d71113710ba710617100970fb170f5a70f0370eac70e5670e0070dab70d5,
        0x670d0270cae70c5a70c0770bb470b6170b0f70abd70a6c70a1b709ca7097a709,
        0x2a708da7088b7083c707ee707a07075270704706b77066b7061e705d27058670,
        0x53b704f0704a57045a70410703c77037d70334702eb702a27025a70212701ca7,
        0x01837013c700f5700ae70068700226ffdd6ff976ff526ff0d6fec96fe846fe41,
        0x6fdfd6fdb96fd766fd336fcf16fcae6fc6c6fc2a6fbe86fba76fb666fb256fae,
        0x56faa46fa646fa246f9e46f9a56f9666f9276f8e86f8aa6f86c6f82e6f7f06f7,
        0xb26f7756f7386f6fb6f6bf6f6826f6466f60a6f5ce6f5936f5576f51c6f4e26f,
        0x4a76f46c6f4326f3f86f3be6f3856f34b6f3126f2d96f2a06f2676f22f6f1f76,
        0xf1bf6f1876f14f6f1186f0e16f0a96f0736f03c6f0056efcf6ef996ef636ef2d,
        0x6eef86eec26ee8d6ee586ee236edee6edba6ed856ed516ed1d6ece96ecb66ec8,
        0x26ec4f6ec1c6ebe96ebb66eb836eb516eb1f6eaed6eabb6ea896ea576ea266e9,
        0xf46e9c36e9926e9616e9306e9006e8cf6e89f6e86f6e83f6e80f6e7e06e7b06e,
        0x7816e7526e7236e6f46e6c56e6966e6686e63a6e60b6e5dd6e5af6e5826e5546,
        0xe5276e4f96e4cc6e49f6e4726e4456e4196e3ec6e3c06e3946e3686e33c6e310,
        0x6e2e46e2b96e28d6e2626e2376e20c6e1e16e1b66e18b6e1616e1366e10c6e0e,
        0x26e0b86e08e6e0646e03b6e0116dfe86dfbe6df956df6c6df436df1a6def26de,
        0xc96dea16de786de506de286de006ddd86ddb16dd896dd626dd3a6dd136dcec6d,
        0xcc56dc9e6dc776dc506dc2a6dc036dbdd6dbb66db906db6a6db446db1e6daf96,
        0xdad36daae6da886da636da3e6da196d9f46d9cf6d9aa6d9856d9616d93c6d918,
        0x6d8f46d8cf6d8ab6d8876d8646d8406d81c6d7f96d7d56d7b26d78f6d76b6d74,
        0x86d7256d7036d6e06d6bd6d69b6d6786d6566d6336d6116d5ef6d5cd6d5ab6d5,
        0x8a6d5686d5466d5256d5036d4e26d4c16d49f6d47e6d45d6d43d6d41c6d3fb6d,
        0x3da6d3ba6d39a6d3796d3596d3396d3196d2f96d2d96d2b96d2996d27a6d25a6,
        0xd23b6d21b6d1fc6d1dd6d1be6d19f6d1806d1616d1426d1236d1056d0e66d0c8,
        0x6d0a96d08b6d06d6d04f6d0316d0136cff56cfd76cfba6cf9c6cf7e6cf616cf4,
        0x46cf266cf096ceec6cecf6ceb26ce956ce786ce5b6ce3f6ce226ce066cde96cd,
        0xcd6cdb16cd946cd786cd5c6cd406cd246cd096cced6ccd16ccb66cc9a6cc7f6c,
        0xc636cc486cc2d6cc126cbf76cbdc6cbc16cba66cb8b6cb706cb566cb3b6cb216,
        0xcb066caec6cad26cab86ca9e6ca846ca6a6ca506ca366ca1c6ca026c9e96c9cf,
        0x6c9b66c99c6c9836c96a6c9516c9386c91e6c9066c8ed6c8d46c8bb6c8a26c88,
        0xa6c8716c8596c8406c8286c8106c7f76c7df6c7c76c7af6c7976c77f6c7676c7,
        0x506c7386c7206c7096c6f16c6da6c6c36c6ab6c6946c67d6c6666c64f6c6386c,
        0x6216c60a6c5f36c5dd6c5c66c5af6c5996c5826c56c6c5566c53f6c5296c5136,
        0xc4fd6c4e76c4d16c4bb6c4a66c4906c47a6c4646c44f6c4396c4246c40f6c3f9,
        0x6c3e46c3cf6c3ba6c3a56c3906c37b6c3666c3516c33c6c3286c3136c2fe6c2e,
        0xa6c2d56c2c16c2ad6c2986c2846c2706c25c6c2486c2346c2206c20c6c1f96c1,
        0xe56c1d16c1be6c1aa6c1966c1836c1706c15c6c1496c1366c1236c1106c0fd6c,
        0x0ea6c0d76c0c46c0b16c09e6c08c6c0796c0676c0546c0426c02f6c01d6c00b6,
        0xbff86bfe66bfd46bfc26bfb06bf9e6bf8c6bf7b6bf696bf576bf466bf346bf22,
        0x6bf116bf006beee6bedd6becc6beba6bea96be986be876be766be656be546be4,
        0x46be336be226be126be016bdf16bde06bdd06bdbf6bdaf6bd9f6bd8f6bd7e6bd,
        0x6e6bd5e6bd4e6bd3e6bd2f6bd1f6bd0f6bcff6bcf06bce06bcd16bcc16bcb26b,
        0xca26bc936bc846bc756bc656bc566bc476bc386bc296bc1a6bc0c6bbfd6bbee6,
        0xbbe06bbd16bbc26bbb46bba56bb976bb896bb7a6bb6c6bb5e6bb506bb426bb34,
        0x6bb266bb186bb0a6bafc6baee6bae16bad36bac56bab86baaa6ba9d6ba906ba8,
        0x26ba756ba686ba5b6ba4d6ba406ba336ba266ba196ba0d6ba006b9f36b9e66b9,
        0xda6b9cd6b9c16b9b46b9a86b99b6b98f6b9836b9766b96a6b95e6b9526b9466b,
        0x93a6b92e6b9226b9176b90b6b8ff6b8f36b8e86b8dc6b8d16b8c56b8ba6b8af6,
        0xb8a36b8986b88d6b8826b8776b86c6b8616b8566b84b6b8406b8356b82b6b820,
        0x6b8156b80b6b8006b7f66b7eb6b7e16b7d76b7cd6b7c26b7b86b7ae6b7a46b79,
        0xa6b7906b7866b77c6b7736b7696b75f6b7566b74c6b7436b7396b7306b7266b7,
        0x1d6b7146b70b6b7016b6f86b6ef6b6e66b6dd6b6d46b6cc6b6c36b6ba6b6b16b,
        0x6a96b6a06b6986b68f6b6876b67e6b6766b66e6b6666b65e6b6556b64d6b6456,
        0xb63d6b6366b62e6b6266b61e6b6176b60f6b6076b6006b5f86b5f16b5ea6b5e2,
        0x6b5db6b5d46b5cd6b5c66b5be6b5b86b5b16b5aa6b5a36b59c6b5956b58f6b58,
        0x86b5816b57b6b5756b56e6b5686b5616b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5256b5206b51a6b5146b50f6b5096b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e46b4df6b4da6b4d56b4d16b4cc6b4c76b4c26b4be6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fa797e0797ac7975f796fa7967e795ec7954479489793bb792dc791ef790f,
        0x378feb78ed878dba78c9578b6978a37788ff787c3786847854378400782bb781,
        0x767803277eed77da977c6777b26779e7778aa7776f7763677500773cc7729c77,
        0x16e7704376f1a76df576cd376bb476a987697f768697675676646765397642f7,
        0x632776223761227602375f2875e2f75d3975c4575b5475a667597b75892757ab,
        0x756c7755e575506754297534f75276751a0750cc74ffb74f2b74e5d74d9274cc,
        0x874c0174b3c74a78749b6748f6748387477c746c274609745527449d743e9743,
        0x3774286741d87412a7407e73fd473f2b73e8473dde73d3973c9673bf473b5473,
        0xab573a177397a738df73845737ac737157367e735e973555734c273430733a07,
        0x331073281731f473168730dc7305272fc872f4072eb972e3272dad72d2872ca5,
        0x72c2272ba072b1f72a9f72a20729a272924728a87282c727b172737726bd7264,
        0x5725cd72556724e07246a723f5723817230e7229b72229721b872148720d8720,
        0x6971ffa71f8c71f1f71eb271e4671ddb71d7071d0671c9d71c3471bcc71b6471,
        0xafd71a9771a31719cb71966719027189f7183b717d97177771715716b4716547,
        0x15f47159471535714d6714787141b713be7136171305712aa7124e711f471199,
        0x71140710e67108d7103570fdd70f8570f2e70ed770e8170e2b70dd670d8070d2,
        0xc70cd870c8470c3070bdd70b8a70b3870ae670a9470a43709f2709a270952709,
        0x02708b37086470815707c7707797072b706de7069170644705f8705ac7056170,
        0x515704ca7048070435703eb703a2703587030f702c67027e70236701ee701a67,
        0x015f70118700d27008b700456ffff6ffba6ff756ff306feeb6fea76fe626fe1f,
        0x6fddb6fd986fd556fd126fccf6fc8d6fc4b6fc096fbc86fb876fb466fb056fac,
        0x46fa846fa446fa046f9c56f9856f9466f9086f8c96f88b6f84d6f80f6f7d16f7,
        0x946f7576f71a6f6dd6f6a06f6646f6286f5ec6f5b16f5756f53a6f4ff6f4c46f,
        0x48a6f44f6f4156f3db6f3a16f3686f32f6f2f56f2bc6f2846f24b6f2136f1db6,
        0xf1a36f16b6f1346f0fc6f0c56f08e6f0576f0216efea6efb46ef7e6ef486ef12,
        0x6eedd6eea86ee726ee3d6ee096edd46eda06ed6b6ed376ed036ecd06ec9c6ec6,
        0x96ec356ec026ebcf6eb9d6eb6a6eb386eb066ead36eaa26ea706ea3e6ea0d6e9,
        0xdc6e9aa6e97a6e9496e9186e8e86e8b76e8876e8576e8276e7f76e7c86e7986e,
        0x7696e73a6e70b6e6dc6e6ae6e67f6e6516e6226e5f46e5c66e5996e56b6e53d6,
        0xe5106e4e36e4b66e4896e45c6e42f6e4036e3d66e3aa6e37e6e3526e3266e2fa,
        0x6e2ce6e2a36e2776e24c6e2216e1f66e1cb6e1a16e1766e14c6e1216e0f76e0c,
        0xd6e0a36e0796e04f6e0266dffc6dfd36dfaa6df816df586df2f6df066dede6de,
        0xb56de8d6de646de3c6de146ddec6ddc46dd9d6dd756dd4e6dd266dcff6dcd86d,
        0xcb16dc8a6dc636dc3d6dc166dbf06dbca6dba36db7d6db576db316db0c6dae66,
        0xdac06da9b6da756da506da2b6da066d9e16d9bc6d9986d9736d94e6d92a6d906,
        0x6d8e26d8bd6d8996d8766d8526d82e6d80a6d7e76d7c46d7a06d77d6d75a6d73,
        0x76d7146d6f16d6ce6d6ac6d6896d6676d6456d6226d6006d5de6d5bc6d59a6d5,
        0x796d5576d5356d5146d4f36d4d16d4b06d48f6d46e6d44d6d42c6d40b6d3eb6d,
        0x3ca6d3aa6d3896d3696d3496d3296d3096d2e96d2c96d2a96d2896d26a6d24a6,
        0xd22b6d20c6d1ec6d1cd6d1ae6d18f6d1706d1516d1336d1146d0f56d0d76d0b9,
        0x6d09a6d07c6d05e6d0406d0226d0046cfe66cfc86cfab6cf8d6cf706cf526cf3,
        0x56cf186cefa6cedd6cec06cea36ce876ce6a6ce4d6ce306ce146cdf76cddb6cd,
        0xbf6cda26cd866cd6a6cd4e6cd326cd166ccfb6ccdf6ccc36cca86cc8c6cc716c,
        0xc566cc3a6cc1f6cc046cbe96cbce6cbb36cb996cb7e6cb636cb496cb2e6cb146,
        0xcaf96cadf6cac56caab6ca916ca776ca5d6ca436ca296ca0f6c9f66c9dc6c9c3,
        0x6c9a96c9906c9766c95d6c9446c92b6c9126c8f96c8e06c8c76c8af6c8966c87,
        0xd6c8656c84c6c8346c81c6c8036c7eb6c7d36c7bb6c7a36c78b6c7736c75c6c7,
        0x446c72c6c7156c6fd6c6e66c6ce6c6b76c6a06c6886c6716c65a6c6436c62c6c,
        0x6156c5ff6c5e86c5d16c5bb6c5a46c58e6c5776c5616c54b6c5346c51e6c5086,
        0xc4f26c4dc6c4c66c4b06c49b6c4856c46f6c45a6c4446c42f6c4196c4046c3ef,
        0x6c3d96c3c46c3af6c39a6c3856c3706c35b6c3476c3326c31d6c3096c2f46c2e,
        0x06c2cb6c2b76c2a36c28e6c27a6c2666c2526c23e6c22a6c2166c2026c1ef6c1,
        0xdb6c1c76c1b46c1a06c18d6c1796c1666c1536c13f6c12c6c1196c1066c0f36c,
        0x0e06c0cd6c0bb6c0a86c0956c0826c0706c05d6c04b6c0386c0266c0146c0026,
        0xbfef6bfdd6bfcb6bfb96bfa76bf956bf846bf726bf606bf4e6bf3d6bf2b6bf1a,
        0x6bf086bef76bee66bed46bec36beb26bea16be906be7f6be6e6be5d6be4c6be3,
        0xb6be2b6be1a6be096bdf96bde86bdd86bdc76bdb76bda76bd976bd876bd766bd,
        0x666bd566bd466bd376bd276bd176bd076bcf86bce86bcd86bcc96bcb96bcaa6b,
        0xc9b6bc8b6bc7c6bc6d6bc5e6bc4f6bc406bc316bc226bc136bc046bbf66bbe76,
        0xbbd86bbca6bbbb6bbad6bb9e6bb906bb816bb736bb656bb576bb496bb3b6bb2d,
        0x6bb1f6bb116bb036baf56bae86bada6bacc6babf6bab16baa46ba966ba896ba7,
        0xc6ba6e6ba616ba546ba476ba3a6ba2d6ba206ba136ba066b9f96b9ed6b9e06b9,
        0xd36b9c76b9ba6b9ae6b9a16b9956b9896b97d6b9706b9646b9586b94c6b9406b,
        0x9346b9286b91c6b9116b9056b8f96b8ee6b8e26b8d66b8cb6b8c06b8b46b8a96,
        0xb89e6b8926b8876b87c6b8716b8666b85b6b8506b8456b83b6b8306b8256b81b,
        0x6b8106b8066b7fb6b7f16b7e66b7dc6b7d26b7c76b7bd6b7b36b7a96b79f6b79,
        0x56b78b6b7816b7786b76e6b7646b75a6b7516b7476b73e6b7346b72b6b7226b7,
        0x186b70f6b7066b6fd6b6f46b6eb6b6e26b6d96b6d06b6c76b6bf6b6b66b6ad6b,
        0x6a56b69c6b6946b68b6b6836b67a6b6726b66a6b6626b65a6b6516b6496b6416,
        0xb63a6b6326b62a6b6226b61a6b6136b60b6b6046b5fc6b5f56b5ed6b5e66b5df,
        0x6b5d76b5d06b5c96b5c26b5bb6b5b46b5ad6b5a66b59f6b5996b5926b58b6b58,
        0x56b57e6b5786b5716b56b6b5656b55e6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5236b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46d6b46a6b4666b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 198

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
        checkHeight grid (reachTick 141 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 198 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 198 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 198 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 198 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 198 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 198 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P198
