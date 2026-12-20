import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fb763eb763d1763ad7637f7634776305762ba7626676208761a27613,
        0x5760bf7604175fbc75f3075e9e75e0675d6875cc475c1b75b6e75abd75a07759,
        0x4d75891757d17570e7564875581754b7753ec7531f7525175181750b174fe074,
        0xf0e74e3c74d6974c9674bc374af074a1e7494b74879747a7746d674606745367,
        0x446774398742cb741fe741327406773f9e73ed573e0d73d4773c8173bbd73af9,
        0x73a3773976738b7737f87373a7367e735c37350a734517339a732e47322f7317,
        0xb730c87301772f6772eb872e0b72d5e72cb372c0872b5f72ab872a117296b728,
        0xc77282472781726e072640725a17250372467723cb7233072297721fe7216772,
        0x0d07203a71fa671f1271e8071dee71d5e71cce71c3f71bb171b2471a9871a0d7,
        0x1983718f971871717e971763716dd71658715d371550714cd7144b713ca7134a,
        0x712cb7124c711ce71151710d57105970fde70f6470eea70e7170df970d8270d0,
        0xb70c9570c2070bab70b3770ac470a51709df7096e708fd7088d7081e707af707,
        0x40706d370666705f97058d70522704b77044d703e37037a70312702aa7024270,
        0x1db701757010f700aa700456ffe16ff7d6ff1a6feb76fe556fdf36fd926fd316,
        0xfcd06fc716fc116fbb26fb546faf66fa986fa3b6f9df6f9826f9276f8cb6f870,
        0x6f8166f7bc6f7626f7096f6b06f6586f6006f5a86f5516f4fa6f4a46f44e6f3f,
        0x86f3a36f34e6f2fa6f2a66f2526f1ff6f1ac6f1596f1076f0b56f0636f0126ef,
        0xc16ef716ef216eed16ee816ee326ede36ed956ed476ecf96ecac6ec5e6ec126e,
        0xbc56eb796eb2d6eae16ea966ea4b6ea016e9b66e96c6e9226e8d96e8906e8476,
        0xe7fe6e7b66e76e6e7266e6df6e6986e6516e60a6e5c46e57e6e5386e4f26e4ad,
        0x6e4686e4236e3df6e39b6e3576e3136e2d06e28d6e24a6e2076e1c46e1826e14,
        0x06e0ff6e0bd6e07c6e03b6dffa6dfba6df7a6df3a6defa6deba6de7b6de3c6dd,
        0xfd6ddbe6dd806dd426dd046dcc66dc886dc4b6dc0e6dbd16db946db586db1c6d,
        0xae06daa46da686da2d6d9f16d9b66d97c6d9416d9076d8cc6d8926d8596d81f6,
        0xd7e56d7ac6d7736d73a6d7026d6c96d6916d6596d6216d5e96d5b26d57a6d543,
        0x6d50c6d4d56d49f6d4686d4326d3fc6d3c66d3906d35b6d3256d2f06d2bb6d28,
        0x66d2526d21d6d1e96d1b46d1806d14d6d1196d0e56d0b26d07f6d04c6d0196cf,
        0xe66cfb46cf816cf4f6cf1d6ceeb6ceb96ce876ce566ce256cdf46cdc26cd926c,
        0xd616cd306cd006ccd06cca06cc706cc406cc106cbe16cbb16cb826cb536cb246,
        0xcaf56cac66ca986ca696ca3b6ca0d6c9df6c9b16c9846c9566c9296c8fb6c8ce,
        0x6c8a16c8746c8476c81b6c7ee6c7c26c7966c76a6c73e6c7126c6e66c6bb6c68,
        0xf6c6646c6396c60d6c5e26c5b86c58d6c5626c5386c50e6c4e36c4b96c48f6c4,
        0x656c43c6c4126c3e96c3bf6c3966c36d6c3446c31b6c2f26c2c96c2a16c2786c,
        0x2506c2286c2006c1d86c1b06c1886c1616c1396c1126c0ea6c0c36c09c6c0756,
        0xc04e6c0276c0016bfda6bfb46bf8e6bf676bf416bf1b6bef56bed06beaa6be84,
        0x6be5f6be396be146bdef6bdca6bda56bd806bd5b6bd376bd126bcee6bcc96bca,
        0x56bc816bc5d6bc396bc156bbf16bbce6bbaa6bb876bb636bb406bb1d6bafa6ba,
        0xd76bab46ba916ba6e6ba4c6ba296ba076b9e56b9c26b9a06b97e6b95c6b93b6b,
        0x9196b8f76b8d66b8b46b8936b8716b8506b82f6b80e6b7ed6b7cc6b7ab6b78b6,
        0xb76a6b74a6b7296b7096b6e96b6c96b6a96b6896b6696b6496b6296b60a6b5ea,
        0x6b5cb6b5ab6b58c6b56d6b54e6b52f6b5106b4f16b4d26b4b36b4956b4766b45,
        0x86b4396b41b6b3fd6b3df6b3c16b3a36b3856b3676b34a6b32c6b30e6b2f16b2,
        0xd36b2b66b2996b27c6b25f6b2426b2256b2086b1eb6b1cf6b1b26b1956b1796b,
        0x15d6b1406b1246b1086b0ec6b0d06b0b46b0986b07c6b0616b0456b02a6b00e6,
        0xaff36afd76afbc6afa16af866af6b6af506af356af1a6af006aee56aeca6aeb0,
        0x6ae956ae7b6ae616ae476ae2c6ae126adf86addf6adc56adab6ad916ad786ad5,
        0xe6ad446ad2b6ad126acf86acdf6acc66acad6ac946ac7b6ac626ac496ac316ac,
        0x186abff6abe76abce6abb66ab9e6ab856ab6d6ab556ab3d6ab256ab0d6aaf56a,
        0xade6aac66aaae6aa976aa7f6aa686aa506aa396aa226aa0b6a9f36a9dc6a9c56,
        0xa9ae6a9986a9816a96a6a9536a93d6a9266a9106a8f96a8e36a8cd6a8b76a8a1,
        0x6a88a6a8746a85e6a8496a8336a81d6a8076a7f26a7dc6a7c76a7b16a79c6a78,
        0x66a7716a75c6a7476a7326a71d6a7086a6f36a6de6a6c96a6b56a6a06a68c6a6,
        0x776a6636a64e6a63a6a6266a6116a5fd6a5e96a5d56a5c16a5ad6a5996a5866a,
        0x5726a55e6a54b6a5376a5246a5106a4fd6a4ea6a4d66a4c36a4b06a49d6a48a6,
        0xa4776a4646a4516a43f6a42c6a4196a4076a3f46a3e26a3cf6a3bd6a3ab6a399,
        0x6a3866a3746a3626a3506a33e6a32c6a31b6a3096a2f76a2e56a2d46a2c26a2b,
        0x16a29f6a28e6a27d6a26b6a25a6a2496a2386a2276a2166a2056a1f46a1e46a1,
        0xd36a1c26a1b26a1a16a1916a1806a1706a15f6a14f6a13f6a12f6a11f6a10f6a,
        0x0ff6a0ef6a0df6a0cf6a0bf6a0af6a0a06a0906a0816a0716a0626a0526a0436,
        0xa0346a0256a0156a00669ff769fe869fd969fca69fbc69fad69f9e69f8f69f81,
        0x69f7269f6469f5569f4769f3969f2a69f1c69f0e69f0069ef269ee469ed669ec,
        0x869eba69ead69e9f69e9169e8469e7669e6869e5b69e4e69e4069e3369e2669e,
        0x1969e0c69dfe69df169de469dd869dcb69dbe69db169da569d9869d8b69d7f69,
        0xd7269d6669d5a69d4d69d4169d3569d2969d1d69d1169d0569cf969ced69ce16,
        0x9cd569cca69cbe69cb269ca769c9b69c9069c8569c7969c6e69c6369c5869c4c,
        0x69c4169c3669c2b69c2169c1669c0b69c0069bf669beb69be069bd669bcb69bc,
        0x169bb769bac69ba269b9869b8e69b8469b7a69b7069b6669b5c69b5269b4869b,
        0x3f69b3569b2c69b2269b1969b0f69b0669afc69af369aea69ae169ad869acf69,
        0xac669abd69ab469aab69aa269a9a69a9169a8869a8069a7769a6f69a6669a5e6,
        0x9a5669a4e69a4569a3d69a3569a2d69a2569a1d69a1669a0e69a06699fe699f7,
        0x699ef699e8699e0699d9699d1699ca699c3699bc699b5699ae699a7699a06999,
        0x9699926998b699846997e69977699706996a699636995d69957699506994a699,
        0x446993e69938699326992c69926699206991a699156990f6990969904698fe69,
        0x8f9698f4698ee698e9698e4698df698d9698d4698cf698ca698c6698c1698bc6,
        0x98b7698b3698ae698aa698a5698a16989c6989869894698906988c6988769883,
        0x6987f6987c6987869874698706986d6986969866698626985f6985b698586985,
        0x5698526984e6984b698486984569843698406983d6983a698386983569832698,
        0x306982e6982b69829698276982569822698206981e6981d6981b698196981769,
        0x8156981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fd763f3763de763bf763967636376326762df7629076237761d57616b760f,
        0xa7608075ffe75f7675ee775e5275db675d1575c6f75bc475b1575a61759aa758,
        0xef758307576f756ab755e47551b7545175385752b7751e9751187504874f7674,
        0xea474dd274cff74c2c74b5974a86749b4748e1748107473e7466d7459d744cd7,
        0x43ff743317426474198740cc7400273f3973e7073da973ce373c1e73b5a73a98,
        0x739d6739167385773799736dc7362073566734ad733f57333e73289731d47312,
        0x17306f72fbf72f0f72e6172db472d0872c5d72bb472b0b72a64729be72919728,
        0x75727d27273072690725f072552724b5724197237d722e37224a721b27211b72,
        0x08571ff071f5c71ec971e3771da671d1571c8671bf871b6a71ade71a52719c87,
        0x193e718b57182d717a67171f7169a71615715917150e7148c7140b7138a7130a,
        0x7128b7120d7118f71113710977101b70fa170f2770eae70e3570dbe70d4770cd,
        0x070c5b70be670b7170afe70a8b70a18709a670935708c570855707e670777707,
        0x097069c7062f705c370557704ec7048270418703af70346702dd702767020f70,
        0x1a870142700dc70077700136ffaf6ff4b6fee86fe866fe246fdc26fd616fd006,
        0xfca06fc416fbe26fb836fb256fac76fa6a6fa0d6f9b06f9546f8f96f89e6f843,
        0x6f7e96f78f6f7356f6dc6f6846f62c6f5d46f57d6f5266f4cf6f4796f4236f3c,
        0xe6f3796f3246f2d06f27c6f2286f1d56f1826f1306f0de6f08c6f03b6efea6ef,
        0x996ef496eef96eea96ee5a6ee0b6edbc6ed6e6ed206ecd26ec856ec386ebeb6e,
        0xb9f6eb536eb076eabc6ea716ea266e9db6e9916e9476e8fe6e8b46e86b6e8226,
        0xe7da6e7926e74a6e7026e6bb6e6746e62d6e5e76e5a16e55b6e5156e4d06e48b,
        0x6e4466e4016e3bd6e3796e3356e2f16e2ae6e26b6e2286e1e66e1a36e1616e11,
        0xf6e0de6e09d6e05b6e01b6dfda6df9a6df5a6df1a6deda6de9b6de5b6de1c6dd,
        0xde6dd9f6dd616dd236dce56dca76dc6a6dc2c6dbef6dbb36db766db3a6dafe6d,
        0xac26da866da4a6da0f6d9d46d9996d95e6d9246d8e96d8af6d8756d83c6d8026,
        0xd7c96d7906d7576d71e6d6e56d6ad6d6756d63d6d6056d5cd6d5966d55f6d528,
        0x6d4f16d4ba6d4846d44d6d4176d3e16d3ab6d3766d3406d30b6d2d66d2a16d26,
        0xc6d2376d2036d1cf6d19a6d1676d1336d0ff6d0cc6d0986d0656d0326cfff6cf,
        0xcd6cf9a6cf686cf366cf046ced26cea06ce6f6ce3d6ce0c6cddb6cdaa6cd796c,
        0xd496cd186cce86ccb86cc886cc586cc286cbf86cbc96cb9a6cb6a6cb3b6cb0c6,
        0xcade6caaf6ca816ca526ca246c9f66c9c86c99a6c96d6c93f6c9126c8e56c8b8,
        0x6c88b6c85e6c8316c8056c7d86c7ac6c7806c7546c7286c6fc6c6d06c6a56c67,
        0x96c64e6c6236c5f86c5cd6c5a26c5786c54d6c5236c4f86c4ce6c4a46c47a6c4,
        0x516c4276c3fd6c3d46c3ab6c3816c3586c32f6c3066c2de6c2b56c28d6c2646c,
        0x23c6c2146c1ec6c1c46c19c6c1746c14d6c1256c0fe6c0d76c0b06c0896c0626,
        0xc03b6c0146bfee6bfc76bfa16bf7a6bf546bf2e6bf086bee26bebd6be976be72,
        0x6be4c6be276be026bddc6bdb76bd936bd6e6bd496bd246bd006bcdc6bcb76bc9,
        0x36bc6f6bc4b6bc276bc036bbdf6bbbc6bb986bb756bb526bb2e6bb0b6bae86ba,
        0xc56baa36ba806ba5d6ba3b6ba186b9f66b9d46b9b16b98f6b96d6b94b6b92a6b,
        0x9086b8e66b8c56b8a36b8826b8616b8406b81f6b7fe6b7dd6b7bc6b79b6b77b6,
        0xb75a6b73a6b7196b6f96b6d96b6b96b6996b6796b6596b6396b6196b5fa6b5da,
        0x6b5bb6b59c6b57c6b55d6b53e6b51f6b5006b4e16b4c36b4a46b4866b4676b44,
        0x96b42a6b40c6b3ee6b3d06b3b26b3946b3766b3586b33b6b31d6b3006b2e26b2,
        0xc56b2a86b28a6b26d6b2506b2336b2166b1fa6b1dd6b1c06b1a46b1876b16b6b,
        0x14e6b1326b1166b0fa6b0de6b0c26b0a66b08a6b06f6b0536b0376b01c6b0006,
        0xafe56afca6afaf6af936af786af5d6af436af286af0d6aef26aed86aebd6aea3,
        0x6ae886ae6e6ae546ae3a6ae1f6ae056adeb6add26adb86ad9e6ad846ad6b6ad5,
        0x16ad386ad1e6ad056acec6acd36acb96aca06ac876ac6f6ac566ac3d6ac246ac,
        0x0c6abf36abdb6abc26abaa6ab926ab796ab616ab496ab316ab196ab016aae96a,
        0xad26aaba6aaa26aa8b6aa736aa5c6aa456aa2d6aa166a9ff6a9e86a9d16a9ba6,
        0xa9a36a98c6a9756a95f6a9486a9326a91b6a9056a8ee6a8d86a8c26a8ac6a895,
        0x6a87f6a8696a8546a83e6a8286a8126a7fd6a7e76a7d16a7bc6a7a66a7916a77,
        0xc6a7676a7516a73c6a7276a7126a6fd6a6e96a6d46a6bf6a6aa6a6966a6816a6,
        0x6d6a6586a6446a6306a61c6a6076a5f36a5df6a5cb6a5b76a5a36a5906a57c6a,
        0x5686a5556a5416a52d6a51a6a5076a4f36a4e06a4cd6a4ba6a4a76a4946a4816,
        0xa46e6a45b6a4486a4356a4236a4106a3fe6a3eb6a3d96a3c66a3b46a3a26a38f,
        0x6a37d6a36b6a3596a3476a3356a3236a3126a3006a2ee6a2dd6a2cb6a2ba6a2a,
        0x86a2976a2856a2746a2636a2526a2416a2306a21f6a20e6a1fd6a1ec6a1db6a1,
        0xcb6a1ba6a1a96a1996a1886a1786a1686a1576a1476a1376a1276a1176a1076a,
        0x0f76a0e76a0d76a0c76a0b76a0a86a0986a0886a0796a0696a05a6a04b6a03b6,
        0xa02c6a01d6a00e69fff69ff069fe169fd269fc369fb469fa569f9769f8869f7a,
        0x69f6b69f5d69f4e69f4069f3269f2369f1569f0769ef969eeb69edd69ecf69ec,
        0x169eb369ea669e9869e8a69e7d69e6f69e6269e5469e4769e3a69e2c69e1f69e,
        0x1269e0569df869deb69dde69dd169dc469db869dab69d9e69d9269d8569d7969,
        0xd6c69d6069d5369d4769d3b69d2f69d2369d1769d0b69cff69cf369ce769cdb6,
        0x9ccf69cc469cb869cad69ca169c9669c8a69c7f69c7469c6869c5d69c5269c47,
        0x69c3c69c3169c2669c1b69c1069c0669bfb69bf069be669bdb69bd169bc669bb,
        0xc69bb269ba769b9d69b9369b8969b7f69b7569b6b69b6169b5769b4d69b4469b,
        0x3a69b3069b2769b1d69b1469b0a69b0169af869aef69ae569adc69ad369aca69,
        0xac169ab869aaf69aa769a9e69a9569a8d69a8469a7b69a7369a6b69a6269a5a6,
        0x9a5269a4969a4169a3969a3169a2969a2169a1969a1269a0a69a02699fb699f3,
        0x699eb699e4699dc699d5699ce699c7699bf699b8699b1699aa699a36999c6999,
        0x56998e69988699816997a699746996d69967699606995a699546994d69947699,
        0x416993b699356992f69929699236991d69918699126990c6990769901698fc69,
        0x8f6698f1698ec698e6698e1698dc698d7698d2698cd698c8698c3698be698ba6,
        0x98b5698b0698ac698a7698a36989f6989a69896698926988e698896988569881,
        0x6987e6987a69876698726986e6986b6986769864698606985d6985a698566985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982c6982a698286982669824698216981f6981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 185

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
        checkHeight grid (reachTick 134 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 185 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 185 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 185 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 185 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 185 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 185 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P185
