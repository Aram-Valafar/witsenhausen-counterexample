import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079beb79bab79b4279ab1799fa799247982a79715795e67949f79344791d,
        0xa7906278edd78d4e78bba78a1f78882786e2785407839f782007806177ec577d,
        0x2c77b9777a0577878776ef7756a773eb77270770fa76f8a76e1d76cb776b5576,
        0x9f8768a07674c765fe764b4763707622f760f375fbb75e8875d5975c2e75b077,
        0x59e5758c6757ab756947558075470753647525b751557505374f5474e5874d5f,
        0x74c6974b7774a877499a748af747c8746e37460074521744447436974290741b,
        0xa740e67401573f4673e7873dad73ce573c1e73b5973a96739d57391673859737,
        0x9d736e47362c73576734c27340f7335e732ae7320173154730a97300072f5872,
        0xeb272e0d72d6a72cc872c2772b8772ae972a4c729b1729177287e727e67274f7,
        0x26ba72625725927250072470723e072351722c372237721ab72121720977200f,
        0x71f8771f0171e7b71df671d7271cf071c6e71bed71b6c71aed71a6f719f17197,
        0x4718f87187d7180371789717107169871621715ab71535714c07144c713d8713,
        0x65712f37128271211711a171131710c37105470fe770f7a70f0e70ea270e3870,
        0xdcd70d6470cfa70c9270c2a70bc370b5c70af670a9070a2b709c670962708ff7,
        0x089c7083a707d87077670716706b570655705f67059770539704db7047e70421,
        0x703c4703687030d702b270257701fd701a37014a700f170099700416ffe96ff9,
        0x26ff3c6fee56fe8f6fe3a6fde56fd906fd3c6fce86fc946fc416fbef6fb9c6fb,
        0x4a6faf96faa76fa576fa066f9b66f9666f9176f8c86f8796f82b6f7dc6f78f6f,
        0x7416f6f46f6a86f65b6f60f6f5c46f5786f52d6f4e26f4986f44e6f4046f3bb6,
        0xf3716f3296f2e06f2986f2506f2086f1c16f1796f1336f0ec6f0a66f0606f01a,
        0x6efd56ef906ef4b6ef066eec26ee7e6ee3a6edf76edb36ed706ed2e6eceb6eca,
        0x96ec676ec256ebe46eba26eb626eb216eae06eaa06ea606ea206e9e16e9a26e9,
        0x636e9246e8e56e8a76e8696e82b6e7ed6e7b06e7736e7366e6f96e6bc6e6806e,
        0x6446e6086e5cc6e5916e5556e51a6e4e06e4a56e46b6e4306e3f66e3bd6e3836,
        0xe34a6e3106e2d76e29e6e2666e22d6e1f56e1bd6e1856e14e6e1166e0df6e0a8,
        0x6e0716e03a6e0046dfcd6df976df616df2b6def66dec06de8b6de566de216dde,
        0xc6ddb86dd836dd4f6dd1b6dce76dcb46dc806dc4d6dc196dbe66dbb46db816db,
        0x4e6db1c6daea6dab86da866da546da226d9f16d9c06d98f6d95e6d92d6d8fc6d,
        0x8cc6d89b6d86b6d83b6d80b6d7db6d7ac6d77c6d74d6d71e6d6ef6d6c06d6916,
        0xd6636d6346d6066d5d86d5aa6d57c6d54e6d5216d4f36d4c66d4996d46c6d43f,
        0x6d4126d3e66d3b96d38d6d3606d3346d3086d2dd6d2b16d2856d25a6d22f6d20,
        0x36d1d86d1ad6d1836d1586d12d6d1036d0d96d0af6d0856d05b6d0316d0076cf,
        0xde6cfb46cf8b6cf626cf396cf106cee76cebe6ce966ce6d6ce456ce1c6cdf46c,
        0xdcc6cda46cd7d6cd556cd2d6cd066ccdf6ccb76cc906cc696cc436cc1c6cbf56,
        0xcbcf6cba86cb826cb5c6cb356cb0f6caea6cac46ca9e6ca796ca536ca2e6ca08,
        0x6c9e36c9be6c9996c9746c9506c92b6c9076c8e26c8be6c89a6c8766c8526c82,
        0xe6c80a6c7e66c7c26c79f6c77c6c7586c7356c7126c6ef6c6cc6c6a96c6866c6,
        0x646c6416c61f6c5fc6c5da6c5b86c5966c5746c5526c5306c50f6c4ed6c4cb6c,
        0x4aa6c4896c4676c4466c4256c4046c3e36c3c36c3a26c3816c3616c3406c3206,
        0xc3006c2e06c2c06c2a06c2806c2606c2406c2216c2016c1e26c1c26c1a36c184,
        0x6c1656c1466c1276c1086c0e96c0ca6c0ac6c08d6c06f6c0506c0326c0146bff,
        0x66bfd86bfba6bf9c6bf7e6bf616bf436bf256bf086beeb6becd6beb06be936be,
        0x766be596be3c6be1f6be026bde66bdc96bdad6bd906bd746bd586bd3b6bd1f6b,
        0xd036bce76bccb6bcb06bc946bc786bc5d6bc416bc266bc0a6bbef6bbd46bbb96,
        0xbb9e6bb836bb686bb4d6bb326bb176bafd6bae26bac86baad6ba936ba796ba5f,
        0x6ba456ba2b6ba116b9f76b9dd6b9c36b9a96b9906b9766b95d6b9436b92a6b91,
        0x16b8f86b8df6b8c66b8ad6b8946b87b6b8626b8496b8316b8186b8006b7e76b7,
        0xcf6b7b76b79e6b7866b76e6b7566b73e6b7266b70f6b6f76b6df6b6c86b6b06b,
        0x6996b6816b66a6b6536b63b6b6246b60d6b5f66b5df6b5c86b5b16b59b6b5846,
        0xb56d6b5576b5406b52a6b5146b4fd6b4e76b4d16b4bb6b4a56b48f6b4796b463,
        0x6b44d6b4376b4226b40c6b3f76b3e16b3cc6b3b66b3a16b38c6b3776b3626b34,
        0xd6b3386b3236b30e6b2f96b2e46b2d06b2bb6b2a76b2926b27e6b2696b2556b2,
        0x416b22d6b2196b2056b1f16b1dd6b1c96b1b56b1a16b18e6b17a6b1666b1536b,
        0x13f6b12c6b1196b1056b0f26b0df6b0cc6b0b96b0a66b0936b0806b06d6b05b6,
        0xb0486b0356b0236b0106affe6afec6afd96afc76afb56afa36af906af7e6af6c,
        0x6af5b6af496af376af256af136af026aef06aedf6aecd6aebc6aeab6ae996ae8,
        0x86ae776ae666ae556ae446ae336ae226ae116ae006adf06addf6adce6adbe6ad,
        0xad6ad9d6ad8c6ad7c6ad6c6ad5c6ad4b6ad3b6ad2b6ad1b6ad0b6acfc6acec6a,
        0xcdc6accc6acbd6acad6ac9d6ac8e6ac7f6ac6f6ac606ac516ac416ac326ac236,
        0xac146ac056abf66abe76abd86abca6abbb6abac6ab9e6ab8f6ab816ab726ab64,
        0x6ab556ab476ab396ab2b6ab1d6ab0f6ab016aaf36aae56aad76aac96aabb6aaa,
        0xe6aaa06aa936aa856aa786aa6a6aa5d6aa506aa426aa356aa286aa1b6aa0e6aa,
        0x016a9f46a9e76a9da6a9cd6a9c16a9b46a9a86a99b6a98f6a9826a9766a9696a,
        0x95d6a9516a9456a9396a92d6a9216a9156a9096a8fd6a8f16a8e56a8da6a8ce6,
        0xa8c26a8b76a8ab6a8a06a8956a8896a87e6a8736a8686a85d6a8526a8476a83c,
        0x6a8316a8266a81b6a8106a8066a7fb6a7f16a7e66a7dc6a7d16a7c76a7bc6a7b,
        0x26a7a86a79e6a7946a78a6a7806a7766a76c6a7626a7586a74f6a7456a73b6a7,
        0x326a7286a71f6a7166a70c6a7036a6fa6a6f16a6e76a6de6a6d56a6cc6a6c46a,
        0x6bb6a6b26a6a96a6a06a6986a68f6a6876a67e6a6766a66d6a6656a65d6a6556,
        0xa64d6a6446a63c6a6346a62c6a6256a61d6a6156a60d6a6066a5fe6a5f66a5ef,
        0x6a5e76a5e06a5d96a5d16a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x26a58c6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5516a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5216a51c6a5166a5106a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47d6a47a6a4766a4726a46f6a46b6a4676a4646a4606a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf579bcb79b7679af979a557998e798a67979e7967c79541793f07928d7911,
        0xc78f9d78e1378c8178aea7894e787af7860e7846d782cd7812e77f9177df677c,
        0x5f77acc7793d777b17762a774a87732b771b37704076ed276d6876c0476aa576,
        0x94a767f5766a47655776410762ce7618f7605675f2075def75cc275b9a75a757,
        0x5954758377571e75609754f7753e9752de751d7750d374fd374ed574ddb74ce4,
        0x74bef74afe74a0f749247483b747547467174590744b1743d5742fc742257415,
        0x07407d73fad73ede73e1273d4873c8173bbb73af773a3573975738b7737fb737,
        0x4073688735d17351b73468733b67330673257731aa730ff7305472fac72f0572,
        0xe5f72dbb72d1872c7772bd772b3872a9b729fe72963728ca728317279a727047,
        0x266f725dc72549724b872427723987230a7227d721f172166720dc7205371fcb,
        0x71f4471ebd71e3871db471d3171cae71c2d71bac71b2c71aae71a30719b27193,
        0x6718ba71840717c67174d716d47165d715e671570714fa71486714127139e713,
        0x2c712ba71249711d971169710fa7108b7101e70fb070f4470ed870e6d70e0270,
        0xd9870d2f70cc670c5e70bf670b8f70b2970ac370a5d709f97099470931708cd7,
        0x086b70809707a770746706e57068570626705c7705687050a704ac7044f703f2,
        0x703967033a702df702847022a701d0701777011e700c57006d700156ffbe6ff6,
        0x76ff106feba6fe646fe0f6fdba6fd666fd126fcbe6fc6b6fc186fbc56fb736fb,
        0x216fad06fa7f6fa2e6f9de6f98e6f93e6f8ef6f8a06f8526f8036f7b66f7686f,
        0x71b6f6ce6f6816f6356f5e96f59e6f5536f5086f4bd6f4736f4296f3df6f3966,
        0xf34d6f3046f2bc6f2746f22c6f1e46f19d6f1566f10f6f0c96f0836f03d6eff7,
        0x6efb26ef6d6ef286eee46eea06ee5c6ee186edd56ed926ed4f6ed0c6ecca6ec8,
        0x86ec466ec046ebc36eb826eb416eb016eac06ea806ea406ea016e9c16e9826e9,
        0x436e9046e8c66e8886e84a6e80c6e7ce6e7916e7546e7176e6da6e69e6e6626e,
        0x6266e5ea6e5ae6e5736e5386e4fd6e4c26e4886e44d6e4136e3d96e3a06e3666,
        0xe32d6e2f46e2bb6e2826e24a6e2116e1d96e1a16e1696e1326e0fb6e0c36e08c,
        0x6e0566e01f6dfe96dfb26df7c6df466df116dedb6dea66de716de3c6de076ddd,
        0x26dd9e6dd696dd356dd016dccd6dc9a6dc666dc336dc006dbcd6db9a6db686db,
        0x356db036dad16da9f6da6d6da3b6da0a6d9d86d9a76d9766d9456d9146d8e46d,
        0x8b36d8836d8536d8236d7f36d7c46d7946d7656d7356d7066d6d76d6a96d67a6,
        0xd64c6d61d6d5ef6d5c16d5936d5656d5386d50a6d4dd6d4af6d4826d4556d429,
        0x6d3fc6d3cf6d3a36d3776d34a6d31e6d2f26d2c76d29b6d2706d2446d2196d1e,
        0xe6d1c36d1986d16d6d1436d1186d0ee6d0c46d09a6d0706d0466d01c6cff26cf,
        0xc96cf9f6cf766cf4d6cf246cefb6ced26ceaa6ce816ce596ce316ce086cde06c,
        0xdb86cd916cd696cd416cd1a6ccf26cccb6cca46cc7d6cc566cc2f6cc086cbe26,
        0xcbbb6cb956cb6f6cb486cb226cafd6cad76cab16ca8b6ca666ca406ca1b6c9f6,
        0x6c9d16c9ac6c9876c9626c93d6c9196c8f46c8d06c8ac6c8886c8646c8406c81,
        0xc6c7f86c7d46c7b16c78d6c76a6c7476c7236c7006c6dd6c6ba6c6986c6756c6,
        0x526c6306c60e6c5eb6c5c96c5a76c5856c5636c5416c51f6c4fe6c4dc6c4bb6c,
        0x4996c4786c4576c4366c4156c3f46c3d36c3b26c3926c3716c3516c3306c3106,
        0xc2f06c2d06c2b06c2906c2706c2506c2306c2116c1f16c1d26c1b36c1936c174,
        0x6c1556c1366c1176c0f86c0da6c0bb6c09d6c07e6c0606c0416c0236c0056bfe,
        0x76bfc96bfab6bf8d6bf6f6bf526bf346bf176bef96bedc6bebf6bea16be846be,
        0x676be4a6be2e6be116bdf46bdd76bdbb6bd9e6bd826bd666bd4a6bd2d6bd116b,
        0xcf56bcd96bcbe6bca26bc866bc6a6bc4f6bc336bc186bbfd6bbe16bbc66bbab6,
        0xbb906bb756bb5a6bb406bb256bb0a6baf06bad56babb6baa06ba866ba6c6ba52,
        0x6ba386ba1e6ba046b9ea6b9d06b9b66b99d6b9836b96a6b9506b9376b91e6b90,
        0x46b8eb6b8d26b8b96b8a06b8876b86e6b8566b83d6b8256b80c6b7f46b7db6b7,
        0xc36b7ab6b7926b77a6b7626b74a6b7326b71b6b7036b6eb6b6d36b6bc6b6a46b,
        0x68d6b6756b65e6b6476b6306b6196b6026b5eb6b5d46b5bd6b5a66b58f6b5796,
        0xb5626b54c6b5356b51f6b5086b4f26b4dc6b4c66b4b06b49a6b4846b46e6b458,
        0x6b4426b42d6b4176b4016b3ec6b3d76b3c16b3ac6b3976b3816b36c6b3576b34,
        0x26b32d6b3186b3046b2ef6b2da6b2c66b2b16b29c6b2886b2746b25f6b24b6b2,
        0x376b2236b20f6b1fb6b1e76b1d36b1bf6b1ab6b1976b1846b1706b15d6b1496b,
        0x1366b1226b10f6b0fc6b0e96b0d66b0c26b0af6b09d6b08a6b0776b0646b0516,
        0xb03f6b02c6b01a6b0076aff56afe26afd06afbe6afac6af9a6af876af756af64,
        0x6af526af406af2e6af1c6af0b6aef96aee76aed66aec56aeb36aea26ae916ae7,
        0xf6ae6e6ae5d6ae4c6ae3b6ae2a6ae196ae096adf86ade76add76adc66adb56ad,
        0xa56ad956ad846ad746ad646ad546ad436ad336ad236ad136ad036acf46ace46a,
        0xcd46acc46acb56aca56ac966ac866ac776ac676ac586ac496ac3a6ac2b6ac1c6,
        0xac0d6abfe6abef6abe06abd16abc26abb46aba56ab966ab886ab796ab6b6ab5d,
        0x6ab4e6ab406ab326ab246ab166ab086aafa6aaec6aade6aad06aac26aab56aaa,
        0x76aa996aa8c6aa7e6aa716aa636aa566aa496aa3c6aa2f6aa216aa146aa076a9,
        0xfa6a9ee6a9e16a9d46a9c76a9ba6a9ae6a9a16a9956a9886a97c6a9706a9636a,
        0x9576a94b6a93f6a9336a9276a91b6a90f6a9036a8f76a8eb6a8df6a8d46a8c86,
        0xa8bd6a8b16a8a66a89a6a88f6a8846a8786a86d6a8626a8576a84c6a8416a836,
        0x6a82b6a8206a8166a80b6a8006a7f66a7eb6a7e16a7d66a7cc6a7c26a7b76a7a,
        0xd6a7a36a7996a78f6a7856a77b6a7716a7676a75d6a7546a74a6a7406a7376a7,
        0x2d6a7246a71a6a7116a7086a6fe6a6f56a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b66a6ae6a6a56a69c6a6946a68b6a6826a67a6a6726a6696a6616a6596a6516,
        0xa6486a6406a6386a6306a6296a6216a6196a6116a6096a6026a5fa6a5f36a5eb,
        0x6a5e46a5dc6a5d56a5ce6a5c76a5bf6a5b86a5b16a5aa6a5a36a59d6a5966a58,
        0xf6a5886a5826a57b6a5746a56e6a5686a5616a55b6a5556a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bb6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a48f6a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 199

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
        checkHeight grid (reachTick 137 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 199 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 199 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 199 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 199 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 199 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 199 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P199
