import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P116

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000064fff64ffd64ffa64ff664ff064fe964fe164fd864fcd64fc164fb464fa,
        0x664f9664f8664f7464f6164f4c64f3764f2064f0864eef64ed564eba64e9e64e,
        0x8064e6264e4264e2164dff64ddc64db864d9364d6d64d4664d1e64cf564ccb64,
        0xca064c7464c4764c1964bea64bba64b8a64b5864b2564af264abe64a8964a536,
        0x4a1c649e5649ac6497364939648ff648c3648876484a6480d647ce6478f64750,
        0x6470f646ce6468d6464a64607645c4645806453b644f6644b06446a64423643d,
        0xc643946434b64303642b96426f64225641da6418f64143640f7640ab6405e640,
        0x1163fc363f7563f2763ed863e8963e3a63dea63d9a63d4a63cfa63ca963c5863,
        0xc0663bb463b6363b1063abe63a6b63a19639c5639726391f638cb63877638236,
        0x37cf6377b63726636d16367d63628635d36357d63528634d36347d63428633d2,
        0x6337c63326632d06327a63224631ce6317763121630cb630746301e62fc762f7,
        0x162f1a62ec462e6d62e1762dc062d6962d1362cbc62c6662c0f62bb862b6262b,
        0x0b62ab562a5e62a08629b16295b62904628ae6285862801627ab62755626ff62,
        0x6a962653625fd625a762551624fc624a662450623fb623a662350622fb622a66,
        0x2251621fc621a762152620fd620a9620546200061fab61f5761f0361eaf61e5b,
        0x61e0761db361d6061d0c61cb961c6561c1261bbf61b6c61b1961ac761a7461a2,
        0x2619cf6197d6192b618d96188761836617e46179361741616f06169f6164e615,
        0xfd615ad6155c6150c614bb6146b6141b613cb6137b6132c612dc6128d6123e61,
        0x1ef611a06115161102610b4610666101760fc960f7b60f2e60ee060e9260e456,
        0x0df860dab60d5e60d1160cc460c7860c2c60bdf60b9360b4760afc60ab060a64,
        0x60a19609ce6098360938608ed608a2608586080e607c3607796072f606e66069,
        0xc6065360609605c0605776052e604e56049d604546040c603c46037c60334602,
        0xec602a56025d60216601cf6018860141600fa600b46006d600275ffe15ff9b5f,
        0xf555ff0f5feca5fe845fe3f5fdfa5fdb55fd705fd2b5fce75fca25fc5e5fc1a5,
        0xfbd65fb925fb4e5fb0b5fac75fa845fa415f9fe5f9bb5f9785f9355f8f35f8b1,
        0x5f86e5f82c5f7ea5f7a95f7675f7265f6e45f6a35f6625f6215f5e05f59f5f55,
        0xf5f51e5f4de5f49e5f45e5f41e5f3de5f39f5f35f5f3205f2e15f2a25f2635f2,
        0x245f1e55f1a75f1685f12a5f0ec5f0ae5f0705f0325eff55efb75ef7a5ef3d5e,
        0xf005eec35ee865ee495ee0d5edd05ed945ed585ed1c5ece05eca45ec685ec2d5,
        0xebf15ebb65eb7b5eb405eb055eaca5ea8f5ea555ea1a5e9e05e9a65e96c5e932,
        0x5e8f85e8bf5e8855e84c5e8125e7d95e7a05e7675e72e5e6f65e6bd5e6855e64,
        0xc5e6145e5dc5e5a45e56c5e5345e4fd5e4c55e48e5e4575e4205e3e95e3b25e3,
        0x7b5e3445e30e5e2d75e2a15e26b5e2355e1ff5e1c95e1935e15d5e1285e0f35e,
        0x0bd5e0885e0535e01e5dfe95dfb55df805df4c5df175dee35deaf5de7b5de475,
        0xde135dde05ddac5dd795dd455dd125dcdf5dcac5dc795dc465dc135dbe15dbae,
        0x5db7c5db4a5db185dae65dab45da825da505da1f5d9ed5d9bc5d98a5d9595d92,
        0x85d8f75d8c65d8965d8655d8345d8045d7d45d7a45d7735d7435d7145d6e45d6,
        0xb45d6855d6555d6265d5f65d5c75d5985d5695d53a5d50c5d4dd5d4ae5d4805d,
        0x4525d4235d3f55d3c75d3995d36b5d33e5d3105d2e35d2b55d2885d25b5d22d5,
        0xd2005d1d35d1a75d17a5d14d5d1215d0f45d0c85d09c5d0705d0445d0185cfec,
        0x5cfc05cf945cf695cf3d5cf125cee75cebc5ce915ce665ce3b5ce105cde55cdb,
        0xb5cd905cd665cd3c5cd115cce75ccbd5cc935cc6a5cc405cc165cbed5cbc35cb,
        0x9a5cb715cb485cb1e5caf65cacd5caa45ca7b5ca535ca2a5ca025c9d95c9b15c,
        0x9895c9615c9395c9115c8e95c8c25c89a5c8735c84b5c8245c7fd5c7d65c7af5,
        0xc7885c7615c73a5c7135c6ed5c6c65c6a05c67a5c6545c62d5c6075c5e15c5bc,
        0x5c5965c5705c54b5c5255c5005c4da5c4b55c4905c46b5c4465c4215c3fc5c3d,
        0x85c3b35c38e5c36a5c3465c3215c2fd5c2d95c2b55c2915c26d5c24a5c2265c2,
        0x035c1df5c1bc5c1985c1755c1525c12f5c10c5c0e95c0c65c0a45c0815c05f5c,
        0x03c5c01a5bff75bfd55bfb35bf915bf6f5bf4d5bf2c5bf0a5bee85bec75bea65,
        0xbe845be635be425be215be005bddf5bdbe5bd9d5bd7d5bd5c5bd3c5bd1b5bcfb,
        0x5bcdb5bcba5bc9a5bc7a5bc5a5bc3b5bc1b5bbfb5bbdc5bbbc5bb9d5bb7d5bb5,
        0xe5bb3f5bb205bb015bae25bac35baa55ba865ba675ba495ba2a5ba0c5b9ee5b9,
        0xd05b9b25b9945b9765b9585b93a5b91c5b8ff5b8e15b8c45b8a75b8895b86c5b,
        0x84f5b8325b8155b7f85b7db5b7bf5b7a25b7865b7695b74d5b7305b7145b6f85,
        0xb6dc5b6c05b6a45b6885b66d5b6515b6355b61a5b5ff5b5e35b5c85b5ad5b592,
        0x5b5775b55c5b5415b5265b50c5b4f15b4d65b4bc5b4a25b4875b46d5b4535b43,
        0x95b41f5b4055b3eb5b3d25b3b85b39e5b3855b36c5b3525b3395b3205b3075b2,
        0xee5b2d55b2bc5b2a35b28b5b2725b2595b2415b2295b2105b1f85b1e05b1c85b,
        0x1b05b1985b1805b1685b1515b1395b1225b10a5b0f35b0dc5b0c55b0ad5b0965,
        0xb0805b0695b0525b03b5b0255b00e5aff85afe15afcb5afb55af9e5af885af72,
        0x5af5d5af475af315af1b5af065aef05aedb5aec55aeb05ae9b5ae865ae715ae5,
        0xc5ae475ae325ae1d5ae095adf45ade05adcb5adb75ada35ad8e5ad7a5ad665ad,
        0x525ad3f5ad2b5ad175ad035acf05acdc5acc95acb65aca35ac8f5ac7c5ac695a,
        0xc575ac445ac315ac1e5ac0c5abf95abe75abd45abc25abb05ab9e5ab8c5ab7a5,
        0xab685ab565ab455ab335ab215ab105aafe5aaed5aadc5aacb5aaba5aaa95aa98,
        0x5aa875aa765aa665aa555aa445aa345aa245aa135aa035a9f35a9e35a9d35a9c,
        0x35a9b45a9a45a9945a9855a9755a9665a9575a9475a9385a9295a91a5a90b5a8,
        0xfc5a8ee5a8df5a8d05a8c25a8b45a8a55a8975a8895a87b5a86d5a85f5a8515a,
        0x8435a8365a8285a81a5a80d5a8005a7f25a7e55a7d85a7cb5a7be5a7b15a7a55,
        0xa7985a78b5a77f5a7725a7665a75a5a74d5a7415a7355a7295a71d5a7125a706,
        0x5a6fa5a6ef5a6e35a6d85a6cd5a6c25a6b75a6ab5a6a15a6965a68b5a6805a67,
        0x65a66b5a6615a6565a64c5a6425a6385a62e5a6245a61a5a6105a6075a5fd5a5,
        0xf45a5ea5a5e15a5d85a5ce5a5c55a5bc5a5b35a5ab5a5a25a5995a5915a5885a,
        0x5805a5785a56f5a5675a55f5a5575a54f5a5485a5405a5385a5315a5295a5225,
        0xa51b5a5145a50d5a5065a4ff5a4f85a4f15a4eb5a4e45a4de5a4d75a4d15a4cb,
        0x5a4c55a4bf5a4b95a4b35a4ad5a4a85a4a25a49d5a4975a4925a48d5a4885a48,
        0x35a47e5a4795a4745a4705a46b5a4675a4625a45e5a45a5a4565a4525a44e5a4,
        0x4a5a4465a4435a43f5a43c5a4385a4355a4325a42f5a42c5a4295a4265a4245a,
        0x4215a41f5a41c5a41a5a4185a4165a4145a4125a4105a40e5a40d5a40b5a40a5,
        0xa4085a4075a4065a4055a4045a4035a4025a4025a4015a4015a4005a4005a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6500064ffe64ffc64ff864ff364fed64fe564fdc64fd264fc764fbb64fad64f9,
        0xe64f8e64f7d64f6a64f5664f4264f2c64f1464efc64ee264ec864eac64e8f64e,
        0x7164e5264e3264e1064dee64dca64da664d8064d5a64d3264d0a64ce064cb564,
        0xc8a64c5d64c3064c0264bd264ba264b7164b3f64b0c64ad864aa364a6e64a386,
        0x4a00649c864990649566491c648e1648a5648696482b647ed647af6476f6472f,
        0x646ef646ad6466b64629645e6645a26455e64519644d36448d64447643ff643b,
        0x86437064327642de642946424a64200641b5641696411d640d1640856403863f,
        0xea63f9c63f4e63f0063eb163e6263e1263dc263d7263d2263cd163c8063c2f63,
        0xbdd63b8b63b3963ae763a9563a42639ef6399c63948638f5638a16384d637f96,
        0x37a563750636fc636a763652635fd635a863553634fd634a863452633fd633a7,
        0x63351632fb632a56324f631f9631a26314c630f66309f6304962ff362f9c62f4,
        0x662eef62e9862e4262deb62d9562d3e62ce762c9162c3a62be462b8d62b3662a,
        0xe062a8962a33629dc629866292f628d9628836282d627d6627806272a626d462,
        0x67e62628625d26257c62526624d16247b62426623d06237b62326622d06227b6,
        0x2226621d16217c62127620d36207e6202a61fd561f8161f2d61ed961e8561e31,
        0x61ddd61d8961d3661ce261c8f61c3c61be961b9661b4361af061a9d61a4b619f,
        0x9619a66195461902618b06185e6180d617bb6176a61719616c76167661626615,
        0xd56158461534614e36149361443613f3613a36135461304612b5612656121661,
        0x1c7611786112a610db6108d6103f60ff060fa260f5460f0760eb960e6c60e1e6,
        0x0dd160d8460d3760ceb60c9e60c5260c0560bb960b6d60b2160ad660a8a60a3f,
        0x609f3609a86095d60912608c86087d60833607e86079e607546070b606c16067,
        0x76062e605e56059c605536050a604c16047960430603e8603a06035860310602,
        0xc8602816023a601f2601ab601646011e600d7600906004a600045ffbe5ff785f,
        0xf325feec5fea75fe625fe1c5fdd75fd925fd4e5fd095fcc45fc805fc3c5fbf85,
        0xfbb45fb705fb2c5fae95faa55fa625fa1f5f9dc5f9995f9575f9145f8d25f88f,
        0x5f84d5f80b5f7ca5f7885f7465f7055f6c45f6825f6415f6005f5c05f57f5f53,
        0xf5f4fe5f4be5f47e5f43e5f3fe5f3bf5f37f5f3405f3005f2c15f2825f2435f2,
        0x055f1c65f1885f1495f10b5f0cd5f08f5f0515f0145efd65ef995ef5b5ef1e5e,
        0xee15eea45ee685ee2b5edee5edb25ed765ed3a5ecfe5ecc25ec865ec4a5ec0f5,
        0xebd45eb985eb5d5eb225eae75eaad5ea725ea385e9fd5e9c35e9895e94f5e915,
        0x5e8db5e8a25e8685e82f5e7f65e7bd5e7845e74b5e7125e6d95e6a15e6685e63,
        0x05e5f85e5c05e5885e5505e5195e4e15e4aa5e4725e43b5e4045e3cd5e3965e3,
        0x605e3295e2f25e2bc5e2865e2505e21a5e1e45e1ae5e1785e1435e10d5e0d85e,
        0x0a35e06e5e0395e0045dfcf5df9a5df665df315defd5dec95de955de615de2d5,
        0xddf95ddc65dd925dd5f5dd2c5dcf85dcc55dc925dc5f5dc2d5dbfa5dbc85db95,
        0x5db635db315daff5dacd5da9b5da695da375da065d9d45d9a35d9725d9415d91,
        0x05d8df5d8ae5d87d5d84d5d81c5d7ec5d7bc5d78b5d75b5d72c5d6fc5d6cc5d6,
        0x9c5d66d5d63d5d60e5d5df5d5b05d5815d5525d5235d4f45d4c65d4975d4695d,
        0x43a5d40c5d3de5d3b05d3825d3555d3275d2f95d2cc5d29e5d2715d2445d2175,
        0xd1ea5d1bd5d1905d1645d1375d10b5d0de5d0b25d0865d05a5d02e5d0025cfd6,
        0x5cfaa5cf7f5cf535cf285cefc5ced15cea65ce7b5ce505ce255cdfb5cdd05cda,
        0x65cd7b5cd515cd265ccfc5ccd25cca85cc7e5cc555cc2b5cc015cbd85cbaf5cb,
        0x855cb5c5cb335cb0a5cae15cab85ca905ca675ca3e5ca165c9ee5c9c55c99d5c,
        0x9755c94d5c9255c8fd5c8d65c8ae5c8865c85f5c8385c8105c7e95c7c25c79b5,
        0xc7745c74e5c7275c7005c6da5c6b35c68d5c6675c6405c61a5c5f45c5ce5c5a9,
        0x5c5835c55d5c5385c5125c4ed5c4c85c4a35c47d5c4585c4345c40f5c3ea5c3c,
        0x55c3a15c37c5c3585c3345c30f5c2eb5c2c75c2a35c27f5c25c5c2385c2145c1,
        0xf15c1cd5c1aa5c1875c1645c1405c11d5c0fb5c0d85c0b55c0925c0705c04d5c,
        0x02b5c0095bfe65bfc45bfa25bf805bf5e5bf3d5bf1b5bef95bed85beb65be955,
        0xbe745be525be315be105bdef5bdce5bdae5bd8d5bd6c5bd4c5bd2b5bd0b5bceb,
        0x5bcca5bcaa5bc8a5bc6a5bc4b5bc2b5bc0b5bbeb5bbcc5bbac5bb8d5bb6e5bb4,
        0xf5bb305bb115baf25bad35bab45ba955ba775ba585ba3a5ba1b5b9fd5b9df5b9,
        0xc15b9a35b9855b9675b9495b92b5b90e5b8f05b8d35b8b55b8985b87b5b85e5b,
        0x8405b8235b8075b7ea5b7cd5b7b05b7945b7775b75b5b73f5b7225b7065b6ea5,
        0xb6ce5b6b25b6965b67b5b65f5b6435b6285b60c5b5f15b5d65b5ba5b59f5b584,
        0x5b5695b54e5b5345b5195b4fe5b4e45b4c95b4af5b4945b47a5b4605b4465b42,
        0xc5b4125b3f85b3de5b3c55b3ab5b3925b3785b35f5b3465b32c5b3135b2fa5b2,
        0xe15b2c85b2b05b2975b27e5b2665b24d5b2355b21c5b2045b1ec5b1d45b1bc5b,
        0x1a45b18c5b1745b15d5b1455b12e5b1165b0ff5b0e75b0d05b0b95b0a25b08b5,
        0xb0745b05d5b0475b0305b0195b0035afec5afd65afc05afaa5af935af7d5af67,
        0x5af525af3c5af265af105aefb5aee55aed05aebb5aea55ae905ae7b5ae665ae5,
        0x15ae3c5ae285ae135adfe5adea5add55adc15adad5ad995ad845ad705ad5c5ad,
        0x495ad355ad215ad0d5acfa5ace65acd35acbf5acac5ac995ac865ac735ac605a,
        0xc4d5ac3a5ac285ac155ac025abf05abde5abcb5abb95aba75ab955ab835ab715,
        0xab5f5ab4d5ab3c5ab2a5ab195ab075aaf65aae55aad35aac25aab15aaa05aa8f,
        0x5aa7f5aa6e5aa5d5aa4d5aa3c5aa2c5aa1c5aa0b5a9fb5a9eb5a9db5a9cb5a9b,
        0xb5a9ac5a99c5a98c5a97d5a96d5a95e5a94f5a9405a9315a9225a9135a9045a8,
        0xf55a8e65a8d85a8c95a8bb5a8ac5a89e5a8905a8825a8745a8665a8585a84a5a,
        0x83c5a82f5a8215a8145a8065a7f95a7ec5a7df5a7d25a7c55a7b85a7ab5a79e5,
        0xa7925a7855a7785a76c5a7605a7545a7475a73b5a72f5a7235a7185a70c5a700,
        0x5a6f55a6e95a6de5a6d25a6c75a6bc5a6b15a6a65a69b5a6905a6865a67b5a67,
        0x05a6665a65c5a6515a6475a63d5a6335a6295a61f5a6155a60b5a6025a5f85a5,
        0xef5a5e55a5dc5a5d35a5ca5a5c15a5b85a5af5a5a65a59e5a5955a58c5a5845a,
        0x57c5a5735a56b5a5635a55b5a5535a54c5a5445a53c5a5355a52d5a5265a51e5,
        0xa5175a5105a5095a5025a4fb5a4f55a4ee5a4e75a4e15a4da5a4d45a4ce5a4c8,
        0x5a4c25a4bc5a4b65a4b05a4ab5a4a55a49f5a49a5a4955a48f5a48a5a4855a48,
        0x05a47b5a4775a4725a46d5a4695a4655a4605a45c5a4585a4545a4505a44c5a4,
        0x485a4455a4415a43e5a43a5a4375a4345a4315a42e5a42b5a4285a4255a4225a,
        0x4205a41e5a41b5a4195a4175a4155a4135a4115a40f5a40d5a40c5a40a5a4095,
        0xa4085a4075a4055a4045a4045a4035a4025a4025a4015a4015a4005a4005a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 73 116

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
        checkHeight grid (reachTick 73 116) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 73 116 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 73 116 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 73 116 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P116
