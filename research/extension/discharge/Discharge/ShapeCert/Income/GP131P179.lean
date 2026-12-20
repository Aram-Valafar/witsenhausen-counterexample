import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bfd74bf274be174bc974baa74b8674b5a74b2874aef74ab174a6c74a2,
        0x2749d27497c74920748c07485b747f1747827470e746977461b7459c74519744,
        0x92744087437b742eb74258741c27412b7409173ff473f5673eb673e1573d7273,
        0xccd73c2773b8073ad873a2f73986738dc7383173785736d97362d73580734d37,
        0x34277337a732cd7322073173730c77301a72f6e72ec372e1772d6c72cc272c18,
        0x72b6e72ac572a1c72975728cd7282672780726db7263672592724ef7244c723a,
        0xa7230972268721c97212a7208b71fee71f5171eb571e1a71d8071ce771c4e71b,
        0xb671b1f71a89719f37195e718cb71837717a57171471683715f371564714d671,
        0x448713bb7132f712a47121971190711077107e70ff770f7070eea70e6570de07,
        0x0d5d70cda70c5770bd670b5570ad570a55709d670958708db7085e707e270766,
        0x706ec70672705f87057f705077049070419703a37032d702b870244701d07015,
        0xd700ea70078700076ff966ff266feb66fe476fdd96fd6b6fcfd6fc906fc246fb,
        0xb96fb4d6fae36fa796fa0f6f9a66f93d6f8d56f86e6f8076f7a06f73a6f6d56f,
        0x6706f60b6f5a76f5446f4e16f47e6f41c6f3ba6f3596f2f86f2986f2386f1d96,
        0xf17a6f11b6f0bd6f05f6f0026efa56ef496eeed6ee916ee366eddc6ed816ed27,
        0x6ecce6ec756ec1c6ebc46eb6c6eb146eabd6ea666ea106e9ba6e9646e90f6e8b,
        0xa6e8656e8116e7bd6e76a6e7176e6c46e6716e61f6e5cd6e57c6e52b6e4da6e4,
        0x8a6e43a6e3ea6e39b6e34c6e2fd6e2ae6e2606e2126e1c56e1786e12b6e0de6e,
        0x0926e0466dffa6dfaf6df646df196decf6de846de3b6ddf16dda86dd5f6dd166,
        0xdccd6dc856dc3d6dbf66dbae6db676db206dada6da936da4d6da076d9c26d97d,
        0x6d9386d8f36d8ae6d86a6d8266d7e26d79f6d75c6d7196d6d66d6936d6516d60,
        0xf6d5cd6d58c6d54a6d5096d4c86d4886d4476d4076d3c76d3886d3486d3096d2,
        0xca6d28b6d24c6d20e6d1d06d1926d1546d1176d0d96d09c6d05f6d0226cfe66c,
        0xfaa6cf6e6cf326cef66cebb6ce7f6ce446ce096cdcf6cd946cd5a6cd206cce66,
        0xccac6cc736cc396cc006cbc76cb8f6cb566cb1e6cae56caad6ca756ca3e6ca06,
        0x6c9cf6c9986c9616c92a6c8f46c8bd6c8876c8516c81b6c7e56c7b06c77a6c74,
        0x56c7106c6db6c6a66c6726c63d6c6096c5d56c5a16c56e6c53a6c5076c4d36c4,
        0xa06c46d6c43a6c4086c3d56c3a36c3716c33f6c30d6c2db6c2aa6c2786c2476c,
        0x2166c1e56c1b46c1846c1536c1236c0f26c0c26c0926c0636c0336c0046bfd46,
        0xbfa56bf766bf476bf186bee96bebb6be8d6be5e6be306be026bdd46bda76bd79,
        0x6bd4c6bd1e6bcf16bcc46bc976bc6a6bc3e6bc116bbe56bbb96bb8c6bb606bb3,
        0x56bb096badd6bab26ba866ba5b6ba306ba056b9da6b9af6b9856b95a6b9306b9,
        0x056b8db6b8b16b8876b85e6b8346b80a6b7e16b7b76b78e6b7656b73c6b7136b,
        0x6eb6b6c26b6996b6716b6496b6216b5f86b5d16b5a96b5816b5596b5326b50a6,
        0xb4e36b4bc6b4956b46e6b4476b4206b3fa6b3d36b3ad6b3866b3606b33a6b314,
        0x6b2ee6b2c86b2a36b27d6b2576b2326b20d6b1e86b1c36b19e6b1796b1546b12,
        0xf6b10b6b0e66b0c26b09e6b0796b0556b0316b00d6afea6afc66afa26af7f6af,
        0x5b6af386af156aef26aecf6aeac6ae896ae666ae446ae216adff6addc6adba6a,
        0xd986ad766ad546ad326ad106acee6accd6acab6ac8a6ac686ac476ac266ac056,
        0xabe46abc36aba26ab816ab616ab406ab206aaff6aadf6aabf6aa9f6aa7f6aa5f,
        0x6aa3f6aa1f6aa006a9e06a9c06a9a16a9826a9626a9436a9246a9056a8e66a8c,
        0x76a8a96a88a6a86b6a84d6a82e6a8106a7f26a7d46a7b56a7976a7796a75c6a7,
        0x3e6a7206a7026a6e56a6c76a6aa6a68d6a66f6a6526a6356a6186a5fb6a5df6a,
        0x5c26a5a56a5886a56c6a54f6a5336a5176a4fb6a4de6a4c26a4a66a48a6a46f6,
        0xa4536a4376a41c6a4006a3e56a3c96a3ae6a3936a3776a35c6a3416a3266a30b,
        0x6a2f16a2d66a2bb6a2a16a2866a26c6a2516a2376a21d6a2036a1e96a1cf6a1b,
        0x56a19b6a1816a1676a14e6a1346a11b6a1016a0e86a0ce6a0b56a09c6a0836a0,
        0x6a6a0516a0386a01f6a00769fee69fd569fbd69fa469f8c69f7469f5b69f4369,
        0xf2b69f1369efb69ee369ecb69eb369e9c69e8469e6c69e5569e3d69e2669e0f6,
        0x9df769de069dc969db269d9b69d8469d6d69d5669d4069d2969d1269cfc69ce5,
        0x69ccf69cb969ca269c8c69c7669c6069c4a69c3469c1e69c0869bf269bdd69bc,
        0x769bb269b9c69b8769b7169b5c69b4769b3169b1c69b0769af269add69ac869a,
        0xb469a9f69a8a69a7569a6169a4c69a3869a2369a0f699fb699e7699d3699be69,
        0x9aa69996699836996f6995b6994769934699206990c698f9698e6698d2698bf6,
        0x98ac6989869885698726985f6984c6983a698276981469801697ef697dc697ca,
        0x697b7697a569792697806976e6975c6974a69738697266971469702696f0696d,
        0xe696cc696bb696a9696986968669675696646965269641696306961f6960e695,
        0xfd695ec695db695ca695b9695a96959869587695776956669556695456953569,
        0x5256951569505694f5694e4694d5694c5694b5694a5694956948669476694666,
        0x9457694476943869429694196940a693fb693ec693dd693ce693bf693b0693a1,
        0x6939269384693756936669358693496933b6932c6931e6931069302692f3692e,
        0x5692d7692c9692bb692ad692a0692926928469276692696925b6924e69240692,
        0x3369226692186920b691fe691f1691e4691d7691ca691bd691b0691a36919769,
        0x18a6917d6917169164691586914b6913f69133691276911a6910e69102690f66,
        0x90ea690de690d3690c7690bb690af690a4690986908d69081690766906a6905f,
        0x69054690496903e69033690286901d690126900768ffc68ff168fe768fdc68fd,
        0x168fc768fbc68fb268fa868f9d68f9368f8968f7f68f7568f6b68f6168f5768f,
        0x4d68f4368f3968f3068f2668f1c68f1368f0968f0068ef768eed68ee468edb68,
        0xed268ec968ec068eb768eae68ea568e9c68e9368e8b68e8268e7968e7168e686,
        0x8e6068e5868e4f68e4768e3f68e3768e2f68e2768e1f68e1768e0f68e0768dff,
        0x68df868df068de868de168dd968dd268dcb68dc368dbc68db568dae68da768da,
        0x068d9968d9268d8b68d8468d7d68d7768d7068d6a68d6368d5d68d5668d5068d,
        0x4a68d4368d3d68d3768d3168d2b68d2568d1f68d1968d1468d0e68d0868d0368,
        0xcfd68cf868cf268ced68ce868ce268cdd68cd868cd368cce68cc968cc468cbf6,
        0x8cba68cb668cb168cac68ca868ca368c9f68c9b68c9668c9268c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7268c6f68c6b68c6768c6468c6068c5d68c5968c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3368c,
        0x3168c2e68c2c68c2a68c2768c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bfe74bf774bea74bd574bba74b9874b7074b4174b0c74ad074a8e74a47749f,
        0xa749a77494e748f07488d74826747b974748746d274659745dc7455a744d5744,
        0x4d743c174333742a17420d74176740dd7404273fa573f0673e6573dc373d1f73,
        0xc7a73bd373b2c73a83739da7393073886737da7372f73683735d67352a7347d7,
        0x33d07332373276731c97311d7307072fc472f1872e6d72dc272d1772c6c72bc3,
        0x72b1972a70729c87292072879727d37272d72688725e4725407249d723fb7235,
        0x9722b87221872179720da7203c71f9f71f0371e6871dcd71d3371c9a71c0271b,
        0x6a71ad471a3e719a97191471881717ee7175c716cb7163b715ab7151c7148e71,
        0x40171375712e97125e711d47114b710c27103a70fb370f2d70ea770e2370d9e7,
        0x0d1b70c9870c1670b9570b1570a9570a1570997709197089c70820707a470729,
        0x706ae70635705bc70543704cb70454703de70368702f27027e7020a701967012,
        0x3700b17003f6ffce6ff5e6feee6fe7e6fe106fda26fd346fcc76fc5a6fbee6fb,
        0x836fb186faae6fa446f9da6f9726f9096f8a26f83a6f7d46f76d6f7076f6a26f,
        0x63d6f5d96f5756f5126f4af6f44d6f3eb6f3896f3286f2c86f2686f2086f1a96,
        0xf14a6f0ec6f08e6f0316efd46ef776ef1b6eebf6ee646ee096edae6ed546ecfa,
        0x6eca16ec486ebf06eb986eb406eae86ea916ea3b6e9e56e98f6e9396e8e46e88,
        0xf6e83b6e7e76e7936e7406e6ed6e69a6e6486e5f66e5a56e5536e5036e4b26e4,
        0x626e4126e3c26e3736e3246e2d56e2876e2396e1ec6e19e6e1516e1046e0b86e,
        0x06c6e0206dfd56df896df3e6def46dea96de5f6de166ddcc6dd836dd3a6dcf26,
        0xdca96dc616dc196dbd26db8b6db446dafd6dab66da706da2a6d9e56d99f6d95a,
        0x6d9156d8d16d88c6d8486d8046d7c16d77d6d73a6d6f76d6b56d6726d6306d5e,
        0xe6d5ad6d56b6d52a6d4e96d4a86d4686d4276d3e76d3a76d3686d3286d2e96d2,
        0xaa6d26c6d22d6d1ef6d1b16d1736d1356d0f86d0bb6d07e6d0416d0046cfc86c,
        0xf8c6cf506cf146ced86ce9d6ce626ce276cdec6cdb16cd776cd3d6cd036ccc96,
        0xcc8f6cc566cc1d6cbe46cbab6cb726cb3a6cb016cac96ca916ca5a6ca226c9eb,
        0x6c9b36c97c6c9466c90f6c8d86c8a26c86c6c8366c8006c7ca6c7956c7606c72,
        0xa6c6f66c6c16c68c6c6586c6236c5ef6c5bb6c5876c5546c5206c4ed6c4ba6c4,
        0x876c4546c4216c3ef6c3bc6c38a6c3586c3266c2f46c2c26c2916c2606c22f6c,
        0x1fd6c1cd6c19c6c16b6c13b6c10b6c0da6c0aa6c07b6c04b6c01b6bfec6bfbd6,
        0xbf8d6bf5e6bf306bf016bed26bea46be756be476be196bdeb6bdbd6bd906bd62,
        0x6bd356bd086bcdb6bcae6bc816bc546bc276bbfb6bbcf6bba36bb766bb4a6bb1,
        0xf6baf36bac76ba9c6ba716ba456ba1a6b9ef6b9c56b99a6b96f6b9456b91b6b8,
        0xf06b8c66b89c6b8726b8496b81f6b7f66b7cc6b7a36b77a6b7516b7286b6ff6b,
        0x6d66b6ae6b6856b65d6b6356b60d6b5e46b5bd6b5956b56d6b5466b51e6b4f76,
        0xb4cf6b4a86b4816b45a6b4346b40d6b3e66b3c06b3996b3736b34d6b3276b301,
        0x6b2db6b2b56b2906b26a6b2456b21f6b1fa6b1d56b1b06b18b6b1666b1426b11,
        0xd6b0f86b0d46b0b06b08b6b0676b0436b01f6affc6afd86afb46af916af6d6af,
        0x4a6af276af036aee06aebd6ae9a6ae786ae556ae326ae106adee6adcb6ada96a,
        0xd876ad656ad436ad216acff6acde6acbc6ac9b6ac796ac586ac376ac156abf46,
        0xabd36abb36ab926ab716ab516ab306ab106aaef6aacf6aaaf6aa8f6aa6f6aa4f,
        0x6aa2f6aa0f6a9f06a9d06a9b16a9916a9726a9536a9346a9156a8f66a8d76a8b,
        0x86a8996a87b6a85c6a83e6a81f6a8016a7e36a7c46a7a66a7886a76a6a74d6a7,
        0x2f6a7116a6f46a6d66a6b96a69b6a67e6a6616a6446a6276a60a6a5ed6a5d06a,
        0x5b36a5976a57a6a55e6a5416a5256a5096a4ed6a4d06a4b46a4986a47d6a4616,
        0xa4456a4296a40e6a3f26a3d76a3bb6a3a06a3856a36a6a34f6a3346a3196a2fe,
        0x6a2e36a2c96a2ae6a2936a2796a25f6a2446a22a6a2106a1f66a1dc6a1c26a1a,
        0x86a18e6a1746a15b6a1416a1276a10e6a0f46a0db6a0c26a0a96a0906a0766a0,
        0x5e6a0456a02c6a01369ffa69fe269fc969fb169f9869f8069f6769f4f69f3769,
        0xf1f69f0769eef69ed769ebf69ea769e9069e7869e6169e4969e3269e1a69e036,
        0x9dec69dd569dbe69da769d9069d7969d6269d4b69d3469d1e69d0769cf169cda,
        0x69cc469cae69c9769c8169c6b69c5569c3f69c2969c1369bfd69be869bd269bb,
        0xc69ba769b9169b7c69b6769b5169b3c69b2769b1269afd69ae869ad369abe69a,
        0xa969a9469a8069a6b69a5769a4269a2e69a1969a05699f1699dd699c8699b469,
        0x9a06998d6997969965699516993d6992a6991669903698ef698dc698c9698b56,
        0x98a26988f6987c698696985669843698306981d6980b697f8697e5697d3697c0,
        0x697ae6979b69789697776976569753697416972f6971d6970b696f9696e7696d,
        0x5696c4696b2696a06968f6967e6966c6965b6964a69638696276961669605695,
        0xf4695e3695d2695c2695b1695a0695906957f6956f6955e6954e6953d6952d69,
        0x51d6950d694fd694ec694dd694cd694bd694ad6949d6948d6947e6946e6945f6,
        0x944f6944069430694216941269403693f3693e4693d5693c6693b7693a86939a,
        0x6938b6937c6936e6935f693506934269334693256931769309692fa692ec692d,
        0xe692d0692c2692b4692a6692996928b6927d692706926269255692476923a692,
        0x2c6921f6921269205691f7691ea691dd691d0691c3691b7691aa6919d6919069,
        0x184691776916b6915e6915269145691396912d691206911469108690fc690f06,
        0x90e4690d8690cd690c1690b5690aa6909e69092690876907b69070690656905a,
        0x6904e69043690386902d69022690176900c6900168ff768fec68fe168fd768fc,
        0xc68fc268fb768fad68fa268f9868f8e68f8468f7a68f7068f6668f5c68f5268f,
        0x4868f3e68f3568f2b68f2168f1868f0e68f0568efb68ef268ee968ee068ed668,
        0xecd68ec468ebb68eb268ea968ea068e9868e8f68e8668e7e68e7568e6d68e646,
        0x8e5c68e5368e4b68e4368e3b68e3368e2b68e2368e1b68e1368e0b68e0368dfb,
        0x68df468dec68de568ddd68dd668dce68dc768dc068db968db168daa68da368d9,
        0xc68d9568d8e68d8868d8168d7a68d7368d6d68d6668d6068d5968d5368d4d68d,
        0x4668d4068d3a68d3468d2e68d2868d2268d1c68d1768d1168d0b68d0568d0068,
        0xcfa68cf568cf068cea68ce568ce068cdb68cd568cd068ccb68cc768cc268cbd6,
        0x8cb868cb368caf68caa68ca668ca168c9d68c9968c9468c9068c8c68c8868c84,
        0x68c8068c7c68c7868c7468c7068c6d68c6968c6568c6268c5f68c5b68c5868c5,
        0x568c5168c4e68c4b68c4868c4568c4268c3f68c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 179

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
        checkHeight grid (reachTick 131 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 179 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 179 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 179 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 179 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 179 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 179 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 179 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 179 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P179
