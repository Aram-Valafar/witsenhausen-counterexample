import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ff976fe576fc376f9476f5876f1176ebc76e5c76df076d7976cf776c6,
        0xb76bd676b3876a91769e37692d76871767ae766e576617765447646d76392762,
        0xb3761d2760ee7600775f1e75e3475d4875c5b75b6d75a8075990758a1757b275,
        0x6c3755d5754e6753f87530b7521f751347504974f6074e7874d9174cab74bc67,
        0x4ae374a0274921748427476574689745af744d6743fe743297425574182740b1,
        0x73fe273f1473e4773d7d73cb373bec73b2673a617399e738dd7381d7375e736a,
        0x1735e67352c73473733bc73306732527319f730ed7303d72f8f72ee172e3572d,
        0x8a72ce172c3872b9172aec72a47729a47290272861727c27272372686725ea72,
        0x54e724b57241c72384722ed72258721c3721307209d7200c71f7c71eec71e5e7,
        0x1dd071d4471cb871c2e71ba471b1b71a9371a0c71986719017187d717f971777,
        0x716f571674715f471575714f671478713fb7137f71304712897120f711967111,
        0xd710a67102f70fb870f4370ece70e5a70de670d7370d0170c8f70c1e70bae70b,
        0x3f70ad070a61709f3709867091a708ae70843707d87076e707047069b7063370,
        0x5cb70563704fd7049670431703cb70367703037029f7023c701d970177701167,
        0x00b5700546fff46ff946ff356fed76fe786fe1b6fdbd6fd616fd046fca86fc4d,
        0x6fbf26fb976fb3d6fae36fa8a6fa316f9d96f9806f9296f8d26f87b6f8246f7c,
        0xe6f7796f7236f6ce6f67a6f6266f5d26f57f6f52c6f4d96f4876f4356f3e46f3,
        0x936f3426f2f16f2a16f2516f2026f1b36f1646f1166f0c86f07a6f02d6efe06e,
        0xf936ef466eefa6eeaf6ee636ee186edcd6ed836ed386ecee6eca56ec5b6ec126,
        0xebca6eb816eb396eaf16eaaa6ea626ea1b6e9d46e98e6e9486e9026e8bc6e877,
        0x6e8326e7ed6e7a86e7646e7206e6dc6e6996e6566e6136e5d06e58d6e54b6e50,
        0x96e4c76e4866e4456e4046e3c36e3826e3426e3026e2c26e2836e2436e2046e1,
        0xc56e1866e1486e10a6e0cc6e08e6e0506e0136dfd66df996df5c6df206dee46d,
        0xea86de6c6de306ddf56ddba6dd7f6dd446dd096dccf6dc956dc5b6dc216dbe76,
        0xdbae6db756db3c6db036daca6da926da596da216d9ea6d9b26d97a6d9436d90c,
        0x6d8d56d89e6d8686d8316d7fb6d7c56d78f6d75a6d7246d6ef6d6ba6d6856d65,
        0x06d61b6d5e76d5b26d57e6d54a6d5176d4e36d4af6d47c6d4496d4166d3e36d3,
        0xb16d37e6d34c6d31a6d2e86d2b66d2846d2526d2216d1f06d1bf6d18e6d15d6d,
        0x12c6d0fc6d0cc6d09b6d06b6d03c6d00c6cfdc6cfad6cf7d6cf4e6cf1f6cef06,
        0xcec26ce936ce656ce366ce086cdda6cdac6cd7f6cd516cd246ccf66ccc96cc9c,
        0x6cc6f6cc426cc166cbe96cbbd6cb906cb646cb386cb0c6cae16cab56ca8a6ca5,
        0xe6ca336ca086c9dd6c9b26c9876c95d6c9326c9086c8de6c8b46c88a6c8606c8,
        0x366c80c6c7e36c7ba6c7906c7676c73e6c7156c6ec6c6c46c69b6c6736c64a6c,
        0x6226c5fa6c5d26c5aa6c5836c55b6c5336c50c6c4e56c4bd6c4966c46f6c4496,
        0xc4226c3fb6c3d56c3ae6c3886c3626c33c6c3166c2f06c2ca6c2a46c27f6c259,
        0x6c2346c20f6c1e96c1c46c1a06c17b6c1566c1316c10d6c0e86c0c46c0a06c07,
        0xc6c0586c0346c0106bfec6bfc86bfa56bf826bf5e6bf3b6bf186bef56bed26be,
        0xaf6be8c6be696be476be246be026bde06bdbe6bd9c6bd796bd586bd366bd146b,
        0xcf26bcd16bcaf6bc8e6bc6d6bc4c6bc2b6bc0a6bbe96bbc86bba76bb866bb666,
        0xbb456bb256bb056bae56bac46baa46ba856ba656ba456ba256ba066b9e66b9c7,
        0x6b9a76b9886b9696b94a6b92b6b90c6b8ed6b8ce6b8b06b8916b8736b8546b83,
        0x66b8186b7fa6b7dc6b7be6b7a06b7826b7646b7466b7296b70b6b6ee6b6d06b6,
        0xb36b6966b6796b65c6b63f6b6226b6056b5e86b5cc6b5af6b5936b5766b55a6b,
        0x53e6b5226b5066b4e96b4ce6b4b26b4966b47a6b45e6b4436b4276b40c6b3f16,
        0xb3d56b3ba6b39f6b3846b3696b34e6b3336b3196b2fe6b2e36b2c96b2ae6b294,
        0x6b27a6b25f6b2456b22b6b2116b1f76b1dd6b1c36b1aa6b1906b1766b15d6b14,
        0x36b12a6b1116b0f76b0de6b0c56b0ac6b0936b07a6b0616b0496b0306b0176af,
        0xff6afe66afce6afb66af9d6af856af6d6af556af3d6af256af0d6aef56aedd6a,
        0xec66aeae6ae976ae7f6ae686ae506ae396ae226ae0b6adf46addd6adc66adaf6,
        0xad986ad816ad6b6ad546ad3d6ad276ad116acfa6ace46acce6acb86aca16ac8b,
        0x6ac756ac5f6ac4a6ac346ac1e6ac086abf36abdd6abc86abb26ab9d6ab886ab7,
        0x36ab5d6ab486ab336ab1e6ab096aaf56aae06aacb6aab66aaa26aa8d6aa796aa,
        0x646aa506aa3c6aa286aa136a9ff6a9eb6a9d76a9c36a9af6a99c6a9886a9746a,
        0x9616a94d6a93a6a9266a9136a8ff6a8ec6a8d96a8c66a8b36a8a06a88d6a87a6,
        0xa8676a8546a8416a82f6a81c6a80a6a7f76a7e56a7d26a7c06a7ae6a79c6a789,
        0x6a7776a7656a7536a7416a7306a71e6a70c6a6fa6a6e96a6d76a6c66a6b46a6a,
        0x36a6916a6806a66f6a65e6a64d6a63c6a62b6a61a6a6096a5f86a5e76a5d76a5,
        0xc66a5b56a5a56a5946a5846a5746a5636a5536a5436a5336a5236a5136a5036a,
        0x4f36a4e36a4d36a4c36a4b46a4a46a4946a4856a4756a4666a4576a4476a4386,
        0xa4296a41a6a40b6a3fc6a3ed6a3de6a3cf6a3c06a3b16a3a36a3946a3856a377,
        0x6a3686a35a6a34c6a33d6a32f6a3216a3136a3056a2f76a2e96a2db6a2cd6a2b,
        0xf6a2b16a2a46a2966a2886a27b6a26d6a2606a2536a2456a2386a22b6a21e6a2,
        0x106a2036a1f66a1e96a1dd6a1d06a1c36a1b66a1aa6a19d6a1906a1846a1776a,
        0x16b6a15f6a1526a1466a13a6a12e6a1226a1166a10a6a0fe6a0f26a0e66a0db6,
        0xa0cf6a0c36a0b86a0ac6a0a16a0956a08a6a07e6a0736a0686a05d6a0526a047,
        0x6a03c6a0316a0266a01b6a0106a00669ffb69ff069fe669fdb69fd169fc669fb,
        0xc69fb269fa769f9d69f9369f8969f7f69f7569f6b69f6169f5769f4e69f4469f,
        0x3a69f3169f2769f1e69f1469f0b69f0269ef869eef69ee669edd69ed469ecb69,
        0xec269eb969eb069ea769e9f69e9669e8d69e8569e7c69e7469e6b69e6369e5b6,
        0x9e5369e4a69e4269e3a69e3269e2a69e2269e1a69e1369e0b69e0369dfc69df4,
        0x69ded69de569dde69dd669dcf69dc869dc169db969db269dab69da469d9d69d9,
        0x769d9069d8969d8269d7c69d7569d6e69d6869d6269d5b69d5569d4f69d4869d,
        0x4269d3c69d3669d3069d2a69d2469d1f69d1969d1369d0e69d0869d0269cfd69,
        0xcf869cf269ced69ce869ce269cdd69cd869cd369cce69cc969cc569cc069cbb6,
        0x9cb669cb269cad69ca969ca469ca069c9c69c9769c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7369c7069c6c69c6869c6569c6169c5e69c5b69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffd76fef76fd476fac76f7676f3576ee676e8b76e2576db476d3776cb176c2,
        0x176b8776ae476a3a76987768ce7680f767497667d765ad764d8763ff76322762,
        0x427615f7607a75f9275ea875dbd75cd175be475af675a0775918758297573a75,
        0x64b7555d7546f7538175295751a9750be74fd474eeb74e0474d1d74c3874b547,
        0x4a7274991748b1747d3746f67461b745427446a74393742be741eb7411974049,
        0x73f7a73ead73de173d1773c4f73b8873ac3739ff7393d7387c737bd736ff7364,
        0x373588734cf7341773361732ac731f8731467309572fe672f3772e8b72ddf72d,
        0x3572c8c72be572b3e72a99729f572953728b17281172772726d4726377259c72,
        0x50172468723d072338722a27220d72179720e67205571fc471f3471ea571e177,
        0x1d8a71cfe71c7371be971b5f71ad771a50719c971944718bf7183b717b871736,
        0x716b471634715b471535714b771439713bd71341712c67124c711d271159710e,
        0x17106a70ff370f7d70f0870e9370e2070dac70d3a70cc870c5770be670b7670b,
        0x0770a9870a2a709bd70950708e4708787080d707a370739706cf70667705fe70,
        0x59770530704c970463703fe7039970335702d17026d7020b701a870146700e57,
        0x0084700246ffc46ff656ff066fea76fe496fdec6fd8f6fd326fcd66fc7a6fc1f,
        0x6fbc46fb6a6fb106fab66fa5d6fa056f9ac6f9556f8fd6f8a66f84f6f7f96f7a,
        0x36f74e6f6f96f6a46f6506f5fc6f5a86f5556f5036f4b06f45e6f40c6f3bb6f3,
        0x6a6f3196f2c96f2796f22a6f1da6f18c6f13d6f0ef6f0a16f0536f0066efb96e,
        0xf6d6ef206eed46ee896ee3d6edf26eda86ed5d6ed136ecc96ec806ec376ebee6,
        0xeba56eb5d6eb156eacd6ea866ea3f6e9f86e9b16e96b6e9256e8df6e89a6e854,
        0x6e80f6e7cb6e7866e7426e6fe6e6bb6e6776e6346e5f16e5af6e56c6e52a6e4e,
        0x86e4a76e4656e4246e3e36e3a26e3626e3226e2e26e2a26e2636e2246e1e56e1,
        0xa66e1676e1296e0eb6e0ad6e06f6e0326dff46dfb76df7b6df3e6df026dec66d,
        0xe8a6de4e6de126ddd76dd9c6dd616dd266dcec6dcb26dc786dc3e6dc046dbca6,
        0xdb916db586db1f6dae66daae6da766da3d6da056d9ce6d9966d95f6d9286d8f1,
        0x6d8ba6d8836d84d6d8166d7e06d7aa6d7746d73f6d7096d6d46d69f6d66a6d63,
        0x56d6016d5cd6d5986d5646d5306d4fd6d4c96d4966d4636d42f6d3fd6d3ca6d3,
        0x976d3656d3336d3016d2cf6d29d6d26b6d23a6d2086d1d76d1a66d1756d1456d,
        0x1146d0e46d0b46d0836d0536d0246cff46cfc46cf956cf666cf376cf086ced96,
        0xceaa6ce7c6ce4e6ce1f6cdf16cdc36cd956cd686cd3a6cd0d6cce06ccb26cc85,
        0x6cc596cc2c6cbff6cbd36cba76cb7a6cb4e6cb226caf76cacb6ca9f6ca746ca4,
        0x96ca1d6c9f26c9c86c99d6c9726c9486c91d6c8f36c8c96c89f6c8756c84b6c8,
        0x216c7f86c7ce6c7a56c77c6c7536c72a6c7016c6d86c6af6c6876c65f6c6366c,
        0x60e6c5e66c5be6c5966c56f6c5476c5206c4f86c4d16c4aa6c4836c45c6c4356,
        0xc40e6c3e86c3c16c39b6c3756c34f6c3296c3036c2dd6c2b76c2916c26c6c247,
        0x6c2216c1fc6c1d76c1b26c18d6c1686c1446c11f6c0fb6c0d66c0b26c08e6c06,
        0xa6c0466c0226bffe6bfda6bfb76bf936bf706bf4d6bf296bf066bee36bec06be,
        0x9e6be7b6be586be366be136bdf16bdcf6bdad6bd8a6bd696bd476bd256bd036b,
        0xce26bcc06bc9f6bc7d6bc5c6bc3b6bc1a6bbf96bbd86bbb76bb976bb766bb566,
        0xbb356bb156baf56bad56bab46ba946ba756ba556ba356ba156b9f66b9d66b9b7,
        0x6b9986b9796b9596b93a6b91b6b8fd6b8de6b8bf6b8a06b8826b8646b8456b82,
        0x76b8096b7eb6b7cd6b7af6b7916b7736b7556b7386b71a6b6fd6b6df6b6c26b6,
        0xa56b6876b66a6b64d6b6306b6146b5f76b5da6b5be6b5a16b5856b5686b54c6b,
        0x5306b5146b4f76b4db6b4c06b4a46b4886b46c6b4516b4356b41a6b3fe6b3e36,
        0xb3c86b3ad6b3926b3776b35c6b3416b3266b30b6b2f16b2d66b2bc6b2a16b287,
        0x6b26c6b2526b2386b21e6b2046b1ea6b1d06b1b76b19d6b1836b16a6b1506b13,
        0x76b11d6b1046b0eb6b0d26b0b96b0a06b0876b06e6b0556b03c6b0246b00b6af,
        0xf36afda6afc26afa96af916af796af616af496af316af196af016aee96aed26a,
        0xeba6aea26ae8b6ae736ae5c6ae456ae2e6ae166adff6ade86add16adba6ada36,
        0xad8d6ad766ad5f6ad496ad326ad1c6ad056acef6acd96acc36acac6ac966ac80,
        0x6ac6a6ac556ac3f6ac296ac136abfe6abe86abd36abbd6aba86ab926ab7d6ab6,
        0x86ab536ab3e6ab296ab146aaff6aaea6aad56aac16aaac6aa986aa836aa6f6aa,
        0x5a6aa466aa326aa1d6aa096a9f56a9e16a9cd6a9b96a9a66a9926a97e6a96a6a,
        0x9576a9436a9306a91c6a9096a8f66a8e36a8cf6a8bc6a8a96a8966a8836a8706,
        0xa85e6a84b6a8386a8256a8136a8006a7ee6a7db6a7c96a7b76a7a56a7926a780,
        0x6a76e6a75c6a74a6a7386a7276a7156a7036a6f26a6e06a6ce6a6bd6a6ab6a69,
        0xa6a6896a6786a6666a6556a6446a6336a6226a6116a6006a5f06a5df6a5ce6a5,
        0xbe6a5ad6a59d6a58c6a57c6a56b6a55b6a54b6a53b6a52b6a51b6a50b6a4fb6a,
        0x4eb6a4db6a4cb6a4bb6a4ac6a49c6a48d6a47d6a46e6a45e6a44f6a4406a4306,
        0xa4216a4126a4036a3f46a3e56a3d66a3c76a3b96a3aa6a39b6a38d6a37e6a370,
        0x6a3616a3536a3446a3366a3286a31a6a30c6a2fe6a2f06a2e26a2d46a2c66a2b,
        0x86a2aa6a29d6a28f6a2826a2746a2676a2596a24c6a23f6a2316a2246a2176a2,
        0x0a6a1fd6a1f06a1e36a1d66a1c96a1bd6a1b06a1a36a1976a18a6a17e6a1716a,
        0x1656a1596a14c6a1406a1346a1286a11c6a1106a1046a0f86a0ec6a0e06a0d56,
        0xa0c96a0bd6a0b26a0a66a09b6a08f6a0846a0796a06e6a0626a0576a04c6a041,
        0x6a0366a02b6a0206a0166a00b6a00069ff669feb69fe069fd669fcc69fc169fb,
        0x769fad69fa269f9869f8e69f8469f7a69f7069f6669f5c69f5369f4969f3f69f,
        0x3669f2c69f2369f1969f1069f0669efd69ef469eeb69ee169ed869ecf69ec669,
        0xebd69eb569eac69ea369e9a69e9269e8969e8169e7869e7069e6769e5f69e576,
        0x9e4f69e4669e3e69e3669e2e69e2669e1e69e1769e0f69e0769dff69df869df0,
        0x69de969de169dda69dd369dcb69dc469dbd69db669daf69da869da169d9a69d9,
        0x369d8c69d8669d7f69d7869d7269d6b69d6569d5e69d5869d5269d4c69d4569d,
        0x3f69d3969d3369d2d69d2769d2269d1c69d1669d1069d0b69d0569d0069cfa69,
        0xcf569cf069cea69ce569ce069cdb69cd669cd169ccc69cc769cc269cbd69cb96,
        0x9cb469caf69cab69ca669ca269c9e69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7269c6e69c6a69c6769c6369c6069c5c69c5969c5669c5,
        0x369c5069c4c69c4969c4669c4469c4169c3e69c3b69c3969c3669c3369c3169c,
        0x2f69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 188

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
        checkHeight grid (reachTick 135 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 188 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 188 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 188 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 188 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 188 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 188 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P188
