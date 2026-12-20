import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffd76ff376fe376fcd76fb076f8e76f6576f3776f0276ec876e8876e4,
        0x376df876da876d5376cf976c9b76c3876bd176b6576af576a8276a0b76990769,
        0x13768927680e76787766fe76672765e476554764c27642e76398763007626876,
        0x1cd761327609675ff875f5a75ebb75e1b75d7a75cd975c3875b9675af475a517,
        0x59af7590d7586a757c87572575683755e17553f7549d753fc7535b752bb7521b,
        0x7517b750dc7503d74f9f74f0174e6474dc874d2c74c9174bf674b5c74ac374a2,
        0xa74992748fb74865747cf7473a746a5746127457f744ec7445b743ca7433a742,
        0xab7421d7418f741027407673fea73f5f73ed573e4c73dc473d3c73cb573c2f73,
        0xba973b2473aa073a1d7399a7391873897738177379773718736997361c7359f7,
        0x3522734a77342c733b273338732bf73247731cf73158730e27306c72ff772f83,
        0x72f0f72e9c72e2a72db872d4672cd672c6672bf672b8772b1972aab72a3e729d,
        0x172965728fa7288f72825727bb72752726e97268172619725b27254c724e6724,
        0x807241b723b772353722ef7228c7222a721c87216672105720a47204471fe571,
        0xf8671f2771ec971e6b71e0e71db171d5471cf871c9d71c4171be771b8d71b337,
        0x1ad971a8071a28719cf7197871920718c9718737181d717c7717717171c716c8,
        0x7167371620715cc7157971526714d47148271430713df7138e7133d712ed7129,
        0xd7124e711fe711af7116171113710c5710777102a70fdd70f9170f4470ef870e,
        0xad70e6270e1770dcc70d8270d3870cee70ca470c5b70c1270bca70b8270b3a70,
        0xaf270aaa70a6370a1d709d6709907094a70904708bf7087970835707f0707ac7,
        0x076770724706e07069d7065a70617705d470592705507050e704cd7048b7044a,
        0x7040a703c9703897034970309702c97028a7024b7020c701cd7018f701517011,
        0x3700d5700977005a7001d6ffe06ffa36ff676ff2b6feef6feb36fe776fe3c6fe,
        0x016fdc66fd8b6fd516fd166fcdc6fca26fc696fc2f6fbf66fbbd6fb846fb4b6f,
        0xb136fada6faa26fa6a6fa326f9fb6f9c36f98c6f9556f91e6f8e86f8b16f87b6,
        0xf8456f80f6f7d96f7a46f76e6f7396f7046f6cf6f69b6f6666f6326f5fe6f5ca,
        0x6f5966f5626f52f6f4fc6f4c86f4956f4636f4306f3fd6f3cb6f3996f3676f33,
        0x56f3036f2d26f2a16f26f6f23e6f20d6f1dd6f1ac6f17c6f14b6f11b6f0eb6f0,
        0xbb6f08c6f05c6f02d6effe6efce6efa06ef716ef426ef146eee56eeb76ee896e,
        0xe5b6ee2d6edff6edd26eda56ed776ed4a6ed1d6ecf06ecc46ec976ec6b6ec3e6,
        0xec126ebe66ebba6eb8f6eb636eb376eb0c6eae16eab66ea8b6ea606ea356ea0a,
        0x6e9e06e9b66e98b6e9616e9376e90d6e8e46e8ba6e8916e8676e83e6e8156e7e,
        0xc6e7c36e79a6e7716e7496e7216e6f86e6d06e6a86e6806e6586e6306e6096e5,
        0xe16e5ba6e5936e56c6e5446e51e6e4f76e4d06e4a96e4836e45d6e4366e4106e,
        0x3ea6e3c46e39e6e3796e3536e32d6e3086e2e36e2bd6e2986e2736e24e6e22a6,
        0xe2056e1e06e1bc6e1986e1736e14f6e12b6e1076e0e36e0bf6e09c6e0786e055,
        0x6e0316e00e6dfeb6dfc86dfa56df826df5f6df3c6df1a6def76ded56deb36de9,
        0x06de6e6de4c6de2a6de086dde76ddc56dda46dd826dd616dd3f6dd1e6dcfd6dc,
        0xdc6dcbb6dc9a6dc7a6dc596dc386dc186dbf76dbd76dbb76db976db776db576d,
        0xb376db176daf86dad86dab86da996da7a6da5a6da3b6da1c6d9fd6d9de6d9bf6,
        0xd9a16d9826d9636d9456d9266d9086d8ea6d8cc6d8ae6d8906d8726d8546d836,
        0x6d8186d7fb6d7dd6d7c06d7a26d7856d7686d74b6d72e6d7116d6f46d6d76d6b,
        0xa6d69e6d6816d6656d6486d62c6d6106d5f36d5d76d5bb6d59f6d5836d5686d5,
        0x4c6d5306d5156d4f96d4de6d4c26d4a76d48c6d4716d4566d43b6d4206d4056d,
        0x3ea6d3cf6d3b56d39a6d3806d3656d34b6d3316d3176d2fc6d2e26d2c86d2ae6,
        0xd2956d27b6d2616d2486d22e6d2146d1fb6d1e26d1c86d1af6d1966d17d6d164,
        0x6d14b6d1326d1196d1016d0e86d0cf6d0b76d09e6d0866d06e6d0556d03d6d02,
        0x56d00d6cff56cfdd6cfc56cfad6cf966cf7e6cf676cf4f6cf386cf206cf096ce,
        0xf26ceda6cec36ceac6ce956ce7e6ce676ce506ce3a6ce236ce0c6cdf66cddf6c,
        0xdc96cdb36cd9c6cd866cd706cd5a6cd446cd2e6cd186cd026ccec6ccd66ccc16,
        0xccab6cc956cc806cc6b6cc556cc406cc2b6cc156cc006cbeb6cbd66cbc16cbac,
        0x6cb986cb836cb6e6cb596cb456cb306cb1c6cb076caf36cadf6cacb6cab66caa,
        0x26ca8e6ca7a6ca666ca526ca3f6ca2b6ca176ca046c9f06c9dd6c9c96c9b66c9,
        0xa26c98f6c97c6c9696c9566c9426c92f6c91d6c90a6c8f76c8e46c8d16c8bf6c,
        0x8ac6c89a6c8876c8756c8626c8506c83e6c82c6c8196c8076c7f56c7e36c7d16,
        0xc7c06c7ae6c79c6c78a6c7796c7676c7566c7446c7336c7216c7106c6ff6c6ee,
        0x6c6dc6c6cb6c6ba6c6a96c6986c6886c6776c6666c6556c6456c6346c6246c61,
        0x36c6036c5f26c5e26c5d26c5c26c5b16c5a16c5916c5816c5716c5616c5526c5,
        0x426c5326c5236c5136c5036c4f46c4e46c4d56c4c66c4b66c4a76c4986c4896c,
        0x47a6c46b6c45c6c44d6c43e6c42f6c4206c4126c4036c3f46c3e66c3d76c3c96,
        0xc3bb6c3ac6c39e6c3906c3816c3736c3656c3576c3496c33b6c32e6c3206c312,
        0x6c3046c2f76c2e96c2db6c2ce6c2c06c2b36c2a66c2986c28b6c27e6c2716c26,
        0x46c2576c24a6c23d6c2306c2236c2166c20a6c1fd6c1f06c1e46c1d76c1cb6c1,
        0xbe6c1b26c1a66c1996c18d6c1816c1756c1696c15d6c1516c1456c1396c12d6c,
        0x1226c1166c10a6c0ff6c0f36c0e86c0dc6c0d16c0c66c0ba6c0af6c0a46c0996,
        0xc08e6c0836c0786c06d6c0626c0576c04c6c0426c0376c02c6c0226c0176c00d,
        0x6c0026bff86bfee6bfe36bfd96bfcf6bfc56bfbb6bfb16bfa76bf9d6bf936bf8,
        0x96bf806bf766bf6c6bf636bf596bf506bf466bf3d6bf336bf2a6bf216bf186bf,
        0x0f6bf066befd6bef46beeb6bee26bed96bed06bec76bebf6beb66beae6bea56b,
        0xe9d6be946be8c6be836be7b6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be246be1c6be146be0d6be056bdfe6bdf76bdef6bde86bde16bdda,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdb06bda96bda26bd9b6bd956bd8e6bd876bd8,
        0x16bd7b6bd746bd6e6bd676bd616bd5b6bd556bd4f6bd496bd436bd3d6bd376bd,
        0x316bd2b6bd266bd206bd1a6bd156bd0f6bd0a6bd056bcff6bcfa6bcf56bcf06b,
        0xcea6bce56bce06bcdb6bcd66bcd26bccd6bcc86bcc36bcbf6bcba6bcb66bcb16,
        0xbcad6bca86bca46bca06bc9c6bc976bc936bc8f6bc8b6bc876bc836bc806bc7c,
        0x6bc786bc746bc716bc6d6bc6a6bc666bc636bc606bc5c6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc416bc3f6bc3c6bc396bc376bc346bc326bc306bc,
        0x2d6bc2b6bc296bc276bc246bc226bc206bc1f6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffe76ff876feb76fd876fbf76f9f76f7a76f4e76f1c76ee576ea876e6576e1,
        0xd76dd076d7e76d2676cca76c6976c0476b9a76b2d76abc76a46769ce76951768,
        0xd276850767ca76742766b87662b7659c7650a76477763e27634c762b47621a76,
        0x17f760e47604675fa875f0a75e6a75dca75d2975c8875be675b4575aa275a007,
        0x595d758bb7581975776756d47563175590754ee7544c753ab7530b7526a751cb,
        0x7512b7508c74fee74f5074eb274e1674d7a74cde74c4374ba974b0f74a76749d,
        0xe74946748af7481974784746ef7465b745c874535744a37441274382742f2742,
        0x64741d574148740bb7403073fa473f1a73e9073e0873d8073cf873c7273bec73,
        0xb6673ae273a5e739db73959738d773857737d773757736d87365a735dd735607,
        0x34e473469733ef73375732fb732837320b731947311d730a77303272fbd72f49,
        0x72ed572e6372df072d7f72d0e72c9d72c2e72bbe72b5072ae272a7472a087299,
        0xb72930728c47285a727f0727867271d726b57264d725e67257f72519724b3724,
        0x4e723e97238572321722be7225b721f97219772135720d5720747201471fb571,
        0xf5671ef871e9a71e3c71ddf71d8271d2671cca71c6f71c1471bba71b5f71b067,
        0x1aad71a54719fb719a37194c718f57189e71848717f27179c71747716f27169d,
        0x71649715f6715a27154f714fd714ab7145971407713b67136571315712c57127,
        0x571226711d7711887113a710ec7109e710517100470fb770f6a70f1e70ed370e,
        0x8770e3c70df170da770d5d70d1370cc970c8070c3770bee70ba670b5d70b1670,
        0xace70a8770a40709f9709b37096d70927708e17089c7085770812707ce707897,
        0x074570702706be7067b70638705f6705b3705717052f704ed704ac7046b7042a,
        0x703e9703a97036970329702e9702aa7026a7022b701ed701ae7017070132700f,
        0x4700b6700797003b6fffe6ffc26ff856ff496ff0d6fed16fe956fe5a6fe1e6fd,
        0xe36fda96fd6e6fd346fcf96fcbf6fc856fc4c6fc126fbd96fba06fb676fb2f6f,
        0xaf66fabe6fa866fa4e6fa176f9df6f9a86f9716f93a6f9036f8cd6f8966f8606,
        0xf82a6f7f46f7bf6f7896f7546f71f6f6ea6f6b56f6806f64c6f6186f5e46f5b0,
        0x6f57c6f5496f5156f4e26f4af6f47c6f4496f4176f3e46f3b26f3806f34e6f31,
        0xc6f2eb6f2b96f2886f2576f2266f1f56f1c46f1946f1636f1336f1036f0d36f0,
        0xa46f0746f0446f0156efe66efb76ef886ef596ef2b6eefc6eece6eea06ee726e,
        0xe446ee166ede96edbb6ed8e6ed616ed346ed076ecda6ecad6ec816ec556ec286,
        0xebfc6ebd06eba46eb796eb4d6eb226eaf66eacb6eaa06ea756ea4a6ea206e9f5,
        0x6e9cb6e9a06e9766e94c6e9226e8f96e8cf6e8a56e87c6e8536e8296e8006e7d,
        0x76e7ae6e7866e75d6e7356e70c6e6e46e6bc6e6946e66c6e6446e61d6e5f56e5,
        0xce6e5a66e57f6e5586e5316e50a6e4e36e4bd6e4966e4706e4496e4236e3fd6e,
        0x3d76e3b16e38b6e3666e3406e31b6e2f56e2d06e2ab6e2866e2616e23c6e2176,
        0xe1f36e1ce6e1aa6e1856e1616e13d6e1196e0f56e0d16e0ae6e08a6e0666e043,
        0x6e0206dffc6dfd96dfb66df936df716df4e6df2b6df096dee66dec46dea26de7,
        0xf6de5d6de3b6de196ddf86ddd66ddb46dd936dd716dd506dd2f6dd0e6dced6dc,
        0xcc6dcab6dc8a6dc696dc496dc286dc086dbe76dbc76dba76db876db676db476d,
        0xb276db076dae86dac86daa96da896da6a6da4b6da2c6da0d6d9ee6d9cf6d9b06,
        0xd9916d9736d9546d9366d9176d8f96d8db6d8bd6d89f6d8816d8636d8456d827,
        0x6d80a6d7ec6d7cf6d7b16d7946d7776d7596d73c6d71f6d7026d6e66d6c96d6a,
        0xc6d68f6d6736d6566d63a6d61e6d6026d5e56d5c96d5ad6d5916d5766d55a6d5,
        0x3e6d5226d5076d4eb6d4d06d4b56d4996d47e6d4636d4486d42d6d4126d3f76d,
        0x3dd6d3c26d3a76d38d6d3736d3586d33e6d3246d3096d2ef6d2d56d2bb6d2a26,
        0xd2886d26e6d2546d23b6d2216d2086d1ee6d1d56d1bc6d1a36d18a6d1706d158,
        0x6d13f6d1266d10d6d0f46d0dc6d0c36d0ab6d0926d07a6d0626d0496d0316d01,
        0x96d0016cfe96cfd16cfb96cfa26cf8a6cf726cf5b6cf436cf2c6cf146cefd6ce,
        0xe66cecf6ceb86cea16ce8a6ce736ce5c6ce456ce2e6ce186ce016cdeb6cdd46c,
        0xdbe6cda76cd916cd7b6cd656cd4f6cd396cd236cd0d6ccf76cce16cccb6ccb66,
        0xcca06cc8b6cc756cc606cc4a6cc356cc206cc0b6cbf66cbe16cbcc6cbb76cba2,
        0x6cb8d6cb786cb646cb4f6cb3b6cb266cb126cafd6cae96cad56cac16caac6ca9,
        0x86ca846ca706ca5c6ca496ca356ca216ca0d6c9fa6c9e66c9d36c9bf6c9ac6c9,
        0x996c9856c9726c95f6c94c6c9396c9266c9136c9006c8ed6c8db6c8c86c8b56c,
        0x8a36c8906c87e6c86b6c8596c8476c8356c8226c8106c7fe6c7ec6c7da6c7c86,
        0xc7b76c7a56c7936c7816c7706c75e6c74d6c73b6c72a6c7196c7076c6f66c6e5,
        0x6c6d46c6c36c6b26c6a16c6906c67f6c66e6c65e6c64d6c63c6c62c6c61b6c60,
        0xb6c5fb6c5ea6c5da6c5ca6c5b96c5a96c5996c5896c5796c5696c55a6c54a6c5,
        0x3a6c52a6c51b6c50b6c4fc6c4ec6c4dd6c4cd6c4be6c4af6c4a06c4906c4816c,
        0x4726c4636c4546c4456c4376c4286c4196c40a6c3fc6c3ed6c3df6c3d06c3c26,
        0xc3b36c3a56c3976c3896c37a6c36c6c35e6c3506c3426c3346c3276c3196c30b,
        0x6c2fd6c2f06c2e26c2d56c2c76c2ba6c2ac6c29f6c2926c2856c2776c26a6c25,
        0xd6c2506c2436c2366c22a6c21d6c2106c2036c1f76c1ea6c1de6c1d16c1c56c1,
        0xb86c1ac6c1a06c1936c1876c17b6c16f6c1636c1576c14b6c13f6c1336c1286c,
        0x11c6c1106c1056c0f96c0ee6c0e26c0d76c0cb6c0c06c0b56c0aa6c09e6c0936,
        0xc0886c07d6c0726c0676c05c6c0526c0476c03c6c0326c0276c01c6c0126c008,
        0x6bffd6bff36bfe96bfde6bfd46bfca6bfc06bfb66bfac6bfa26bf986bf8e6bf8,
        0x46bf7b6bf716bf676bf5e6bf546bf4b6bf426bf386bf2f6bf266bf1c6bf136bf,
        0x0a6bf016bef86beef6bee66bedd6bed46becc6bec36beba6beb26bea96bea16b,
        0xe986be906be886be7f6be776be6f6be676be5f6be576be4f6be476be3f6be376,
        0xbe2f6be286be206be186be116be096be026bdfa6bdf36bdec6bde46bddd6bdd6,
        0x6bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9f6bd986bd916bd8b6bd846bd7,
        0xe6bd776bd716bd6b6bd646bd5e6bd586bd526bd4c6bd466bd406bd3a6bd346bd,
        0x2e6bd296bd236bd1d6bd186bd126bd0d6bd076bd026bcfd6bcf76bcf26bced6b,
        0xce86bce36bcde6bcd96bcd46bccf6bcca6bcc66bcc16bcbc6bcb86bcb36bcaf6,
        0xbcaa6bca66bca26bc9e6bc996bc956bc916bc8d6bc896bc856bc816bc7e6bc7a,
        0x6bc766bc736bc6f6bc6c6bc686bc656bc616bc5e6bc5b6bc586bc546bc516bc4,
        0xe6bc4b6bc486bc466bc436bc406bc3d6bc3b6bc386bc366bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc266bc236bc216bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc136bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 188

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
        checkHeight grid (reachTick 143 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 188 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 188 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 188 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 188 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 188 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 188 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P188
