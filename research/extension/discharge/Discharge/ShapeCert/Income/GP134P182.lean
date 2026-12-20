import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fc757f1757df757c5757a47577d7574e75718756dc756997564f7560,
        0x0755aa7554f754ed754877541b753aa75334752b97523b751b875131750a6750,
        0x1874f8774ef274e5a74dc074d2374c8374be274b3e74a99749f2749497489f74,
        0x7f4747477469a745eb7453c7448d743dc7432b7427a741c8741177406573fb37,
        0x3f0173e4f73d9e73cec73c3b73b8a73ada73a2a7397a738cb7381c7376e736c1,
        0x7361473567734bc7341173367732bd732147316c730c57301f72f7972ed472e3,
        0x072d8d72ceb72c4972ba872b0972a6a729cc7292e72892727f67275b726c2726,
        0x2972591724f972463723cd72338722a5722127217f720ee7205d71fce71f3f71,
        0xeb171e2471d9771d0c71c8171bf771b6e71ae571a5e719d771951718cb718477,
        0x17c371740716be7163c715bb7153b714bc7143d713bf71342712c57124a711ce,
        0x71154710da7106170fe970f7170efa70e8370e0d70d9870d2470cb070c3d70bc,
        0xa70b5870ae670a7570a057099570926708b87084a707dd707707070470698706,
        0x2d705c270558704ef704867041d703b67034e702e7702817021b701b67015170,
        0x0ed70089700266ffc36ff606feff6fe9d6fe3c6fddc6fd7c6fd1c6fcbd6fc5e6,
        0xfc006fba36fb456fae86fa8c6fa306f9d46f9796f91e6f8c46f86a6f8116f7b7,
        0x6f75f6f7066f6af6f6576f6006f5a96f5536f4fd6f4a76f4526f3fd6f3a96f35,
        0x56f3016f2ae6f25a6f2086f1b66f1646f1126f0c16f0706f01f6efcf6ef7f6ef,
        0x306eee06ee916ee436edf56eda76ed596ed0c6ecbf6ec726ec266ebda6eb8e6e,
        0xb436eaf86eaad6ea626ea186e9ce6e9846e93b6e8f26e8a96e8616e8196e7d16,
        0xe7896e7426e6fb6e6b46e66d6e6276e5e16e59b6e5566e5116e4cc6e4876e442,
        0x6e3fe6e3ba6e3776e3336e2f06e2ad6e26b6e2286e1e66e1a46e1626e1216e0e,
        0x06e09f6e05e6e01d6dfdd6df9d6df5d6df1e6dede6de9f6de606de226dde36dd,
        0xa56dd676dd296dcec6dcae6dc716dc346dbf76dbbb6db7f6db426db076dacb6d,
        0xa8f6da546da196d9de6d9a36d9696d92f6d8f56d8bb6d8816d8486d80e6d7d56,
        0xd79c6d7636d72b6d6f36d6ba6d6826d64b6d6136d5dc6d5a46d56d6d5366d500,
        0x6d4c96d4936d45c6d4266d3f16d3bb6d3866d3506d31b6d2e66d2b16d27d6d24,
        0x86d2146d1e06d1ac6d1786d1446d1116d0de6d0aa6d0776d0456d0126cfdf6cf,
        0xad6cf7b6cf496cf176cee56ceb36ce826ce516ce206cdef6cdbe6cd8d6cd5d6c,
        0xd2c6ccfc6cccc6cc9c6cc6c6cc3d6cc0d6cbde6cbae6cb7f6cb506cb226caf36,
        0xcac46ca966ca686ca3a6ca0c6c9de6c9b06c9836c9556c9286c8fb6c8ce6c8a1,
        0x6c8746c8486c81b6c7ef6c7c26c7966c76a6c73f6c7136c6e76c6bc6c6906c66,
        0x56c63a6c60f6c5e46c5ba6c58f6c5656c53a6c5106c4e66c4bc6c4926c4686c4,
        0x3f6c4156c3ec6c3c36c3996c3706c3476c31f6c2f66c2cd6c2a56c27d6c2546c,
        0x22c6c2046c1dc6c1b56c18d6c1656c13e6c1176c0ef6c0c86c0a16c07a6c0546,
        0xc02d6c0066bfe06bfba6bf936bf6d6bf476bf216befb6bed66beb06be8b6be65,
        0x6be406be1b6bdf66bdd16bdac6bd876bd626bd3e6bd196bcf56bcd06bcac6bc8,
        0x86bc646bc406bc1d6bbf96bbd56bbb26bb8e6bb6b6bb486bb256bb026badf6ba,
        0xbc6ba996ba776ba546ba326ba0f6b9ed6b9cb6b9a96b9876b9656b9436b9216b,
        0x9006b8de6b8bd6b89c6b87a6b8596b8386b8176b7f66b7d56b7b56b7946b7736,
        0xb7536b7336b7126b6f26b6d26b6b26b6926b6726b6536b6336b6136b5f46b5d4,
        0x6b5b56b5966b5776b5586b5396b51a6b4fb6b4dc6b4be6b49f6b4806b4626b44,
        0x46b4256b4076b3e96b3cb6b3ad6b38f6b3726b3546b3366b3196b2fb6b2de6b2,
        0xc16b2a46b2866b2696b24c6b2306b2136b1f66b1d96b1bd6b1a06b1846b1676b,
        0x14b6b12f6b1136b0f76b0db6b0bf6b0a36b0876b06c6b0506b0356b0196affe6,
        0xafe36afc76afac6af916af766af5b6af406af266af0b6aef06aed66aebb6aea1,
        0x6ae866ae6c6ae526ae386ae1e6ae046adea6add06adb66ad9d6ad836ad696ad5,
        0x06ad376ad1d6ad046aceb6acd26acb96aca06ac876ac6e6ac556ac3c6ac246ac,
        0x0b6abf36abda6abc26aba96ab916ab796ab616ab496ab316ab196ab016aae96a,
        0xad26aaba6aaa26aa8b6aa736aa5c6aa456aa2d6aa166a9ff6a9e86a9d16a9ba6,
        0xa9a36a98d6a9766a95f6a9496a9326a91c6a9056a8ef6a8d96a8c26a8ac6a896,
        0x6a8806a86a6a8546a83f6a8296a8136a7fd6a7e86a7d26a7bd6a7a86a7926a77,
        0xd6a7686a7536a73e6a7296a7146a6ff6a6ea6a6d56a6c16a6ac6a6976a6836a6,
        0x6e6a65a6a6466a6316a61d6a6096a5f56a5e16a5cd6a5b96a5a56a5916a57e6a,
        0x56a6a5566a5436a52f6a51c6a5096a4f56a4e26a4cf6a4bc6a4a96a4966a4836,
        0xa4706a45d6a44a6a4376a4256a4126a4006a3ed6a3db6a3c86a3b66a3a46a392,
        0x6a3806a36e6a35c6a34a6a3386a3266a3146a3026a2f16a2df6a2ce6a2bc6a2a,
        0xb6a2996a2886a2776a2656a2546a2436a2326a2216a2106a1ff6a1ef6a1de6a1,
        0xcd6a1bd6a1ac6a19c6a18b6a17b6a16a6a15a6a14a6a13a6a1296a1196a1096a,
        0x0f96a0ea6a0da6a0ca6a0ba6a0aa6a09b6a08b6a07c6a06c6a05d6a04e6a03e6,
        0xa02f6a0206a0116a00269ff369fe469fd569fc669fb769fa969f9a69f8b69f7d,
        0x69f6e69f6069f5169f4369f3569f2669f1869f0a69efc69eee69ee069ed269ec,
        0x469eb769ea969e9b69e8d69e8069e7269e6569e5869e4a69e3d69e3069e2269e,
        0x1569e0869dfb69dee69de169dd469dc869dbb69dae69da169d9569d8869d7c69,
        0xd6f69d6369d5769d4a69d3e69d3269d2669d1a69d0e69d0269cf669cea69cde6,
        0x9cd369cc769cbb69cb069ca469c9969c8d69c8269c7769c6c69c6069c5569c4a,
        0x69c3f69c3469c2969c1e69c1469c0969bfe69bf369be969bde69bd469bc969bb,
        0xf69bb569baa69ba069b9669b8c69b8269b7869b6e69b6469b5a69b5069b4769b,
        0x3d69b3369b2a69b2069b1769b0d69b0469afb69af269ae869adf69ad669acd69,
        0xac469abb69ab269aaa69aa169a9869a9069a8769a7e69a7669a6d69a6569a5d6,
        0x9a5569a4c69a4469a3c69a3469a2c69a2469a1c69a1469a0d69a05699fd699f6,
        0x699ee699e7699df699d8699d0699c9699c2699bb699b4699ad699a66999f6999,
        0x8699916998a699846997d699766997069969699636995c69956699506994a699,
        0x436993d69937699316992b69925699206991a699146990e6990969903698fe69,
        0x8f8698f3698ee698e8698e3698de698d9698d4698cf698ca698c5698c0698bc6,
        0x98b7698b2698ae698a9698a5698a06989c69898698946988f6988b6988769883,
        0x6987f6987b6987869874698706986c6986969865698626985e6985b698586985,
        0x5698516984e6984b698486984569842698406983d6983a698376983569832698,
        0x306982d6982b69829698276982569822698206981e6981c6981b698196981769,
        0x8156981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757fe757f7757e8757d2757b5757907576575733756fa756ba7567475627755d,
        0x57557c7551e754ba75450753e27536f752f77527a751f975174750eb7505f74f,
        0xcf74f3c74ea674e0d74d7174cd374c3274b9074aeb74a457499d748f47484974,
        0x79d746f07464274593744e47443474383742d2742217416f740bd7400b73f597,
        0x3ea873df673d4573c9373be273b3173a81739d17392273873737c5737177366a,
        0x735bd7351173466733bb7331173268731c0731187307272fcc72f2672e8272dd,
        0xe72d3c72c9a72bf972b5872ab972a1a7297d728e072844727a97270e72675725,
        0xdc72545724ae7241872383722ee7225b721c872136720a67201571f8671ef871,
        0xe6a71ddd71d5171cc671c3c71bb271b2971aa171a1a719947190e71889718057,
        0x1781716ff7167d715fc7157b714fb7147c713fe7138071304712877120c71191,
        0x711177109e7102570fad70f3570ebe70e4870dd370d5e70cea70c7670c0370b9,
        0x170b1f70aae70a3d709cd7095e708ef7088170813707a67073a706ce70662705,
        0xf77058d70523704ba70452703e9703827031b702b47024e701e8701837011f70,
        0x0bb700576fff46ff926ff2f6fece6fe6d6fe0c6fdac6fd4c6fced6fc8e6fc2f6,
        0xfbd16fb746fb176faba6fa5e6fa026f9a76f94c6f8f16f8976f83d6f7e46f78b,
        0x6f7336f6da6f6836f62b6f5d46f57e6f5286f4d26f47d6f4286f3d36f37f6f32,
        0xb6f2d76f2846f2316f1df6f18c6f13b6f0e96f0986f0476eff76efa76ef576ef,
        0x086eeb96ee6a6ee1c6edce6ed806ed326ece56ec986ec4c6ec006ebb46eb686e,
        0xb1d6ead26ea876ea3d6e9f36e9a96e9606e9166e8ce6e8856e83d6e7f56e7ad6,
        0xe7656e71e6e6d76e6906e64a6e6046e5be6e5786e5336e4ee6e4a96e4656e420,
        0x6e3dc6e3986e3556e3126e2cf6e28c6e2496e2076e1c56e1836e1426e1006e0b,
        0xf6e07e6e03e6dffd6dfbd6df7d6df3e6defe6debf6de806de416de026ddc46dd,
        0x866dd486dd0a6dccd6dc906dc536dc166dbd96db9d6db606db246dae96daad6d,
        0xa726da366d9fc6d9c16d9866d94c6d9126d8d86d89e6d8646d82b6d7f26d7b96,
        0xd7806d7476d70f6d6d66d69e6d6666d62f6d5f76d5c06d5896d5526d51b6d4e4,
        0x6d4ae6d4786d4416d40c6d3d66d3a06d36b6d3366d3016d2cc6d2976d2626d22,
        0xe6d1fa6d1c66d1926d15e6d12b6d0f76d0c46d0916d05e6d02b6cff96cfc66cf,
        0x946cf626cf306cefe6cecc6ce9b6ce696ce386ce076cdd66cda56cd756cd446c,
        0xd146cce46ccb46cc846cc546cc256cbf56cbc66cb976cb686cb396cb0a6cadc6,
        0xcaad6ca7f6ca516ca236c9f56c9c76c9996c96c6c93f6c9116c8e46c8b76c88b,
        0x6c85e6c8316c8056c7d96c7ac6c7806c7546c7296c6fd6c6d16c6a66c67b6c65,
        0x06c6256c5fa6c5cf6c5a46c57a6c54f6c5256c4fb6c4d16c4a76c47d6c4536c4,
        0x2a6c4006c3d76c3ae6c3856c35c6c3336c30a6c2e26c2b96c2916c2686c2406c,
        0x2186c1f06c1c86c1a16c1796c1526c12a6c1036c0dc6c0b56c08e6c0676c0406,
        0xc01a6bff36bfcd6bfa66bf806bf5a6bf346bf0e6bee96bec36be9d6be786be52,
        0x6be2d6be086bde36bdbe6bd996bd756bd506bd2b6bd076bce36bcbe6bc9a6bc7,
        0x66bc526bc2e6bc0b6bbe76bbc36bba06bb7d6bb596bb366bb136baf06bacd6ba,
        0xab6ba886ba656ba436ba206b9fe6b9dc6b9ba6b9986b9766b9546b9326b9116b,
        0x8ef6b8ce6b8ac6b88b6b86a6b8496b8286b8076b7e66b7c56b7a46b7846b7636,
        0xb7436b7236b7026b6e26b6c26b6a26b6826b6626b6436b6236b6046b5e46b5c5,
        0x6b5a56b5866b5676b5486b5296b50a6b4ec6b4cd6b4ae6b4906b4716b4536b43,
        0x56b4166b3f86b3da6b3bc6b39e6b3816b3636b3456b3286b30a6b2ed6b2cf6b2,
        0xb26b2956b2786b25b6b23e6b2216b2046b1e86b1cb6b1af6b1926b1766b1596b,
        0x13d6b1216b1056b0e96b0cd6b0b16b0956b07a6b05e6b0426b0276b00c6aff06,
        0xafd56afba6af9f6af846af696af4e6af336af186aefe6aee36aec86aeae6ae94,
        0x6ae796ae5f6ae456ae2b6ae116adf76addd6adc36adaa6ad906ad766ad5d6ad4,
        0x36ad2a6ad116acf76acde6acc56acac6ac936ac7a6ac616ac496ac306ac176ab,
        0xff6abe66abce6abb66ab9d6ab856ab6d6ab556ab3d6ab256ab0d6aaf56aadd6a,
        0xac66aaae6aa976aa7f6aa686aa506aa396aa226aa0b6a9f46a9dd6a9c66a9af6,
        0xa9986a9816a96b6a9546a93d6a9276a9106a8fa6a8e46a8ce6a8b76a8a16a88b,
        0x6a8756a85f6a8496a8346a81e6a8086a7f36a7dd6a7c86a7b26a79d6a7886a77,
        0x26a75d6a7486a7336a71e6a7096a6f46a6e06a6cb6a6b66a6a26a68d6a6796a6,
        0x646a6506a63b6a6276a6136a5ff6a5eb6a5d76a5c36a5af6a59b6a5886a5746a,
        0x5606a54d6a5396a5266a5126a4ff6a4ec6a4d86a4c56a4b26a49f6a48c6a4796,
        0xa4666a4546a4416a42e6a41c6a4096a3f66a3e46a3d26a3bf6a3ad6a39b6a389,
        0x6a3776a3656a3536a3416a32f6a31d6a30b6a2fa6a2e86a2d66a2c56a2b36a2a,
        0x26a2916a27f6a26e6a25d6a24c6a23b6a22a6a2196a2086a1f76a1e66a1d66a1,
        0xc56a1b46a1a46a1936a1836a1726a1626a1526a1426a1326a1216a1116a1016a,
        0x0f16a0e26a0d26a0c26a0b26a0a36a0936a0846a0746a0656a0556a0466a0376,
        0xa0286a0186a00969ffa69feb69fdc69fcd69fbf69fb069fa169f9369f8469f75,
        0x69f6769f5969f4a69f3c69f2e69f1f69f1169f0369ef569ee769ed969ecb69eb,
        0xd69eb069ea269e9469e8769e7969e6c69e5e69e5169e4469e3669e2969e1c69e,
        0x0f69e0269df569de869ddb69dce69dc169db469da869d9b69d8f69d8269d7669,
        0xd6969d5d69d5169d4469d3869d2c69d2069d1469d0869cfc69cf069ce469cd96,
        0x9ccd69cc169cb669caa69c9f69c9369c8869c7c69c7169c6669c5b69c5069c45,
        0x69c3a69c2f69c2469c1969c0e69c0369bf969bee69be469bd969bcf69bc469bb,
        0xa69bb069ba569b9b69b9169b8769b7d69b7369b6969b5f69b5569b4c69b4269b,
        0x3869b2f69b2569b1c69b1269b0969aff69af669aed69ae469adb69ad269ac969,
        0xac069ab769aae69aa569a9d69a9469a8b69a8369a7a69a7269a6969a6169a596,
        0x9a5069a4869a4069a3869a3069a2869a2069a1869a1169a0969a01699f9699f2,
        0x699ea699e3699dc699d4699cd699c6699be699b7699b0699a9699a26999b6999,
        0x46998e69987699806997a699736996c699666996069959699536994d69946699,
        0x406993a699346992e69928699226991d69917699116990c6990669901698fb69,
        0x8f6698f0698eb698e6698e1698dc698d6698d1698cd698c8698c3698be698b96,
        0x98b5698b0698ab698a7698a36989e6989a69896698916988d698896988569881,
        0x6987d6987969876698726986e6986b6986769864698606985d69859698566985,
        0x3698506984d6984a6984769844698416983e6983b69839698366983469831698,
        0x2f6982c6982a698286982669823698216981f6981d6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 182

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
        checkHeight grid (reachTick 134 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 182 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 182 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 182 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 182 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 182 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 182 :=
    (Slice.join 137663
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P182
