import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffd74ff574fe874fd574fbd74fa074f7e74f5774f2b74efa74ec374e8,
        0x974e4a74e0674dbd74d7174d2074ccc74c7374c1674bb774b5374aec74a8274a,
        0x15749a574931748bc74843747c87474b746cb7464a745c674541744ba7443174,
        0x3a77431b7428e7420074170740e07404e73fbc73f2973e9573e0073d6b73cd67,
        0x3c4073ba973b1373a7b739e47394d738b57381e73786736ef73657735c073529,
        0x73492733fb73364732ce73238731a27310d7307872fe372f4f72ebb72e2872d9,
        0x572d0272c7172bdf72b4e72abe72a2e7299f7291072882727f472767726db726,
        0x4f725c472539724af724257239d723147228d7220672180720fa7207571ff071,
        0xf6c71ee971e6771de571d6371ce371c6271be371b6471ae671a68719eb7196f7,
        0x18f371878717fd717837170a7169171619715a27152b714b47143e713c971354,
        0x712e07126d711fa7118871116710a57103470fc470f5470ee570e7770e0970d9,
        0xb70d2e70cc270c5670beb70b8070b1670aac70a43709da709727090a708a3708,
        0x3c707d6707707070b706a670641705dd7057a70517704b570452703f17039070,
        0x32f702cf7026f70210701b170152700f470096700396ffdc6ff806ff246fec86,
        0xfe6d6fe136fdb86fd5e6fd056fcac6fc536fbfa6fba26fb4b6faf46fa9d6fa46,
        0x6f9f06f99a6f9456f8f06f89b6f8476f7f36f7a06f74c6f6fa6f6a76f6556f60,
        0x36f5b26f5606f5106f4bf6f46f6f41f6f3d06f3806f3326f2e36f2956f2476f1,
        0xf96f1ac6f15f6f1136f0c66f07a6f02e6efe36ef986ef4d6ef026eeb86ee6e6e,
        0xe246eddb6ed926ed496ed016ecb86ec706ec296ebe16eb9a6eb536eb0c6eac66,
        0xea806ea3a6e9f56e9af6e96a6e9256e8e16e89d6e8596e8156e7d16e78e6e74b,
        0x6e7086e6c66e6836e6416e5ff6e5be6e57c6e53b6e4fa6e4ba6e4796e4396e3f,
        0x96e3b96e37a6e33b6e2fc6e2bd6e27e6e2406e2016e1c46e1866e1486e10b6e0,
        0xce6e0916e0546e0186dfdb6df9f6df636df286deec6deb16de766de3b6de006d,
        0xdc66dd8c6dd526dd186dcde6dca56dc6b6dc326dbf96dbc16db886db506db176,
        0xdadf6daa86da706da396da016d9ca6d9936d95d6d9266d8f06d8ba6d8836d84e,
        0x6d8186d7e26d7ad6d7786d7436d70e6d6d96d6a56d6716d63c6d6086d5d56d5a,
        0x16d56d6d53a6d5076d4d46d4a16d46e6d43c6d4096d3d76d3a56d3736d3416d3,
        0x106d2de6d2ad6d27c6d24b6d21a6d1e96d1b86d1886d1586d1286d0f86d0c86d,
        0x0986d0696d0396d00a6cfdb6cfac6cf7d6cf4e6cf206cef16cec36ce956ce676,
        0xce396ce0b6cddd6cdb06cd836cd556cd286ccfb6cccf6cca26cc756cc496cc1d,
        0x6cbf06cbc46cb996cb6d6cb416cb166caea6cabf6ca946ca696ca3e6ca136c9e,
        0x86c9be6c9936c9696c93f6c9156c8eb6c8c16c8986c86e6c8456c81b6c7f26c7,
        0xc96c7a06c7776c74e6c7266c6fd6c6d56c6ac6c6846c65c6c6346c60c6c5e56c,
        0x5bd6c5966c56e6c5476c5206c4f96c4d26c4ab6c4846c45d6c4376c4106c3ea6,
        0xc3c46c39e6c3786c3526c32c6c3066c2e16c2bb6c2966c2716c24c6c2276c202,
        0x6c1dd6c1b86c1936c16f6c14a6c1266c1026c0de6c0b96c0966c0726c04e6c02,
        0xa6c0076bfe36bfc06bf9d6bf796bf566bf336bf106beee6becb6bea86be866be,
        0x636be416be1f6bdfd6bdda6bdb96bd976bd756bd536bd326bd106bcef6bccd6b,
        0xcac6bc8b6bc6a6bc496bc286bc076bbe76bbc66bba56bb856bb656bb446bb246,
        0xbb046bae46bac46baa46ba856ba656ba456ba266ba066b9e76b9c86b9a96b98a,
        0x6b96b6b94c6b92d6b90e6b8f06b8d16b8b26b8946b8766b8576b8396b81b6b7f,
        0xd6b7df6b7c16b7a46b7866b7686b74b6b72d6b7106b6f36b6d66b6b86b69b6b6,
        0x7e6b6626b6456b6286b60b6b5ef6b5d26b5b66b5996b57d6b5616b5456b5296b,
        0x50d6b4f16b4d56b4b96b49e6b4826b4676b44b6b4306b4146b3f96b3de6b3c36,
        0xb3a86b38d6b3726b3576b33d6b3226b3076b2ed6b2d26b2b86b29e6b2846b269,
        0x6b24f6b2356b21b6b2026b1e86b1ce6b1b46b19b6b1816b1686b14f6b1356b11,
        0xc6b1036b0ea6b0d16b0b86b09f6b0866b06d6b0556b03c6b0246b00b6aff36af,
        0xda6afc26afaa6af926af7a6af626af4a6af326af1a6af026aeeb6aed36aebc6a,
        0xea46ae8d6ae756ae5e6ae476ae306ae196ae026adeb6add46adbd6ada66ad906,
        0xad796ad626ad4c6ad356ad1f6ad096acf36acdc6acc66acb06ac9a6ac846ac6e,
        0x6ac596ac436ac2d6ac186ac026abed6abd76abc26abac6ab976ab826ab6d6ab5,
        0x86ab436ab2e6ab196ab046aaf06aadb6aac66aab26aa9d6aa896aa746aa606aa,
        0x4c6aa386aa246aa0f6a9fb6a9e76a9d46a9c06a9ac6a9986a9856a9716a95e6a,
        0x94a6a9376a9236a9106a8fd6a8ea6a8d66a8c36a8b06a89d6a88b6a8786a8656,
        0xa8526a8406a82d6a81a6a8086a7f66a7e36a7d16a7bf6a7ad6a79a6a7886a776,
        0x6a7646a7526a7416a72f6a71d6a70b6a6fa6a6e86a6d76a6c56a6b46a6a36a69,
        0x16a6806a66f6a65e6a64d6a63c6a62b6a61a6a6096a5f96a5e86a5d76a5c76a5,
        0xb66a5a66a5956a5856a5756a5646a5546a5446a5346a5246a5146a5046a4f46a,
        0x4e46a4d56a4c56a4b56a4a66a4966a4876a4776a4686a4596a4496a43a6a42b6,
        0xa41c6a40d6a3fe6a3ef6a3e06a3d16a3c26a3b46a3a56a3976a3886a37a6a36b,
        0x6a35d6a34e6a3406a3326a3246a3166a3086a2fa6a2ec6a2de6a2d06a2c26a2b,
        0x46a2a76a2996a28c6a27e6a2716a2636a2566a2496a23b6a22e6a2216a2146a2,
        0x076a1fa6a1ed6a1e06a1d36a1c76a1ba6a1ad6a1a16a1946a1886a17b6a16f6a,
        0x1636a1566a14a6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0df6a0d36,
        0xa0c76a0bc6a0b06a0a56a0996a08e6a0836a0786a06c6a0616a0566a04b6a040,
        0x6a0356a02a6a0206a0156a00a69fff69ff569fea69fe069fd569fcb69fc169fb,
        0x669fac69fa269f9869f8e69f8469f7a69f7069f6669f5c69f5269f4969f3f69f,
        0x3569f2c69f2269f1969f1069f0669efd69ef469eeb69ee269ed969ed069ec769,
        0xebe69eb569eac69ea369e9b69e9269e8a69e8169e7969e7069e6869e6069e576,
        0x9e4f69e4769e3f69e3769e2f69e2769e1f69e1769e1069e0869e0069df969df1,
        0x69dea69de269ddb69dd469dcc69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8d69d8769d8069d7969d7369d6c69d6669d6069d5969d5369d4d69d4769d,
        0x4069d3a69d3469d2e69d2969d2369d1d69d1769d1269d0c69d0669d0169cfc69,
        0xcf669cf169cec69ce669ce169cdc69cd769cd269ccd69cc869cc369cbf69cba6,
        0x9cb569cb169cac69ca869ca369c9f69c9b69c9669c9269c8e69c8a69c8669c82,
        0x69c7e69c7a69c7669c7369c6f69c6b69c6869c6469c6169c5e69c5a69c5769c5,
        0x469c5169c4e69c4a69c4869c4569c4269c3f69c3c69c3a69c3769c3469c3269c,
        0x2f69c2d69c2b69c2969c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ff974fef74fdf74fc974faf74f8f74f6a74f4174f1274ede74ea674e6,
        0x974e2874de174d9774d4874cf674c9f74c4574be674b8574b2074ab774a4b749,
        0xdc7496b748f67487f74805747897470b7468a7460874583744fd74475743ec74,
        0x361742d474246741b774128740977400573f7273edf73e4a73db673d2073c8a7,
        0x3bf473b5e73ac773a30739987390173869737d27373a736a37360b73574734dd,
        0x73446733af7331973283731ed73157730c27302d72f9972f0572e7172dde72d4,
        0xb72cb972c2872b9672b0672a76729e672957728c97283b727ad7272172695726,
        0x097257e724f47246a723e172358722d072249721c37213c720b77203271fae71,
        0xf2b71ea871e2571da471d2371ca271c2371ba371b2571aa771a2a719ad719317,
        0x18b57183a717c071747716cd71655715dd71566714ef71479714047138f7131a,
        0x712a771233711c17114f710dd7106c70ffc70f8c70f1c70eae70e4070dd270d6,
        0x570cf870c8c70c2070bb570b4b70ae170a7770a0e709a67093e708d67086f708,
        0x09707a37073d706d8706737060f705ac70548704e67048370422703c07035f70,
        0x2ff7029f7023f701e07018170123700c5700687000b6ffae6ff526fef66fe9b6,
        0xfe406fde56fd8b6fd316fcd86fc7f6fc276fbce6fb776fb1f6fac86fa716fa1b,
        0x6f9c56f9706f91a6f8c66f8716f81d6f7c96f7766f7236f6d06f67e6f62c6f5d,
        0xa6f5896f5386f4e76f4976f4476f3f76f3a86f3596f30a6f2bc6f26e6f2206f1,
        0xd36f1866f1396f0ec6f0a06f0546f0096efbd6ef726ef286eedd6ee936ee496e,
        0xe006edb66ed6e6ed256ecdc6ec946ec4c6ec056ebbe6eb776eb306eae96eaa36,
        0xea5d6ea176e9d26e98d6e9486e9036e8bf6e87b6e8376e7f36e7b06e76c6e729,
        0x6e6e76e6a46e6626e6206e5de6e59d6e55c6e51b6e4da6e4996e4596e4196e3d,
        0x96e39a6e35a6e31b6e2dc6e29d6e25f6e2216e1e26e1a56e1676e12a6e0ec6e0,
        0xaf6e0726e0366dffa6dfbd6df816df466df0a6decf6de946de596de1e6dde36d,
        0xda96dd6f6dd356dcfb6dcc16dc886dc4f6dc166dbdd6dba46db6c6db346dafb6,
        0xdac46da8c6da546da1d6d9e66d9af6d9786d9416d90b6d8d56d89e6d8696d833,
        0x6d7fd6d7c86d7926d75d6d7286d6f46d6bf6d68b6d6576d6226d5ef6d5bb6d58,
        0x76d5546d5206d4ed6d4ba6d4886d4556d4226d3f06d3be6d38c6d35a6d3286d2,
        0xf76d2c56d2946d2636d2326d2016d1d16d1a06d1706d1406d1106d0e06d0b06d,
        0x0806d0516d0216cff26cfc36cf946cf656cf376cf086ceda6ceac6ce7e6ce506,
        0xce226cdf46cdc76cd996cd6c6cd3f6cd126cce56ccb86cc8c6cc5f6cc336cc07,
        0x6cbda6cbae6cb836cb576cb2b6cb006cad56caa96ca7e6ca536ca286c9fe6c9d,
        0x36c9a96c97e6c9546c92a6c9006c8d66c8ac6c8836c8596c8306c8076c7dd6c7,
        0xb46c78b6c7636c73a6c7116c6e96c6c16c6986c6706c6486c6206c5f86c5d16c,
        0x5a96c5826c55a6c5336c50c6c4e56c4be6c4976c4716c44a6c4246c3fd6c3d76,
        0xc3b16c38b6c3656c33f6c3196c2f46c2ce6c2a96c2836c25e6c2396c2146c1ef,
        0x6c1ca6c1a66c1816c15d6c1386c1146c0f06c0cb6c0a76c0846c0606c03c6c01,
        0x86bff56bfd16bfae6bf8b6bf686bf456bf226beff6bedc6beba6be976be746be,
        0x526be306be0e6bdec6bdc96bda86bd866bd646bd426bd216bcff6bcde6bcbd6b,
        0xc9c6bc7a6bc596bc386bc186bbf76bbd66bbb66bb956bb756bb546bb346bb146,
        0xbaf46bad46bab46ba946ba756ba556ba366ba166b9f76b9d76b9b86b9996b97a,
        0x6b95b6b93c6b91e6b8ff6b8e06b8c26b8a36b8856b8676b8486b82a6b80c6b7e,
        0xe6b7d06b7b36b7956b7776b75a6b73c6b71f6b7016b6e46b6c76b6aa6b68d6b6,
        0x706b6536b6366b61a6b5fd6b5e06b5c46b5a86b58b6b56f6b5536b5376b51b6b,
        0x4ff6b4e36b4c76b4ab6b4906b4746b4596b43d6b4226b4076b3ec6b3d06b3b56,
        0xb39a6b3806b3656b34a6b32f6b3156b2fa6b2e06b2c56b2ab6b2916b2776b25c,
        0x6b2426b2286b20f6b1f56b1db6b1c16b1a86b18e6b1756b15b6b1426b1296b10,
        0xf6b0f66b0dd6b0c46b0ab6b0936b07a6b0616b0486b0306b0176afff6afe76af,
        0xce6afb66af9e6af866af6e6af566af3e6af266af0e6aef76aedf6aec76aeb06a,
        0xe986ae816ae6a6ae526ae3b6ae246ae0d6adf66addf6adc86adb26ad9b6ad846,
        0xad6e6ad576ad416ad2a6ad146acfe6ace76acd16acbb6aca56ac8f6ac796ac63,
        0x6ac4e6ac386ac226ac0d6abf76abe26abcc6abb76aba26ab8d6ab786ab626ab4,
        0xd6ab386ab246ab0f6aafa6aae56aad16aabc6aaa76aa936aa7f6aa6a6aa566aa,
        0x426aa2e6aa196aa056a9f16a9de6a9ca6a9b66a9a26a98e6a97b6a9676a9546a,
        0x9406a92d6a91a6a9066a8f36a8e06a8cd6a8ba6a8a76a8946a8816a86e6a85c6,
        0xa8496a8366a8246a8116a7ff6a7ec6a7da6a7c86a7b66a7a36a7916a77f6a76d,
        0x6a75b6a74a6a7386a7266a7146a7036a6f16a6e06a6ce6a6bd6a6ab6a69a6a68,
        0x96a6786a6666a6556a6446a6336a6236a6126a6016a5f06a5e06a5cf6a5be6a5,
        0xae6a59d6a58d6a57d6a56c6a55c6a54c6a53c6a52c6a51c6a50c6a4fc6a4ec6a,
        0x4dc6a4cd6a4bd6a4ad6a49e6a48e6a47f6a4706a4606a4516a4426a4336a4236,
        0xa4146a4056a3f66a3e76a3d96a3ca6a3bb6a3ac6a39e6a38f6a3816a3726a364,
        0x6a3566a3476a3396a32b6a31d6a30f6a3016a2f36a2e56a2d76a2c96a2bb6a2a,
        0xe6a2a06a2926a2856a2776a26a6a25d6a24f6a2426a2356a2286a21b6a20e6a2,
        0x016a1f46a1e76a1da6a1cd6a1c06a1b46a1a76a19b6a18e6a1826a1756a1696a,
        0x15d6a1506a1446a1386a12c6a1206a1146a1086a0fc6a0f06a0e56a0d96a0cd6,
        0xa0c26a0b66a0ab6a09f6a0946a0886a07d6a0726a0676a05c6a0516a0466a03b,
        0x6a0306a0256a01a6a00f6a00569ffa69ff069fe569fdb69fd069fc669fbb69fb,
        0x169fa769f9d69f9369f8969f7f69f7569f6b69f6169f5769f4e69f4469f3a69f,
        0x3169f2769f1e69f1469f0b69f0269ef969eef69ee669edd69ed469ecb69ec269,
        0xeb969eb169ea869e9f69e9669e8e69e8569e7d69e7469e6c69e6469e5b69e536,
        0x9e4b69e4369e3b69e3369e2b69e2369e1b69e1369e0c69e0469dfc69df569ded,
        0x69de669ddf69dd769dd069dc969dc169dba69db369dac69da569d9e69d9869d9,
        0x169d8a69d8369d7d69d7669d7069d6969d6369d5c69d5669d5069d4a69d4469d,
        0x3d69d3769d3169d2c69d2669d2069d1a69d1469d0f69d0969d0469cfe69cf969,
        0xcf369cee69ce969ce469cdf69cda69cd569cd069ccb69cc669cc169cbc69cb86,
        0x9cb369cae69caa69ca569ca169c9d69c9869c9469c9069c8c69c8869c8469c80,
        0x69c7c69c7869c7569c7169c6d69c6a69c6669c6369c5f69c5c69c5969c5569c5,
        0x269c4f69c4c69c4969c4669c4369c4069c3e69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2769c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1469c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 180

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
        checkHeight grid (reachTick 135 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 180 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 180 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 180 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 180 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 180 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 180 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 180 :=
    (Slice.join 138687
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P180
