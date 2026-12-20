import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ff676fd976fa976f6676f1176eab76e3376dac76d1476c6e76bba76af,
        0xb76a2e76957768757678b766987659f7649f763987628c7617d7606a75f5375e,
        0x3a75d1f75c0275ae4759c4758a57578675667755487542a7530c751f0750d674,
        0xfbc74ea574d8e74c7a74b6774a57749487483b7473174629745227441f7431d7,
        0x421d741207402573f2c73e3673d4273c4f73b6073a72739877389e737b7736d2,
        0x735ef7350e734307335373278731a0730ca72ff572f2272e5272d8372cb672be,
        0xb72b2272a5a72995728d17280e7274e7268f725d2725167245c723a4722ed722,
        0x3872184720d27202171f7271ec471e1771d6c71cc271c1a71b7371acd71a2971,
        0x986718e471843717a47170671669715cd71532714997140071369712d37123e7,
        0x11aa711177108570ff570f6570ed670e4870dbb70d3070ca570c1b70b9270b0a,
        0x70a82709fc70977708f27086f707ec7076a706e970669705e97056a704ed7047,
        0x0703f370378702fd702837020a7019170119700a27002c6ffb66ff416fecd6fe,
        0x596fde76fd746fd036fc926fc216fbb26fb436fad46fa676f9f96f98d6f9216f,
        0x8b56f84b6f7e06f7776f70e6f6a56f63d6f5d66f56f6f5096f4a36f43e6f3d96,
        0xf3756f3116f2ae6f24b6f1e96f1876f1266f0c56f0656f0066efa66ef486eee9,
        0x6ee8b6ee2e6edd16ed756ed196ecbd6ec626ec076ebad6eb536eaf96eaa06ea4,
        0x86e9f06e9986e9406e8e96e8936e83d6e7e76e7916e73c6e6e86e6936e6406e5,
        0xec6e5996e5466e4f46e4a26e4506e3ff6e3ae6e35d6e30d6e2bd6e26d6e21e6e,
        0x1cf6e1806e1326e0e46e0966e0496dffc6dfaf6df636df176decb6de806de356,
        0xddea6dda06dd566dd0c6dcc26dc796dc306dbe76db9f6db576db0f6dac76da80,
        0x6da396d9f26d9ac6d9656d9206d8da6d8956d84f6d80b6d7c66d7826d73e6d6f,
        0xa6d6b66d6736d6306d5ed6d5ab6d5686d5266d4e56d4a36d4626d4216d3e06d3,
        0x9f6d35f6d31f6d2df6d29f6d2606d2206d1e16d1a36d1646d1266d0e86d0aa6d,
        0x06c6d02f6cff26cfb56cf786cf3b6ceff6cec36ce876ce4b6ce0f6cdd46cd996,
        0xcd5e6cd236cce96ccaf6cc746cc3a6cc016cbc76cb8e6cb556cb1c6cae36caaa,
        0x6ca726ca3a6ca026c9ca6c9926c95b6c9246c8ed6c8b66c87f6c8486c8126c7d,
        0xc6c7a66c7706c73a6c7056c6cf6c69a6c6656c6306c5fc6c5c76c5936c55f6c5,
        0x2b6c4f76c4c36c4906c45d6c4296c3f66c3c46c3916c35e6c32c6c2fa6c2c86c,
        0x2966c2646c2326c2016c1d06c19f6c16e6c13d6c10c6c0dc6c0ab6c07b6c04b6,
        0xc01b6bfeb6bfbb6bf8c6bf5d6bf2d6befe6becf6bea16be726be436be156bde7,
        0x6bdb96bd8b6bd5d6bd2f6bd026bcd46bca76bc7a6bc4d6bc206bbf36bbc76bb9,
        0xa6bb6e6bb416bb156bae96babe6ba926ba666ba3b6ba0f6b9e46b9b96b98e6b9,
        0x636b9396b90e6b8e46b8b96b88f6b8656b83b6b8116b7e76b7be6b7946b76b6b,
        0x7426b7196b6f06b6c76b69e6b6756b64d6b6246b5fc6b5d46b5ac6b5846b55c6,
        0xb5346b50c6b4e56b4bd6b4966b46f6b4486b4216b3fa6b3d36b3ac6b3866b35f,
        0x6b3396b3136b2ed6b2c76b2a16b27b6b2556b2306b20a6b1e56b1c06b19a6b17,
        0x56b1506b12c6b1076b0e26b0be6b0996b0756b0506b02c6b0086afe46afc06af,
        0x9d6af796af556af326af0f6aeeb6aec86aea56ae826ae5f6ae3c6ae1a6adf76a,
        0xdd46adb26ad906ad6d6ad4b6ad296ad076ace56acc46aca26ac806ac5f6ac3e6,
        0xac1c6abfb6abda6abb96ab986ab776ab566ab366ab156aaf46aad46aab46aa93,
        0x6aa736aa536aa336aa136a9f46a9d46a9b46a9956a9756a9566a9376a9176a8f,
        0x86a8d96a8ba6a89b6a87d6a85e6a83f6a8216a8026a7e46a7c66a7a76a7896a7,
        0x6b6a74d6a72f6a7126a6f46a6d66a6b96a69b6a67e6a6606a6436a6266a6096a,
        0x5ec6a5cf6a5b26a5956a5796a55c6a5406a5236a5076a4ea6a4ce6a4b26a4966,
        0xa47a6a45e6a4426a4266a40b6a3ef6a3d46a3b86a39d6a3826a3666a34b6a330,
        0x6a3156a2fa6a2df6a2c46a2aa6a28f6a2746a25a6a2406a2256a20b6a1f16a1d,
        0x76a1bd6a1a36a1896a16f6a1556a13b6a1226a1086a0ef6a0d56a0bc6a0a36a0,
        0x896a0706a0576a03e6a0256a00c69ff469fdb69fc269faa69f9169f7969f6069,
        0xf4869f3069f1869f0069ee769ed069eb869ea069e8869e7069e5969e4169e2a6,
        0x9e1269dfb69de469dcc69db569d9e69d8769d7069d5969d4269d2c69d1569cfe,
        0x69ce869cd169cbb69ca569c8e69c7869c6269c4c69c3669c2069c0a69bf469bd,
        0xe69bc869bb369b9d69b8869b7269b5d69b4769b3269b1d69b0869af369ade69a,
        0xc969ab469a9f69a8a69a7569a6169a4c69a3869a2369a0f699fb699e6699d269,
        0x9be699aa69996699826996e6995a69946699336991f6990b698f8698e4698d16,
        0x98be698aa6989769884698716985e6984b698386982569812697ff697ed697da,
        0x697c7697b5697a2697906977e6976b6975969747697356972369711696ff696e,
        0xd696db696ca696b8696a6696956968369672696606964f6963e6962d6961b696,
        0x0a695f9695e8695d7695c7695b6695a569594695846957369563695526954269,
        0x531695216951169501694f1694e0694d0694c0694b1694a16949169481694726,
        0x9462694526944369434694246941569406693f6693e7693d8693c9693ba693ab,
        0x6939c6938e6937f693706936169353693446933669328693196930b692fd692e,
        0xe692e0692d2692c4692b6692a86929a6928d6927f69271692646925669249692,
        0x3b6922e692206921369206691f9691eb691de691d1691c4691b8691ab6919e69,
        0x19169184691786916b6915f69152691466913a6912d691216911569109690fd6,
        0x90f1690e5690d9690cd690c1690b5690aa6909e69093690876907c6907069065,
        0x690596904e69043690386902d69022690176900c6900168ff668fec68fe168fd,
        0x668fcc68fc168fb768fac68fa268f9868f8d68f8368f7968f6f68f6568f5b68f,
        0x5168f4768f3d68f3468f2a68f2068f1768f0d68f0468efa68ef168ee868edf68,
        0xed568ecc68ec368eba68eb168ea868e9f68e9768e8e68e8568e7d68e7468e6b6,
        0x8e6368e5b68e5268e4a68e4268e3a68e3168e2968e2168e1968e1168e0a68e02,
        0x68dfa68df268deb68de368ddc68dd468dcd68dc668dbe68db768db068da968da,
        0x268d9b68d9468d8d68d8668d7f68d7968d7268d6b68d6568d5e68d5868d5268d,
        0x4b68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d0f68d0a68d0468,
        0xcfe68cf968cf368cee68ce968ce368cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb768cb268cad68ca968ca468ca068c9b68c9768c9368c8f68c8a68c86,
        0x68c8268c7e68c7a68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffb76fe876fc176f8876f3b76ede76e6f76def76d6076cc176c1476b5a76a9,
        0x4769c2768e5767ff767117661b7651e7641a7631176204760f375fdd75ec575d,
        0xab75c8f75b7275a537593475814756f5755d6754b87539a7527d751627504874,
        0xf2f74e1874d0374bef74ade749ce748c1747b5746ac745a5744a07439d7429c7,
        0x419e740a273fa873eb073dbb73cc873bd773ae8739fc73912738297374373660,
        0x7357e7349e733c1732e57320c731347305f72f8b72eba72dea72d1c72c5072b8,
        0x672abe729f7729327286f727ae726ee7263072574724b9724007234872292721,
        0xde7212b7207971fc971f1a71e6d71dc171d1771c6e71bc671b2071a7b719d771,
        0x93471893717f371754716b77161b7157f714e57144c713b57131e71288711f47,
        0x1160710ce7103d70fac70f1d70e8f70e0270d7570cea70c5f70bd670b4d70ac6,
        0x70a3f709b970934708b07082d707ab70729706a970629705aa7052b704ae7043,
        0x1703b57033a702c070246701cd70155700de700676fff16ff7c6ff076fe936fe,
        0x206fdad6fd3b6fcca6fc596fbe96fb7a6fb0b6fa9d6fa306f9c36f9576f8eb6f,
        0x8806f8156f7ab6f7426f6d96f6716f6096f5a26f53c6f4d66f4706f40b6f3a76,
        0xf3436f2df6f27c6f21a6f1b86f1576f0f66f0956f0356efd66ef776ef186eeba,
        0x6ee5d6edff6eda36ed466eceb6ec8f6ec346ebda6eb806eb266eacd6ea746ea1,
        0xc6e9c46e96c6e9156e8be6e8686e8126e7bc6e7676e7126e6bd6e6696e6166e5,
        0xc26e56f6e51d6e4cb6e4796e4276e3d66e3856e3356e2e56e2956e2456e1f66e,
        0x1a76e1596e10b6e0bd6e0706e0236dfd66df896df3d6def16dea66de5a6de0f6,
        0xddc56dd7b6dd316dce76dc9d6dc546dc0b6dbc36db7b6db336daeb6daa36da5c,
        0x6da156d9cf6d9896d9426d8fd6d8b76d8726d82d6d7e86d7a46d7606d71c6d6d,
        0x86d6956d6526d60f6d5cc6d58a6d5476d5056d4c46d4826d4416d4006d3bf6d3,
        0x7f6d33f6d2ff6d2bf6d27f6d2406d2016d1c26d1836d1456d1076d0c96d08b6d,
        0x04e6d0106cfd36cf966cf596cf1d6cee16cea56ce696ce2d6cdf26cdb76cd7c6,
        0xcd416cd066cccc6cc916cc576cc1e6cbe46cbab6cb716cb386caff6cac76ca8e,
        0x6ca566ca1e6c9e66c9ae6c9776c93f6c9086c8d16c89a6c8646c82d6c7f76c7c,
        0x16c78b6c7556c71f6c6ea6c6b56c6806c64b6c6166c5e16c5ad6c5796c5456c5,
        0x116c4dd6c4aa6c4766c4436c4106c3dd6c3aa6c3786c3456c3136c2e16c2af6c,
        0x27d6c24b6c21a6c1e86c1b76c1866c1556c1246c0f46c0c36c0936c0636c0336,
        0xc0036bfd36bfa46bf746bf456bf166bee76beb86be896be5b6be2c6bdfe6bdd0,
        0x6bda26bd746bd466bd186bceb6bcbe6bc906bc636bc366bc0a6bbdd6bbb06bb8,
        0x46bb586bb2b6baff6bad36baa86ba7c6ba516ba256b9fa6b9cf6b9a46b9796b9,
        0x4e6b9236b8f96b8ce6b8a46b87a6b8506b8266b7fc6b7d36b7a96b7806b7566b,
        0x72d6b7046b6db6b6b26b68a6b6616b6386b6106b5e86b5c06b5986b5706b5486,
        0xb5206b4f96b4d16b4aa6b4826b45b6b4346b40d6b3e66b3c06b3996b3736b34c,
        0x6b3266b3006b2da6b2b46b28e6b2686b2436b21d6b1f86b1d26b1ad6b1886b16,
        0x36b13e6b1196b0f46b0d06b0ab6b0876b0636b03e6b01a6aff66afd26afae6af,
        0x8b6af676af446af206aefd6aeda6aeb66ae936ae706ae4e6ae2b6ae086ade66a,
        0xdc36ada16ad7f6ad5c6ad3a6ad186acf66acd56acb36ac916ac706ac4e6ac2d6,
        0xac0c6abea6abc96aba86ab876ab676ab466ab256ab056aae46aac46aaa46aa83,
        0x6aa636aa436aa236aa036a9e46a9c46a9a46a9856a9656a9466a9276a9086a8e,
        0x96a8ca6a8ab6a88c6a86d6a84f6a8306a8116a7f36a7d56a7b66a7986a77a6a7,
        0x5c6a73e6a7206a7036a6e56a6c76a6aa6a68c6a66f6a6526a6356a6176a5fa6a,
        0x5dd6a5c16a5a46a5876a56a6a54e6a5316a5156a4f96a4dc6a4c06a4a46a4886,
        0xa46c6a4506a4346a4196a3fd6a3e16a3c66a3aa6a38f6a3746a3596a33e6a323,
        0x6a3086a2ed6a2d26a2b76a29c6a2826a2676a24d6a2326a2186a1fe6a1e46a1c,
        0xa6a1b06a1966a17c6a1626a1486a12e6a1156a0fb6a0e26a0c96a0af6a0966a0,
        0x7d6a0646a04b6a0326a0196a00069fe769fcf69fb669f9d69f8569f6d69f5469,
        0xf3c69f2469f0c69ef469edc69ec469eac69e9469e7c69e6569e4d69e3569e1e6,
        0x9e0769def69dd869dc169daa69d9369d7c69d6569d4e69d3769d2069d0a69cf3,
        0x69cdd69cc669cb069c9969c8369c6d69c5769c4169c2b69c1569bff69be969bd,
        0x369bbe69ba869b9269b7d69b6769b5269b3d69b2869b1269afd69ae869ad369a,
        0xbe69aa969a9569a8069a6b69a5769a4269a2d69a1969a05699f0699dc699c869,
        0x9b4699a06998c6997869964699506993c699296991569902698ee698db698c76,
        0x98b4698a16988d6987a6986769854698416982e6981b69809697f6697e3697d1,
        0x697be697ac69799697876977569762697506973e6972c6971a69708696f6696e,
        0x4696d2696c1696af6969e6968c6967b696696965869646696356962469613696,
        0x02695f1695e0695cf695be695ad6959d6958c6957b6956b6955a6954a6953969,
        0x5296951969509694f9694e8694d8694c8694b9694a96949969489694796946a6,
        0x945a6944b6943b6942c6941d6940d693fe693ef693e0693d1693c2693b3693a4,
        0x693956938669377693696935a6934c6933d6932f693206931269304692f6692e,
        0x7692d9692cb692bd692af692a16929469286692786926a6925d6924f69242692,
        0x34692276921a6920c691ff691f2691e5691d8691cb691be691b1691a46919869,
        0x18b6917e6917269165691596914c6914069133691276911b6910f69103690f76,
        0x90eb690df690d3690c7690bb690b0690a4690986908d69081690766906a6905f,
        0x69054690496903d69032690276901c690116900768ffc68ff168fe668fdc68fd,
        0x168fc668fbc68fb168fa768f9d68f9368f8868f7e68f7468f6a68f6068f5668f,
        0x4c68f4268f3968f2f68f2568f1c68f1268f0968eff68ef668eec68ee368eda68,
        0xed168ec868ebf68eb668ead68ea468e9b68e9268e8a68e8168e7868e7068e676,
        0x8e5f68e5668e4e68e4668e3e68e3568e2d68e2568e1d68e1568e0e68e0668dfe,
        0x68df668def68de768ddf68dd868dd168dc968dc268dbb68db368dac68da568d9,
        0xe68d9768d9068d8968d8368d7c68d7568d6f68d6868d6268d5b68d5568d4e68d,
        0x4868d4268d3c68d3668d3068d2a68d2468d1e68d1868d1268d0c68d0768d0168,
        0xcfc68cf668cf168ceb68ce668ce168cdc68cd768cd168ccc68cc868cc368cbe6,
        0x8cb968cb468cb068cab68ca668ca268c9e68c9968c9568c9168c8d68c8868c84,
        0x68c8068c7c68c7868c7568c7168c6d68c6a68c6668c6268c5f68c5c68c5868c5,
        0x568c5268c4f68c4b68c4868c4568c4368c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 188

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
        checkHeight grid (reachTick 131 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 188 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 188 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 188 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 188 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 188 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 188 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P188
