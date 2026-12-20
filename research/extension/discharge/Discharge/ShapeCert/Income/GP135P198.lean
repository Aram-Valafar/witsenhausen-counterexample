import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797e9797a6797377969d795dc794f9793f1792ce7918f7903878ecd78d5,
        0x278bc978a3478894786f0785467839a781ec7803c77e8e77ce277b377798f777,
        0xeb7764c774b0773197718676ff876e7076cee76b70769f87688476716765ae76,
        0x44a762ec761937603f75eef75da575c5f75b1e759e2758aa75776756477551c7,
        0x53f5752d2751b37509874f8074e6d74d5d74c5074b4774a427493f7484074744,
        0x7464b745557446274373742857419b740b373fce73eec73e0c73d2f73c5473b7,
        0xb73aa5739d1738ff738307376373697735ce73507734427337f732be731ff731,
        0x417308672fcc72f1472e5e72da972cf672c4572b9572ae772a3a7298f728e672,
        0x83d72797726f17264e725ab7250a7246a723cc7232f72293721f87215f720c77,
        0x203071f9a71f0571e7271ddf71d4e71cbe71c2f71ba171b1471a88719fd71973,
        0x718ea71862717db71755716d07164b715c871546714c471444713c471345712c,
        0x77124a711cd71152710d77105d70fe470f6b70ef370e7c70e0670d9170d1c70c,
        0xa870c3570bc270b5070adf70a6e709fe7098f70921708b370845707d97076d70,
        0x701706977062c705c37055a704f17048a70422703bc70355702f07028b702267,
        0x01c27015f700fc7009a700386ffd76ff766ff156feb66fe566fdf76fd996fd3b,
        0x6fcde6fc816fc246fbc86fb6d6fb126fab76fa5d6fa036f9aa6f9516f8f96f8a,
        0x16f8496f7f26f79b6f7456f6ef6f6996f6446f5ef6f59b6f5476f4f36f4a06f4,
        0x4d6f3fb6f3a96f3576f3066f2b56f2646f2146f1c46f1746f1256f0d66f0886f,
        0x0396efec6ef9e6ef516ef046eeb86ee6b6ee206edd46ed896ed3e6ecf36eca96,
        0xec5f6ec156ebcc6eb836eb3a6eaf26eaaa6ea626ea1a6e9d36e98c6e9456e8ff,
        0x6e8b96e8736e82d6e7e86e7a36e75e6e7196e6d56e6916e64e6e60a6e5c76e58,
        0x46e5416e4ff6e4bd6e47b6e4396e3f86e3b76e3766e3356e2f56e2b46e2746e2,
        0x356e1f56e1b66e1776e1386e0fa6e0bb6e07d6e03f6e0026dfc46df876df4a6d,
        0xf0d6ded16de946de586de1c6dde16dda56dd6a6dd2f6dcf46dcb96dc7f6dc456,
        0xdc0b6dbd16db976db5e6db246daeb6dab36da7a6da416da096d9d16d9996d962,
        0x6d92a6d8f36d8bc6d8856d84e6d8176d7e16d7ab6d7756d73f6d7096d6d46d69,
        0xe6d6696d6346d5ff6d5cb6d5966d5626d52e6d4fa6d4c66d4936d45f6d42c6d3,
        0xf96d3c66d3936d3606d32e6d2fc6d2c96d2976d2666d2346d2026d1d16d1a06d,
        0x16f6d13e6d10d6d0dd6d0ac6d07c6d04c6d01c6cfec6cfbc6cf8d6cf5d6cf2e6,
        0xceff6ced06cea16ce736ce446ce166cde76cdb96cd8b6cd5e6cd306cd026ccd5,
        0x6cca86cc7b6cc4e6cc216cbf46cbc76cb9b6cb6f6cb426cb166caea6cabf6ca9,
        0x36ca676ca3c6ca116c9e66c9ba6c9906c9656c93a6c9106c8e56c8bb6c8916c8,
        0x676c83d6c8136c7e96c7c06c7966c76d6c7446c71b6c6f26c6c96c6a06c6786c,
        0x64f6c6276c5ff6c5d76c5af6c5876c55f6c5376c5106c4e86c4c16c49a6c4736,
        0xc44c6c4256c3fe6c3d76c3b16c38a6c3646c33e6c3186c2f26c2cc6c2a66c280,
        0x6c25b6c2356c2106c1eb6c1c56c1a06c17b6c1576c1326c10d6c0e96c0c46c0a,
        0x06c07c6c0586c0346c0106bfec6bfc86bfa46bf816bf5d6bf3a6bf176bef46be,
        0xd16beae6be8b6be686be456be236be006bdde6bdbc6bd9a6bd776bd556bd346b,
        0xd126bcf06bcce6bcad6bc8b6bc6a6bc496bc286bc076bbe66bbc56bba46bb836,
        0xbb636bb426bb226bb016bae16bac16baa16ba816ba616ba416ba216ba016b9e2,
        0x6b9c26b9a36b9846b9646b9456b9266b9076b8e86b8ca6b8ab6b88c6b86e6b84,
        0xf6b8316b8136b7f46b7d66b7b86b79a6b77c6b75e6b7416b7236b7066b6e86b6,
        0xcb6b6ad6b6906b6736b6566b6396b61c6b5ff6b5e26b5c66b5a96b58c6b5706b,
        0x5546b5376b51b6b4ff6b4e36b4c76b4ab6b48f6b4736b4586b43c6b4206b4056,
        0xb3ea6b3ce6b3b36b3986b37d6b3626b3476b32c6b3116b2f66b2dc6b2c16b2a7,
        0x6b28c6b2726b2586b23e6b2236b2096b1ef6b1d56b1bc6b1a26b1886b16e6b15,
        0x56b13b6b1226b1096b0ef6b0d66b0bd6b0a46b08b6b0726b0596b0406b0286b0,
        0x0f6aff66afde6afc56afad6af956af7d6af646af4c6af346af1c6af046aeed6a,
        0xed56aebd6aea56ae8e6ae766ae5f6ae486ae306ae196ae026adeb6add46adbd6,
        0xada66ad8f6ad786ad626ad4b6ad346ad1e6ad076acf16acdb6acc56acae6ac98,
        0x6ac826ac6c6ac566ac406ac2b6ac156abff6abea6abd46abbf6aba96ab946ab7,
        0xe6ab696ab546ab3f6ab2a6ab156ab006aaeb6aad66aac26aaad6aa986aa846aa,
        0x6f6aa5b6aa476aa326aa1e6aa0a6a9f66a9e26a9ce6a9ba6a9a66a9926a97e6a,
        0x96b6a9576a9436a9306a91c6a9096a8f66a8e36a8cf6a8bc6a8a96a8966a8836,
        0xa8706a85d6a84b6a8386a8256a8136a8006a7ed6a7db6a7c96a7b66a7a46a792,
        0x6a7806a76e6a75c6a74a6a7386a7266a7146a7026a6f16a6df6a6cd6a6bc6a6a,
        0xb6a6996a6886a6776a6656a6546a6436a6326a6216a6106a5ff6a5ee6a5de6a5,
        0xcd6a5bc6a5ac6a59b6a58b6a57a6a56a6a55a6a5496a5396a5296a5196a5096a,
        0x4f96a4e96a4d96a4c96a4ba6a4aa6a49a6a48b6a47b6a46c6a45c6a44d6a43e6,
        0xa42f6a41f6a4106a4016a3f26a3e36a3d46a3c66a3b76a3a86a3996a38b6a37c,
        0x6a36e6a35f6a3516a3426a3346a3266a3186a30a6a2fc6a2ed6a2e06a2d26a2c,
        0x46a2b66a2a86a29b6a28d6a27f6a2726a2646a2576a24a6a23c6a22f6a2226a2,
        0x156a2086a1fb6a1ee6a1e16a1d46a1c76a1ba6a1ad6a1a16a1946a1886a17b6a,
        0x16f6a1626a1566a14a6a13e6a1316a1256a1196a10d6a1016a0f56a0ea6a0de6,
        0xa0d26a0c66a0bb6a0af6a0a46a0986a08d6a0826a0766a06b6a0606a0556a04a,
        0x6a03f6a0346a0296a01e6a0136a00869ffe69ff369fe869fde69fd369fc969fb,
        0xe69fb469faa69fa069f9669f8b69f8169f7769f6d69f6469f5a69f5069f4669f,
        0x3d69f3369f2969f2069f1669f0d69f0469efa69ef169ee869edf69ed669ecd69,
        0xec469ebb69eb269ea969ea069e9869e8f69e8769e7e69e7669e6d69e6569e5c6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0c69e0569dfd69df5,
        0x69dee69de669ddf69dd769dd069dc969dc269dbb69db369dac69da569d9e69d9,
        0x869d9169d8a69d8369d7d69d7669d6f69d6969d6269d5c69d5669d5069d4969d,
        0x4369d3d69d3769d3169d2b69d2569d1f69d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbb6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797f5797c87976e796e97963c7956a794747935e7922d790e278f8078e0d78c8,
        0xb78afc78961787c0786187846d782c07811177f6277db577c0a77a61778bb777,
        0x197757b773e27724d770bd76f3276dad76c2d76ab27693c767cb76660764fa76,
        0x39a7623e760e775f9575e4975d0175bbd75a7e759447580f756dd755b0754877,
        0x536275241751247500b74ef674de474cd574bcb74ac3749c0748bf747c1746c7,
        0x745d0744db743ea742fb7420f741267404073f5c73e7b73d9d73cc073be773b0,
        0xf73a3a7396873897737c9736fd736327356a734a4733e07331e7325e731a0730,
        0xe37302872f7072eb872e0372d4f72c9d72bec72b3d72a90729e47293a7289172,
        0x7ea727447269f725fc7255a724ba7241b7237d722e072245721ab721127207b7,
        0x1fe471f4f71ebb71e2871d9671d0671c7671be771b5a71acd71a42719b87192e,
        0x718a67181e71798717127168d7160a7158771505714847140471384713067128,
        0x87120b7118f711147109a7102070fa770f2f70eb870e4170dcb70d5670ce270c,
        0x6e70bfb70b8970b1770aa670a36709c770958708ea7087c7080f707a37073770,
        0x6cc70661705f77058e70525704bd70456703ef7038870322702bd70258701f47,
        0x01917012d700cb70069700076ffa66ff456fee56fe866fe276fdc86fd6a6fd0c,
        0x6fcaf6fc536fbf66fb9b6fb3f6fae46fa8a6fa306f9d76f97d6f9256f8cc6f87,
        0x56f81d6f7c66f7706f71a6f6c46f66e6f6196f5c56f5716f51d6f4ca6f4776f4,
        0x246f3d26f3806f32e6f2dd6f28c6f23c6f1ec6f19c6f14d6f0fe6f0af6f0606f,
        0x0126efc56ef776ef2a6eede6ee916ee456edfa6edae6ed636ed196ecce6ec846,
        0xec3a6ebf16eba76eb5f6eb166eace6ea866ea3e6e9f76e9af6e9686e9226e8dc,
        0x6e8966e8506e80a6e7c56e7806e73c6e6f76e6b36e66f6e62c6e5e86e5a56e56,
        0x36e5206e4de6e49c6e45a6e4186e3d76e3966e3556e3156e2d46e2946e2546e2,
        0x156e1d56e1966e1576e1196e0da6e09c6e05e6e0206dfe36dfa56df686df2c6d,
        0xeef6deb26de766de3a6ddfe6ddc36dd876dd4c6dd116dcd76dc9c6dc626dc286,
        0xdbee6dbb46db7a6db416db086dacf6da966da5e6da256d9ed6d9b56d97d6d946,
        0x6d90e6d8d76d8a06d8696d8336d7fc6d7c66d7906d75a6d7246d6ee6d6b96d68,
        0x46d64f6d61a6d5e56d5b06d57c6d5486d5146d4e06d4ac6d4796d4456d4126d3,
        0xdf6d3ac6d37a6d3476d3156d2e26d2b06d27e6d24d6d21b6d1ea6d1b86d1876d,
        0x1566d1266d0f56d0c46d0946d0646d0346d0046cfd46cfa46cf756cf466cf176,
        0xcee86ceb96ce8a6ce5b6ce2d6cdff6cdd06cda26cd746cd476cd196ccec6ccbe,
        0x6cc916cc646cc376cc0a6cbde6cbb16cb856cb586cb2c6cb006cad46caa96ca7,
        0xd6ca526ca266c9fb6c9d06c9a56c97a6c94f6c9256c8fa6c8d06c8a66c87c6c8,
        0x526c8286c7fe6c7d56c7ab6c7826c7596c72f6c7066c6de6c6b56c68c6c6646c,
        0x63b6c6136c5eb6c5c36c59b6c5736c54b6c5246c4fc6c4d56c4ad6c4866c45f6,
        0xc4386c4116c3eb6c3c46c39e6c3776c3516c32b6c3056c2df6c2b96c2936c26e,
        0x6c2486c2236c1fd6c1d86c1b36c18e6c1696c1446c1206c0fb6c0d66c0b26c08,
        0xe6c06a6c0466c0226bffe6bfda6bfb66bf936bf6f6bf4c6bf286bf056bee26be,
        0xbf6be9c6be796be576be346be126bdef6bdcd6bdab6bd886bd666bd446bd236b,
        0xd016bcdf6bcbe6bc9c6bc7b6bc596bc386bc176bbf66bbd56bbb46bb936bb736,
        0xbb526bb326bb116baf16bad16bab16ba916ba716ba516ba316ba116b9f26b9d2,
        0x6b9b36b9936b9746b9556b9366b9176b8f86b8d96b8ba6b89c6b87d6b85e6b84,
        0x06b8226b8036b7e56b7c76b7a96b78b6b76d6b7506b7326b7146b6f76b6d96b6,
        0xbc6b69f6b6816b6646b6476b62a6b60d6b5f16b5d46b5b76b59b6b57e6b5626b,
        0x5456b5296b50d6b4f16b4d56b4b96b49d6b4816b4656b44a6b42e6b4136b3f76,
        0xb3dc6b3c16b3a56b38a6b36f6b3546b3396b31f6b3046b2e96b2cf6b2b46b29a,
        0x6b27f6b2656b24b6b2306b2166b1fc6b1e26b1c86b1af6b1956b17b6b1626b14,
        0x86b12f6b1156b0fc6b0e36b0ca6b0b06b0976b07e6b0666b04d6b0346b01b6b0,
        0x036afea6afd26afb96afa16af896af706af586af406af286af106aef86aee16a,
        0xec96aeb16ae9a6ae826ae6b6ae536ae3c6ae256ae0e6adf66addf6adc86adb16,
        0xad9b6ad846ad6d6ad566ad406ad296ad136acfc6ace66acd06acb96aca36ac8d,
        0x6ac776ac616ac4b6ac356ac206ac0a6abf46abdf6abc96abb46ab9e6ab896ab7,
        0x46ab5f6ab4a6ab346ab1f6ab0a6aaf66aae16aacc6aab76aaa36aa8e6aa7a6aa,
        0x656aa516aa3c6aa286aa146aa006a9ec6a9d86a9c46a9b06a99c6a9886a9746a,
        0x9616a94d6a93a6a9266a9136a8ff6a8ec6a8d96a8c66a8b36a8a06a88d6a87a6,
        0xa8676a8546a8416a82e6a81c6a8096a7f76a7e46a7d26a7bf6a7ad6a79b6a789,
        0x6a7776a7656a7536a7416a72f6a71d6a70b6a6fa6a6e86a6d66a6c56a6b36a6a,
        0x26a6906a67f6a66e6a65d6a64c6a63b6a62a6a6196a6086a5f76a5e66a5d56a5,
        0xc56a5b46a5a36a5936a5836a5726a5626a5526a5416a5316a5216a5116a5016a,
        0x4f16a4e16a4d16a4c26a4b26a4a26a4936a4836a4746a4646a4556a4466a4366,
        0xa4276a4186a4096a3fa6a3eb6a3dc6a3cd6a3be6a3af6a3a16a3926a3836a375,
        0x6a3666a3586a34a6a33b6a32d6a31f6a3116a3036a2f46a2e76a2d96a2cb6a2b,
        0xd6a2af6a2a16a2946a2866a2796a26b6a25e6a2506a2436a2366a2286a21b6a2,
        0x0e6a2016a1f46a1e76a1da6a1cd6a1c16a1b46a1a76a19b6a18e6a1816a1756a,
        0x1696a15c6a1506a1446a1386a12b6a11f6a1136a1076a0fb6a0f06a0e46a0d86,
        0xa0cc6a0c16a0b56a0a96a09e6a0936a0876a07c6a0716a0656a05a6a04f6a044,
        0x6a0396a02e6a0236a0186a00e6a00369ff869fee69fe369fd969fce69fc469fb,
        0x969faf69fa569f9b69f9069f8669f7c69f7269f6869f5f69f5569f4b69f4169f,
        0x3869f2e69f2569f1b69f1269f0869eff69ef669eed69ee369eda69ed169ec869,
        0xebf69eb669eae69ea569e9c69e9369e8b69e8269e7a69e7169e6969e6169e586,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0869e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8d69d8769d8069d7969d7369d6c69d6669d5f69d5969d5369d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1c69d1769d1169d0b69d0669d0069cfb69,
        0xcf669cf069ceb69ce669ce069cdb69cd669cd169ccc69cc769cc369cbe69cb96,
        0x9cb469cb069cab69ca769ca269c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6369c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 198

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
        checkHeight grid (reachTick 135 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 198 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 198 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 198 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 198 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 198 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 198 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P198
