import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P176

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000073ffe73ff973fef73fe273fd173fbd73fa573f8a73f6a73f4873f2273ef,
        0x873ecb73e9b73e6873e3173df773dbb73d7b73d3873cf373cab73c6073c1273b,
        0xc273b7073b1b73ac373a6a73a0e739b073951738ef7388c73826737bf7375773,
        0x6ec7368173614735a573535734c573452733df7336b732f67327f73208731907,
        0x31187309e7302472faa72f2f72eb372e3772dba72d3d72cc072c4272bc472b46,
        0x72ac872a49729ca7294b728cc7284d727ce7274f726d072651725d272554724d,
        0x572456723d87235a722db7225d721e072162720e57206871feb71f6f71ef371e,
        0x7771dfb71d8071d0571c8a71c1071b9671b1d71aa471a2b719b27193a718c371,
        0x84b717d47175e716e871672715fd7158871514714a07142c713b971347712d47,
        0x1263711f17118071110710a07103070fc170f5270ee470e7670e0870d9b70d2f,
        0x70cc370c5770bec70b8170b1670aad70a43709da7097170909708a17083a707d,
        0x37076c70706706a17063b705d7705727050e704ab70447703e57038270320702,
        0xbf7025e701fd7019d7013d700dd7007e7001f6ffc16ff636ff066fea86fe4c6f,
        0xdef6fd936fd376fcdc6fc816fc276fbcd6fb736fb196fac06fa686fa0f6f9b76,
        0xf9606f9086f8b16f85b6f8056f7af6f7596f7046f6af6f65b6f6066f5b36f55f,
        0x6f50c6f4b96f4676f4146f3c26f3716f3206f2cf6f27e6f22e6f1de6f18e6f13,
        0xf6f0f06f0a16f0536f0046efb76ef696ef1c6eecf6ee826ee366edea6ed9e6ed,
        0x536ed076ecbc6ec726ec276ebdd6eb936eb4a6eb016eab86ea6f6ea266e9de6e,
        0x9966e94f6e9076e8c06e8796e8336e7ec6e7a66e7606e71b6e6d56e6906e64b6,
        0xe6076e5c26e57e6e53a6e4f76e4b36e4706e42d6e3eb6e3a86e3666e3246e2e2,
        0x6e2a16e25f6e21e6e1dd6e19d6e15c6e11c6e0dc6e09c6e05d6e01e6dfdf6dfa,
        0x06df616df236dee46dea66de696de2b6ddee6ddb06dd736dd376dcfa6dcbe6dc,
        0x826dc466dc0a6dbce6db936db586db1d6dae26daa76da6d6da336d9f96d9bf6d,
        0x9856d94c6d9126d8d96d8a06d8686d82f6d7f76d7bf6d7876d74f6d7176d6e06,
        0xd6a86d6716d63a6d6046d5cd6d5976d5606d52a6d4f46d4bf6d4896d4546d41e,
        0x6d3e96d3b46d3806d34b6d3176d2e26d2ae6d27a6d2476d2136d1e06d1ac6d17,
        0x96d1466d1136d0e16d0ae6d07c6d04a6d0186cfe66cfb46cf826cf516cf1f6ce,
        0xee6cebd6ce8c6ce5c6ce2b6cdfb6cdca6cd9a6cd6a6cd3a6cd0b6ccdb6ccac6c,
        0xc7c6cc4d6cc1e6cbef6cbc16cb926cb636cb356cb076cad96caab6ca7d6ca4f6,
        0xca226c9f56c9c76c99a6c96d6c9406c9146c8e76c8ba6c88e6c8626c8366c80a,
        0x6c7de6c7b26c7876c75b6c7306c7046c6d96c6ae6c6836c6596c62e6c6046c5d,
        0x96c5af6c5856c55b6c5316c5076c4dd6c4b46c48a6c4616c4386c40f6c3e66c3,
        0xbd6c3946c36b6c3436c31b6c2f26c2ca6c2a26c27a6c2526c22a6c2036c1db6c,
        0x1b46c18d6c1656c13e6c1176c0f06c0ca6c0a36c07c6c0566c0306c0096bfe36,
        0xbfbd6bf976bf716bf4c6bf266bf016bedb6beb66be916be6c6be466be226bdfd,
        0x6bdd86bdb36bd8f6bd6b6bd466bd226bcfe6bcda6bcb66bc926bc6e6bc4b6bc2,
        0x76bc046bbe06bbbd6bb9a6bb776bb546bb316bb0e6baec6bac96baa76ba846ba,
        0x626ba406ba1e6b9fb6b9da6b9b86b9966b9746b9536b9316b9106b8ee6b8cd6b,
        0x8ac6b88b6b86a6b8496b8286b8086b7e76b7c76b7a66b7866b7656b7456b7256,
        0xb7056b6e56b6c56b6a66b6866b6666b6476b6276b6086b5e96b5ca6b5ab6b58c,
        0x6b56d6b54e6b52f6b5106b4f26b4d36b4b56b4976b4786b45a6b43c6b41e6b40,
        0x06b3e26b3c46b3a76b3896b36b6b34e6b3316b3136b2f66b2d96b2bc6b29f6b2,
        0x826b2656b2486b22c6b20f6b1f26b1d66b1ba6b19d6b1816b1656b1496b12d6b,
        0x1116b0f56b0d96b0bd6b0a26b0866b06b6b04f6b0346b0196affd6afe26afc76,
        0xafac6af916af776af5c6af416af276af0c6aef16aed76aebd6aea26ae886ae6e,
        0x6ae546ae3a6ae206ae066aded6add36adb96ada06ad866ad6d6ad546ad3a6ad2,
        0x16ad086acef6acd66acbd6aca46ac8b6ac726ac5a6ac416ac296ac106abf86ab,
        0xdf6abc76abaf6ab976ab7f6ab676ab4f6ab376ab1f6ab086aaf06aad86aac16a,
        0xaa96aa926aa7b6aa636aa4c6aa356aa1e6aa076a9f06a9d96a9c26a9ab6a9956,
        0xa97e6a9686a9516a93b6a9246a90e6a8f86a8e26a8cb6a8b56a89f6a88a6a874,
        0x6a85e6a8486a8326a81d6a8076a7f26a7dc6a7c76a7b26a79c6a7876a7726a75,
        0xd6a7486a7336a71e6a7096a6f56a6e06a6cb6a6b76a6a26a68e6a67a6a6656a6,
        0x516a63d6a6296a6156a6006a5ed6a5d96a5c56a5b16a59d6a58a6a5766a5626a,
        0x54f6a53c6a5286a5156a5026a4ee6a4db6a4c86a4b56a4a26a48f6a47d6a46a6,
        0xa4576a4446a4326a41f6a40d6a3fa6a3e86a3d66a3c36a3b16a39f6a38d6a37b,
        0x6a3696a3576a3456a3336a3226a3106a2fe6a2ed6a2db6a2ca6a2b86a2a76a29,
        0x66a2856a2736a2626a2516a2406a22f6a21e6a20e6a1fd6a1ec6a1db6a1cb6a1,
        0xba6a1aa6a1996a1896a1796a1686a1586a1486a1386a1286a1186a1086a0f86a,
        0x0e86a0d86a0c96a0b96a0a96a09a6a08a6a07b6a06c6a05c6a04d6a03e6a02f6,
        0xa0206a0116a00269ff369fe469fd569fc669fb769fa969f9a69f8c69f7d69f6f,
        0x69f6069f5269f4469f3569f2769f1969f0b69efd69eef69ee169ed369ec569eb,
        0x869eaa69e9c69e8f69e8169e7469e6669e5969e4c69e3e69e3169e2469e1769e,
        0x0a69dfd69df069de369dd669dca69dbd69db069da469d9769d8b69d7e69d7269,
        0xd6569d5969d4d69d4169d3569d2869d1c69d1169d0569cf969ced69ce169cd56,
        0x9cca69cbe69cb369ca769c9c69c9069c8569c7a69c6f69c6369c5869c4d69c42,
        0x69c3769c2d69c2269c1769c0c69c0169bf769bec69be269bd769bcd69bc369bb,
        0x869bae69ba469b9a69b9069b8669b7c69b7269b6869b5e69b5469b4a69b4169b,
        0x3769b2e69b2469b1b69b1169b0869aff69af569aec69ae369ada69ad169ac869,
        0xabf69ab669aae69aa569a9c69a9469a8b69a8269a7a69a7269a6969a6169a596,
        0x9a5069a4869a4069a3869a3069a2869a2069a1869a1169a0969a01699fa699f2,
        0x699eb699e3699dc699d5699cd699c6699bf699b8699b1699aa699a36999c6999,
        0x56998e69988699816997a699746996d69967699606995a699546994d69947699,
        0x416993b699356992f69929699236991e69918699126990d6990769902698fc69,
        0x8f7698f1698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ad698a8698a46989f6989b69897698926988e6988a6988669882,
        0x6987e6987b69877698736986f6986c6986869865698616985e6985a698576985,
        0x4698516984e6984b6984869845698426983f6983c6983a698376983569832698,
        0x306982d6982b69829698266982469822698206981e6981c6981a698196981769,
        0x8156981469812698116980f6980e6980d6980b6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x73fff73ffb73ff473fe973fda73fc773fb173f9773f7a73f5973f3573f0d73ee,
        0x273eb373e8173e4c73e1473dd973d9b73d5a73d1673ccf73c8573c3973bea73b,
        0x9973b4573aef73a9773a3c739df7398173920738bd73859737f37378b7372173,
        0x6b77364a735dc7356d734fd7348b73419733a573330732ba73244731cc731547,
        0x30db7306172fe772f6c72ef172e7572df872d7b72cfe72c8172c0372b8572b07,
        0x72a8872a097298b7290c7288d7280e7278f72710726917261272593725147249,
        0x572417723987231a7229c7221e721a172123720a67202971fad71f3071eb471e,
        0x3971dbd71d4271cc771c4d71bd371b5971ae071a67719ee71976718fe7188771,
        0x8107179971723716ad71638715c37154e714da71466713f3713807130d7129b7,
        0x122a711b971148710d87106870ff870f8970f1b70ead70e3f70dd270d6570cf9,
        0x70c8d70c2170bb670b4c70ae170a7870a0e709a57093d708d57086d70806707a,
        0x070739706d37066e70609705a470540704dc7047970416703b370351702f0702,
        0x8e7022d701cd7016d7010d700ae7004f6fff06ff926ff346fed76fe7a6fe1d6f,
        0xdc16fd656fd0a6fcaf6fc546fbfa6fba06fb466faed6fa946fa3b6f9e36f98b6,
        0xf9346f8dd6f8866f8306f7da6f7846f72f6f6d96f6856f6306f5dc6f5896f535,
        0x6f4e26f4906f43d6f3eb6f39a6f3486f2f76f2a66f2566f2066f1b66f1666f11,
        0x76f0c86f07a6f02b6efdd6ef906ef426eef56eea96ee5c6ee106edc46ed786ed,
        0x2d6ece26ec976ec4c6ec026ebb86eb6f6eb256eadc6ea936ea4b6ea026e9ba6e,
        0x9726e92b6e8e46e89d6e8566e80f6e7c96e7836e73d6e6f86e6b36e66e6e6296,
        0xe5e46e5a06e55c6e5186e4d56e4926e44f6e40c6e3c96e3876e3456e3036e2c1,
        0x6e2806e23f6e1fe6e1bd6e17c6e13c6e0fc6e0bc6e07d6e03d6dffe6dfbf6df8,
        0x06df426df036dec56de876de4a6de0c6ddcf6dd926dd556dd186dcdc6dca06dc,
        0x646dc286dbec6dbb16db756db3a6daff6dac56da8a6da506da166d9dc6d9a26d,
        0x9686d92f6d8f66d8bd6d8846d84b6d8136d7db6d7a36d76b6d7336d6fb6d6c46,
        0xd68d6d6566d61f6d5e86d5b26d57b6d5456d50f6d4d96d4a46d46e6d4396d404,
        0x6d3cf6d39a6d3656d3316d2fd6d2c86d2946d2616d22d6d1f96d1c66d1936d16,
        0x06d12d6d0fa6d0c76d0956d0636d0316cfff6cfcd6cf9b6cf696cf386cf076ce,
        0xd66cea56ce746ce436ce136cde36cdb26cd826cd526cd236ccf36ccc36cc946c,
        0xc656cc366cc076cbd86cba96cb7b6cb4c6cb1e6caf06cac26ca946ca666ca396,
        0xca0b6c9de6c9b16c9846c9576c92a6c8fd6c8d16c8a46c8786c84c6c8206c7f4,
        0x6c7c86c79c6c7716c7456c71a6c6ef6c6c46c6996c66e6c6436c6196c5ee6c5c,
        0x46c59a6c5706c5466c51c6c4f26c4c96c49f6c4766c44c6c4236c3fa6c3d16c3,
        0xa96c3806c3576c32f6c3066c2de6c2b66c28e6c2666c23e6c2176c1ef6c1c86c,
        0x1a06c1796c1526c12b6c1046c0dd6c0b66c0906c0696c0436c01c6bff66bfd06,
        0xbfaa6bf846bf5f6bf396bf136beee6bec86bea36be7e6be596be346be0f6bdea,
        0x6bdc66bda16bd7d6bd586bd346bd106bcec6bcc86bca46bc806bc5d6bc396bc1,
        0x56bbf26bbcf6bbac6bb886bb656bb436bb206bafd6bada6bab86ba956ba736ba,
        0x516ba2f6ba0c6b9ea6b9c96b9a76b9856b9636b9426b9206b8ff6b8de6b8bd6b,
        0x89b6b87a6b85a6b8396b8186b7f76b7d76b7b66b7966b7766b7556b7356b7156,
        0xb6f56b6d56b6b66b6966b6766b6576b6376b6186b5f86b5d96b5ba6b59b6b57c,
        0x6b55d6b53e6b5206b5016b4e36b4c46b4a66b4876b4696b44b6b42d6b40f6b3f,
        0x16b3d36b3b56b3986b37a6b35d6b33f6b3226b3056b2e76b2ca6b2ad6b2906b2,
        0x736b2576b23a6b21d6b2016b1e46b1c86b1ab6b18f6b1736b1576b13b6b11f6b,
        0x1036b0e76b0cb6b0b06b0946b0786b05d6b0426b0266b00b6aff06afd56afba6,
        0xaf9f6af846af696af4e6af346af196aeff6aee46aeca6aeb06ae956ae7b6ae61,
        0x6ae476ae2d6ae136adfa6ade06adc66adad6ad936ad7a6ad606ad476ad2e6ad1,
        0x46acfb6ace26acc96acb06ac986ac7f6ac666ac4d6ac356ac1c6ac046abec6ab,
        0xd36abbb6aba36ab8b6ab736ab5b6ab436ab2b6ab136aafc6aae46aacd6aab56a,
        0xa9e6aa866aa6f6aa586aa416aa296aa126a9fb6a9e46a9ce6a9b76a9a06a9896,
        0xa9736a95c6a9466a92f6a9196a9036a8ed6a8d76a8c06a8aa6a8946a87f6a869,
        0x6a8536a83d6a8286a8126a7fd6a7e76a7d26a7bc6a7a76a7926a77d6a7686a75,
        0x36a73e6a7296a7146a6ff6a6ea6a6d66a6c16a6ad6a6986a6846a66f6a65b6a6,
        0x476a6336a61f6a60b6a5f76a5e36a5cf6a5bb6a5a76a5936a5806a56c6a5596a,
        0x5456a5326a51f6a50b6a4f86a4e56a4d26a4bf6a4ac6a4996a4866a4736a4606,
        0xa44e6a43b6a4286a4166a4046a3f16a3df6a3cc6a3ba6a3a86a3966a3846a372,
        0x6a3606a34e6a33c6a32b6a3196a3076a2f66a2e46a2d36a2c16a2b06a29e6a28,
        0xd6a27c6a26b6a25a6a2496a2386a2276a2166a2056a1f46a1e46a1d36a1c36a1,
        0xb26a1a26a1916a1816a1716a1606a1506a1406a1306a1206a1106a1006a0f06a,
        0x0e06a0d16a0c16a0b16a0a26a0926a0836a0736a0646a0556a0456a0366a0276,
        0xa0186a00969ffa69feb69fdc69fcd69fbf69fb069fa169f9369f8469f7669f67,
        0x69f5969f4b69f3c69f2e69f2069f1269f0469ef669ee869eda69ecc69ebf69eb,
        0x169ea369e9669e8869e7b69e6d69e6069e5269e4569e3869e2b69e1e69e1069e,
        0x0369df769dea69ddd69dd069dc369db769daa69d9d69d9169d8469d7869d6c69,
        0xd5f69d5369d4769d3b69d2f69d2269d1669d0b69cff69cf369ce769cdb69cd06,
        0x9cc469cb969cad69ca269c9669c8b69c7f69c7469c6969c5e69c5369c4869c3d,
        0x69c3269c2769c1c69c1269c0769bfc69bf269be769bdd69bd269bc869bbd69bb,
        0x369ba969b9f69b9569b8b69b8169b7769b6d69b6369b5969b4f69b4669b3c69b,
        0x3269b2969b1f69b1669b0d69b0369afa69af169ae869adf69ad669acd69ac469,
        0xabb69ab269aa969aa069a9869a8f69a8769a7e69a7669a6d69a6569a5d69a546,
        0x9a4c69a4469a3c69a3469a2c69a2469a1c69a1569a0d69a05699fe699f6699ee,
        0x699e7699e0699d8699d1699ca699c2699bb699b4699ad699a66999f699986999,
        0x26998b699846997e69977699706996a699646995d69957699516994a69944699,
        0x3e69938699326992c69926699216991b699156990f6990a69904698ff698f969,
        0x8f4698ef698e9698e4698df698da698d5698d0698cb698c6698c1698bd698b86,
        0x98b3698af698aa698a6698a16989d6989969895698906988c698886988469880,
        0x6987c6987969875698716986d6986a69866698636985f6985c69859698566985,
        0x26984f6984c698496984669843698416983e6983b69838698366983369831698,
        0x2e6982c6982a698286982569823698216981f6981d6981b6981a698186981669,
        0x8156981369811698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 176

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
        checkHeight grid (reachTick 134 176) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 176 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 176 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 176 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 176 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 176 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 176 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 176 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 176 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 176 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 176 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P176
