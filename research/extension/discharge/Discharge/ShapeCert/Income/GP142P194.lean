import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787f9787e3787bf7878d7874d78701786a678640785cd7854f784c57843,
        0x278394782ed7823d78186780c77800277f3677e6477d8d77cb277bd377aef77a,
        0x09779207783477747776577756677475773827728f7719c770a876fb576ec276,
        0xdcf76cdd76bec76afb76a0b7691d7683076744766597657076487763a1762bb7,
        0x61d8760f67601675f3775e5a75d7e75ca575bcd75af675a227594f7587d757ae,
        0x756df756137554975480753b8752f37522f7516c750ab74fec74f2e74e7274db,
        0x874cff74c4774b9174add74a2a74978748c8748197476c746c0746157456c744,
        0xc47441e74378742d47423274190740f07405173fb373f1773e7b73de173d4873,
        0xcb073c1a73b8473af073a5c739ca73938738a8738197378b736fe73671735e67,
        0x355c734d37344a733c37333d732b773232731af7312c730aa7302972fa872f29,
        0x72eaa72e2d72db072d3372cb872c3d72bc472b4b72ad272a5b729e47296e728f,
        0x972884728107279d7272b726b972648725d772567724f87248a7241c723af723,
        0x42722d67226b72200721967212d720c47205b71ff471f8d71f2671ec071e5a71,
        0xdf571d9171d2d71cca71c6771c0571ba371b4271ae171a8171a21719c2719637,
        0x1905718a77184a717ed7179171735716da7167f71624715ca7157171518714bf,
        0x714677140f713b7713607130a712b47125e71209711b47115f7110b710b77106,
        0x47101170fbe70f6c70f1a70ec970e7770e2770dd670d8670d3770ce770c9870c,
        0x4a70bfc70bae70b6070b1370ac670a7a70a2d709e1709967094b70900708b570,
        0x86b70821707d77078e70745706fc706b47066c70624705dc705957054e705087,
        0x04c17047b70435703f0703ab7036670321702dd702987025570211701ce7018b,
        0x7014870105700c3700817003f6fffe6ffbd6ff7c6ff3b6fefa6feba6fe7a6fe3,
        0xa6fdfb6fdbb6fd7c6fd3e6fcff6fcc16fc836fc456fc076fbca6fb8c6fb4f6fb,
        0x136fad66fa9a6fa5e6fa226f9e66f9ab6f96f6f9346f8fa6f8bf6f8856f84b6f,
        0x8116f7d76f79d6f7646f72b6f6f26f6b96f6816f6486f6106f5d86f5a06f5696,
        0xf5316f4fa6f4c36f48c6f4566f41f6f3e96f3b36f37d6f3476f3126f2dc6f2a7,
        0x6f2726f23d6f2096f1d46f1a06f16c6f1386f1046f0d16f09d6f06a6f0376f00,
        0x46efd16ef9f6ef6c6ef3a6ef086eed66eea46ee726ee416ee106eddf6edae6ed,
        0x7d6ed4c6ed1c6eceb6ecbb6ec8b6ec5b6ec2b6ebfc6ebcc6eb9d6eb6e6eb3f6e,
        0xb106eae16eab36ea846ea566ea286e9fa6e9cc6e99e6e9716e9436e9166e8e96,
        0xe8bc6e88f6e8626e8366e8096e7dd6e7b16e7856e7596e72d6e7016e6d66e6aa,
        0x6e67f6e6546e6296e5fe6e5d36e5a96e57e6e5546e52a6e4ff6e4d56e4ac6e48,
        0x26e4586e42f6e4056e3dc6e3b36e38a6e3616e3386e3106e2e76e2bf6e2966e2,
        0x6e6e2466e21e6e1f66e1cf6e1a76e1806e1586e1316e10a6e0e36e0bc6e0956e,
        0x06e6e0486e0216dffb6dfd56dfaf6df896df636df3d6df176def26decc6dea76,
        0xde816de5c6de376de126dded6ddc96dda46dd7f6dd5b6dd376dd126dcee6dcca,
        0x6dca66dc836dc5f6dc3b6dc186dbf46dbd16dbae6db8b6db676db456db226daf,
        0xf6dadc6daba6da976da756da536da316da0e6d9ec6d9cb6d9a96d9876d9666d9,
        0x446d9236d9016d8e06d8bf6d89e6d87d6d85c6d83b6d81b6d7fa6d7d96d7b96d,
        0x7996d7796d7586d7386d7186d6f86d6d96d6b96d6996d67a6d65a6d63b6d61c6,
        0xd5fd6d5dd6d5be6d59f6d5816d5626d5436d5256d5066d4e86d4c96d4ab6d48d,
        0x6d46f6d4516d4336d4156d3f76d3d96d3bc6d39e6d3816d3636d3466d3296d30,
        0xc6d2ef6d2d26d2b56d2986d27b6d25f6d2426d2266d2096d1ed6d1d16d1b46d1,
        0x986d17c6d1606d1446d1296d10d6d0f16d0d66d0ba6d09f6d0836d0686d04d6d,
        0x0326d0176cffc6cfe16cfc66cfab6cf916cf766cf5b6cf416cf276cf0c6cef26,
        0xced86cebe6cea46ce8a6ce706ce566ce3c6ce236ce096cdef6cdd66cdbd6cda3,
        0x6cd8a6cd716cd586cd3f6cd266cd0d6ccf46ccdb6ccc26ccaa6cc916cc796cc6,
        0x06cc486cc306cc176cbff6cbe76cbcf6cbb76cb9f6cb876cb706cb586cb406cb,
        0x296cb116cafa6cae36cacb6cab46ca9d6ca866ca6f6ca586ca416ca2a6ca136c,
        0x9fd6c9e66c9cf6c9b96c9a26c98c6c9766c95f6c9496c9336c91d6c9076c8f16,
        0xc8db6c8c56c8b06c89a6c8846c86f6c8596c8446c82e6c8196c8046c7ef6c7d9,
        0x6c7c46c7af6c79a6c7856c7716c75c6c7476c7326c71e6c7096c6f56c6e16c6c,
        0xc6c6b86c6a46c68f6c67b6c6676c6536c63f6c62c6c6186c6046c5f06c5dd6c5,
        0xc96c5b66c5a26c58f6c57b6c5686c5556c5426c52f6c51c6c5096c4f66c4e36c,
        0x4d06c4bd6c4ab6c4986c4856c4736c4606c44e6c43c6c4296c4176c4056c3f36,
        0xc3e16c3cf6c3bd6c3ab6c3996c3876c3756c3646c3526c3416c32f6c31e6c30c,
        0x6c2fb6c2ea6c2d86c2c76c2b66c2a56c2946c2836c2726c2626c2516c2406c22,
        0xf6c21f6c20e6c1fe6c1ed6c1dd6c1cd6c1bc6c1ac6c19c6c18c6c17c6c16c6c1,
        0x5c6c14c6c13c6c12c6c11c6c10d6c0fd6c0ee6c0de6c0cf6c0bf6c0b06c0a16c,
        0x0916c0826c0736c0646c0556c0466c0376c0286c0196c00a6bffc6bfed6bfde6,
        0xbfd06bfc16bfb36bfa56bf966bf886bf7a6bf6c6bf5d6bf4f6bf416bf336bf25,
        0x6bf186bf0a6befc6beee6bee16bed36bec66beb86beab6be9d6be906be836be7,
        0x56be686be5b6be4e6be416be346be276be1a6be0d6be016bdf46bde76bddb6bd,
        0xce6bdc26bdb56bda96bd9d6bd906bd846bd786bd6c6bd606bd546bd486bd3c6b,
        0xd306bd246bd186bd0c6bd016bcf56bcea6bcde6bcd36bcc76bcbc6bcb16bca56,
        0xbc9a6bc8f6bc846bc796bc6e6bc636bc586bc4d6bc426bc386bc2d6bc226bc18,
        0x6bc0d6bc036bbf86bbee6bbe46bbd96bbcf6bbc56bbbb6bbb16bba76bb9d6bb9,
        0x36bb896bb7f6bb766bb6c6bb626bb596bb4f6bb466bb3c6bb336bb296bb206bb,
        0x176bb0e6bb056bafc6baf36baea6bae16bad86bacf6bac66babd6bab56baac6b,
        0xaa46ba9b6ba936ba8a6ba826ba7a6ba716ba696ba616ba596ba516ba496ba416,
        0xba396ba316ba296ba226ba1a6ba126ba0b6ba036b9fc6b9f46b9ed6b9e66b9df,
        0x6b9d76b9d06b9c96b9c26b9bb6b9b46b9ad6b9a66b9a06b9996b9926b98c6b98,
        0x56b97f6b9786b9726b96b6b9656b95f6b9596b9526b94c6b9466b9406b93a6b9,
        0x346b92f6b9296b9236b91d6b9186b9126b90d6b9076b9026b8fd6b8f76b8f26b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c56b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a16b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b8796b8766b8726b86e6b86b6b8676b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fc787ee787d1787a67876d78727786d378673786067858e7850a7847b783e,
        0x37834078295781e1781267806477f9b77ecc77df877d1f77c4277b6077a7b779,
        0x93778a9777bd776ce775de774ed773fb7730877215771217702e76f3b76e4876,
        0xd5576c6476b7376a8276994768a6767b9766cd765e3764fb764137632d762497,
        0x61667608575fa675ec875dec75d1175c3875b6175a8b759b7758e57581575746,
        0x75679755ad754e47541b7535575290751cd7510b7504b74f8d74ed074e1574d5,
        0xb74ca274bec74b3674a83749d07492074870747c2747157466a745c074518744,
        0x71743cb7432674283741e174140740a07400273f6573ec973e2e73d9573cfc73,
        0xc6573bcf73b3a73aa673a1373981738f073860737d273744736b77362b735a17,
        0x35177348e734067337f732f973274731f07316d730ea7306972fe872f6872ee9,
        0x72e6b72dee72d7172cf672c7b72c0072b8772b0e72a9672a1f729a972933728b,
        0xe7284a727d672764726f1726807260f7259f72530724c172453723e572378723,
        0x0c722a072235721cb72161720f87208f7202771fc071f5971ef371e8d71e2871,
        0xdc371d5f71cfb71c9871c3671bd471b7271b1171ab171a51719f271993719347,
        0x18d6718797181c717bf7176371707716ac71652715f77159e71544714eb71493,
        0x7143b713e37138c71335712df7128971233711de7118971135710e17108d7103,
        0xa70fe770f9570f4370ef170ea070e4f70dfe70dae70d5e70d0f70cc070c7170c,
        0x2370bd570b8770b3a70aec70aa070a5370a07709bc7097070925708da7089070,
        0x846707fc707b37076970721706d8706907064870600705b9705727052b704e47,
        0x049e7045870413703cd7038870343702ff702ba7027670233701ef701ac70169,
        0x70127700e4700a2700607001e6ffdd6ff9c6ff5b6ff1a6feda6fe9a6fe5a6fe1,
        0xa6fddb6fd9c6fd5d6fd1e6fce06fca26fc646fc266fbe86fbab6fb6e6fb316fa,
        0xf46fab86fa7c6fa406fa046f9c86f98d6f9526f9176f8dc6f8a26f8686f82e6f,
        0x7f46f7ba6f7816f7476f70e6f6d56f69d6f6646f62c6f5f46f5bc6f5846f54d6,
        0xf5166f4df6f4a86f4716f43a6f4046f3ce6f3986f3626f32c6f2f76f2c26f28d,
        0x6f2586f2236f1ee6f1ba6f1866f1526f11e6f0ea6f0b76f0836f0506f01d6efe,
        0xa6efb86ef856ef536ef216eeef6eebd6ee8b6ee5a6ee286edf76edc66ed956ed,
        0x646ed346ed036ecd36eca36ec736ec436ec136ebe46ebb56eb856eb566eb276e,
        0xaf86eaca6ea9b6ea6d6ea3f6ea116e9e36e9b56e9876e95a6e92d6e8ff6e8d26,
        0xe8a56e8796e84c6e81f6e7f36e7c76e79b6e76f6e7436e7176e6eb6e6c06e695,
        0x6e6696e63e6e6136e5e96e5be6e5936e5696e53f6e5146e4ea6e4c06e4976e46,
        0xd6e4436e41a6e3f16e3c86e39e6e3756e34d6e3246e2fb6e2d36e2ab6e2826e2,
        0x5a6e2326e20a6e1e36e1bb6e1936e16c6e1456e11d6e0f66e0cf6e0a96e0826e,
        0x05b6e0356e00e6dfe86dfc26df9c6df766df506df2a6df046dedf6deb96de946,
        0xde6f6de4a6de256de006dddb6ddb66dd926dd6d6dd496dd256dd006dcdc6dcb8,
        0x6dc946dc716dc4d6dc296dc066dbe36dbbf6db9c6db796db566db336db106dae,
        0xe6dacb6daa96da866da646da426da1f6d9fd6d9dc6d9ba6d9986d9766d9556d9,
        0x336d9126d8f16d8cf6d8ae6d88d6d86c6d84c6d82b6d80a6d7ea6d7c96d7a96d,
        0x7896d7686d7486d7286d7086d6e96d6c96d6a96d68a6d66a6d64b6d62b6d60c6,
        0xd5ed6d5ce6d5af6d5906d5716d5526d5346d5156d4f76d4d86d4ba6d49c6d47e,
        0x6d4606d4426d4246d4066d3e86d3cb6d3ad6d3906d3726d3556d3386d31a6d2f,
        0xd6d2e06d2c36d2a76d28a6d26d6d2506d2346d2176d1fb6d1df6d1c36d1a66d1,
        0x8a6d16e6d1526d1376d11b6d0ff6d0e36d0c86d0ac6d0916d0766d05b6d03f6d,
        0x0246d0096cfee6cfd36cfb96cf9e6cf836cf696cf4e6cf346cf196ceff6cee56,
        0xcecb6ceb16ce976ce7d6ce636ce496ce2f6ce166cdfc6cde36cdc96cdb06cd97,
        0x6cd7d6cd646cd4b6cd326cd196cd006cce86cccf6ccb66cc9e6cc856cc6d6cc5,
        0x46cc3c6cc246cc0b6cbf36cbdb6cbc36cbab6cb936cb7c6cb646cb4c6cb356cb,
        0x1d6cb066caee6cad76cac06caa86ca916ca7a6ca636ca4c6ca356ca1f6ca086c,
        0x9f16c9db6c9c46c9ae6c9976c9816c96a6c9546c93e6c9286c9126c8fc6c8e66,
        0xc8d06c8ba6c8a56c88f6c8796c8646c84e6c8396c8246c80e6c7f96c7e46c7cf,
        0x6c7ba6c7a56c7906c77b6c7666c7516c73d6c7286c7146c6ff6c6eb6c6d66c6c,
        0x26c6ae6c69a6c6856c6716c65d6c6496c6356c6226c60e6c5fa6c5e66c5d36c5,
        0xbf6c5ac6c5986c5856c5726c55f6c54b6c5386c5256c5126c4ff6c4ec6c4d96c,
        0x4c76c4b46c4a16c48f6c47c6c46a6c4576c4456c4326c4206c40e6c3fc6c3ea6,
        0xc3d86c3c66c3b46c3a26c3906c37e6c36d6c35b6c3496c3386c3266c3156c304,
        0x6c2f26c2e16c2d06c2bf6c2ae6c29d6c28c6c27b6c26a6c2596c2486c2386c22,
        0x76c2166c2066c1f56c1e56c1d56c1c46c1b46c1a46c1946c1846c1746c1646c1,
        0x546c1446c1346c1246c1156c1056c0f56c0e66c0d66c0c76c0b76c0a86c0996c,
        0x08a6c07b6c06b6c05c6c04d6c03e6c02f6c0216c0126c0036bff46bfe66bfd76,
        0xbfc96bfba6bfac6bf9d6bf8f6bf816bf736bf656bf566bf486bf3a6bf2c6bf1f,
        0x6bf116bf036bef56bee86beda6becc6bebf6beb16bea46be976be896be7c6be6,
        0xf6be626be556be486be3b6be2e6be216be146be076bdfa6bdee6bde16bdd46bd,
        0xc86bdbb6bdaf6bda36bd966bd8a6bd7e6bd726bd666bd5a6bd4e6bd426bd366b,
        0xd2a6bd1e6bd126bd076bcfb6bcef6bce46bcd86bccd6bcc26bcb66bcab6bca06,
        0xbc956bc896bc7e6bc736bc686bc5d6bc536bc486bc3d6bc326bc286bc1d6bc13,
        0x6bc086bbfe6bbf36bbe96bbdf6bbd46bbca6bbc06bbb66bbac6bba26bb986bb8,
        0xe6bb846bb7a6bb716bb676bb5d6bb546bb4a6bb416bb376bb2e6bb256bb1c6bb,
        0x126bb096bb006baf76baee6bae56badc6bad36bacb6bac26bab96bab06baa86b,
        0xa9f6ba976ba8e6ba866ba7e6ba756ba6d6ba656ba5d6ba556ba4d6ba456ba3d6,
        0xba356ba2d6ba266ba1e6ba166ba0f6ba076ba006b9f86b9f16b9e96b9e26b9db,
        0x6b9d46b9cd6b9c66b9bf6b9b86b9b16b9aa6b9a36b99c6b9966b98f6b9886b98,
        0x26b97b6b9756b96e6b9686b9626b95c6b9556b94f6b9496b9436b93d6b9376b9,
        0x326b92c6b9266b9206b91b6b9156b9106b90a6b9056b8ff6b8fa6b8f56b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cd6b8c86b8c36b8be6b8ba6b8b56b8b16,
        0xb8ac6b8a86b8a46b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8776b8746b8706b86d6b8696b8666b8626b85f6b85c6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 194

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
        checkHeight grid (reachTick 142 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 194 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 194 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 194 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 194 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 194 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 194 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P194
