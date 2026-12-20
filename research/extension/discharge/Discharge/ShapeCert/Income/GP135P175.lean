import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P175

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000073bfe73bfa73bf273be873bda73bc973bb673b9f73b8673b6973b4a73b2,
        0x873b0373adc73ab173a8573a5573a23739ee739b77397e7394273904738c3738,
        0x807383c737f5737ac7376173714736c57367573622735ce7357873521734c873,
        0x46e73412733b573357732f77329673234731d17316d73107730a17303a72fd27,
        0x2f6972eff72e9572e2a72dbe72d5172ce472c7772c0872b9a72b2b72abb72a4b,
        0x729db7296b728fa7288972817727a672734726c272650725de7256c724f97248,
        0x772414723a272330722bd7224b721d872166720f4720827201071f9e71f2c71e,
        0xbb71e4a71dd871d6771cf671c8671c1571ba571b3571ac671a56719e77197871,
        0x9097189b7182d717bf71752716e4716787160b7159f71533714c77145c713f17,
        0x13867131b712b171248711df711757110d710a57103d70fd570f6e70f0770ea0,
        0x70e3a70dd470d6f70d0a70ca570c4070bdc70b7970b1570ab270a50709ee7098,
        0xc7092a708c97086870808707a870748706e8706897062b705cc7056e70511704,
        0xb470457703fa7039e70342702e67028b70230701d67017c70122700c87006f70,
        0x0176ffbe6ff666ff0e6feb76fe606fe096fdb26fd5c6fd066fcb16fc5c6fc076,
        0xfbb26fb5e6fb0a6fab76fa646fa116f9be6f96c6f91a6f8c86f8776f8266f7d5,
        0x6f7846f7346f6e46f6956f6456f5f66f5a86f5596f50b6f4bd6f4706f4226f3d,
        0x56f3896f33c6f2f06f2a46f2596f20d6f1c26f1786f12d6f0e36f0996f04f6f0,
        0x066efbd6ef746ef2b6eee36ee9b6ee536ee0b6edc46ed7d6ed366ecef6eca96e,
        0xc636ec1d6ebd86eb926eb4d6eb086eac46ea7f6ea3b6e9f76e9b46e9706e92d6,
        0xe8ea6e8a76e8656e8236e7e06e79f6e75d6e71c6e6db6e69a6e6596e6186e5d8,
        0x6e5986e5586e5196e4d96e49a6e45b6e41c6e3de6e39f6e3616e3236e2e66e2a,
        0x86e26b6e22e6e1f16e1b46e1776e13b6e0ff6e0c36e0876e04c6e0116dfd56df,
        0x9a6df606df256deeb6deb06de766de3d6de036ddca6dd906dd576dd1e6dce66d,
        0xcad6dc756dc3c6dc046dbcd6db956db5d6db266daef6dab86da816da4b6da146,
        0xd9de6d9a86d9726d93c6d9076d8d16d89c6d8676d8326d7fd6d7c86d7946d760,
        0x6d72b6d6f76d6c46d6906d65c6d6296d5f66d5c36d5906d55d6d52b6d4f86d4c,
        0x66d4946d4626d4306d3fe6d3cd6d39b6d36a6d3396d3086d2d76d2a76d2766d2,
        0x466d2166d1e56d1b66d1866d1566d1276d0f76d0c86d0996d06a6d03b6d00c6c,
        0xfde6cfaf6cf816cf536cf256cef76cec96ce9c6ce6e6ce416ce146cde66cdb96,
        0xcd8d6cd606cd336cd076ccdb6ccae6cc826cc566cc2a6cbff6cbd36cba86cb7c,
        0x6cb516cb266cafb6cad06caa56ca7b6ca506ca266c9fc6c9d26c9a86c97e6c95,
        0x46c92a6c9016c8d76c8ae6c8856c85c6c8336c80a6c7e16c7b86c7906c7676c7,
        0x3f6c7176c6ef6c6c76c69f6c6776c6506c6286c6016c5d96c5b26c58b6c5646c,
        0x53d6c5166c4f06c4c96c4a36c47c6c4566c4306c40a6c3e46c3be6c3986c3736,
        0xc34d6c3286c3036c2dd6c2b86c2936c26e6c2496c2256c2006c1dc6c1b76c193,
        0x6c16f6c14a6c1266c1026c0df6c0bb6c0976c0746c0506c02d6c0096bfe66bfc,
        0x36bfa06bf7d6bf5b6bf386bf156bef36bed06beae6be8c6be696be476be256be,
        0x046bde26bdc06bd9e6bd7d6bd5b6bd3a6bd196bcf86bcd76bcb66bc956bc746b,
        0xc536bc326bc126bbf16bbd16bbb16bb906bb706bb506bb306bb106baf16bad16,
        0xbab16ba926ba726ba536ba346ba146b9f56b9d66b9b76b9986b97a6b95b6b93c,
        0x6b91e6b8ff6b8e16b8c36b8a46b8866b8686b84a6b82c6b80e6b7f16b7d36b7b,
        0x56b7986b77a6b75d6b7406b7226b7056b6e86b6cb6b6ae6b6926b6756b6586b6,
        0x3c6b61f6b6036b5e66b5ca6b5ae6b5926b5756b5596b53e6b5226b5066b4ea6b,
        0x4cf6b4b36b4986b47c6b4616b4466b42a6b40f6b3f46b3d96b3be6b3a46b3896,
        0xb36e6b3546b3396b31f6b3046b2ea6b2d06b2b56b29b6b2816b2676b24d6b234,
        0x6b21a6b2006b1e76b1cd6b1b36b19a6b1816b1676b14e6b1356b11c6b1036b0e,
        0xa6b0d16b0b86b0a06b0876b06e6b0566b03d6b0256b00d6aff46afdc6afc46af,
        0xac6af946af7c6af646af4c6af356af1d6af056aeee6aed66aebf6aea86ae906a,
        0xe796ae626ae4b6ae346ae1d6ae066adef6add96adc26adab6ad956ad7e6ad686,
        0xad516ad3b6ad256ad0e6acf86ace26accc6acb66aca06ac8b6ac756ac5f6ac4a,
        0x6ac346ac1e6ac096abf46abde6abc96abb46ab9f6ab8a6ab756ab606ab4b6ab3,
        0x66ab216ab0c6aaf86aae36aacf6aaba6aaa66aa916aa7d6aa696aa556aa416aa,
        0x2d6aa196aa056a9f16a9dd6a9c96a9b66a9a26a98e6a97b6a9676a9546a9416a,
        0x92d6a91a6a9076a8f46a8e16a8ce6a8bb6a8a86a8956a8826a8706a85d6a84a6,
        0xa8386a8256a8136a8016a7ee6a7dc6a7ca6a7b86a7a66a7946a7826a7706a75e,
        0x6a74c6a73a6a7296a7176a7066a6f46a6e36a6d16a6c06a6af6a69d6a68c6a67,
        0xb6a66a6a6596a6486a6376a6276a6166a6056a5f46a5e46a5d36a5c36a5b26a5,
        0xa26a5926a5816a5716a5616a5516a5416a5316a5216a5116a5016a4f16a4e26a,
        0x4d26a4c26a4b36a4a36a4946a4846a4756a4666a4576a4476a4386a4296a41a6,
        0xa40b6a3fc6a3ee6a3df6a3d06a3c16a3b36a3a46a3966a3876a3796a36a6a35c,
        0x6a34e6a3406a3316a3236a3156a3076a2f96a2ec6a2de6a2d06a2c26a2b56a2a,
        0x76a2996a28c6a27f6a2716a2646a2566a2496a23c6a22f6a2226a2156a2086a1,
        0xfb6a1ee6a1e16a1d56a1c86a1bb6a1af6a1a26a1966a1896a17d6a1716a1646a,
        0x1586a14c6a1406a1346a1286a11c6a1106a1046a0f86a0ec6a0e16a0d56a0ca6,
        0xa0be6a0b36a0a76a09c6a0906a0856a07a6a06f6a0646a0596a04e6a0436a038,
        0x6a02d6a0226a0176a00d6a00269ff869fed69fe369fd869fce69fc469fb969fa,
        0xf69fa569f9b69f9169f8769f7d69f7369f6969f5f69f5669f4c69f4269f3969f,
        0x2f69f2669f1c69f1369f0a69f0169ef769eee69ee569edc69ed369eca69ec169,
        0xeb869eb069ea769e9e69e9669e8d69e8569e7c69e7469e6c69e6369e5b69e536,
        0x9e4b69e4369e3b69e3369e2b69e2369e1b69e1369e0c69e0469dfc69df569ded,
        0x69de669ddf69dd769dd069dc969dc269dbb69db469dad69da669d9f69d9869d9,
        0x169d8a69d8469d7d69d7769d7069d6a69d6369d5d69d5769d5069d4a69d4469d,
        0x3e69d3869d3269d2c69d2669d2169d1b69d1569d1069d0a69d0569cff69cfa69,
        0xcf469cef69cea69ce569ce069cda69cd569cd069ccc69cc769cc269cbd69cb96,
        0x9cb469caf69cab69ca669ca269c9e69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5a69c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3f69c3c69c3969c3769c3469c3269c,
        0x2f69c2d69c2a69c2869c2669c2469c2269c2069c1e69c1c69c1a69c1869c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x73bff73bfc73bf673bed73be173bd273bc073baa73b9273b7873b5a73b3973b1,
        0x673af073ac773a9b73a6d73a3c73a09739d37399a7396073923738e3738a2738,
        0x5e73818737d0737867373a736ec7369d7364b735f8735a37354d734f57349b73,
        0x440733e47338673327732c673265732027319f7313a730d47306d7300672f9d7,
        0x2f3472eca72e5f72df372d8772d1b72cad72c3f72bd172b6272af372a8372a13,
        0x729a372932728c172850727de7276d726fb7268972617725a572532724c07244,
        0xd723db72369722f672284722117219f7212d720bb7204971fd771f6571ef471e,
        0x8271e1171da071d2f71cbe71c4d71bdd71b6d71afd71a8e71a1e719af7194171,
        0x8d271864717f6717887171b716ae71641715d571568714fd7149171426713bb7,
        0x1351712e67127c71213711aa71141710d9710707100970fa170f3a70ed370e6d,
        0x70e0770da170d3c70cd770c7270c0e70baa70b4770ae470a8170a1f709bc7095,
        0xb708f97089870838707d77077870718706b97065a705fb7059d7053f704e2704,
        0x8570428703cc7037070314702b97025e70203701a97014f700f57009c700436f,
        0xfea6ff926ff3a6fee26fe8b6fe346fdde6fd876fd316fcdc6fc866fc316fbdd6,
        0xfb886fb346fae16fa8d6fa3a6f9e76f9956f9436f8f16f89f6f84e6f7fd6f7ac,
        0x6f75c6f70c6f6bc6f66d6f61e6f5cf6f5806f5326f4e46f4966f4496f3fc6f3a,
        0xf6f3626f3166f2ca6f27e6f2336f1e86f19d6f1526f1086f0be6f0746f02b6ef,
        0xe16ef986ef4f6ef076eebf6ee776ee2f6ede86eda06ed596ed136eccc6ec866e,
        0xc406ebfa6ebb56eb706eb2b6eae66eaa16ea5d6ea196e9d56e9926e94f6e90b6,
        0xe8c96e8866e8446e8016e7c06e77e6e73c6e6fb6e6ba6e6796e6396e5f86e5b8,
        0x6e5786e5386e4f96e4ba6e47b6e43c6e3fd6e3bf6e3806e3426e3046e2c76e28,
        0x96e24c6e20f6e1d26e1966e1596e11d6e0e16e0a56e06a6e02e6dff36dfb86df,
        0x7d6df426df086dece6de936de596de206dde66ddad6dd746dd3b6dd026dcc96d,
        0xc916dc596dc206dbe86dbb16db796db426db0b6dad46da9d6da666da2f6d9f96,
        0xd9c36d98d6d9576d9216d8ec6d8b66d8816d84c6d8176d7e36d7ae6d77a6d745,
        0x6d7116d6de6d6aa6d6766d6436d60f6d5dc6d5a96d5776d5446d5116d4df6d4a,
        0xd6d47b6d4496d4176d3e66d3b46d3836d3526d3216d2f06d2bf6d28e6d25e6d2,
        0x2e6d1fe6d1cd6d19e6d16e6d13e6d10f6d0e06d0b06d0816d0526d0246cff56c,
        0xfc76cf986cf6a6cf3c6cf0e6cee06ceb26ce856ce576ce2a6cdfd6cdd06cda36,
        0xcd766cd4a6cd1d6ccf16ccc46cc986cc6c6cc406cc156cbe96cbbd6cb926cb67,
        0x6cb3c6cb116cae66cabb6ca906ca666ca3b6ca116c9e76c9bd6c9936c9696c93,
        0xf6c9156c8ec6c8c36c8996c8706c8476c81e6c7f56c7cd6c7a46c77c6c7536c7,
        0x2b6c7036c6db6c6b36c68b6c6646c63c6c6146c5ed6c5c66c59f6c5786c5516c,
        0x52a6c5036c4dd6c4b66c4906c4696c4436c41d6c3f76c3d16c3ab6c3866c3606,
        0xc33b6c3156c2f06c2cb6c2a66c2816c25c6c2376c2126c1ee6c1c96c1a56c181,
        0x6c15c6c1386c1146c0f06c0cd6c0a96c0856c0626c03e6c01b6bff86bfd56bfb,
        0x26bf8f6bf6c6bf496bf266bf046bee16bebf6be9d6be7b6be586be366be146bd,
        0xf36bdd16bdaf6bd8e6bd6c6bd4b6bd296bd086bce76bcc66bca56bc846bc636b,
        0xc436bc226bc026bbe16bbc16bba16bb806bb606bb406bb206bb016bae16bac16,
        0xbaa26ba826ba636ba436ba246ba056b9e66b9c76b9a86b9896b96a6b94c6b92d,
        0x6b90e6b8f06b8d26b8b36b8956b8776b8596b83b6b81d6b7ff6b7e26b7c46b7a,
        0x76b7896b76c6b74e6b7316b7146b6f76b6da6b6bd6b6a06b6836b6666b64a6b6,
        0x2d6b6116b5f46b5d86b5bc6b5a06b5846b5676b54c6b5306b5146b4f86b4dc6b,
        0x4c16b4a56b48a6b46f6b4536b4386b41d6b4026b3e76b3cc6b3b16b3966b37c6,
        0xb3616b3466b32c6b3116b2f76b2dd6b2c36b2a86b28e6b2746b25a6b2416b227,
        0x6b20d6b1f36b1da6b1c06b1a76b18d6b1746b15b6b1426b1296b1106b0f76b0d,
        0xe6b0c56b0ac6b0936b07b6b0626b04a6b0316b0196b0016afe86afd06afb86af,
        0xa06af886af706af586af416af296af116aefa6aee26aecb6aeb36ae9c6ae856a,
        0xe6e6ae576ae3f6ae286ae126adfb6ade46adcd6adb66ada06ad896ad736ad5c6,
        0xad466ad306ad1a6ad036aced6acd76acc16acab6ac966ac806ac6a6ac546ac3f,
        0x6ac296ac146abfe6abe96abd46abbe6aba96ab946ab7f6ab6a6ab556ab406ab2,
        0xc6ab176ab026aaed6aad96aac46aab06aa9c6aa876aa736aa5f6aa4b6aa376aa,
        0x236aa0f6a9fb6a9e76a9d36a9bf6a9ac6a9986a9856a9716a95e6a94a6a9376a,
        0x9246a9106a8fd6a8ea6a8d76a8c46a8b16a89f6a88c6a8796a8666a8546a8416,
        0xa82f6a81c6a80a6a7f76a7e56a7d36a7c16a7af6a79d6a78b6a7796a7676a755,
        0x6a7436a7326a7206a70e6a6fd6a6eb6a6da6a6c96a6b76a6a66a6956a6846a67,
        0x36a6626a6516a6406a62f6a61e6a60d6a5fd6a5ec6a5db6a5cb6a5bb6a5aa6a5,
        0x9a6a5896a5796a5696a5596a5496a5396a5296a5196a5096a4f96a4e96a4da6a,
        0x4ca6a4bb6a4ab6a49c6a48c6a47d6a46d6a45e6a44f6a4406a4316a4226a4136,
        0xa4046a3f56a3e66a3d76a3c96a3ba6a3ab6a39d6a38e6a3806a3726a3636a355,
        0x6a3476a3396a32a6a31c6a30e6a3006a2f36a2e56a2d76a2c96a2bb6a2ae6a2a,
        0x06a2936a2856a2786a26a6a25d6a2506a2436a2366a2286a21b6a20e6a2016a1,
        0xf56a1e86a1db6a1ce6a1c26a1b56a1a86a19c6a18f6a1836a1776a16a6a15e6a,
        0x1526a1466a13a6a12e6a1226a1166a10a6a0fe6a0f26a0e76a0db6a0cf6a0c46,
        0xa0b86a0ad6a0a16a0966a08b6a0806a0746a0696a05e6a0536a0486a03d6a032,
        0x6a0286a01d6a0126a00769ffd69ff269fe869fdd69fd369fc969fbe69fb469fa,
        0xa69fa069f9669f8c69f8269f7869f6e69f6469f5b69f5169f4769f3e69f3469f,
        0x2b69f2169f1869f0e69f0569efc69ef369eea69ee169ed869ecf69ec669ebd69,
        0xeb469eab69ea369e9a69e9169e8969e8069e7869e7069e6769e5f69e5769e4f6,
        0x9e4769e3f69e3769e2f69e2769e1f69e1769e1069e0869e0069df969df169dea,
        0x69de269ddb69dd469dcc69dc569dbe69db769db069da969da269d9b69d9569d8,
        0xe69d8769d8069d7a69d7369d6d69d6669d6069d5a69d5469d4d69d4769d4169d,
        0x3b69d3569d2f69d2969d2369d1e69d1869d1269d0d69d0769d0269cfc69cf769,
        0xcf269cec69ce769ce269cdd69cd869cd369cce69cc969cc469cc069cbb69cb66,
        0x9cb269cad69ca969ca469ca069c9c69c9769c9369c8f69c8b69c8769c8369c7f,
        0x69c7b69c7769c7469c7069c6c69c6969c6569c6269c5f69c5b69c5869c5569c5,
        0x269c4e69c4b69c4869c4669c4369c4069c3d69c3a69c3869c3569c3369c3069c,
        0x2e69c2c69c2969c2769c2569c2369c2169c1f69c1d69c1b69c1969c1869c1669,
        0xc1469c1369c1169c1069c0e69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 175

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
        checkHeight grid (reachTick 135 175) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 175 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 175 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 175 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 175 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P175
