import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773f5773d47739e77353772f377282771fb77164770bb7700376f3b76e6,
        0x776d8576c9876ba076aa076996768867677076653765327640e762e5761ba760,
        0x8d75f5f75e2f75cff75bce75a9d7596e7583f75711755e4754b87538f7526775,
        0x1417501d74efb74ddc74cbe74ba474a8b74975748617475074641745357442c7,
        0x4325742207411e7401f73f2273e2773d2f73c3a73b4673a56739677387b73792,
        0x736aa735c5734e27340173323732467316c7309472fbe72eea72e1772d4772c7,
        0x972bad72ae272a1a729537288e727cb7270a7264a7258c724d0724157235c722,
        0xa5721ef7213b7208871fd771f2771e7971dcc71d2071c7671bce71b2671a8171,
        0x9dc7193871897717f671756716b87161b7157f714e47144b713b27131b712857,
        0x11f07115c710c97103770fa670f1770e8870dfa70d6d70ce270c5770bcd70b44,
        0x70abc70a35709af7092a708a5708227079f7071d7069c7061c7059d7051e704a,
        0x070424703a77032c702b170238701be70146700ce700586ffe16ff6c6fef76fe,
        0x836fe106fd9d6fd2b6fcb96fc496fbd86fb696fafa6fa8c6fa1e6f9b16f9456f,
        0x8d96f86e6f8036f7996f7306f6c76f65f6f5f76f5906f5296f4c36f45d6f3f86,
        0xf3946f3306f2cc6f2696f2076f1a56f1436f0e26f0826f0226efc26ef636ef05,
        0x6eea76ee496edec6ed8f6ed336ecd76ec7b6ec206ebc66eb6c6eb126eab96ea6,
        0x06ea086e9b06e9586e9016e8aa6e8536e7fd6e7a86e7536e6fe6e6a96e6556e6,
        0x016e5ae6e55b6e5096e4b66e4646e4136e3c26e3716e3206e2d06e2816e2316e,
        0x1e26e1936e1456e0f76e0a96e05c6e00e6dfc26df756df296dedd6de926de466,
        0xddfb6ddb16dd666dd1c6dcd36dc896dc406dbf76dbaf6db676db1f6dad76da8f,
        0x6da486da026d9bb6d9756d92f6d8e96d8a36d85e6d8196d7d56d7906d74c6d70,
        0x86d6c46d6816d63e6d5fb6d5b86d5766d5346d4f26d4b06d46f6d42e6d3ed6d3,
        0xac6d36c6d32b6d2eb6d2ac6d26c6d22d6d1ee6d1af6d1706d1326d0f46d0b66d,
        0x0786d03a6cffd6cfc06cf836cf476cf0a6cece6ce926ce566ce1a6cddf6cda46,
        0xcd696cd2e6ccf36ccb96cc7f6cc456cc0b6cbd16cb986cb5f6cb266caed6cab4,
        0x6ca7c6ca446ca0c6c9d46c99c6c9646c92d6c8f66c8bf6c8886c8516c81b6c7e,
        0x56c7af6c7796c7436c70e6c6d86c6a36c66e6c6396c6046c5d06c59b6c5676c5,
        0x336c4ff6c4cc6c4986c4656c4316c3fe6c3cb6c3996c3666c3346c3016c2cf6c,
        0x29d6c26c6c23a6c2096c1d76c1a66c1756c1446c1136c0e36c0b26c0826c0526,
        0xc0226bff26bfc26bf936bf636bf346bf056bed66bea76be796be4a6be1c6bded,
        0x6bdbf6bd916bd636bd366bd086bcdb6bcad6bc806bc536bc266bbf96bbcd6bba,
        0x06bb746bb476bb1b6baef6bac36ba986ba6c6ba416ba156b9ea6b9bf6b9946b9,
        0x696b93e6b9146b8e96b8bf6b8956b86a6b8406b8176b7ed6b7c36b79a6b7706b,
        0x7476b71e6b6f56b6cc6b6a36b67a6b6526b6296b6016b5d96b5b16b5886b5616,
        0xb5396b5116b4ea6b4c26b49b6b4746b44c6b4256b3ff6b3d86b3b16b38a6b364,
        0x6b33e6b3176b2f16b2cb6b2a56b27f6b25a6b2346b20f6b1e96b1c46b19f6b17,
        0xa6b1556b1306b10b6b0e66b0c26b09d6b0796b0546b0306b00c6afe86afc46af,
        0xa06af7d6af596af366af126aeef6aecc6aea96ae866ae636ae406ae1d6adfb6a,
        0xdd86adb66ad936ad716ad4f6ad2d6ad0b6ace96acc76aca56ac846ac626ac416,
        0xac206abfe6abdd6abbc6ab9b6ab7a6ab596ab396ab186aaf86aad76aab76aa97,
        0x6aa766aa566aa366aa166a9f76a9d76a9b76a9986a9786a9596a9396a91a6a8f,
        0xb6a8dc6a8bd6a89e6a87f6a8616a8426a8236a8056a7e76a7c86a7aa6a78c6a7,
        0x6e6a7506a7326a7146a6f66a6d96a6bb6a69e6a6806a6636a6466a6296a60b6a,
        0x5ee6a5d26a5b56a5986a57b6a55f6a5426a5266a5096a4ed6a4d16a4b46a4986,
        0xa47c6a4606a4456a4296a40d6a3f16a3d66a3ba6a39f6a3846a3686a34d6a332,
        0x6a3176a2fc6a2e16a2c76a2ac6a2916a2776a25c6a2426a2276a20d6a1f36a1d,
        0x96a1bf6a1a56a18b6a1716a1576a13d6a1246a10a6a0f16a0d76a0be6a0a46a0,
        0x8b6a0726a0596a0406a0276a00e69ff569fdd69fc469fab69f9369f7a69f6269,
        0xf4a69f3269f1969f0169ee969ed169eb969ea169e8a69e7269e5a69e4369e2b6,
        0x9e1469dfc69de569dce69db769da069d8969d7269d5b69d4469d2d69d1669d00,
        0x69ce969cd369cbc69ca669c9069c7969c6369c4d69c3769c2169c0b69bf569bd,
        0xf69bca69bb469b9e69b8969b7369b5e69b4969b3369b1e69b0969af469adf69a,
        0xca69ab569aa069a8b69a7769a6269a4d69a3969a2469a10699fc699e7699d369,
        0x9bf699ab69997699836996f6995b6994769934699206990c698f9698e5698d26,
        0x98bf698ab6989869885698726985f6984c69839698266981369800697ee697db,
        0x697c8697b6697a3697916977f6976c6975a6974869736697246971269700696e,
        0xe696dc696ca696b9696a769696696846967369661696506963f6962d6961c696,
        0x0b695fa695e9695d8695c7695b6695a669595695846957469563695536954269,
        0x532695226951269501694f1694e1694d1694c1694b1694a16949269482694726,
        0x9463694536944469434694256941669406693f7693e8693d9693ca693bb693ac,
        0x6939d6938e6937f6937169362693536934569336693286931a6930b692fd692e,
        0xf692e1692d3692c5692b7692a96929b6928d6927f69272692646925769249692,
        0x3c6922e692216921369206691f9691ec691df691d2691c5691b8691ab6919e69,
        0x19269185691786916c6915f69153691466913a6912e691216911569109690fd6,
        0x90f1690e5690d9690cd690c1690b6690aa6909e69093690876907c6907069065,
        0x6905a6904f69043690386902d69022690176900c6900168ff768fec68fe168fd,
        0x768fcc68fc168fb768fad68fa268f9868f8e68f8368f7968f6f68f6568f5b68f,
        0x5168f4868f3e68f3468f2a68f2168f1768f0e68f0468efb68ef168ee868edf68,
        0xed668ecc68ec368eba68eb168ea868ea068e9768e8e68e8568e7d68e7468e6c6,
        0x8e6368e5b68e5268e4a68e4268e3a68e3268e2968e2168e1a68e1268e0a68e02,
        0x68dfa68df368deb68de368ddc68dd468dcd68dc668dbe68db768db068da968da,
        0x268d9b68d9468d8d68d8668d7f68d7968d7268d6b68d6568d5e68d5868d5268d,
        0x4b68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d0f68d0a68d0468,
        0xcfe68cf968cf468cee68ce968ce468cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb768cb268cad68ca968ca468ca068c9b68c9768c9368c8f68c8a68c86,
        0x68c8268c7e68c7a68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fb773e5773b97737977323772ba7723e771af7710f7705f76f9e76ed076df,
        0x576d0e76c1b76b1f76a1a7690d767fa766e0765c17649f763787624e7612275f,
        0xf475ec575d9575c6575b3475a04758d5757a6756797554d75422752fa751d375,
        0x0ae74f8b74e6a74d4c74c3074b16749ff748ea747d8746c8745ba744af743a77,
        0x42a17419e7409e73f9f73ea473daa73cb373bbf73acd739de738f1738067371d,
        0x73637735537347173391732b4731d8730ff7302872f5372e8072daf72ce072c1,
        0x272b4772a7e729b6728f07282c7276a726a9725eb7252e72472723b872300722,
        0x4972194720e17202f71f7e71ecf71e2271d7671ccb71c2271b7a71ad371a2e71,
        0x98a718e771846717a67170771669715cd7153171497713fe71366712d07123a7,
        0x11a6711127108070fef70f5e70ecf70e4170db370d2770c9c70c1270b8870b00,
        0x70a78709f27096c708e770863707e07075e706dc7065c705dc7055d704df7046,
        0x2703e57036a702ef70274701fb701827010a700937001c6ffa66ff316febd6fe,
        0x496fdd66fd646fcf26fc816fc106fba16fb316fac36fa556f9e86f97b6f90f6f,
        0x8a36f8386f7ce6f7646f6fb6f6936f62b6f5c36f55c6f4f66f4906f42b6f3c66,
        0xf3626f2fe6f29b6f2386f1d66f1746f1136f0b26f0526eff26ef936ef346eed6,
        0x6ee786ee1a6edbd6ed616ed056eca96ec4e6ebf36eb996eb3f6eae56ea8c6ea3,
        0x46e9db6e9846e92c6e8d56e87f6e8286e7d36e77d6e7286e6d36e67f6e62b6e5,
        0xd86e5856e5326e4df6e48d6e43c6e3ea6e3996e3496e2f86e2a86e2596e2096e,
        0x1bb6e16c6e11e6e0d06e0826e0356dfe86df9b6df4f6df036deb76de6c6de216,
        0xddd66dd8c6dd416dcf86dcae6dc656dc1c6dbd36db8b6db436dafb6dab36da6c,
        0x6da256d9de6d9986d9526d90c6d8c66d8816d83c6d7f76d7b26d76e6d72a6d6e,
        0x66d6a36d65f6d61c6d5da6d5976d5556d5136d4d16d4906d44e6d40d6d3cc6d3,
        0x8c6d34b6d30b6d2cb6d28c6d24c6d20d6d1ce6d1906d1516d1136d0d56d0976d,
        0x0596d01c6cfdf6cfa26cf656cf286ceec6ceb06ce746ce386cdfd6cdc16cd866,
        0xcd4b6cd116ccd66cc9c6cc626cc286cbee6cbb56cb7b6cb426cb096cad16ca98,
        0x6ca606ca286c9f06c9b86c9806c9496c9116c8da6c8a36c86d6c8366c8006c7c,
        0xa6c7946c75e6c7286c6f36c6bd6c6886c6536c61f6c5ea6c5b66c5816c54d6c5,
        0x196c4e56c4b26c47e6c44b6c4186c3e56c3b26c37f6c34d6c31b6c2e86c2b66c,
        0x2856c2536c2216c1f06c1bf6c18d6c15d6c12c6c0fb6c0cb6c09a6c06a6c03a6,
        0xc00a6bfda6bfab6bf7b6bf4c6bf1d6beee6bebf6be906be616be336be046bdd6,
        0x6bda86bd7a6bd4c6bd1f6bcf16bcc46bc976bc6a6bc3d6bc106bbe36bbb66bb8,
        0xa6bb5e6bb316bb056bad96baae6ba826ba566ba2b6ba006b9d46b9a96b97e6b9,
        0x546b9296b8fe6b8d46b8aa6b8806b8556b82c6b8026b7d86b7ae6b7856b75c6b,
        0x7326b7096b6e06b6b76b68f6b6666b63d6b6156b5ed6b5c56b59c6b5756b54d6,
        0xb5256b4fd6b4d66b4ae6b4876b4606b4396b4126b3eb6b3c46b39e6b3776b351,
        0x6b32a6b3046b2de6b2b86b2926b26d6b2476b2216b1fc6b1d66b1b16b18c6b16,
        0x76b1426b11d6b0f96b0d46b0af6b08b6b0676b0426b01e6affa6afd66afb26af,
        0x8f6af6b6af476af246af016aedd6aeba6ae976ae746ae516ae2f6ae0c6ade96a,
        0xdc76ada46ad826ad606ad3e6ad1c6acfa6acd86acb66ac956ac736ac526ac306,
        0xac0f6abee6abcd6abac6ab8b6ab6a6ab496ab286ab086aae76aac76aaa76aa87,
        0x6aa666aa466aa266aa076a9e76a9c76a9a76a9886a9686a9496a92a6a90b6a8e,
        0xc6a8cd6a8ae6a88f6a8706a8516a8336a8146a7f66a7d76a7b96a79b6a77d6a7,
        0x5f6a7416a7236a7056a6e86a6ca6a6ac6a68f6a6726a6546a6376a61a6a5fd6a,
        0x5e06a5c36a5a66a58a6a56d6a5506a5346a5176a4fb6a4df6a4c36a4a66a48a6,
        0xa46e6a4526a4376a41b6a3ff6a3e46a3c86a3ad6a3916a3766a35b6a3406a325,
        0x6a30a6a2ef6a2d46a2b96a29e6a2846a2696a24f6a2346a21a6a2006a1e66a1c,
        0xc6a1b26a1986a17e6a1646a14a6a1306a1176a0fd6a0e46a0ca6a0b16a0986a0,
        0x7f6a0666a04d6a0346a01b6a00269fe969fd069fb869f9f69f8769f6e69f5669,
        0xf3e69f2569f0d69ef569edd69ec569ead69e9669e7e69e6669e4f69e3769e206,
        0x9e0869df169dda69dc269dab69d9469d7d69d6669d4f69d3969d2269d0b69cf5,
        0x69cde69cc869cb169c9b69c8569c6e69c5869c4269c2c69c1669c0069bea69bd,
        0x569bbf69ba969b9469b7e69b6969b5369b3e69b2969b1469afe69ae969ad469a,
        0xbf69aab69a9669a8169a6c69a5869a4369a2f69a1a69a06699f2699dd699c969,
        0x9b5699a16998d6997969965699516993e6992a6991669903698ef698dc698c86,
        0x98b5698a26988e6987b6986869855698426982f6981c6980a697f7697e4697d2,
        0x697bf697ad6979a697886977569763697516973f6972d6971b69709696f7696e,
        0x5696d3696c2696b06969e6968d6967b6966a6965969647696366962569614696,
        0x03695f2695e1695d0695bf695ae6959d6958d6957c6956c6955b6954b6953a69,
        0x52a6951a69509694f9694e9694d9694c9694b9694a96949a6948a6947a6946b6,
        0x945b6944b6943c6942d6941d6940e693ff693ef693e0693d1693c2693b3693a4,
        0x693966938769378693696935b6934c6933e6932f693216931369304692f6692e,
        0x8692da692cc692be692b0692a26929469286692796926b6925d6925069242692,
        0x35692276921a6920d69200691f2691e5691d8691cb691be691b2691a56919869,
        0x18b6917f6917269165691596914d6914069134691286911b6910f69103690f76,
        0x90eb690df690d3690c7690bc690b0690a4690996908d69082690766906b6905f,
        0x69054690496903e69033690286901d690126900768ffc68ff168fe768fdc68fd,
        0x168fc768fbc68fb268fa768f9d68f9368f8968f7e68f7468f6a68f6068f5668f,
        0x4c68f4368f3968f2f68f2568f1c68f1268f0968eff68ef668eed68ee368eda68,
        0xed168ec868ebf68eb668ead68ea468e9b68e9268e8a68e8168e7868e7068e676,
        0x8e5f68e5768e4e68e4668e3e68e3668e2e68e2568e1d68e1668e0e68e0668dfe,
        0x68df668def68de768de068dd868dd168dc968dc268dbb68db468dac68da568d9,
        0xe68d9768d9068d8a68d8368d7c68d7568d6f68d6868d6268d5b68d5568d4e68d,
        0x4868d4268d3c68d3668d3068d2a68d2468d1e68d1868d1268d0c68d0768d0168,
        0xcfc68cf668cf168ceb68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb468cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8868c84,
        0x68c8068c7c68c7968c7568c7168c6d68c6a68c6668c6268c5f68c5c68c5868c5,
        0x568c5268c4f68c4b68c4868c4568c4368c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 189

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
        checkHeight grid (reachTick 131 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 189 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 189 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 189 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 189 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 189 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 189 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P189
