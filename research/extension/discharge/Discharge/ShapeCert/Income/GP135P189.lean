import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773f8773e2773bc7738777344772f37729477228771b07712b7709a76ff,
        0xf76f5a76eab76df276d3276c6976b9b76ac5769e976909768247673a7664c765,
        0x5c76469763737627b761817608675f8a75e8e75d9075c9475b9675a997599c75,
        0x8a0757a4756a9755af754b7753bf752c9751d4750e074fee74efd74e0e74d207,
        0x4c3574b4a74a627497b74896747b3746d1745f174513744377435d74284741ad,
        0x740d87400573f3373e6373d9573cc873bfd73b3473a6d739a7738e3738207375,
        0xf736a0735e2735267346b733b2732fa732447318f730dc7302b72f7a72ecb72e,
        0x1e72d7172cc772c1d72b7572ace72a2872984728e17283f7279f726ff7266172,
        0x5c4725287248d723f47235b722c47222e72199721057207271fe071f4f71ebf7,
        0x1e3071da271d1571c8971bfe71b7471aeb71a63719db71955718cf7184b717c7,
        0x71744716c271641715c171541714c271444713c77134b712cf71254711da7116,
        0x1710e87107070ff970f8370f0d70e9870e2470db070d3d70ccb70c5970be870b,
        0x7870b0870a9970a2b709bd70950708e3708787080c707a170737706ce7066570,
        0x5fc705947052d704c670460703fa7039570331702cc7026970206701a3701417,
        0x00e07007f7001e6ffbe6ff5f6feff6fea16fe436fde56fd886fd2b6fccf6fc73,
        0x6fc186fbbd6fb626fb086faae6fa556f9fc6f9a46f94c6f8f46f89d6f8466f7f,
        0x06f79a6f7446f6ef6f69b6f6466f5f26f59e6f54b6f4f86f4a66f4546f4026f3,
        0xb06f35f6f30f6f2be6f26e6f21f6f1cf6f1806f1326f0e36f0966f0486effb6e,
        0xfae6ef616ef156eec96ee7d6ee326ede76ed9c6ed516ed076ecbd6ec746ec2b6,
        0xebe26eb996eb516eb096eac16ea796ea326e9eb6e9a56e95e6e9186e8d26e88d,
        0x6e8486e8036e7be6e7796e7356e6f16e6ae6e66a6e6276e5e46e5a16e55f6e51,
        0xd6e4db6e4996e4586e4176e3d66e3956e3556e3156e2d56e2956e2556e2166e1,
        0xd76e1986e15a6e11b6e0dd6e09f6e0626e0246dfe76dfaa6df6d6df316def46d,
        0xeb86de7c6de406de056ddc96dd8e6dd536dd196dcde6dca46dc6a6dc306dbf66,
        0xdbbd6db836db4a6db116dad96daa06da686da306d9f86d9c06d9886d9516d91a,
        0x6d8e36d8ac6d8756d83f6d8086d7d26d79c6d7676d7316d6fc6d6c66d6916d65,
        0xc6d6286d5f36d5bf6d58b6d5576d5236d4ef6d4bb6d4886d4556d4226d3ef6d3,
        0xbc6d38a6d3576d3256d2f36d2c16d28f6d25e6d22c6d1fb6d1ca6d1996d1686d,
        0x1376d1076d0d66d0a66d0766d0466d0166cfe66cfb76cf886cf586cf296cefa6,
        0xcecc6ce9d6ce6e6ce406ce126cde46cdb66cd886cd5a6cd2d6cd006ccd26cca5,
        0x6cc786cc4b6cc1f6cbf26cbc66cb996cb6d6cb416cb156cae96cabe6ca926ca6,
        0x76ca3b6ca106c9e56c9ba6c9906c9656c93a6c9106c8e66c8bc6c8926c8686c8,
        0x3e6c8146c7eb6c7c16c7986c76f6c7466c71d6c6f46c6cb6c6a36c67a6c6526c,
        0x62a6c6016c5d96c5b16c58a6c5626c53a6c5136c4ec6c4c46c49d6c4766c44f6,
        0xc4296c4026c3db6c3b56c38f6c3686c3426c31c6c2f66c2d06c2ab6c2856c260,
        0x6c23a6c2156c1f06c1cb6c1a66c1816c15c6c1376c1136c0ee6c0ca6c0a66c08,
        0x16c05d6c0396c0166bff26bfce6bfab6bf876bf646bf406bf1d6befa6bed76be,
        0xb46be926be6f6be4c6be2a6be076bde56bdc36bda16bd7f6bd5d6bd3b6bd196b,
        0xcf76bcd66bcb46bc936bc726bc516bc2f6bc0e6bbed6bbcd6bbac6bb8b6bb6b6,
        0xbb4a6bb2a6bb096bae96bac96baa96ba896ba696ba496ba2a6ba0a6b9eb6b9cb,
        0x6b9ac6b98c6b96d6b94e6b92f6b9106b8f16b8d36b8b46b8956b8776b8586b83,
        0xa6b81c6b7fe6b7e06b7c26b7a46b7866b7686b74a6b72d6b70f6b6f26b6d46b6,
        0xb76b69a6b67d6b6606b6436b6266b6096b5ec6b5cf6b5b36b5966b57a6b55e6b,
        0x5416b5256b5096b4ed6b4d16b4b56b4996b47e6b4626b4466b42b6b40f6b3f46,
        0xb3d96b3bd6b3a26b3876b36c6b3516b3366b31c6b3016b2e66b2cc6b2b16b297,
        0x6b27d6b2626b2486b22e6b2146b1fa6b1e06b1c66b1ad6b1936b1796b1606b14,
        0x66b12d6b1146b0fa6b0e16b0c86b0af6b0966b07d6b0646b04b6b0336b01a6b0,
        0x016afe96afd16afb86afa06af886af6f6af576af3f6af276af0f6aef86aee06a,
        0xec86aeb16ae996ae826ae6a6ae536ae3c6ae246ae0d6adf66addf6adc86adb16,
        0xad9a6ad846ad6d6ad566ad406ad296ad136acfc6ace66acd06acba6aca36ac8d,
        0x6ac776ac626ac4c6ac366ac206ac0a6abf56abdf6abca6abb46ab9f6ab8a6ab7,
        0x56ab5f6ab4a6ab356ab206ab0b6aaf66aae26aacd6aab86aaa46aa8f6aa7b6aa,
        0x666aa526aa3e6aa296aa156aa016a9ed6a9d96a9c56a9b16a99d6a98a6a9766a,
        0x9626a94f6a93b6a9286a9146a9016a8ee6a8da6a8c76a8b46a8a16a88e6a87b6,
        0xa8686a8566a8436a8306a81e6a80b6a7f96a7e66a7d46a7c16a7af6a79d6a78b,
        0x6a7796a7676a7556a7436a7316a71f6a70d6a6fc6a6ea6a6d86a6c76a6b56a6a,
        0x46a6936a6816a6706a65f6a64e6a63d6a62c6a61b6a60a6a5f96a5e86a5d86a5,
        0xc76a5b66a5a66a5956a5856a5756a5646a5546a5446a5346a5246a5146a5046a,
        0x4f46a4e46a4d46a4c46a4b56a4a56a4956a4866a4766a4676a4586a4486a4396,
        0xa42a6a41b6a40c6a3fd6a3ee6a3df6a3d06a3c16a3b26a3a46a3956a3866a378,
        0x6a3696a35b6a34c6a33e6a3306a3226a3146a3056a2f76a2e96a2dc6a2ce6a2c,
        0x06a2b26a2a46a2976a2896a27c6a26e6a2616a2536a2466a2396a22b6a21e6a2,
        0x116a2046a1f76a1ea6a1dd6a1d06a1c46a1b76a1aa6a19e6a1916a1856a1786a,
        0x16c6a15f6a1536a1476a13b6a12e6a1226a1166a10a6a0fe6a0f36a0e76a0db6,
        0xa0cf6a0c46a0b86a0ad6a0a16a0966a08a6a07f6a0746a0686a05d6a0526a047,
        0x6a03c6a0316a0266a01b6a0116a00669ffb69ff169fe669fdc69fd169fc769fb,
        0xc69fb269fa869f9e69f9469f8969f7f69f7569f6c69f6269f5869f4e69f4469f,
        0x3b69f3169f2869f1e69f1569f0b69f0269ef969eef69ee669edd69ed469ecb69,
        0xec269eb969eb069ea869e9f69e9669e8e69e8569e7d69e7469e6c69e6369e5b6,
        0x9e5369e4b69e4369e3a69e3269e2a69e2369e1b69e1369e0b69e0369dfc69df4,
        0x69ded69de569dde69dd669dcf69dc869dc169dba69db269dab69da469d9e69d9,
        0x769d9069d8969d8269d7c69d7569d6f69d6869d6269d5b69d5569d4f69d4969d,
        0x4269d3c69d3669d3069d2a69d2569d1f69d1969d1369d0e69d0869d0369cfd69,
        0xcf869cf269ced69ce869ce369cdd69cd869cd369cce69cc969cc569cc069cbb6,
        0x9cb669cb269cad69ca969ca469ca069c9c69c9769c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7369c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fc773ed773cf773a1773657731b772c37725e771ec7716d770e27704c76fa,
        0xc76f0276e4e76d9176ccd76c0176b2f76a567697876895767ae766c2765d3764,
        0xe1763ed762f6761fd761037600775f0b75e0e75d1175c1475b1675a1a7591d75,
        0x821757267562c755327543a753437524e751597506674f7574e8574d9774caa7,
        0x4bbf74ad6749ee7490874824747417466174582744a5743c9742f07421874142,
        0x7406e73f9b73eca73dfb73d2e73c6273b9873ad073a097394473881737bf736f,
        0xf7364073583734c87340e733567329f731e9731357308372fd272f2272e7472d,
        0xc772d1c72c7172bc972b2172a7b729d67293272890727ef7274e726b07261272,
        0x576724da72440723a77230f72279721e37214f720bb7202871f9771f0771e777,
        0x1de971d5b71ccf71c4371bb971b2f71aa771a1f71998719127188d7180971785,
        0x71703716817160171581715017148371405713897130d71291712177119d7112,
        0x4710ac7103570fbe70f4870ed270e5e70dea70d7770d0470c9270c2170bb070b,
        0x4070ad170a62709f4709867091a708ad70842707d77076c70702706997063070,
        0x5c870561704fa704937042d703c870363702fe7029b70237701d470172701107,
        0x00af7004e6ffee6ff8e6ff2f6fed06fe726fe146fdb66fd596fcfd6fca16fc45,
        0x6fbea6fb8f6fb356fadb6fa826fa296f9d06f9786f9206f8c96f8726f81b6f7c,
        0x56f76f6f71a6f6c56f6706f61c6f5c86f5756f5226f4cf6f47d6f42b6f3d96f3,
        0x886f3376f2e66f2966f2466f1f76f1a86f1596f10b6f0bc6f06f6f0216efd46e,
        0xf876ef3b6eeef6eea36ee576ee0c6edc16ed766ed2c6ece26ec996ec4f6ec066,
        0xebbd6eb756eb2d6eae56ea9d6ea566ea0f6e9c86e9816e93b6e8f56e8af6e86a,
        0x6e8256e7e06e79c6e7576e7136e6cf6e68c6e6486e6056e5c36e5806e53e6e4f,
        0xc6e4ba6e4796e4376e3f66e3b56e3756e3356e2f46e2b56e2756e2366e1f76e1,
        0xb86e1796e13a6e0fc6e0be6e0806e0436e0056dfc86df8b6df4f6df126ded66d,
        0xe9a6de5e6de226dde76ddac6dd716dd366dcfb6dcc16dc876dc4d6dc136dbd96,
        0xdba06db676db2e6daf56dabc6da846da4c6da146d9dc6d9a46d96d6d9356d8fe,
        0x6d8c76d8916d85a6d8246d7ed6d7b76d7816d74c6d7166d6e16d6ac6d6776d64,
        0x26d60d6d5d96d5a56d5716d53d6d5096d4d56d4a26d46e6d43b6d4086d3d66d3,
        0xa36d3706d33e6d30c6d2da6d2a86d2766d2456d2136d1e26d1b16d1806d14f6d,
        0x11f6d0ee6d0be6d08e6d05e6d02e6cffe6cfcf6cf9f6cf706cf416cf126cee36,
        0xceb46ce866ce576ce296cdfb6cdcd6cd9f6cd716cd446cd166cce96ccbc6cc8f,
        0x6cc626cc356cc086cbdc6cbaf6cb836cb576cb2b6caff6cad36caa86ca7c6ca5,
        0x16ca266c9fb6c9d06c9a56c97a6c9506c9256c8fb6c8d16c8a76c87d6c8536c8,
        0x296c7ff6c7d66c7ad6c7836c75a6c7316c7086c6e06c6b76c68e6c6666c63e6c,
        0x6156c5ed6c5c56c59e6c5766c54e6c5276c4ff6c4d86c4b16c48a6c4636c43c6,
        0xc4156c3ef6c3c86c3a26c37b6c3556c32f6c3096c2e36c2be6c2986c2726c24d,
        0x6c2286c2026c1dd6c1b86c1936c16e6c14a6c1256c1016c0dc6c0b86c0946c06,
        0xf6c04b6c0286c0046bfe06bfbc6bf996bf756bf526bf2f6bf0c6bee96bec66be,
        0xa36be806be5e6be3b6be196bdf66bdd46bdb26bd906bd6e6bd4c6bd2a6bd086b,
        0xce76bcc56bca46bc826bc616bc406bc1f6bbfe6bbdd6bbbc6bb9c6bb7b6bb5a6,
        0xbb3a6bb1a6baf96bad96bab96ba996ba796ba596ba3a6ba1a6b9fa6b9db6b9bb,
        0x6b99c6b97d6b95e6b93f6b9206b9016b8e26b8c36b8a56b8866b8686b8496b82,
        0xb6b80d6b7ef6b7d16b7b36b7956b7776b7596b73b6b71e6b7006b6e36b6c66b6,
        0xa86b68b6b66e6b6516b6346b6176b5fa6b5de6b5c16b5a56b5886b56c6b54f6b,
        0x5336b5176b4fb6b4df6b4c36b4a76b48b6b4706b4546b4396b41d6b4026b3e66,
        0xb3cb6b3b06b3956b37a6b35f6b3446b3296b30e6b2f46b2d96b2bf6b2a46b28a,
        0x6b26f6b2556b23b6b2216b2076b1ed6b1d36b1b96b1a06b1866b16c6b1536b13,
        0xa6b1206b1076b0ee6b0d46b0bb6b0a26b0896b0716b0586b03f6b0266b00e6af,
        0xf56afdd6afc46afac6af946af7c6af636af4b6af336af1b6af046aeec6aed46a,
        0xebc6aea56ae8d6ae766ae5e6ae476ae306ae196ae026adeb6add46adbd6ada66,
        0xad8f6ad786ad626ad4b6ad346ad1e6ad086acf16acdb6acc56acaf6ac986ac82,
        0x6ac6c6ac576ac416ac2b6ac156ac006abea6abd56abbf6abaa6ab946ab7f6ab6,
        0xa6ab556ab406ab2b6ab166ab016aaec6aad76aac36aaae6aa996aa856aa706aa,
        0x5c6aa486aa336aa1f6aa0b6a9f76a9e36a9cf6a9bb6a9a76a9936a9806a96c6a,
        0x9586a9456a9316a91e6a90b6a8f76a8e46a8d16a8be6a8ab6a8986a8856a8726,
        0xa85f6a84c6a83a6a8276a8146a8026a7ef6a7dd6a7cb6a7b86a7a66a7946a782,
        0x6a7706a75e6a74c6a73a6a7286a7166a7046a6f36a6e16a6d06a6be6a6ad6a69,
        0xb6a68a6a6796a6686a6566a6456a6346a6236a6126a6026a5f16a5e06a5cf6a5,
        0xbf6a5ae6a59e6a58d6a57d6a56c6a55c6a54c6a53c6a52c6a51c6a50c6a4fc6a,
        0x4ec6a4dc6a4cc6a4bc6a4ad6a49d6a48e6a47e6a46f6a45f6a4506a4416a4316,
        0xa4226a4136a4046a3f56a3e66a3d76a3c86a3ba6a3ab6a39c6a38e6a37f6a371,
        0x6a3626a3546a3456a3376a3296a31b6a30d6a2fe6a2f06a2e26a2d56a2c76a2b,
        0x96a2ab6a29e6a2906a2826a2756a2676a25a6a24d6a23f6a2326a2256a2186a2,
        0x0b6a1fe6a1f16a1e46a1d76a1ca6a1bd6a1b16a1a46a1976a18b6a17e6a1726a,
        0x1656a1596a14d6a1416a1356a1286a11c6a1106a1046a0f96a0ed6a0e16a0d56,
        0xa0ca6a0be6a0b26a0a76a09b6a0906a0856a0796a06e6a0636a0586a04d6a042,
        0x6a0376a02c6a0216a0166a00b6a00169ff669feb69fe169fd669fcc69fc269fb,
        0x769fad69fa369f9969f8e69f8469f7a69f7069f6769f5d69f5369f4969f4069f,
        0x3669f2c69f2369f1969f1069f0769efd69ef469eeb69ee269ed969ed069ec769,
        0xebe69eb569eac69ea369e9b69e9269e8969e8169e7869e7069e6869e5f69e576,
        0x9e4f69e4769e3f69e3669e2e69e2769e1f69e1769e0f69e0769e0069df869df0,
        0x69de969de269dda69dd369dcc69dc469dbd69db669daf69da869da169d9a69d9,
        0x369d8c69d8669d7f69d7869d7269d6b69d6569d5f69d5869d5269d4c69d4669d,
        0x3f69d3969d3369d2d69d2769d2269d1c69d1669d1069d0b69d0569d0069cfa69,
        0xcf569cf069cea69ce569ce069cdb69cd669cd169ccc69cc769cc269cbd69cb96,
        0x9cb469cb069cab69ca769ca269c9e69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7269c6e69c6a69c6769c6369c6069c5c69c5969c5669c5,
        0x369c5069c4c69c4969c4769c4469c4169c3e69c3b69c3969c3669c3369c3169c,
        0x2f69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 189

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
        checkHeight grid (reachTick 135 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 189 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 189 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 189 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 189 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 189 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 189 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P189
