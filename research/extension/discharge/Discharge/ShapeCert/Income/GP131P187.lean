import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bf776bde76bb376b7776b2b76ad076a65769ec76964768cf7682d7678,
        0x0766c7766047653776461763847629f761b4760c275fcc75ed175dd275ccf75b,
        0xc975ac1759b6758aa7579c7568e7557f754707536075251751427503474f2774,
        0xe1a74d0f74c0474afb749f4748ee747ea746e7745e6744e8743ea742ef741f57,
        0x40fe7400873f1573e2373d3373c4673b5a73a7173989738a4737c0736de735ff,
        0x73521734457336b73293731bd730e97301672f4672e7772daa72cdf72c1672b4,
        0xe72a88729c4729017284072781726c3726077254c72494723dc7232672272721,
        0xbf7210d7205d71faf71f0171e5571dab71d0271c5a71bb371b0e71a6a719c771,
        0x92671886717e771749716ac7161071576714dd71445713ae7131871283711ef7,
        0x115c710cb7103a70faa70f1c70e8e70e0170d7570ceb70c6170bd870b5070ac8,
        0x70a42709bd70938708b570832707b07072f706ae7062f705b070532704b57043,
        0x9703bd70342702c87024f701d67015f700e7700716fffb6ff866ff126fe9e6fe,
        0x2b6fdb96fd476fcd66fc656fbf66fb866fb186faaa6fa3d6f9d06f9646f8f86f,
        0x88d6f8236f7b96f7506f6e76f67f6f6186f5b16f54a6f4e46f47f6f41a6f3b66,
        0xf3526f2ef6f28c6f2296f1c86f1666f1056f0a56f0456efe66ef876ef286eeca,
        0x6ee6d6ee106edb36ed576ecfb6eca06ec456ebeb6eb916eb376eade6ea856ea2,
        0xd6e9d56e97d6e9266e8cf6e8796e8236e7cd6e7786e7236e6cf6e67b6e6276e5,
        0xd46e5816e52e6e4dc6e48a6e4396e3e86e3976e3466e2f66e2a76e2576e2086e,
        0x1b96e16b6e11d6e0cf6e0826e0346dfe86df9b6df4f6df036deb86de6c6de216,
        0xddd76dd8d6dd426dcf96dcaf6dc666dc1d6dbd56db8d6db456dafd6dab56da6e,
        0x6da276d9e16d99b6d9546d90f6d8c96d8846d83f6d7fa6d7b66d7726d72e6d6e,
        0xa6d6a76d6636d6206d5de6d59b6d5596d5176d4d66d4946d4536d4126d3d16d3,
        0x916d3516d3106d2d16d2916d2526d2136d1d46d1956d1576d1186d0da6d09d6d,
        0x05f6d0226cfe56cfa86cf6b6cf2f6cef26ceb66ce7a6ce3f6ce036cdc86cd8d6,
        0xcd526cd176ccdd6cca36cc696cc2f6cbf56cbbc6cb836cb496cb116cad86ca9f,
        0x6ca676ca2f6c9f76c9bf6c9886c9506c9196c8e26c8ab6c8756c83e6c8086c7d,
        0x26c79c6c7666c7306c6fb6c6c66c6906c65c6c6276c5f26c5be6c5896c5556c5,
        0x216c4ee6c4ba6c4876c4536c4206c3ed6c3bb6c3886c3556c3236c2f16c2bf6c,
        0x28d6c25b6c22a6c1f96c1c76c1966c1656c1356c1046c0d36c0a36c0736c0436,
        0xc0136bfe36bfb46bf846bf556bf266bef76bec86be996be6a6be3c6be0e6bddf,
        0x6bdb16bd836bd566bd286bcfa6bccd6bca06bc736bc466bc196bbec6bbc06bb9,
        0x36bb676bb3b6bb0f6bae36bab76ba8b6ba606ba346ba096b9de6b9b36b9886b9,
        0x5d6b9326b9086b8dd6b8b36b8896b85f6b8356b80b6b7e16b7b86b78e6b7656b,
        0x73c6b7136b6ea6b6c16b6986b6706b6476b61f6b5f66b5ce6b5a66b57e6b5566,
        0xb52f6b5076b4df6b4b86b4916b46a6b4426b41c6b3f56b3ce6b3a76b3816b35a,
        0x6b3346b30e6b2e86b2c26b29c6b2766b2506b22b6b2056b1e06b1bb6b1966b17,
        0x16b14c6b1276b1026b0dd6b0b96b0946b0706b04c6b0286b0046afe06afbc6af,
        0x986af756af516af2e6af0a6aee76aec46aea16ae7e6ae5b6ae386ae156adf36a,
        0xdd06adae6ad8c6ad696ad476ad256ad036ace26acc06ac9e6ac7d6ac5b6ac3a6,
        0xac186abf76abd66abb56ab946ab736ab536ab326ab116aaf16aad06aab06aa90,
        0x6aa706aa506aa306aa106a9f06a9d06a9b16a9916a9726a9526a9336a9146a8f,
        0x56a8d66a8b76a8986a8796a85b6a83c6a81e6a7ff6a7e16a7c26a7a46a7866a7,
        0x686a74a6a72c6a70f6a6f16a6d36a6b66a6986a67b6a65e6a6406a6236a6066a,
        0x5e96a5cc6a5af6a5936a5766a5596a53d6a5206a5046a4e86a4cc6a4af6a4936,
        0xa4776a45b6a4406a4246a4086a3ed6a3d16a3b66a39a6a37f6a3646a3496a32e,
        0x6a3136a2f86a2dd6a2c26a2a76a28d6a2726a2586a23d6a2236a2096a1ee6a1d,
        0x46a1ba6a1a06a1866a16d6a1536a1396a11f6a1066a0ec6a0d36a0ba6a0a06a0,
        0x876a06e6a0556a03c6a0236a00a69ff269fd969fc069fa869f8f69f7769f5e69,
        0xf4669f2e69f1669efe69ee669ece69eb669e9e69e8669e6f69e5769e3f69e286,
        0x9e1069df969de269dcb69db369d9c69d8569d6e69d5869d4169d2a69d1369cfd,
        0x69ce669cd069cb969ca369c8d69c7669c6069c4a69c3469c1e69c0869bf269bd,
        0xd69bc769bb169b9c69b8669b7169b5b69b4669b3169b1b69b0669af169adc69a,
        0xc769ab269a9e69a8969a7469a5f69a4b69a3669a2269a0e699f9699e5699d169,
        0x9bd699a869994699816996d6995969945699316991e6990a698f7698e3698d06,
        0x98bc698a96989669883698706985c69849698376982469811697fe697eb697d9,
        0x697c6697b4697a16978f6977d6976a6975869746697346972269710696fe696e,
        0xc696da696c9696b7696a56969469682696716965f6964e6963d6962c6961a696,
        0x09695f8695e7695d6695c6695b5695a469593695836957269562695516954169,
        0x530695206951069500694f0694e0694d0694c0694b0694a06949069481694716,
        0x9461694526944269433694236941469405693f6693e7693d7693c8693b9693ab,
        0x6939c6938d6937e6936f6936169352693446933569327693196930a692fc692e,
        0xe692e0692d2692c4692b6692a86929a6928c6927e69271692636925569248692,
        0x3b6922d692206921269205691f8691eb691de691d1691c4691b7691aa6919d69,
        0x19169184691776916b6915e6915269145691396912d691216911469108690fc6,
        0x90f0690e4690d8690cd690c1690b5690a96909e69092690876907b6907069064,
        0x690596904e69043690386902c69021690176900c6900168ff668feb68fe168fd,
        0x668fcb68fc168fb668fac68fa268f9768f8d68f8368f7968f6f68f6568f5b68f,
        0x5168f4768f3d68f3368f2a68f2068f1768f0d68f0468efa68ef168ee868ede68,
        0xed568ecc68ec368eba68eb168ea868e9f68e9668e8e68e8568e7c68e7468e6b6,
        0x8e6368e5a68e5268e4a68e4268e3968e3168e2968e2168e1968e1168e0968e02,
        0x68dfa68df268deb68de368ddc68dd468dcd68dc568dbe68db768db068da968da,
        0x268d9b68d9468d8d68d8668d7f68d7868d7268d6b68d6568d5e68d5868d5168d,
        0x4b68d4568d3f68d3968d3268d2c68d2668d2168d1b68d1568d0f68d0968d0468,
        0xcfe68cf968cf368cee68ce968ce368cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb768cb268cad68ca968ca468ca068c9b68c9768c9368c8f68c8a68c86,
        0x68c8268c7e68c7a68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfc76bea76bc876b9576b5176afe76a9a76a28769a8769197687d767d67672,
        0x3766657659d764cb763f276311762297613a7604675f4d75e5175d4f75c4b75b,
        0x4475a3a7592f758227571475605754f6753e7752d8751c9750ba74fac74e9f74,
        0xd9374c8974b7f74a77749707486b747687466674566744687436c74271741797,
        0x408273f8e73e9b73daa73cbc73bcf73ae5739fc73916738317374e7366e7358f,
        0x734b2733d7732fe73227731527307f72fad72ede72e1072d4472c7a72bb172ae,
        0xa72a2572962728a0727e07272272665725a9724f07243772381722cc72218721,
        0x66720b57200671f5871eab71e0071d5671cad71c0671b6071abc71a187197671,
        0x8d57183671797716fa7165e715c37152971491713f971362712cd71239711a57,
        0x11137108270ff270f6370ed570e4770dbb70d3070ca570c1c70b9370b0c70a85,
        0x709ff7097a708f670873707f17076f706ee7066e705ef70571704f470477703f,
        0xb70380703057028c702137019a70123700ac700366ffc06ff4c6fed86fe646fd,
        0xf26fd806fd0e6fc9d6fc2d6fbbe6fb4f6fae16fa736fa066f99a6f92e6f8c36f,
        0x8586f7ee6f7846f71c6f6b36f64b6f5e46f57d6f5176f4b16f44c6f3e86f3846,
        0xf3206f2bd6f25a6f1f86f1976f1366f0d56f0756f0156efb66ef586eef96ee9c,
        0x6ee3e6ede16ed856ed296eccd6ec726ec186ebbd6eb646eb0a6eab16ea596ea0,
        0x16e9a96e9516e8fa6e8a46e84e6e7f86e7a36e74e6e6f96e6a56e6516e5fd6e5,
        0xaa6e5586e5056e4b36e4616e4106e3bf6e36f6e31e6e2ce6e27f6e22f6e1e16e,
        0x1926e1446e0f66e0a86e05b6e00e6dfc16df756df296dedd6de926de476ddfc6,
        0xddb26dd676dd1e6dcd46dc8b6dc426dbf96dbb16db686db216dad96da926da4b,
        0x6da046d9be6d9776d9326d8ec6d8a76d8616d81d6d7d86d7946d7506d70c6d6c,
        0x86d6856d6426d5ff6d5bd6d57a6d5386d4f66d4b56d4746d4326d3f26d3b16d3,
        0x716d3306d2f16d2b16d2716d2326d1f36d1b46d1766d1386d0f96d0bc6d07e6d,
        0x0406d0036cfc66cf896cf4d6cf106ced46ce986ce5c6ce216cde66cdaa6cd6f6,
        0xcd356ccfa6ccc06cc866cc4c6cc126cbd86cb9f6cb666cb2d6caf46cabc6ca83,
        0x6ca4b6ca136c9db6c9a36c96c6c9356c8fe6c8c76c8906c8596c8236c7ed6c7b,
        0x76c7816c74b6c7156c6e06c6ab6c6766c6416c60c6c5d86c5a46c56f6c53b6c5,
        0x086c4d46c4a06c46d6c43a6c4076c3d46c3a16c36f6c33c6c30a6c2d86c2a66c,
        0x2746c2436c2116c1e06c1af6c17e6c14d6c11c6c0ec6c0bb6c08b6c05b6c02b6,
        0xbffb6bfcb6bf9c6bf6c6bf3d6bf0e6bedf6beb06be826be536be256bdf66bdc8,
        0x6bd9a6bd6d6bd3f6bd116bce46bcb66bc896bc5c6bc2f6bc036bbd66bba96bb7,
        0xd6bb516bb256baf96bacd6baa16ba756ba4a6ba1f6b9f36b9c86b99d6b9726b9,
        0x486b91d6b8f36b8c86b89e6b8746b84a6b8206b7f66b7cd6b7a36b77a6b7506b,
        0x7276b6fe6b6d56b6ad6b6846b65b6b6336b60a6b5e26b5ba6b5926b56a6b5426,
        0xb51b6b4f36b4cc6b4a46b47d6b4566b42f6b4086b3e16b3bb6b3946b36e6b347,
        0x6b3216b2fb6b2d56b2af6b2896b2636b23e6b2186b1f36b1cd6b1a86b1836b15,
        0xe6b1396b1146b0f06b0cb6b0a76b0826b05e6b03a6b0166aff26afce6afaa6af,
        0x866af636af3f6af1c6aef96aed56aeb26ae8f6ae6c6ae4a6ae276ae046ade26a,
        0xdbf6ad9d6ad7b6ad586ad366ad146acf26acd16acaf6ac8d6ac6c6ac4a6ac296,
        0xac086abe76abc66aba56ab846ab636ab426ab226ab016aae16aac06aaa06aa80,
        0x6aa606aa406aa206aa006a9e06a9c16a9a16a9826a9626a9436a9246a9046a8e,
        0x56a8c66a8a86a8896a86a6a84b6a82d6a80e6a7f06a7d26a7b36a7956a7776a7,
        0x596a73b6a71d6a7006a6e26a6c46a6a76a6896a66c6a64f6a6326a6156a5f86a,
        0x5db6a5be6a5a16a5846a5686a54b6a52f6a5126a4f66a4da6a4bd6a4a16a4856,
        0xa4696a44e6a4326a4166a3fa6a3df6a3c36a3a86a38d6a3716a3566a33b6a320,
        0x6a3056a2ea6a2cf6a2b56a29a6a27f6a2656a24a6a2306a2166a1fc6a1e16a1c,
        0x76a1ad6a1936a1796a1606a1466a12c6a1136a0f96a0e06a0c66a0ad6a0946a0,
        0x7b6a0626a0496a0306a01769ffe69fe569fcd69fb469f9b69f8369f6b69f5269,
        0xf3a69f2269f0a69ef269eda69ec269eaa69e9269e7a69e6369e4b69e3469e1c6,
        0x9e0569ded69dd669dbf69da869d9169d7a69d6369d4c69d3569d1f69d0869cf1,
        0x69cdb69cc469cae69c9869c8169c6b69c5569c3f69c2969c1369bfd69be769bd,
        0x269bbc69ba669b9169b7b69b6669b5169b3b69b2669b1169afc69ae769ad269a,
        0xbd69aa869a9369a7e69a6a69a5569a4169a2c69a1869a03699ef699db699c769,
        0x9b36999e6998a69977699636994f6993b699276991469900698ed698d9698c66,
        0x98b36989f6988c698796986669853698406982d6981a69808697f5697e2697d0,
        0x697bd697ab697986978669773697616974f6973d6972b6971969707696f5696e,
        0x3696d1696c0696ae6969d6968b6967a696686965769645696346962369612696,
        0x01695f0695df695ce695bd695ac6959c6958b6957a6956a69559695496953969,
        0x5286951869508694f8694e8694d8694c8694b8694a8694986948869479694696,
        0x945a6944a6943b6942b6941c6940d693fd693ee693df693d0693c1693b2693a3,
        0x693946938669377693686935a6934b6933d6932e693206931169303692f5692e,
        0x7692d9692cb692bd692af692a16929369285692786926a6925c6924f69241692,
        0x3469226692196920c691ff691f2691e4691d7691ca691bd691b1691a46919769,
        0x18a6917e6917169165691586914c6913f69133691276911a6910e69102690f66,
        0x90ea690de690d2690c7690bb690af690a3690986908c69081690756906a6905f,
        0x69053690486903d69032690276901c690116900668ffb68ff168fe668fdb68fd,
        0x168fc668fbc68fb168fa768f9c68f9268f8868f7e68f7468f6a68f6068f5668f,
        0x4c68f4268f3868f2f68f2568f1b68f1268f0868eff68ef568eec68ee368eda68,
        0xed168ec768ebe68eb568eac68ea468e9b68e9268e8968e8168e7868e6f68e676,
        0x8e5f68e5668e4e68e4668e3d68e3568e2d68e2568e1d68e1568e0d68e0668dfe,
        0x68df668dee68de768ddf68dd868dd068dc968dc268dbb68db368dac68da568d9,
        0xe68d9768d9068d8968d8368d7c68d7568d6f68d6868d6168d5b68d5568d4e68d,
        0x4868d4268d3c68d3568d2f68d2968d2368d1e68d1868d1268d0c68d0768d0168,
        0xcfc68cf668cf168ceb68ce668ce168cdc68cd668cd168ccc68cc768cc368cbe6,
        0x8cb968cb468cb068cab68ca668ca268c9e68c9968c9568c9168c8c68c8868c84,
        0x68c8068c7c68c7868c7568c7168c6d68c6a68c6668c6268c5f68c5c68c5868c5,
        0x568c5268c4f68c4b68c4868c4568c4368c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 187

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
        checkHeight grid (reachTick 131 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 187 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 187 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 187 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 187 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 187 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 187 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P187
