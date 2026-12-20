import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P177

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000743fe743f8743ed743df743cc743b57439a7437c743597433274308742d,
        0xa742a87427274239741fc741bc7417974132740e87409b7404b73ff873fa373f,
        0x4a73eef73e9273e3273dcf73d6a73d0373c9b73c3073bc373b5473ae473a7273,
        0x9fe73989739127389a73821737a77372b736ae73631735b273533734b3734327,
        0x33b07332e732ab73228731a47311f7309b7301672f9072f0b72e8572dff72d79,
        0x72cf372c6d72be672b6072ada72a53729cd72947728c17283b727b672730726a,
        0xb72626725a17251c7249872414723907230d7228a72207721857210372081720,
        0x0071f7f71eff71e7f71dff71d8071d0271c8371c0571b8871b0b71a8f71a1371,
        0x9977191c718a171827717ae71734716bc71644715cc71555714de71468713f27,
        0x137d713087129371220711ac71139710c77105570fe470f7370f0370e9370e23,
        0x70db470d4670cd870c6a70bfd70b9170b2570ab970a4e709e3709797090f708a,
        0x67083d707d57076d707057069e70638705d27056c70507704a27043e703da703,
        0x7670313702b17024f701ed7018c7012b700ca7006a7000b6ffab6ff4c6feee6f,
        0xe906fe326fdd56fd786fd1c6fcc06fc646fc096fbae6fb546faf96faa06fa466,
        0xf9ed6f9956f93d6f8e56f88d6f8366f7df6f7896f7336f6dd6f6886f6336f5de,
        0x6f58a6f5366f4e26f48f6f43c6f3e96f3976f3456f2f36f2a26f2516f2006f1b,
        0x06f1606f1106f0c16f0726f0236efd56ef866ef396eeeb6ee9e6ee516ee046ed,
        0xb86ed6c6ed206ecd56ec896ec3e6ebf46ebaa6eb606eb166eacc6ea836ea3a6e,
        0x9f16e9a96e9616e9196e8d26e88a6e8436e7fc6e7b66e7706e72a6e6e46e69e6,
        0xe6596e6146e5cf6e58b6e5476e5036e4bf6e47b6e4386e3f56e3b26e3706e32d,
        0x6e2eb6e2a96e2686e2266e1e56e1a46e1646e1236e0e36e0a36e0636e0236dfe,
        0x46dfa56df666df276dee96deab6de6d6de2f6ddf16ddb46dd766dd396dcfd6dc,
        0xc06dc846dc476dc0b6dbd06db946db586db1d6dae26daa86da6d6da326d9f86d,
        0x9be6d9846d94b6d9116d8d86d89f6d8666d82d6d7f56d7bc6d7846d74c6d7146,
        0xd6dd6d6a56d66e6d6376d6006d5c96d5936d55c6d5266d4f06d4ba6d4846d44f,
        0x6d4196d3e46d3af6d37a6d3456d3116d2dd6d2a86d2746d2406d20d6d1d96d1a,
        0x66d1726d13f6d10c6d0da6d0a76d0746d0426d0106cfde6cfac6cf7a6cf496cf,
        0x176cee66ceb56ce846ce536ce226cdf26cdc16cd916cd616cd316cd016ccd26c,
        0xca26cc736cc446cc146cbe56cbb76cb886cb596cb2b6cafd6cacf6caa16ca736,
        0xca456ca176c9ea6c9bc6c98f6c9626c9356c9086c8dc6c8af6c8836c8566c82a,
        0x6c7fe6c7d26c7a66c77b6c74f6c7246c6f96c6cd6c6a26c6776c64d6c6226c5f,
        0x76c5cd6c5a36c5786c54e6c5246c4fa6c4d16c4a76c47e6c4546c42b6c4026c3,
        0xd96c3b06c3876c35e6c3366c30d6c2e56c2bd6c2956c26d6c2456c21d6c1f56c,
        0x1ce6c1a66c17f6c1586c1316c10a6c0e36c0bc6c0956c06f6c0486c0226bffb6,
        0xbfd56bfaf6bf896bf636bf3e6bf186bef26becd6bea86be826be5d6be386be13,
        0x6bdee6bdca6bda56bd816bd5c6bd386bd146bcef6bccb6bca76bc846bc606bc3,
        0xc6bc196bbf56bbd26bbae6bb8b6bb686bb456bb226bb006badd6baba6ba986ba,
        0x756ba536ba316ba0f6b9ed6b9cb6b9a96b9876b9656b9446b9226b9016b8df6b,
        0x8be6b89d6b87c6b85b6b83a6b8196b7f96b7d86b7b76b7976b7776b7566b7366,
        0xb7166b6f66b6d66b6b66b6966b6776b6576b6386b6186b5f96b5da6b5ba6b59b,
        0x6b57c6b55d6b53f6b5206b5016b4e36b4c46b4a66b4876b4696b44b6b42d6b40,
        0xf6b3f16b3d36b3b56b3976b37a6b35c6b33f6b3216b3046b2e76b2ca6b2ac6b2,
        0x8f6b2736b2566b2396b21c6b2006b1e36b1c76b1aa6b18e6b1726b1556b1396b,
        0x11d6b1016b0e66b0ca6b0ae6b0926b0776b05b6b0406b0256b0096afee6afd36,
        0xafb86af9d6af826af676af4d6af326af176aefd6aee26aec86aeae6ae936ae79,
        0x6ae5f6ae456ae2b6ae116adf76adde6adc46adaa6ad916ad776ad5e6ad446ad2,
        0xb6ad126acf96ace06acc76acae6ac956ac7c6ac636ac4b6ac326ac1a6ac016ab,
        0xe96abd16abb86aba06ab886ab706ab586ab406ab286ab106aaf96aae16aaca6a,
        0xab26aa9b6aa836aa6c6aa556aa3d6aa266aa0f6a9f86a9e16a9ca6a9b46a99d6,
        0xa9866a9706a9596a9436a92c6a9166a9006a8e96a8d36a8bd6a8a76a8916a87b,
        0x6a8656a84f6a83a6a8246a80f6a7f96a7e46a7ce6a7b96a7a36a78e6a7796a76,
        0x46a74f6a73a6a7256a7106a6fb6a6e76a6d26a6bd6a6a96a6946a6806a66c6a6,
        0x576a6436a62f6a61b6a6076a5f36a5df6a5cb6a5b76a5a36a5906a57c6a5686a,
        0x5556a5416a52e6a51b6a5076a4f46a4e16a4ce6a4bb6a4a86a4956a4826a46f6,
        0xa45c6a44a6a4376a4246a4126a3ff6a3ed6a3db6a3c86a3b66a3a46a3926a380,
        0x6a36e6a35c6a34a6a3386a3266a3156a3036a2f16a2e06a2ce6a2bd6a2ac6a29,
        0xa6a2896a2786a2676a2566a2456a2346a2236a2126a2016a1f06a1e06a1cf6a1,
        0xbe6a1ae6a19d6a18d6a17d6a16c6a15c6a14c6a13c6a12c6a11c6a10c6a0fc6a,
        0x0ec6a0dc6a0cc6a0bd6a0ad6a09e6a08e6a07f6a06f6a0606a0506a0416a0326,
        0xa0236a0146a00569ff669fe769fd869fc969fbb69fac69f9d69f8f69f8069f72,
        0x69f6369f5569f4769f3869f2a69f1c69f0e69f0069ef269ee469ed669ec869eb,
        0xa69ead69e9f69e9169e8469e7669e6969e5c69e4e69e4169e3469e2769e1969e,
        0x0c69dff69df269de669dd969dcc69dbf69db369da669d9969d8d69d8069d7469,
        0xd6869d5b69d4f69d4369d3769d2b69d1f69d1369d0769cfb69cef69ce369cd76,
        0x9ccc69cc069cb569ca969c9e69c9269c8769c7c69c7069c6569c5a69c4f69c44,
        0x69c3969c2e69c2369c1969c0e69c0369bf869bee69be369bd969bce69bc469bb,
        0xa69baf69ba569b9b69b9169b8769b7d69b7369b6969b5f69b5569b4c69b4269b,
        0x3869b2f69b2569b1c69b1369b0969b0069af769aed69ae469adb69ad269ac969,
        0xac069ab769aaf69aa669a9d69a9569a8c69a8369a7b69a7269a6a69a6269a5a6,
        0x9a5169a4969a4169a3969a3169a2969a2169a1969a1269a0a69a02699fb699f3,
        0x699eb699e4699dd699d5699ce699c7699c0699b8699b1699aa699a36999c6999,
        0x66998f69988699816997b699746996e69967699616995a699546994e69948699,
        0x426993c69936699306992a699246991e69918699136990d6990769902698fc69,
        0x8f7698f2698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698bb6,
        0x98b6698b1698ad698a8698a4698a06989b69897698936988f6988a6988669882,
        0x6987f6987b69877698736986f6986c6986869865698616985e6985b698576985,
        0x4698516984e6984b6984869845698426983f6983c6983a698376983569832698,
        0x306982d6982b69829698266982469822698206981e6981c6981a698196981769,
        0x8156981469812698116980f6980e6980d6980b6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x743ff743fb743f2743e6743d5743c1743a87438b7436a743467431d742f1742c,
        0x17428d742557421a741dc7419a741557410d740c1740737402273fcd73f7673f,
        0x1d73ec073e6173e0073d9d73d3773ccf73c6573bf973b8b73b1c73aab73a3873,
        0x9c37394d738d67385d737e473769736ed7366f735f173572734f373472733f17,
        0x336f732ec73269731e573161730dd7305872fd372f4d72ec872e4272dbc72d36,
        0x72cb072c2972ba372b1d72a9672a107298a729047287e727f872773726ed7266,
        0x8725e37255e724da72456723d27234f722cb72248721c672144720c27204171f,
        0xc071f3f71ebf71e3f71dc071d4171cc271c4471bc771b4971acd71a50719d571,
        0x959718de71864717ea71771716f87167f716077159071519714a27142c713b77,
        0x1342712cd71259711e671173711007108e7101c70fab70f3b70eca70e5b70dec,
        0x70d7d70d0f70ca170c3470bc770b5a70aef70a8370a18709ae70944708da7087,
        0x170809707a170739706d27066b706057059f70539704d4704707040c703a8703,
        0x45702e2702807021e701bc7015b700fa7009a7003a6ffdb6ff7c6ff1d6febf6f,
        0xe616fe046fda76fd4a6fcee6fc926fc366fbdb6fb816fb266facd6fa736fa1a6,
        0xf9c16f9696f9116f8b96f8626f80b6f7b46f75e6f7086f6b26f65d6f6086f5b4,
        0x6f5606f50c6f4b86f4656f4126f3c06f36e6f31c6f2cb6f2796f2296f1d86f18,
        0x86f1386f0e96f0996f04a6effc6efad6ef5f6ef126eec46ee776ee2a6edde6ed,
        0x926ed466ecfa6ecaf6ec646ec196ebcf6eb846eb3b6eaf16eaa86ea5f6ea166e,
        0x9cd6e9856e93d6e8f56e8ae6e8676e8206e7d96e7936e74d6e7076e6c16e67c6,
        0xe6366e5f26e5ad6e5696e5256e4e16e49d6e45a6e4166e3d46e3916e34e6e30c,
        0x6e2ca6e2896e2476e2066e1c56e1846e1436e1036e0c36e0836e0436e0046dfc,
        0x56df856df476df086deca6de8b6de4e6de106ddd26dd956dd586dd1b6dcde6dc,
        0xa26dc656dc296dbed6dbb26db766db3b6db006dac56da8a6da506da156d9db6d,
        0x9a16d9676d92e6d8f56d8bb6d8826d84a6d8116d7d86d7a06d7686d7306d6f86,
        0xd6c16d68a6d6526d61b6d5e56d5ae6d5776d5416d50b6d4d56d49f6d4696d434,
        0x6d3ff6d3ca6d3956d3606d32b6d2f76d2c26d28e6d25a6d2266d1f36d1bf6d18,
        0xc6d1596d1266d0f36d0c06d08e6d05b6d0296cff76cfc56cf936cf616cf306ce,
        0xff6cecd6ce9c6ce6b6ce3b6ce0a6cdda6cda96cd796cd496cd196ccea6ccba6c,
        0xc8a6cc5b6cc2c6cbfd6cbce6cb9f6cb716cb426cb146cae66cab76ca8a6ca5c6,
        0xca2e6ca016c9d36c9a66c9796c94c6c91f6c8f26c8c56c8996c86d6c8406c814,
        0x6c7e86c7bc6c7916c7656c73a6c70e6c6e36c6b86c68d6c6626c6376c60d6c5e,
        0x26c5b86c58d6c5636c5396c50f6c4e66c4bc6c4926c4696c4406c4166c3ed6c3,
        0xc46c39b6c3736c34a6c3226c2f96c2d16c2a96c2816c2596c2316c2096c1e26c,
        0x1ba6c1936c16b6c1446c11d6c0f66c0cf6c0a86c0826c05b6c0356c00f6bfe86,
        0xbfc26bf9c6bf766bf506bf2b6bf056bee06beba6be956be706be4b6be266be01,
        0x6bddc6bdb76bd936bd6e6bd4a6bd266bd016bcdd6bcb96bc956bc726bc4e6bc2,
        0xa6bc076bbe36bbc06bb9d6bb7a6bb576bb346bb116baee6bacc6baa96ba866ba,
        0x646ba426ba206b9fe6b9dc6b9ba6b9986b9766b9546b9336b9116b8f06b8cf6b,
        0x8ae6b88c6b86b6b84a6b82a6b8096b7e86b7c86b7a76b7876b7666b7466b7266,
        0xb7066b6e66b6c66b6a66b6876b6676b6476b6286b6096b5e96b5ca6b5ab6b58c,
        0x6b56d6b54e6b52f6b5106b4f26b4d36b4b56b4966b4786b45a6b43c6b41e6b40,
        0x06b3e26b3c46b3a66b3886b36b6b34d6b3306b3136b2f56b2d86b2bb6b29e6b2,
        0x816b2646b2476b22b6b20e6b1f16b1d56b1b86b19c6b1806b1646b1476b12b6b,
        0x10f6b0f46b0d86b0bc6b0a06b0856b0696b04e6b0326b0176affc6afe16afc66,
        0xafab6af906af756af5a6af3f6af256af0a6aef06aed56aebb6aea06ae866ae6c,
        0x6ae526ae386ae1e6ae046adea6add16adb76ad9d6ad846ad6a6ad516ad386ad1,
        0xf6ad056acec6acd36acba6aca16ac896ac706ac576ac3f6ac266ac0d6abf56ab,
        0xdd6abc46abac6ab946ab7c6ab646ab4c6ab346ab1c6ab056aaed6aad56aabe6a,
        0xaa66aa8f6aa776aa606aa496aa326aa1b6aa046a9ed6a9d66a9bf6a9a86a9926,
        0xa97b6a9646a94e6a9376a9216a90b6a8f46a8de6a8c86a8b26a89c6a8866a870,
        0x6a85a6a8456a82f6a8196a8046a7ee6a7d96a7c36a7ae6a7996a7846a76f6a75,
        0x96a7446a7306a71b6a7066a6f16a6dc6a6c86a6b36a69f6a68a6a6766a6616a6,
        0x4d6a6396a6256a6116a5fd6a5e96a5d56a5c16a5ad6a5996a5866a5726a55f6a,
        0x54b6a5386a5246a5116a4fe6a4eb6a4d76a4c46a4b16a49e6a48b6a4796a4666,
        0xa4536a4406a42e6a41b6a4096a3f66a3e46a3d26a3bf6a3ad6a39b6a3896a377,
        0x6a3656a3536a3416a32f6a31e6a30c6a2fa6a2e96a2d76a2c66a2b46a2a36a29,
        0x26a2806a26f6a25e6a24d6a23c6a22b6a21a6a2096a1f96a1e86a1d76a1c76a1,
        0xb66a1a66a1956a1856a1746a1646a1546a1446a1346a1246a1146a1046a0f46a,
        0x0e46a0d46a0c56a0b56a0a56a0966a0866a0776a0676a0586a0496a03a6a02a6,
        0xa01b6a00c69ffd69fee69fe069fd169fc269fb369fa569f9669f8769f7969f6a,
        0x69f5c69f4e69f3f69f3169f2369f1569f0769ef969eeb69edd69ecf69ec169eb,
        0x469ea669e9869e8b69e7d69e7069e6269e5569e4869e3a69e2d69e2069e1369e,
        0x0669df969dec69ddf69dd269dc669db969dac69da069d9369d8769d7a69d6e69,
        0xd6169d5569d4969d3d69d3169d2569d1969d0d69d0169cf569ce969cdd69cd26,
        0x9cc669cba69caf69ca369c9869c8d69c8169c7669c6b69c6069c5569c4a69c3f,
        0x69c3469c2969c1e69c1369c0869bfe69bf369be969bde69bd469bc969bbf69bb,
        0x569baa69ba069b9669b8c69b8269b7869b6e69b6469b5a69b5169b4769b3d69b,
        0x3469b2a69b2169b1769b0e69b0569afb69af269ae969ae069ad769ace69ac569,
        0xabc69ab369aaa69aa269a9969a9069a8869a7f69a7769a6e69a6669a5e69a556,
        0x9a4d69a4569a3d69a3569a2d69a2569a1d69a1569a0e69a06699fe699f7699ef,
        0x699e8699e0699d9699d2699ca699c3699bc699b5699ae699a7699a0699996999,
        0x26998b699856997e69978699716996a699646995e69957699516994b69945699,
        0x3f69939699336992d69927699216991b69915699106990a69905698ff698fa69,
        0x8f4698ef698ea698e5698df698da698d5698d0698cb698c7698c2698bd698b86,
        0x98b4698af698ab698a6698a26989d6989969895698916988d698886988469881,
        0x6987d6987969875698716986e6986a6986769863698606985c69859698566985,
        0x26984f6984c698496984669843698416983e6983b69838698366983369831698,
        0x2e6982c6982a698286982569823698216981f6981d6981b6981a698186981669,
        0x8156981369811698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 177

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
        checkHeight grid (reachTick 134 177) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 177 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 177 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 177 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 177 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 177 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 177 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 177 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 177 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 177 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 177 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P177
