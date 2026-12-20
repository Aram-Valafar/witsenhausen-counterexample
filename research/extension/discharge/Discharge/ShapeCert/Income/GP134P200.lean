import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fe079f8279ee679e1279d0979bd479a71798ed7974a7958d793bb791d,
        0xc78ff078dfb78c0078a04788067860b784127821c7802b77e4177c5c77a7d778,
        0xa6776d67750d7734c7719176fde76e3376c8f76af27695d767ce76646764c576,
        0x34a761d67606875f0075d9e75c4275aec7599b7584f75709755c77548b753537,
        0x5220750f274fc874ea274d8174c6474b4a74a3574923748167470c7460574502,
        0x74402743057420c741157402273f3273e4573d5a73c7273b8d73aab739cb738e,
        0xe738137373b7366573591734c0733f1733247325973190730ca7300572f4272e,
        0x8272dc372d0672c4b72b9272ada72a2472970728be7280d7275e726b07260472,
        0x55a724b17240972363722be7221b72179720d97203971f9b71eff71e6371dc97,
        0x1d3071c9971c0271b6d71ad971a46719b471923718947180571777716eb7165f,
        0x715d57154b714c37143b713b57132f712ab71227711a471122710a17102170fa,
        0x170f2370ea570e2870dac70d3170cb770c3d70bc470b4c70ad570a5e709e8709,
        0x73708ff7088b70818707a670734706c370653705e47057570506704997042c70,
        0x3bf70354702e97027e70214701ab70142700da700727000b6ffa56ff3f6feda6,
        0xfe756fe116fdad6fd4a6fce76fc856fc246fbc26fb626fb026faa26fa436f9e4,
        0x6f9866f9296f8cb6f86f6f8126f7b76f75b6f7006f6a66f64c6f5f26f5996f54,
        0x16f4e86f4906f4396f3e26f38b6f3356f2df6f28a6f2356f1e06f18c6f1386f0,
        0xe56f0926f03f6efed6ef9b6ef496eef86eea76ee576ee066edb76ed676ed186e,
        0xcc96ec7b6ec2d6ebdf6eb926eb456eaf86eaac6ea606ea146e9c86e97d6e9326,
        0xe8e86e89e6e8546e80a6e7c16e7786e72f6e6e76e69f6e6576e6106e5c86e581,
        0x6e53b6e4f46e4ae6e4696e4236e3de6e3996e3546e3106e2cb6e2886e2446e20,
        0x06e1bd6e17a6e1386e0f56e0b36e0716e0306dfee6dfad6df6d6df2c6deeb6de,
        0xab6de6b6de2c6ddec6ddad6dd6e6dd2f6dcf16dcb36dc746dc376dbf96dbbc6d,
        0xb7e6db416db056dac86da8c6da506da146d9d86d99d6d9626d9266d8ec6d8b16,
        0xd8776d83c6d8026d7c96d78f6d7556d71c6d6e36d6aa6d6726d6396d6016d5c9,
        0x6d5916d5596d5226d4eb6d4b46d47d6d4466d40f6d3d96d3a36d36d6d3376d30,
        0x16d2cc6d2966d2616d22c6d1f76d1c36d18e6d15a6d1266d0f26d0be6d08a6d0,
        0x576d0246cff16cfbe6cf8b6cf586cf266cef36cec16ce8f6ce5d6ce2c6cdfa6c,
        0xdc96cd986cd676cd366cd056ccd46cca46cc746cc436cc136cbe46cbb46cb846,
        0xcb556cb266caf76cac86ca996ca6a6ca3c6ca0d6c9df6c9b16c9836c9556c927,
        0x6c8fa6c8cc6c89f6c8726c8456c8186c7eb6c7bf6c7926c7666c73a6c70d6c6e,
        0x26c6b66c68a6c65e6c6336c6086c5dc6c5b16c5876c55c6c5316c5066c4dc6c4,
        0xb26c4886c45e6c4346c40a6c3e06c3b76c38d6c3646c33b6c3116c2e86c2c06c,
        0x2976c26e6c2466c21d6c1f56c1cd6c1a56c17d6c1556c12e6c1066c0de6c0b76,
        0xc0906c0696c0426c01b6bff46bfcd6bfa76bf806bf5a6bf346bf0d6bee76bec2,
        0x6be9c6be766be506be2b6be056bde06bdbb6bd966bd716bd4c6bd276bd036bcd,
        0xe6bcb96bc956bc716bc4d6bc296bc056bbe16bbbd6bb996bb766bb526bb2f6bb,
        0x0c6bae86bac56baa26ba806ba5d6ba3a6ba176b9f56b9d36b9b06b98e6b96c6b,
        0x94a6b9286b9066b8e46b8c36b8a16b8806b85e6b83d6b81c6b7fb6b7da6b7b96,
        0xb7986b7776b7566b7366b7156b6f56b6d56b6b46b6946b6746b6546b6346b615,
        0x6b5f56b5d56b5b66b5966b5776b5586b5396b51a6b4fb6b4dc6b4bd6b49e6b47,
        0xf6b4616b4426b4246b4066b3e76b3c96b3ab6b38d6b36f6b3516b3346b3166b2,
        0xf86b2db6b2bd6b2a06b2836b2656b2486b22b6b20e6b1f16b1d56b1b86b19b6b,
        0x17f6b1626b1466b12a6b10d6b0f16b0d56b0b96b09d6b0816b0656b04a6b02e6,
        0xb0126aff76afdc6afc06afa56af8a6af6f6af546af396af1e6af036aee86aecd,
        0x6aeb36ae986ae7e6ae646ae496ae2f6ae156adfb6ade16adc76adad6ad936ad7,
        0x96ad606ad466ad2d6ad136acfa6ace06acc76acae6ac956ac7c6ac636ac4a6ac,
        0x316ac196ac006abe76abcf6abb66ab9e6ab866ab6d6ab556ab3d6ab256ab0d6a,
        0xaf56aadd6aac56aaae6aa966aa7e6aa676aa4f6aa386aa216aa0a6a9f26a9db6,
        0xa9c46a9ad6a9966a97f6a9696a9526a93b6a9256a90e6a8f86a8e16a8cb6a8b5,
        0x6a89f6a8886a8726a85c6a8466a8306a81b6a8056a7ef6a7da6a7c46a7af6a79,
        0x96a7846a76e6a7596a7446a72f6a71a6a7056a6f06a6db6a6c66a6b16a69d6a6,
        0x886a6746a65f6a64b6a6366a6226a60e6a5fa6a5e56a5d16a5bd6a5a96a5966a,
        0x5826a56e6a55a6a5476a5336a5206a50c6a4f96a4e56a4d26a4bf6a4ac6a4996,
        0xa4866a4736a4606a44d6a43a6a4276a4156a4026a3ef6a3dd6a3ca6a3b86a3a6,
        0x6a3946a3816a36f6a35d6a34b6a3396a3276a3156a3046a2f26a2e06a2ce6a2b,
        0xd6a2ab6a29a6a2896a2776a2666a2556a2446a2336a2216a2116a2006a1ef6a1,
        0xde6a1cd6a1bc6a1ac6a19b6a18b6a17a6a16a6a1596a1496a1396a1296a1196a,
        0x1096a0f96a0e96a0d96a0c96a0b96a0a96a09a6a08a6a07a6a06b6a05b6a04c6,
        0xa03d6a02d6a01e6a00f6a00069ff169fe269fd369fc469fb569fa669f9869f89,
        0x69f7a69f6c69f5d69f4f69f4169f3269f2469f1669f0869ef969eeb69edd69ec,
        0xf69ec269eb469ea669e9869e8b69e7d69e6f69e6269e5469e4769e3a69e2c69e,
        0x1f69e1269e0569df869deb69dde69dd169dc469db769dab69d9e69d9169d8569,
        0xd7869d6c69d5f69d5369d4769d3a69d2e69d2269d1669d0a69cfe69cf269ce66,
        0x9cda69ccf69cc369cb769cac69ca069c9569c8969c7e69c7369c6769c5c69c51,
        0x69c4669c3b69c3069c2569c1a69c0f69c0469bfa69bef69be469bda69bcf69bc,
        0x569bbb69bb069ba669b9c69b9269b8769b7d69b7369b6969b6069b5669b4c69b,
        0x4269b3869b2f69b2569b1c69b1269b0969b0069af669aed69ae469adb69ad269,
        0xac969ac069ab769aae69aa569a9c69a9469a8b69a8269a7a69a7169a6969a616,
        0x9a5869a5069a4869a4069a3769a2f69a2769a2069a1869a1069a0869a00699f9,
        0x699f1699ea699e2699db699d3699cc699c5699be699b6699af699a8699a16999,
        0xa699936998d699866997f69979699726996b699656995e69958699526994c699,
        0x456993f69939699336992d69927699216991c69916699106990a69905698ff69,
        0x8fa698f4698ef698ea698e5698df698da698d5698d0698cb698c6698c2698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff079fb179f3479e7c79d8c79c6d79b20799ac7981979668794a0792c8790e,
        0x278ef278cf978afe78901787057850b783137812077f3377d4b77b6a7798e777,
        0xbb775ef774297726b770b576f0676d5e76bbe76a257689376708765837640676,
        0x28e7611d75fb275e4d75cee75b9575a42758f3757aa7566675528753ee752b87,
        0x51887505c74f3474e1074cf174bd674abf749ab7489c74790746877458274481,
        0x7438374288741907409b73fa973eba73dce73ce573bff73b1b73a3a7395c7388,
        0x0737a6736cf735fa73528734587338a732be731f47312d7306772fa372ee272e,
        0x2272d6472ca872bee72b3572a7f729ca7291772865727b5727077265a725af72,
        0x5057245c723b6723107226c721ca721297208971fea71f4d71eb171e1671d7d7,
        0x1ce471c4d71bb771b2371a8f719fd7196b718db7184c717be71731716a57161a,
        0x71590715077147f713f871372712ed71268711e571163710e17106170fe170f6,
        0x270ee470e6770dea70d6f70cf470c7a70c0070b8870b1070a9970a23709ae709,
        0x39708c570851707df7076d706fc7068b7061b705ac7053d704cf70462703f570,
        0x3897031e702b370249701df701767010e700a67003f6ffd86ff726ff0c6fea76,
        0xfe436fddf6fd7b6fd186fcb66fc546fbf36fb926fb326fad26fa736fa146f9b5,
        0x6f9576f8fa6f89d6f8416f7e46f7896f72e6f6d36f6796f61f6f5c66f56d6f51,
        0x46f4bc6f4656f40d6f3b76f3606f30a6f2b56f25f6f20b6f1b66f1626f10e6f0,
        0xbb6f0686f0166efc46ef726ef206eecf6ee7f6ee2e6edde6ed8f6ed406ecf16e,
        0xca26ec546ec066ebb86eb6b6eb1e6ead26ea866ea3a6e9ee6e9a36e9586e90d6,
        0xe8c36e8796e82f6e7e66e79c6e7546e70b6e6c36e67b6e6336e5ec6e5a56e55e,
        0x6e5186e4d16e48b6e4466e4006e3bb6e3766e3326e2ed6e2a96e2666e2226e1d,
        0xf6e19c6e1596e1176e0d46e0926e0516e00f6dfce6df8d6df4c6df0c6decb6de,
        0x8b6de4c6de0c6ddcd6dd8e6dd4f6dd106dcd26dc936dc556dc186dbda6db9d6d,
        0xb606db236dae66daaa6da6e6da326d9f66d9ba6d97f6d9446d9096d8ce6d8946,
        0xd8596d81f6d7e56d7ac6d7726d7396d7006d6c76d68e6d6566d61d6d5e56d5ad,
        0x6d5756d53e6d5066d4cf6d4986d4616d42a6d3f46d3be6d3886d3526d31c6d2e,
        0x66d2b16d27c6d2476d2126d1dd6d1a86d1746d1406d10c6d0d86d0a46d0716d0,
        0x3d6d00a6cfd76cfa46cf726cf3f6cf0d6ceda6cea86ce766ce456ce136cde26c,
        0xdb06cd7f6cd4e6cd1d6cced6ccbc6cc8c6cc5c6cc2b6cbfc6cbcc6cb9c6cb6d6,
        0xcb3d6cb0e6cadf6cab06ca816ca536ca246c9f66c9c86c99a6c96c6c93e6c910,
        0x6c8e36c8b66c8886c85b6c82e6c8026c7d56c7a86c77c6c7506c7236c6f76c6c,
        0xc6c6a06c6746c6496c61d6c5f26c5c76c59c6c5716c5466c51c6c4f16c4c76c4,
        0x9d6c4736c4496c41f6c3f56c3cb6c3a26c3786c34f6c3266c2fd6c2d46c2ab6c,
        0x2836c25a6c2326c2096c1e16c1b96c1916c1696c1416c11a6c0f26c0cb6c0a36,
        0xc07c6c0556c02e6c0076bfe16bfba6bf936bf6d6bf476bf216befa6bed46beaf,
        0x6be896be636be3e6be186bdf36bdce6bda86bd836bd5e6bd3a6bd156bcf06bcc,
        0xc6bca76bc836bc5f6bc3b6bc176bbf36bbcf6bbab6bb886bb646bb416bb1d6ba,
        0xfa6bad76bab46ba916ba6e6ba4b6ba296ba066b9e46b9c16b99f6b97d6b95b6b,
        0x9396b9176b8f56b8d36b8b26b8906b86f6b84e6b82c6b80b6b7ea6b7c96b7a86,
        0xb7876b7676b7466b7266b7056b6e56b6c56b6a46b6846b6646b6446b6256b605,
        0x6b5e56b5c66b5a66b5876b5676b5486b5296b50a6b4eb6b4cc6b4ad6b48f6b47,
        0x06b4526b4336b4156b3f66b3d86b3ba6b39c6b37e6b3606b3426b3256b3076b2,
        0xe96b2cc6b2af6b2916b2746b2576b23a6b21d6b2006b1e36b1c66b1aa6b18d6b,
        0x1706b1546b1386b11b6b0ff6b0e36b0c76b0ab6b08f6b0736b0576b03c6b0206,
        0xb0056afe96afce6afb36af976af7c6af616af466af2b6af106aef66aedb6aec0,
        0x6aea66ae8b6ae716ae566ae3c6ae226ae086adee6add46adba6ada06ad866ad6,
        0xd6ad536ad396ad206ad066aced6acd46acbb6aca26ac886ac706ac576ac3e6ac,
        0x256ac0c6abf46abdb6abc36abaa6ab926ab796ab616ab496ab316ab196ab016a,
        0xae96aad16aaba6aaa26aa8a6aa736aa5b6aa446aa2c6aa156a9fe6a9e76a9d06,
        0xa9b96a9a26a98b6a9746a95d6a9476a9306a9196a9036a8ec6a8d66a8c06a8aa,
        0x6a8936a87d6a8676a8516a83b6a8266a8106a7fa6a7e46a7cf6a7b96a7a46a78,
        0xe6a7796a7646a74f6a7396a7246a70f6a6fa6a6e56a6d16a6bc6a6a76a6926a6,
        0x7e6a6696a6556a6406a62c6a6186a6046a5f06a5db6a5c76a5b36a59f6a58c6a,
        0x5786a5646a5506a53d6a5296a5166a5026a4ef6a4dc6a4c86a4b56a4a26a48f6,
        0xa47c6a4696a4566a4436a4316a41e6a40b6a3f96a3e66a3d46a3c16a3af6a39d,
        0x6a38a6a3786a3666a3546a3426a3306a31e6a30c6a2fb6a2e96a2d76a2c66a2b,
        0x46a2a36a2916a2806a26f6a25d6a24c6a23b6a22a6a2196a2086a1f76a1e66a1,
        0xd66a1c56a1b46a1a46a1936a1826a1726a1626a1516a1416a1316a1216a1116a,
        0x1016a0f16a0e16a0d16a0c16a0b16a0a16a0926a0826a0736a0636a0546a0446,
        0xa0356a0266a0176a00869ff869fe969fda69fcc69fbd69fae69f9f69f9069f82,
        0x69f7369f6569f5669f4869f3969f2b69f1d69f0f69f0169ef269ee469ed669ec,
        0x969ebb69ead69e9f69e9169e8469e7669e6969e5b69e4e69e4069e3369e2669e,
        0x1969e0b69dfe69df169de469dd769dcb69dbe69db169da469d9869d8b69d7e69,
        0xd7269d6669d5969d4d69d4169d3469d2869d1c69d1069d0469cf869cec69ce06,
        0x9cd569cc969cbd69cb269ca669c9a69c8f69c8469c7869c6d69c6269c5769c4b,
        0x69c4069c3569c2a69c2069c1569c0a69bff69bf469bea69bdf69bd569bca69bc,
        0x069bb569bab69ba169b9769b8d69b8269b7869b6e69b6469b5b69b5169b4769b,
        0x3d69b3469b2a69b2169b1769b0e69b0469afb69af269ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa169a9869a8f69a8769a7e69a7669a6d69a6569a5c6,
        0x9a5469a4c69a4469a3c69a3369a2b69a2469a1c69a1469a0c69a04699fd699f5,
        0x699ed699e6699de699d7699d0699c8699c1699ba699b3699ac699a56999e6999,
        0x76999069989699836997c699756996f69968699626995b699556994f69948699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fd69,
        0x8f7698f2698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ad698a8698a46989f6989b69897698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983f6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 200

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
        checkHeight grid (reachTick 134 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 200 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 200 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 200 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 200 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 200 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 200 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P200
