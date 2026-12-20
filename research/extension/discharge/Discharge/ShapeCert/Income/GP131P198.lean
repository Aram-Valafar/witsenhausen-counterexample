import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797e07977f796e179608794fa793c079256790cb78f2178d5c78b827899,
        0xb787a8785ab783a7781a477f9f77d9c77b9c7799e777a7775b6773ca771e5770,
        0x0776e3176c6276a9a768da7672176570763c7762257608b75ef675d6975be475,
        0xa64758eb757787560c754a575345751ea7509574f4574dfb74cb574b7574a397,
        0x4902747d0746a274579744547433374216740fd73fe873ed773dca73cbf73bb9,
        0x73ab6739b6738b9737c0736c9735d6734e6733f87330d73225731407305d72f7,
        0xd72ea072dc572cec72c1572b4172a70729a0728d2728077273e72677725b2724,
        0xee7242d7236e722b0721f47213a7208271fcc71f1771e6471db271d0271c5471,
        0xba771afc71a52719aa719037185d717b97171671675715d57153671499713fc7,
        0x1361712c87122f71198711027106d70fd970f4670eb470e2470d9470d0670c78,
        0x70bec70b6070ad670a4d709c47093d708b670831707ac70728706a570623705a,
        0x270522704a270424703a670329702ad70231701b77013d700c47004c6ffd46ff,
        0x5d6fee76fe726fdfd6fd896fd166fca46fc326fbc16fb506fae06fa716fa026f,
        0x9946f9276f8ba6f84e6f7e36f7786f70e6f6a46f63b6f5d36f56b6f5036f49c6,
        0xf4366f3d06f36b6f3076f2a36f23f6f1dc6f1796f1176f0b66f0556eff46ef94,
        0x6ef356eed66ee776ee196edbb6ed5e6ed016eca56ec496ebee6eb936eb386ead,
        0xe6ea856ea2c6e9d36e97b6e9236e8cb6e8746e81d6e7c76e7716e71c6e6c66e6,
        0x726e61d6e5c96e5766e5236e4d06e47d6e42b6e3d96e3886e3376e2e66e2966e,
        0x2466e1f76e1a76e1586e10a6e0bb6e06e6e0206dfd36df866df396deed6dea16,
        0xde556de0a6ddbf6dd746dd2a6dce06dc966dc4c6dc036dbba6db716db296dae1,
        0x6da996da526da0b6d9c46d97d6d9376d8f16d8ab6d8656d8206d7db6d7966d75,
        0x26d70e6d6ca6d6866d6436d5ff6d5bc6d57a6d5376d4f56d4b36d4726d4306d3,
        0xef6d3ae6d36d6d32d6d2ed6d2ad6d26d6d22d6d1ee6d1af6d1706d1326d0f36d,
        0x0b56d0776d0396cffc6cfbe6cf816cf456cf086cecb6ce8f6ce536ce176cddc6,
        0xcda06cd656cd2a6ccf06ccb56cc7b6cc406cc066cbcd6cb936cb5a6cb216cae8,
        0x6caaf6ca766ca3e6ca066c9ce6c9966c95e6c9276c8ef6c8b86c8816c84a6c81,
        0x46c7dd6c7a76c7716c73b6c7066c6d06c69b6c6666c6316c5fc6c5c76c5936c5,
        0x5e6c52a6c4f66c4c26c48f6c45b6c4286c3f56c3c26c38f6c35c6c32a6c2f86c,
        0x2c56c2936c2616c2306c1fe6c1cd6c19b6c16a6c1396c1086c0d86c0a76c0776,
        0xc0476c0176bfe76bfb76bf876bf586bf296bef96beca6be9b6be6d6be3e6be10,
        0x6bde16bdb36bd856bd576bd296bcfc6bcce6bca16bc736bc466bc196bbec6bbc,
        0x06bb936bb676bb3a6bb0e6bae26bab66ba8a6ba5f6ba336ba086b9dd6b9b16b9,
        0x866b95b6b9316b9066b8db6b8b16b8876b85d6b8326b8096b7df6b7b56b78c6b,
        0x7626b7396b7106b6e66b6bd6b6956b66c6b6436b61b6b5f26b5ca6b5a26b57a6,
        0xb5526b52a6b5026b4db6b4b36b48c6b4656b43e6b4176b3f06b3c96b3a26b37b,
        0x6b3556b32f6b3086b2e26b2bc6b2966b2706b24a6b2256b1ff6b1da6b1b56b18,
        0xf6b16a6b1456b1206b0fb6b0d76b0b26b08e6b0696b0456b0216affd6afd96af,
        0xb56af916af6d6af4a6af266af036aedf6aebc6ae996ae766ae536ae306ae0d6a,
        0xdeb6adc86ada66ad836ad616ad3f6ad1d6acfb6acd96acb76ac966ac746ac526,
        0xac316ac106abee6abcd6abac6ab8b6ab6a6ab4a6ab296ab086aae86aac76aaa7,
        0x6aa876aa666aa466aa266aa066a9e76a9c76a9a76a9886a9686a9496a9296a90,
        0xa6a8eb6a8cc6a8ad6a88e6a86f6a8516a8326a8136a7f56a7d76a7b86a79a6a7,
        0x7c6a75e6a7406a7226a7046a6e66a6c96a6ab6a68e6a6706a6536a6366a6196a,
        0x5fc6a5df6a5c26a5a56a5886a56b6a54f6a5326a5166a4f96a4dd6a4c16a4a56,
        0xa4886a46c6a4516a4356a4196a3fd6a3e26a3c66a3ab6a38f6a3746a3596a33e,
        0x6a3226a3076a2ec6a2d26a2b76a29c6a2816a2676a24c6a2326a2186a1fd6a1e,
        0x36a1c96a1af6a1956a17b6a1616a1476a12e6a1146a0fb6a0e16a0c86a0ae6a0,
        0x956a07c6a0636a04a6a0316a01869fff69fe669fcd69fb569f9c69f8469f6b69,
        0xf5369f3a69f2269f0a69ef269eda69ec269eaa69e9269e7b69e6369e4b69e346,
        0x9e1c69e0569ded69dd669dbf69da869d9169d7a69d6369d4c69d3569d1e69d08,
        0x69cf169cda69cc469cad69c9769c8169c6b69c5469c3e69c2869c1269bfc69be,
        0x769bd169bbb69ba569b9069b7a69b6569b5069b3a69b2569b1069afb69ae669a,
        0xd169abc69aa769a9269a7d69a6869a5469a3f69a2b69a1669a02699ee699d969,
        0x9c5699b16999d6998969975699616994d699396992669912698fe698eb698d76,
        0x98c4698b16989d6988a6987769864698516983e6982b6981869805697f3697e0,
        0x697cd697bb697a86979669784697716975f6974d6973b697296971769705696f,
        0x3696e1696cf696bd696ac6969a69689696776966669654696436963269620696,
        0x0f695fe695ed695dc695cb695bb695aa69599695886957869567695576954669,
        0x536695266951569505694f5694e5694d5694c5694b5694a56949569485694766,
        0x946669457694476943869428694196940a693fa693eb693dc693cd693be693af,
        0x693a0693916938269374693656935669348693396932b6931d6930e69300692f,
        0x2692e4692d6692c7692b9692ac6929e69290692826927469267692596924c692,
        0x3e69231692236921669209691fb691ee691e1691d4691c7691ba691ad691a169,
        0x194691876917a6916e6916169155691486913c6913069123691176910b690ff6,
        0x90f3690e7690db690cf690c3690b8690ac690a069095690896907e6907269067,
        0x6905c69050690456903a6902f69024690196900e6900368ff868fed68fe368fd,
        0x868fcd68fc368fb868fae68fa468f9968f8f68f8568f7b68f7168f6768f5d68f,
        0x5368f4968f3f68f3568f2c68f2268f1868f0f68f0568efc68ef268ee968ee068,
        0xed768ece68ec468ebb68eb268ea968ea168e9868e8f68e8668e7e68e7568e6d6,
        0x8e6468e5c68e5368e4b68e4368e3b68e3268e2a68e2268e1a68e1268e0b68e03,
        0x68dfb68df368dec68de468ddd68dd568dce68dc668dbf68db868db168daa68da,
        0x268d9b68d9568d8e68d8768d8068d7968d7368d6c68d6568d5f68d5968d5268d,
        0x4c68d4668d3f68d3968d3368d2d68d2768d2168d1b68d1568d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cdf68cd968cd468ccf68cca68cc568cc16,
        0x8cbc68cb768cb268cae68ca968ca568ca068c9c68c9768c9368c8f68c8b68c87,
        0x68c8368c7f68c7b68c7768c7368c6f68c6c68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797f0797af7973079674795807945b793097918e78ff378e3b78c6c78a8b7889,
        0xe786a5784a5782a27809d77e9a77c9877a997789f776ab774bd772d4770f376f,
        0x1976d4676b7b769b7767fb7664676499762f47615575fbe75e2d75ca475b2275,
        0x9a575830756c075557753f3752967513e74feb74e9e74d5674c1374ad57499c7,
        0x4868747387460c744e5743c2742a3741897407273f5f73e4f73d4473c3b73b36,
        0x73a35739377383c737447364f7355d7346e7338273299731b2730ce72fed72f0,
        0xe72e3172d5872c8072bab72ad872a07729397286c727a2726da7261472550724,
        0x8d723cd7230e7225272197720de7202671f7171ebd71e0b71d5a71cab71bfd71,
        0xb5171aa6719fd71956718af7180b71767716c57162471585714e77144a713af7,
        0x13147127b711e37114c710b77102270f8f70efd70e6c70ddc70d4d70cbf70c32,
        0x70ba670b1b70a9170a0870980708f970873707ee7076a706e670664705e27056,
        0x2704e270463703e570367702eb7026f701f47017a7010070088700106ff996ff,
        0x226feac6fe376fdc36fd506fcdd6fc6a6fbf96fb886fb186faa86fa396f9cb6f,
        0x95e6f8f16f8846f8196f7ad6f7436f6d96f66f6f6076f59e6f5376f4d06f4696,
        0xf4036f39e6f3396f2d46f2716f20d6f1ab6f1486f0e66f0856f0246efc46ef64,
        0x6ef056eea66ee486edea6ed8d6ed306ecd36ec776ec1c6ebc06eb666eb0b6eab,
        0x26ea586e9ff6e9a76e94e6e8f76e89f6e8496e7f26e79c6e7466e6f16e69c6e6,
        0x476e5f36e5a06e54c6e4f96e4a66e4546e4026e3b16e3606e30f6e2be6e26e6e,
        0x21e6e1cf6e1806e1316e0e36e0946e0476dff96dfac6df5f6df136dec76de7b6,
        0xde2f6dde46dd996dd4f6dd056dcbb6dc716dc286dbde6db966db4d6db056dabd,
        0x6da756da2e6d9e76d9a06d95a6d9146d8ce6d8886d8436d7fd6d7b96d7746d73,
        0x06d6ec6d6a86d6646d6216d5de6d59b6d5596d5166d4d46d4926d4516d4106d3,
        0xce6d38e6d34d6d30d6d2cd6d28d6d24d6d20e6d1ce6d1906d1516d1126d0d46d,
        0x0966d0586d01a6cfdd6cfa06cf636cf266ceea6cead6ce716ce356cdfa6cdbe6,
        0xcd836cd486cd0d6ccd26cc986cc5e6cc236cbea6cbb06cb766cb3d6cb046cacb,
        0x6ca926ca5a6ca226c9ea6c9b26c97a6c9426c90b6c8d46c89d6c8666c82f6c7f,
        0x96c7c26c78c6c7566c7206c6eb6c6b56c6806c64b6c6166c5e26c5ad6c5796c5,
        0x446c5106c4dc6c4a96c4756c4426c40e6c3db6c3a86c3766c3436c3116c2de6c,
        0x2ac6c27a6c2486c2176c1e56c1b46c1836c1526c1216c0f06c0c06c08f6c05f6,
        0xc02f6bfff6bfcf6bf9f6bf706bf406bf116bee26beb36be846be556be276bdf8,
        0x6bdca6bd9c6bd6e6bd406bd126bce56bcb76bc8a6bc5d6bc306bc036bbd66bba,
        0x96bb7d6bb516bb246baf86bacc6baa06ba756ba496ba1d6b9f26b9c76b99c6b9,
        0x716b9466b91b6b8f16b8c66b89c6b8726b8486b81e6b7f46b7ca6b7a06b7776b,
        0x74d6b7246b6fb6b6d26b6a96b6806b6586b62f6b6076b5de6b5b66b58e6b5666,
        0xb53e6b5166b4ef6b4c76b4a06b4786b4516b42a6b4036b3dc6b3b56b38f6b368,
        0x6b3426b31b6b2f56b2cf6b2a96b2836b25d6b2386b2126b1ed6b1c76b1a26b17,
        0xd6b1586b1336b10e6b0e96b0c46b0a06b07b6b0576b0336b00f6afeb6afc76af,
        0xa36af7f6af5b6af386af146aef16aece6aeab6ae876ae656ae426ae1f6adfc6a,
        0xdda6adb76ad956ad726ad506ad2e6ad0c6acea6acc86aca66ac856ac636ac426,
        0xac206abff6abde6abbd6ab9c6ab7b6ab5a6ab396ab196aaf86aad76aab76aa97,
        0x6aa776aa566aa366aa166a9f76a9d76a9b76a9976a9786a9586a9396a91a6a8f,
        0xb6a8dc6a8bd6a89e6a87f6a8606a8416a8236a8046a7e66a7c76a7a96a78b6a7,
        0x6d6a74f6a7316a7136a6f56a6d86a6ba6a69d6a67f6a6626a6446a6276a60a6a,
        0x5ed6a5d06a5b36a5966a57a6a55d6a5406a5246a5076a4eb6a4cf6a4b36a4976,
        0xa47a6a45f6a4436a4276a40b6a3ef6a3d46a3b86a39d6a3826a3666a34b6a330,
        0x6a3156a2fa6a2df6a2c46a2a96a28f6a2746a25a6a23f6a2256a20a6a1f06a1d,
        0x66a1bc6a1a26a1886a16e6a1546a13b6a1216a1076a0ee6a0d46a0bb6a0a26a0,
        0x886a06f6a0566a03d6a0246a00b69ff269fda69fc169fa869f9069f7769f5f69,
        0xf4769f2e69f1669efe69ee669ece69eb669e9e69e8669e6f69e5769e3f69e286,
        0x9e1069df969de269dcb69db369d9c69d8569d6e69d5769d4069d2a69d1369cfc,
        0x69ce669ccf69cb969ca269c8c69c7669c6069c4969c3369c1d69c0769bf269bd,
        0xc69bc669bb069b9b69b8569b7069b5a69b4569b3069b1a69b0569af069adb69a,
        0xc669ab169a9c69a8769a7369a5e69a4969a3569a2069a0c699f8699e3699cf69,
        0x9bb699a7699936997f6996b6995769943699306991c69908698f5698e1698ce6,
        0x98ba698a769894698816986e6985a6984769835698226980f697fc697e9697d7,
        0x697c4697b26979f6978d6977a69768697566974469732697206970e696fc696e,
        0xa696d8696c6696b5696a369691696806966e6965d6964c6963a6962969618696,
        0x07695f6695e5695d4695c3695b2695a169591695806956f6955f6954e6953e69,
        0x52e6951d6950d694fd694ed694dd694cd694bd694ad6949d6948d6947e6946e6,
        0x945e6944f6943f69430694216941169402693f3693e4693d4693c5693b6693a8,
        0x693996938a6937b6936c6935e6934f6934169332693246931569307692f9692e,
        0xb692dd692ce692c0692b3692a569297692896927b6926e692606925269245692,
        0x376922a6921d6920f69202691f5691e8691db691ce691c1691b4691a76919a69,
        0x18d6918169174691686915b6914f69142691366912a6911d6911169105690f96,
        0x90ed690e1690d5690c9690bd690b2690a66909a6908f69083690786906d69061,
        0x690566904b6903f69034690296901e690136900868ffe68ff368fe868fdd68fd,
        0x368fc868fbe68fb368fa968f9e68f9468f8a68f8068f7668f6c68f6268f5868f,
        0x4e68f4468f3a68f3068f2768f1d68f1368f0a68f0168ef768eee68ee468edb68,
        0xed268ec968ec068eb768eae68ea568e9c68e9368e8b68e8268e7968e7168e686,
        0x8e6068e5768e4f68e4768e3f68e3668e2e68e2668e1e68e1668e0e68e0768dff,
        0x68df768def68de868de068dd968dd168dca68dc368dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7d68d7668d6f68d6968d6268d5c68d5568d4f68d,
        0x4968d4268d3c68d3668d3068d2a68d2468d1e68d1868d1368d0d68d0768d0268,
        0xcfc68cf768cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb568cb068cab68ca768ca268c9e68c9a68c9568c9168c8d68c8968c85,
        0x68c8168c7d68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4968c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 198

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
        checkHeight grid (reachTick 131 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 198 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 198 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 198 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 198 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 198 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 198 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P198
