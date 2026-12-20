import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffc74ff174fdd74fc374fa074f7774f4674f0e74ecf74e8a74e3d74de,
        0xa74d9174d3274ccc74c6274bf174b7c74b0274a83749ff74977748eb7485b747,
        0xc87473174697745fa7455a744b8744137436c742c3742187416b740bd7400e73,
        0xf5d73eab73df873d4573c9073bdb73b2673a6f739b9739037384c73795736de7,
        0x362773571734bb734047334f73299731e47312f7307b72fc872f1572e6272db1,
        0x72d0072c4f72ba072af172a4272995728e87283d72792726e77263e72595724e,
        0xe72447723a1722fc72258721b5721127207171fd071f3071e9271df471d5771c,
        0xbb71c1f71b8571aec71a53719bb719247188e717f971765716d27163f715ae71,
        0x51d7148d713fe7136f712e271255711ca7113f710b47102b70fa270f1b70e947,
        0x0e0d70d8870d0370c7f70bfc70b7a70af870a77709f770977708f87087a707fd,
        0x7078070704706897060e705947051b704a37042b703b37033d702c770251701d,
        0xd70168700f570082700106ff9e6ff2d6febd6fe4d6fdde6fd6f6fd016fc936fc,
        0x266fbba6fb4e6fae36fa786fa0e6f9a46f93b6f8d26f86a6f8036f79c6f7356f,
        0x6cf6f66a6f6056f5a06f53c6f4d86f4756f4136f3b16f34f6f2ee6f28d6f22d6,
        0xf1cd6f16e6f10f6f0b06f0526eff56ef986ef3b6eede6ee836ee276edcc6ed71,
        0x6ed176ecbd6ec646ec0b6ebb26eb5a6eb026eaab6ea546e9fd6e9a76e9516e8f,
        0xc6e8a66e8526e7fd6e7a96e7556e7026e6af6e65c6e60a6e5b86e5676e5156e4,
        0xc46e4746e4246e3d46e3846e3356e2e66e2976e2496e1fb6e1ae6e1606e1136e,
        0x0c66e07a6e02e6dfe26df976df4c6df016deb66de6c6de226ddd86dd8f6dd456,
        0xdcfd6dcb46dc6c6dc246dbdc6db956db4d6db066dac06da796da336d9ed6d9a8,
        0x6d9626d91d6d8d96d8946d8506d80c6d7c86d7846d7416d6fe6d6bb6d6796d63,
        0x66d5f46d5b26d5716d52f6d4ee6d4ad6d46d6d42c6d3ec6d3ac6d36c6d32d6d2,
        0xed6d2ae6d26f6d2316d1f26d1b46d1766d1386d0fb6d0bd6d0806d0436d0076c,
        0xfca6cf8e6cf526cf166ceda6ce9f6ce636ce286cded6cdb36cd786cd3e6cd046,
        0xccca6cc906cc576cc1d6cbe46cbab6cb726cb3a6cb016cac96ca916ca596ca22,
        0x6c9ea6c9b36c97c6c9456c90e6c8d76c8a16c86b6c8356c7ff6c7c96c7946c75,
        0xe6c7296c6f46c6bf6c68a6c6566c6216c5ed6c5b96c5856c5526c51e6c4eb6c4,
        0xb76c4846c4516c41f6c3ec6c3b96c3876c3556c3236c2f16c2bf6c28e6c25d6c,
        0x22b6c1fa6c1c96c1996c1686c1376c1076c0d76c0a76c0776c0476c0176bfe86,
        0xbfb96bf896bf5a6bf2b6befd6bece6bea06be716be436be156bde76bdb96bd8b,
        0x6bd5e6bd306bd036bcd66bca96bc7c6bc4f6bc236bbf66bbca6bb9e6bb726bb4,
        0x66bb1a6baee6bac26ba976ba6c6ba406ba156b9ea6b9bf6b9956b96a6b9406b9,
        0x156b8eb6b8c16b8976b86d6b8436b8196b7f06b7c76b79d6b7746b74b6b7226b,
        0x6f96b6d06b6a86b67f6b6576b62f6b6076b5df6b5b76b58f6b5676b53f6b5186,
        0xb4f16b4c96b4a26b47b6b4546b42d6b4076b3e06b3ba6b3936b36d6b3476b321,
        0x6b2fb6b2d56b2af6b2896b2646b23e6b2196b1f46b1cf6b1aa6b1856b1606b13,
        0xb6b1166b0f26b0cd6b0a96b0856b0616b03d6b0196aff56afd16afad6af8a6af,
        0x666af436af206aefd6aed96aeb66ae946ae716ae4e6ae2c6ae096ade76adc46a,
        0xda26ad806ad5e6ad3c6ad1a6acf86acd76acb56ac946ac726ac516ac306ac0e6,
        0xabed6abcc6abac6ab8b6ab6a6ab496ab296ab096aae86aac86aaa86aa886aa68,
        0x6aa486aa286aa086a9e96a9c96a9aa6a98a6a96b6a94c6a92c6a90d6a8ee6a8d,
        0x06a8b16a8926a8736a8556a8366a8186a7fa6a7db6a7bd6a79f6a7816a7636a7,
        0x456a7286a70a6a6ec6a6cf6a6b16a6946a6776a65a6a63d6a61f6a6036a5e66a,
        0x5c96a5ac6a58f6a5736a5566a53a6a51e6a5016a4e56a4c96a4ad6a4916a4756,
        0xa4596a43e6a4226a4066a3eb6a3d06a3b46a3996a37e6a3636a3486a32d6a312,
        0x6a2f76a2dc6a2c16a2a76a28c6a2726a2576a23d6a2236a2096a1ee6a1d46a1b,
        0xa6a1a06a1876a16d6a1536a13a6a1206a1076a0ed6a0d46a0bb6a0a16a0886a0,
        0x6f6a0566a03d6a0256a00c69ff369fda69fc269fa969f9169f7969f6069f4869,
        0xf3069f1869f0069ee869ed069eb869ea069e8969e7169e5969e4269e2b69e136,
        0x9dfc69de569dce69db669d9f69d8869d7269d5b69d4469d2d69d1769d0069cea,
        0x69cd369cbd69ca669c9069c7a69c6469c4e69c3869c2269c0c69bf669be169bc,
        0xb69bb569ba069b8a69b7569b6069b4a69b3569b2069b0b69af669ae169acc69a,
        0xb769aa269a8e69a7969a6469a5069a3b69a2769a13699fe699ea699d6699c269,
        0x9ae6999a69986699726995e6994a699376992369910698fc698e9698d5698c26,
        0x98af6989b6988869875698626984f6983c6982a6981769804697f1697df697cc,
        0x697ba697a76979569783697706975e6974c6973a697286971669704696f2696e,
        0x1696cf696bd696ac6969a6968969677696666965569643696326962169610695,
        0xff695ee695dd695cc695bb695ab6959a69589695796956869558695486953769,
        0x5276951769507694f7694e7694d7694c7694b7694a7694976948769478694686,
        0x9459694496943a6942a6941b6940c693fd693ee693df693d0693c1693b2693a3,
        0x69394693856937769368693596934b6933c6932e693206931169303692f5692e,
        0x7692d9692cb692bd692af692a16929369286692786926a6925d6924f69242692,
        0x34692276921a6920c691ff691f2691e5691d8691cb691be691b1691a56919869,
        0x18b6917f6917269165691596914d6914069134691286911c6910f69103690f76,
        0x90eb690df690d4690c8690bc690b0690a5690996908e69082690776906b69060,
        0x690556904a6903f69033690286901d690136900868ffd68ff268fe768fdd68fd,
        0x268fc868fbd68fb368fa868f9e68f9468f8a68f8068f7568f6b68f6168f5768f,
        0x4e68f4468f3a68f3068f2768f1d68f1468f0a68f0168ef768eee68ee568edc68,
        0xed268ec968ec068eb768eae68ea568e9d68e9468e8b68e8368e7a68e7168e696,
        0x8e6068e5868e5068e4868e3f68e3768e2f68e2768e1f68e1768e0f68e0768e00,
        0x68df868df068de968de168dda68dd268dcb68dc468dbc68db568dae68da768da,
        0x068d9968d9268d8b68d8468d7e68d7768d7068d6a68d6368d5d68d5768d5068d,
        0x4a68d4468d3d68d3768d3168d2b68d2568d1f68d1a68d1468d0e68d0968d0368,
        0xcfd68cf868cf268ced68ce868ce368cdd68cd868cd368cce68cc968cc468cbf6,
        0x8cbb68cb668cb168cad68ca868ca468c9f68c9b68c9668c9268c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7268c6f68c6b68c6768c6468c6068c5d68c5a68c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3368c,
        0x3168c2e68c2c68c2a68c2768c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74ffe74ff674fe774fd074fb174f8c74f5f74f2a74eef74eac74e6374e1374db,
        0xe74d6174cff74c9774c2974bb774b3f74ac274a40749bb74931748a374811747,
        0x7c746e474648745aa7450874465743bf743177426d741c1741147406573fb573,
        0xf0473e5173d9e73cea73c3573b8073aca73a147395d738a7737f073739736827,
        0x35cc735157345f733a9732f37323e73189730d57302172f6e72ebb72e0972d58,
        0x72ca772bf772b4872a99729eb7293e72892727e77273c72692725e9725417249,
        0xa723f47234e722aa7220672163720c17202071f8071ee171e4271da571d0871c,
        0x6d71bd271b3871a9f71a077196f718d971844717af7171b71688715f67156571,
        0x4d571445713b6713287129b7120f71184710f97106f70fe670f5e70ed770e507,
        0x0dca70d4570cc170c3d70bbb70b3870ab770a37709b770938708b97083b707be,
        0x70742706c67064b705d170558704df70466703ef70378703017028c70217701a,
        0x27012f700bb700496ffd76ff666fef56fe856fe156fda66fd386fcca6fc5d6fb,
        0xf06fb846fb186faad6fa436f9d96f9706f9076f89e6f8366f7cf6f7686f7026f,
        0x69c6f6376f5d26f56e6f50a6f4a76f4446f3e26f3806f31e6f2bd6f25d6f1fd6,
        0xf19d6f13e6f0df6f0816f0236efc66ef696ef0d6eeb06ee556edfa6ed9f6ed44,
        0x6ecea6ec916ec376ebdf6eb866eb2e6ead76ea7f6ea296e9d26e97c6e9266e8d,
        0x16e87c6e8276e7d36e77f6e72c6e6d96e6866e6336e5e16e58f6e53e6e4ed6e4,
        0x9c6e44c6e3fc6e3ac6e35c6e30d6e2bf6e2706e2226e1d46e1876e13a6e0ed6e,
        0x0a06e0546e0086dfbc6df716df266dedb6de916de476ddfd6ddb36dd6a6dd216,
        0xdcd86dc906dc486dc006dbb86db716db2a6dae36da9c6da566da106d9cb6d985,
        0x6d9406d8fb6d8b66d8726d82e6d7ea6d7a66d7636d71f6d6dc6d69a6d6576d61,
        0x56d5d36d5916d5506d50f6d4ce6d48d6d44c6d40c6d3cc6d38c6d34c6d30d6d2,
        0xce6d28f6d2506d2116d1d36d1956d1576d1196d0dc6d09f6d0626d0256cfe86c,
        0xfac6cf706cf346cef86cebc6ce816ce466ce0b6cdd06cd956cd5b6cd216cce76,
        0xccad6cc736cc3a6cc016cbc86cb8f6cb566cb1e6cae56caad6ca756ca3e6ca06,
        0x6c9cf6c9976c9606c9296c8f36c8bc6c8866c8506c81a6c7e46c7ae6c7796c74,
        0x46c70e6c6d96c6a56c6706c63c6c6076c5d36c59f6c56b6c5386c5046c4d16c4,
        0x9e6c46b6c4386c4056c3d36c3a06c36e6c33c6c30a6c2d86c2a76c2756c2446c,
        0x2136c1e26c1b16c1806c1506c11f6c0ef6c0bf6c08f6c05f6c02f6c0006bfd06,
        0xbfa16bf726bf436bf146bee56beb76be886be5a6be2c6bdfe6bdd06bda26bd75,
        0x6bd476bd1a6bced6bcbf6bc936bc666bc396bc0c6bbe06bbb46bb886bb5c6bb3,
        0x06bb046bad86baad6ba816ba566ba2b6ba006b9d56b9aa6b97f6b9556b92a6b9,
        0x006b8d66b8ac6b8826b8586b82e6b8056b7db6b7b26b7896b75f6b7366b70e6b,
        0x6e56b6bc6b6946b66b6b6436b61b6b5f36b5cb6b5a36b57b6b5536b52c6b5046,
        0xb4dd6b4b66b48f6b4686b4416b41a6b3f36b3cd6b3a66b3806b35a6b3346b30e,
        0x6b2e86b2c26b29c6b2776b2516b22c6b2066b1e16b1bc6b1976b1726b14d6b12,
        0x96b1046b0e06b0bb6b0976b0736b04f6b02b6b0076afe36afbf6af9c6af786af,
        0x556af316af0e6aeeb6aec86aea56ae826ae5f6ae3d6ae1a6adf86add56adb36a,
        0xd916ad6f6ad4d6ad2b6ad096ace76acc66aca46ac836ac616ac406ac1f6abfe6,
        0xabdd6abbc6ab9b6ab7a6ab5a6ab396ab196aaf86aad86aab86aa986aa786aa58,
        0x6aa386aa186a9f86a9d96a9b96a99a6a97a6a95b6a93c6a91d6a8fe6a8df6a8c,
        0x06a8a16a8836a8646a8466a8276a8096a7ea6a7cc6a7ae6a7906a7726a7546a7,
        0x366a7196a6fb6a6de6a6c06a6a36a6856a6686a64b6a62e6a6116a5f46a5d76a,
        0x5ba6a59e6a5816a5656a5486a52c6a5106a4f36a4d76a4bb6a49f6a4836a4676,
        0xa44c6a4306a4146a3f96a3dd6a3c26a3a76a38b6a3706a3556a33a6a31f6a304,
        0x6a2e96a2cf6a2b46a2996a27f6a2646a24a6a2306a2166a1fb6a1e16a1c76a1a,
        0xd6a1946a17a6a1606a1466a12d6a1136a0fa6a0e16a0c76a0ae6a0956a07c6a0,
        0x636a04a6a0316a01869fff69fe769fce69fb669f9d69f8569f6c69f5469f3c69,
        0xf2469f0c69ef469edc69ec469eac69e9469e7d69e6569e4e69e3669e1f69e086,
        0x9df069dd969dc269dab69d9469d7d69d6669d4f69d3969d2269d0b69cf569cde,
        0x69cc869cb269c9b69c8569c6f69c5969c4369c2d69c1769c0169beb69bd669bc,
        0x069bab69b9569b8069b6a69b5569b4069b2a69b1569b0069aeb69ad669ac169a,
        0xad69a9869a8369a6f69a5a69a4669a3169a1d69a08699f4699e0699cc699b869,
        0x9a4699906997c6996869954699416992d6991969906698f2698df698cc698b86,
        0x98a5698926987f6986c698596984669833698206980d697fb697e8697d6697c3,
        0x697b16979e6978c6977a697676975569743697316971f6970d696fb696ea696d,
        0x8696c6696b5696a369691696806966f6965d6964c6963b6962a6961969607695,
        0xf6695e6695d5695c4695b3695a269592695816957169560695506953f6952f69,
        0x51f6950f694ff694ef694df694cf694bf694af6949f6948f6948069470694606,
        0x94516944269432694236941469404693f5693e6693d7693c8693b9693aa6939b,
        0x6938d6937e6936f6936169352693446933569327693196930a692fc692ee692e,
        0x0692d2692c4692b6692a86929a6928c6927f692716926369256692486923b692,
        0x2e692206921369206691f9691ec691df691d2691c5691b8691ab6919e6919169,
        0x185691786916c6915f69153691466913a6912e691226911569109690fd690f16,
        0x90e5690d9690ce690c2690b6690ab6909f69093690886907c69071690666905a,
        0x6904f69044690396902e69023690186900d6900268ff768fed68fe268fd768fc,
        0xd68fc268fb868fae68fa368f9968f8f68f8568f7a68f7068f6668f5c68f5368f,
        0x4968f3f68f3568f2c68f2268f1868f0f68f0568efc68ef368ee968ee068ed768,
        0xece68ec568ebc68eb368eaa68ea168e9868e9068e8768e7e68e7668e6d68e656,
        0x8e5c68e5468e4c68e4368e3b68e3368e2b68e2368e1b68e1368e0b68e0468dfc,
        0x68df468ded68de568dde68dd668dcf68dc768dc068db968db268dab68da468d9,
        0xd68d9668d8f68d8868d8168d7a68d7468d6d68d6768d6068d5a68d5368d4d68d,
        0x4768d4168d3a68d3468d2e68d2868d2268d1d68d1768d1168d0b68d0668d0068,
        0xcfb68cf568cf068cea68ce568ce068cdb68cd668cd168ccc68cc768cc268cbd6,
        0x8cb868cb468caf68caa68ca668ca168c9d68c9968c9468c9068c8c68c8868c84,
        0x68c8068c7c68c7868c7468c7068c6d68c6968c6668c6268c5f68c5b68c5868c5,
        0x568c5168c4e68c4b68c4868c4568c4268c3f68c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 180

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
        checkHeight grid (reachTick 131 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 180 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 180 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 180 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 180 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 180 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 180 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 180 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P180
