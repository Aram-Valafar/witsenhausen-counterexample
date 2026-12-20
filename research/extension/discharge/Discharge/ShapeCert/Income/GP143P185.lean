import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fe763f7763ec763dc763c8763b076393763727634d76324762f6762c,
        0x57628f7625676219761d8761947614c76101760b3760617600c75fb575f5a75e,
        0xfc75e9c75e3975dd475d6c75d0275c9675c2875bb875b4675ad275a5d759e675,
        0x96d758f375877757fb7577d756fe7567e755fd7557b754f875475753f17536c7,
        0x52e775261751db75154750cd7504574fbe74f3674eae74e2674d9e74d1574c8d,
        0x74c0574b7c74af474a6c749e47495c748d57484d747c67473f746b874632745a,
        0xc74526744a07441b74397743127428e7420b7418874105740837400173f7f73e,
        0xff73e7e73dfe73d7f73d0073c8173c0373b8673b0973a8c73a10739957391a73,
        0x89f73825737ac73733736bb73643735cc73555734df73469733f47337f7330b7,
        0x329773224731b273140730ce7305d72fed72f7d72f0d72e9e72e3072dc272d55,
        0x72ce872c7c72c1072ba472b3972acf72a65729fc729937292b728c37285b727f,
        0x47278e72728726c27265d725f97259472531724ce7246b72409723a772345722,
        0xe47228472224721c47216572106720a87204a71fec71f8f71f3371ed671e7b71,
        0xe1f71dc471d6a71d0f71cb671c5c71c0371bab71b5271afa71aa371a4c719f57,
        0x199f71949718f37189e71849717f5717a17174d716fa716a77165471602715b0,
        0x7155e7150d714bc7146b7141b713cb7137b7132c712dd7128e71240711f2711a,
        0x4711577110a710bd710717102570fd970f8e70f4270ef770ead70e6370e1970d,
        0xcf70d8670d3c70cf470cab70c6370c1b70bd370b8c70b4570afe70ab770a7170,
        0xa2b709e5709a07095a70915708d17088c7084870804707c07077d7073a706f77,
        0x06b47067270630705ee705ac7056a70529704e8704a87046770427703e7703a7,
        0x7036770328702e9702aa7026c7022d701ef701b17017370136700f8700bb7007,
        0xe70042700056ffc96ff8d6ff516ff166feda6fe9f6fe646fe296fdef6fdb46fd,
        0x7a6fd406fd066fccd6fc936fc5a6fc216fbe86fbb06fb776fb3f6fb076facf6f,
        0xa976fa606fa296f9f16f9bb6f9846f94d6f9176f8e16f8ab6f8756f83f6f80a6,
        0xf7d46f79f6f76a6f7356f7016f6cc6f6986f6646f6306f5fc6f5c86f5956f562,
        0x6f52f6f4fc6f4c96f4966f4646f4316f3ff6f3cd6f39b6f36a6f3386f3076f2d,
        0x66f2a46f2746f2436f2126f1e26f1b16f1816f1516f1216f0f26f0c26f0936f0,
        0x636f0346f0056efd66efa86ef796ef4b6ef1c6eeee6eec06ee926ee656ee376e,
        0xe0a6eddc6edaf6ed826ed556ed296ecfc6eccf6eca36ec776ec4b6ec1f6ebf36,
        0xebc76eb9c6eb706eb456eb1a6eaef6eac46ea996ea6e6ea446ea196e9ef6e9c5,
        0x6e99b6e9716e9476e91d6e8f46e8ca6e8a16e8786e84e6e8266e7fd6e7d46e7a,
        0xb6e7836e75a6e7326e70a6e6e26e6ba6e6926e66a6e6436e61b6e5f46e5cd6e5,
        0xa66e57f6e5586e5316e50a6e4e36e4bd6e4976e4706e44a6e4246e3fe6e3d86e,
        0x3b36e38d6e3676e3426e31d6e2f86e2d26e2ad6e2896e2646e23f6e21a6e1f66,
        0xe1d26e1ad6e1896e1656e1416e11d6e0f96e0d66e0b26e08f6e06b6e0486e025,
        0x6e0026dfdf6dfbc6df996df766df546df316df0f6deec6deca6dea86de866de6,
        0x46de426de206ddfe6dddd6ddbb6dd9a6dd796dd576dd366dd156dcf46dcd36dc,
        0xb36dc926dc716dc516dc306dc106dbf06dbd06dbb06db906db706db506db306d,
        0xb116daf16dad16dab26da936da746da546da356da166d9f86d9d96d9ba6d99b6,
        0xd97d6d95e6d9406d9226d9036d8e56d8c76d8a96d88b6d86e6d8506d8326d815,
        0x6d7f76d7da6d7bc6d79f6d7826d7656d7486d72b6d70e6d6f16d6d56d6b86d69,
        0xb6d67f6d6626d6466d62a6d60e6d5f26d5d66d5ba6d59e6d5826d5666d54b6d5,
        0x2f6d5146d4f86d4dd6d4c16d4a66d48b6d4706d4556d43a6d41f6d4056d3ea6d,
        0x3cf6d3b56d39a6d3806d3666d34b6d3316d3176d2fd6d2e36d2c96d2af6d2956,
        0xd27c6d2626d2496d22f6d2166d1fc6d1e36d1ca6d1b16d1986d17f6d1666d14d,
        0x6d1346d11b6d1036d0ea6d0d16d0b96d0a16d0886d0706d0586d0406d0286d01,
        0x06cff86cfe06cfc86cfb06cf996cf816cf696cf526cf3b6cf236cf0c6cef56ce,
        0xde6cec66ceaf6ce996ce826ce6b6ce546ce3d6ce276ce106cdfa6cde36cdcd6c,
        0xdb66cda06cd8a6cd746cd5e6cd486cd326cd1c6cd066ccf06ccdb6ccc56ccaf6,
        0xcc9a6cc846cc6f6cc5a6cc446cc2f6cc1a6cc056cbf06cbdb6cbc66cbb16cb9c,
        0x6cb886cb736cb5e6cb4a6cb356cb216cb0d6caf86cae46cad06cabc6caa86ca9,
        0x46ca806ca6c6ca586ca446ca316ca1d6ca096c9f66c9e26c9cf6c9bb6c9a86c9,
        0x956c9826c96f6c95b6c9486c9356c9236c9106c8fd6c8ea6c8d76c8c56c8b26c,
        0x8a06c88d6c87b6c8696c8566c8446c8326c8206c80e6c7fc6c7ea6c7d86c7c66,
        0xc7b46c7a26c7916c77f6c76e6c75c6c74b6c7396c7286c7176c7056c6f46c6e3,
        0x6c6d26c6c16c6b06c69f6c68e6c67e6c66d6c65c6c64c6c63b6c62a6c61a6c60,
        0xa6c5f96c5e96c5d96c5c96c5b86c5a86c5986c5886c5786c5696c5596c5496c5,
        0x396c52a6c51a6c50a6c4fb6c4eb6c4dc6c4cd6c4bd6c4ae6c49f6c4906c4816c,
        0x4726c4636c4546c4456c4366c4286c4196c40a6c3fc6c3ed6c3df6c3d06c3c26,
        0xc3b36c3a56c3976c3896c37b6c36d6c35f6c3516c3436c3356c3276c3196c30b,
        0x6c2fe6c2f06c2e36c2d56c2c86c2ba6c2ad6c2a06c2926c2856c2786c26b6c25,
        0xe6c2516c2446c2376c22a6c21e6c2116c2046c1f86c1eb6c1de6c1d26c1c66c1,
        0xb96c1ad6c1a16c1946c1886c17c6c1706c1646c1586c14c6c1406c1356c1296c,
        0x11d6c1116c1066c0fa6c0ef6c0e36c0d86c0cd6c0c16c0b66c0ab6c0a06c0956,
        0xc08a6c07f6c0746c0696c05e6c0536c0496c03e6c0336c0296c01e6c0146c009,
        0x6bfff6bff46bfea6bfe06bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf906bf8,
        0x66bf7d6bf736bf696bf606bf566bf4d6bf436bf3a6bf316bf276bf1e6bf156bf,
        0x0c6bf036befa6bef16bee86bedf6bed66bece6bec56bebc6beb46beab6bea36b,
        0xe9a6be926be8a6be816be796be716be696be616be596be516be496be416be396,
        0xbe316be296be226be1a6be136be0b6be046bdfc6bdf56bdee6bde66bddf6bdd8,
        0x6bdd16bdca6bdc36bdbc6bdb56bdae6bda76bda16bd9a6bd936bd8d6bd866bd8,
        0x06bd796bd736bd6d6bd666bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2a6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce56bce06bcdb6bcd66bcd16bccc6bcc76bcc36bcbe6bcba6bcb56bcb16,
        0xbcac6bca86bca36bc9f6bc9b6bc976bc936bc8f6bc8b6bc876bc836bc7f6bc7b,
        0x6bc786bc746bc706bc6d6bc696bc666bc636bc5f6bc5c6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc416bc3e6bc3c6bc396bc376bc346bc326bc2f6bc,
        0x2d6bc2b6bc296bc266bc246bc226bc206bc1e6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0e6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763ff763fa763f1763e4763d2763bc763a17638376360763387630d762dd762a,
        0xa7627376238761f9761b67617076127760da7608a7603675fe075f8775f2b75e,
        0xcc75e6b75e0775da075d3775ccc75c5f75bf075b7f75b0c75a9775a21759a975,
        0x930758b575839757bb7573d756be7563d755bc75539754b675433753ae753297,
        0x52a47521e7519775110750897500174f7a74ef274e6a74de174d5974cd174c49,
        0x74bc074b3874ab074a28749a074918748917480974782746fb74675745ef7456,
        0x9744e37445e743d974354742d07424c741c974146740c47404273fc073f3f73e,
        0xbe73e3e73dbe73d3f73cc073c4273bc473b4773aca73a4e739d273957738dc73,
        0x862737e87376f736f77367f736077359073519734a37342e733b973345732d17,
        0x325e731eb7317873107730957302572fb572f4572ed672e6772df972d8b72d1e,
        0x72cb272c4572bda72b6f72b0472a9a72a30729c77295f728f67288f72828727c,
        0x17275b726f5726907262b725c672563724ff7249c7243a723d87237672315722,
        0xb472254721f47219472135720d7720797201b71fbe71f6171f0471ea871e4d71,
        0xdf271d9771d3c71ce271c8971c3071bd771b7e71b2671acf71a7771a21719ca7,
        0x19747191e718c9718747181f717cb7177771723716d07167d7162b715d971587,
        0x71535714e47149371443713f3713a37135471304712b67126771219711cb7117,
        0xe71131710e4710977104b70fff70fb370f6870f1d70ed270e8870e3e70df470d,
        0xaa70d6170d1870ccf70c8770c3f70bf770baf70b6870b2170ada70a9470a4e70,
        0xa08709c27097d70938708f3708ae7086a70826707e27079f7075b70718706d57,
        0x0693706517060f705cd7058b7054a70509704c8704877044770407703c770387,
        0x7034870309702ca7028b7024c7020e701d0701927015470117700da7009d7006,
        0x0700236ffe76ffab6ff6f6ff336fef86febc6fe816fe466fe0c6fdd16fd976fd,
        0x5d6fd236fce96fcb06fc776fc3d6fc056fbcc6fb936fb5b6fb236faeb6fab36f,
        0xa7c6fa446fa0d6f9d66f99f6f9686f9326f8fc6f8c66f8906f85a6f8246f7ef6,
        0xf7ba6f7856f7506f71b6f6e66f6b26f67e6f64a6f6166f5e26f5af6f57b6f548,
        0x6f5156f4e26f4af6f47d6f44a6f4186f3e66f3b46f3826f3516f31f6f2ee6f2b,
        0xd6f28c6f25b6f22a6f1fa6f1ca6f1996f1696f1396f1096f0da6f0aa6f07b6f0,
        0x4c6f01d6efee6efbf6ef906ef626ef346ef056eed76eea96ee7c6ee4e6ee206e,
        0xdf36edc66ed996ed6c6ed3f6ed126ece66ecb96ec8d6ec616ec356ec096ebdd6,
        0xebb16eb866eb5b6eb2f6eb046ead96eaae6ea846ea596ea2e6ea046e9da6e9b0,
        0x6e9866e95c6e9326e9086e8df6e8b56e88c6e8636e83a6e8116e7e86e7c06e79,
        0x76e76f6e7466e71e6e6f66e6ce6e6a66e67e6e6576e62f6e6086e5e06e5b96e5,
        0x926e56b6e5446e51d6e4f76e4d06e4aa6e4836e45d6e4376e4116e3eb6e3c56e,
        0x3a06e37a6e3556e32f6e30a6e2e56e2c06e29b6e2766e2516e22d6e2086e1e46,
        0xe1bf6e19b6e1776e1536e12f6e10b6e0e76e0c46e0a06e07d6e05a6e0366e013,
        0x6dff06dfcd6dfaa6df876df656df426df206defd6dedb6deb96de976de756de5,
        0x36de316de0f6ddee6ddcc6ddab6dd896dd686dd476dd266dd056dce46dcc36dc,
        0xa26dc826dc616dc416dc206dc006dbe06dbc06dba06db806db606db406db206d,
        0xb016dae16dac26daa26da836da646da456da266da076d9e86d9c96d9ab6d98c6,
        0xd96e6d94f6d9316d9136d8f46d8d66d8b86d89a6d87d6d85f6d8416d8236d806,
        0x6d7e86d7cb6d7ae6d7916d7736d7566d7396d71c6d7006d6e36d6c66d6aa6d68,
        0xd6d6716d6546d6386d61c6d6006d5e46d5c86d5ac6d5906d5746d5586d53d6d5,
        0x216d5066d4ea6d4cf6d4b46d4996d47e6d4636d4486d42d6d4126d3f76d3dd6d,
        0x3c26d3a76d38d6d3736d3586d33e6d3246d30a6d2f06d2d66d2bc6d2a26d2896,
        0xd26f6d2556d23c6d2226d2096d1f06d1d66d1bd6d1a46d18b6d1726d1596d140,
        0x6d1286d10f6d0f66d0de6d0c56d0ad6d0946d07c6d0646d04c6d0346d01c6d00,
        0x46cfec6cfd46cfbc6cfa46cf8d6cf756cf5e6cf466cf2f6cf186cf006cee96ce,
        0xd26cebb6cea46ce8d6ce766ce5f6ce496ce326ce1b6ce056cdee6cdd86cdc26c,
        0xdab6cd956cd7f6cd696cd536cd3d6cd276cd116ccfb6cce56ccd06ccba6cca56,
        0xcc8f6cc7a6cc646cc4f6cc3a6cc256cc106cbfb6cbe66cbd16cbbc6cba76cb92,
        0x6cb7d6cb696cb546cb406cb2b6cb176cb036caee6cada6cac66cab26ca9e6ca8,
        0xa6ca766ca626ca4e6ca3a6ca276ca136c9ff6c9ec6c9d96c9c56c9b26c99e6c9,
        0x8b6c9786c9656c9526c93f6c92c6c9196c9066c8f46c8e16c8ce6c8bc6c8a96c,
        0x8976c8846c8726c85f6c84d6c83b6c8296c8176c8056c7f36c7e16c7cf6c7bd6,
        0xc7ab6c79a6c7886c7766c7656c7536c7426c7316c71f6c70e6c6fd6c6ec6c6db,
        0x6c6ca6c6b96c6a86c6976c6866c6756c6656c6546c6436c6336c6226c6126c60,
        0x16c5f16c5e16c5d16c5c06c5b06c5a06c5906c5806c5706c5616c5516c5416c5,
        0x316c5226c5126c5036c4f36c4e46c4d46c4c56c4b66c4a76c4976c4886c4796c,
        0x46a6c45b6c44d6c43e6c42f6c4206c4126c4036c3f46c3e66c3d76c3c96c3bb6,
        0xc3ac6c39e6c3906c3826c3746c3666c3586c34a6c33c6c32e6c3206c3126c305,
        0x6c2f76c2e96c2dc6c2ce6c2c16c2b46c2a66c2996c28c6c27f6c2726c2656c25,
        0x86c24b6c23e6c2316c2246c2176c20b6c1fe6c1f16c1e56c1d86c1cc6c1bf6c1,
        0xb36c1a76c19b6c18e6c1826c1766c16a6c15e6c1526c1466c13a6c12f6c1236c,
        0x1176c10c6c1006c0f56c0e96c0de6c0d26c0c76c0bc6c0b16c0a56c09a6c08f6,
        0xc0846c0796c06e6c0636c0596c04e6c0436c0396c02e6c0236c0196c00e6c004,
        0x6bffa6bfef6bfe56bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8b6bf8,
        0x16bf786bf6e6bf646bf5b6bf516bf486bf3f6bf356bf2c6bf236bf1a6bf116bf,
        0x076befe6bef56beed6bee46bedb6bed26bec96bec16beb86beaf6bea76be9e6b,
        0xe966be8e6be856be7d6be756be6d6be656be5d6be556be4d6be456be3d6be356,
        0xbe2d6be266be1e6be166be0f6be076be006bdf96bdf16bdea6bde36bddc6bdd4,
        0x6bdcd6bdc66bdbf6bdb86bdb26bdab6bda46bd9d6bd976bd906bd896bd836bd7,
        0xc6bd766bd706bd696bd636bd5d6bd576bd516bd4b6bd456bd3f6bd396bd336bd,
        0x2d6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf76bcf16bcec6b,
        0xce76bce26bcdd6bcd86bcd36bccf6bcca6bcc56bcc06bcbc6bcb76bcb36bcae6,
        0xbcaa6bca66bca16bc9d6bc996bc956bc916bc8d6bc896bc856bc816bc7d6bc7a,
        0x6bc766bc726bc6f6bc6b6bc686bc646bc616bc5e6bc5a6bc576bc546bc516bc4,
        0xe6bc4b6bc486bc456bc436bc406bc3d6bc3a6bc386bc356bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc256bc236bc216bc1f6bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc136bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc056,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 185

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
        checkHeight grid (reachTick 143 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 185 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 185 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 185 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 185 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 185 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 185 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P185
