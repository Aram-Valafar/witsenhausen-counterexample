import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P142

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006b7fc6b7f16b7de6b7c36b7a16b7776b7466b70e6b6cf6b6896b63c6b5e,
        0x96b58f6b52e6b4c86b45b6b3e96b3716b2f46b2716b1ea6b15e6b0cd6b0376af,
        0x9e6af016ae5f6adba6ad126ac666abb86ab066aa526a99c6a8e26a8276a76a6a,
        0x6aa6a5ea6a5276a4636a39d6a2d76a20f6a1466a07c69fb269ee669e1b69d4e6,
        0x9c8169bb469ae769a196994c6987e697b0696e369615695486947b693ae692e1,
        0x69215691496907e68fb368ee868e1e68d5568c8c68bc468afc68a356896f688a,
        0xa687e5687216865d6859b684d9684186835768298681d96811b6805e67fa167e,
        0xe667e2b67d7167cb867c0067b4967a92679dd6792867874677c16770e6765d67,
        0x5ac674fc6744e673a0672f2672466719a670ef6704566f9c66ef466e4d66da66,
        0x6d0066c5b66bb766b1366a71669cf6692d6688d667ee6674f666b16661366577,
        0x664db66440663a66630c66273661db66144660ad6601765f8265eee65e5a65dc,
        0x765d3465ca365c1165b8165af165a62659d465946658b96582d657a165715656,
        0x8b6560165578654ef65467653df65359652d26524d651c865143650bf6503c64,
        0xfb964f3764eb564e3464db464d3464cb564c3664bb764b3a64abc64a40649c46,
        0x4948648cd64852647d86475e646e56466d645f56457d645066448f64419643a4,
        0x6432e642ba64245641d26415e640ec640796400763f9663f2563eb463e4463dd,
        0x463d6563cf663c8863c1a63bac63b3f63ad263a66639fa6398f63923638b9638,
        0x4e637e56377b63712636a963641635d9635716350a634a46343d633d76337163,
        0x30c632a763243631de6317b63117630b46305162fef62f8d62f2b62eca62e686,
        0x2e0862da762d4762ce862c8862c2962bcb62b6c62b0e62ab062a53629f662999,
        0x6293d628e06288562829627ce6277362718626be626646260a625b162558624f,
        0xf624a66244e623f66239e62347622f06229962242621ec6219662140620eb620,
        0x966204161fec61f9861f4461ef061e9c61e4961df661da361d5161cff61cad61,
        0xc5b61c0961bb861b6761b1661ac661a7661a26619d66198661937618e8618996,
        0x184b617fc617ae6176061713616c5616786162b615df6159261546614fa614ae,
        0x6146361417613cc6138161336612ec612a2612586120e611c46117b61132610e,
        0x9610a0610586100f60fc760f7f60f3760ef060ea960e6260e1b60dd460d8d60d,
        0x4760d0160cbb60c7660c3060beb60ba660b6160b1c60ad760a9360a4f60a0b60,
        0x9c76098460940608fd608ba6087760834607f2607b06076d6072c606ea606a86,
        0x066760626605e5605a46056360523604e2604a26046260422603e3603a360364,
        0x60325602e6602a7602686022a601eb601ad6016f60132600f4600b6600796003,
        0xc5ffff5ffc25ff865ff495ff0d5fed15fe945fe595fe1d5fde15fda65fd6b5fd,
        0x305fcf55fcba5fc7f5fc455fc0a5fbd05fb965fb5c5fb235fae95fab05fa765f,
        0xa3d5fa045f9cb5f9935f95a5f9225f8ea5f8b15f87a5f8425f80a5f7d25f79b5,
        0xf7645f72d5f6f65f6bf5f6885f6525f61b5f5e55f5af5f5795f5435f50d5f4d8,
        0x5f4a25f46d5f4385f4035f3ce5f3995f3645f3305f2fc5f2c75f2935f25f5f22,
        0xb5f1f85f1c45f1915f15d5f12a5f0f75f0c45f0915f05f5f02c5effa5efc75ef,
        0x955ef635ef315eeff5eece5ee9c5ee6b5ee395ee085edd75eda65ed755ed455e,
        0xd145ece45ecb35ec835ec535ec235ebf35ebc45eb945eb645eb355eb065ead75,
        0xeaa85ea795ea4a5ea1b5e9ed5e9be5e9905e9625e9345e9065e8d85e8aa5e87d,
        0x5e84f5e8225e7f45e7c75e79a5e76d5e7405e7145e6e75e6bb5e68e5e6625e63,
        0x65e60a5e5de5e5b25e5865e55b5e52f5e5045e4d85e4ad5e4825e4575e42c5e4,
        0x015e3d75e3ac5e3825e3585e32d5e3035e2d95e2af5e2865e25c5e2325e2095e,
        0x1df5e1b65e18d5e1645e13b5e1125e0e95e0c15e0985e0705e0475e01f5dff75,
        0xdfcf5dfa75df7f5df575df305df085dee15deb95de925de6b5de445de1d5ddf6,
        0x5ddd05dda95dd825dd5c5dd365dd0f5dce95dcc35dc9d5dc775dc525dc2c5dc0,
        0x65dbe15dbbc5db965db715db4c5db275db025dade5dab95da945da705da4b5da,
        0x275da035d9df5d9bb5d9975d9735d94f5d92c5d9085d8e55d8c15d89e5d87b5d,
        0x8585d8355d8125d7ef5d7cc5d7aa5d7875d7655d7425d7205d6fe5d6dc5d6ba5,
        0xd6985d6765d6545d6335d6115d5f05d5ce5d5ad5d58c5d56b5d54a5d5295d508,
        0x5d4e85d4c75d4a65d4865d4665d4455d4255d4055d3e55d3c55d3a55d3865d36,
        0x65d3465d3275d3085d2e85d2c95d2aa5d28b5d26c5d24d5d22e5d2105d1f15d1,
        0xd35d1b45d1965d1785d1595d13b5d11d5d0ff5d0e25d0c45d0a65d0895d06b5d,
        0x04e5d0305d0135cff65cfd95cfbc5cf9f5cf825cf665cf495cf2d5cf105cef45,
        0xced85cebb5ce9f5ce835ce675ce4b5ce305ce145cdf85cddd5cdc15cda65cd8b,
        0x5cd705cd545cd395cd1f5cd045cce95ccce5ccb45cc995cc7f5cc645cc4a5cc3,
        0x05cc165cbfc5cbe25cbc85cbae5cb955cb7b5cb615cb485cb2f5cb155cafc5ca,
        0xe35caca5cab15ca985ca7f5ca675ca4e5ca365ca1d5ca055c9ed5c9d45c9bc5c,
        0x9a45c98c5c9745c95c5c9455c92d5c9165c8fe5c8e75c8cf5c8b85c8a15c88a5,
        0xc8735c85c5c8455c82f5c8185c8015c7eb5c7d45c7be5c7a85c7925c77c5c766,
        0x5c7505c73a5c7245c70e5c6f95c6e35c6ce5c6b85c6a35c68e5c6795c6645c64,
        0xf5c63a5c6255c6105c5fc5c5e75c5d35c5be5c5aa5c5965c5825c56e5c55a5c5,
        0x465c5325c51e5c50a5c4f75c4e35c4d05c4bd5c4a95c4965c4835c4705c45d5c,
        0x44a5c4375c4255c4125c4005c3ed5c3db5c3c85c3b65c3a45c3925c3805c36e5,
        0xc35c5c34b5c3395c3275c3165c3045c2f35c2e25c2d15c2c05c2af5c29e5c28d,
        0x5c27c5c26b5c25b5c24a5c23a5c2295c2195c2095c1f95c1e95c1d95c1c95c1b,
        0x95c1a95c19a5c18a5c17b5c16b5c15c5c14d5c13e5c12f5c1205c1115c1025c0,
        0xf35c0e55c0d65c0c75c0b95c0ab5c09c5c08e5c0805c0725c0645c0565c0495c,
        0x03b5c02d5c0205c0125c0055bff85bfeb5bfde5bfd15bfc45bfb75bfaa5bf9d5,
        0xbf915bf845bf785bf6b5bf5f5bf535bf475bf3b5bf2f5bf235bf175bf0b5bf00,
        0x5bef45bee95bedd5bed25bec75bebc5beb15bea65be9b5be905be865be7b5be7,
        0x05be665be5c5be515be475be3d5be335be295be1f5be155be0c5be025bdf95bd,
        0xef5bde65bddd5bdd45bdca5bdc15bdb95bdb05bda75bd9e5bd965bd8d5bd855b,
        0xd7d5bd745bd6c5bd645bd5c5bd545bd4c5bd455bd3d5bd365bd2e5bd275bd205,
        0xbd185bd115bd0a5bd035bcfd5bcf65bcef5bce95bce25bcdc5bcd55bccf5bcc9,
        0x5bcc35bcbd5bcb75bcb15bcac5bca65bca15bc9b5bc965bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc735bc6f5bc6a5bc665bc615bc5d5bc595bc555bc515bc4d5bc,
        0x495bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc235b,
        0xc215bc1e5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6b7fe6b7f66b7e76b7d06b7b26b78c6b75f6b72a6b6ef6b6ac6b6636b6126b5b,
        0xc6b55f6b4fb6b4916b4226b3ad6b3326b2b26b22d6b1a36b1156b0826afea6af,
        0x4f6aeb06ae0c6ad666acbc6ac0e6ab5f6aaac6a9f66a93e6a8846a7c86a70a6a,
        0x6496a5886a4c46a3ff6a3396a2726a1aa6a0e16a01669f4c69e8069db469ce76,
        0x9c1a69b4d69a80699b2698e569817697496967b695ae694e169414693476927b,
        0x691af690e36901868f4d68e8368db968cf068c2868b6068a99689d26890c6884,
        0x768782686bf685fc6853968478683b7682f7682386817a680bc67fff67f4367e,
        0x8867dce67d1567c5c67ba467aed67a3767982678cd6781a67767676b56760467,
        0x554674a5673f6673496729c671f0671456709a66ff166f4866ea066df966d536,
        0x6cad66c0966b6566ac266a1f6697e668dd6683d6679e6670066662665c566529,
        0x6648d663f366359662c06622766190660f96606265fcd65f3865ea465e1065d7,
        0xd65ceb65c5a65bc965b3965aaa65a1b6598d658ff65873657e66575b656d0656,
        0x46655bc65533654ab654236539c653156528f6520a65185651016507d64ffa64,
        0xf7864ef664e7564df464d7464cf464c7564bf664b7864afb64a7e64a01649866,
        0x490a6488f648156479b64722646a964631645b964541644cb64454643de64369,
        0x642f46427f6420b6419864125640b26404063fce63f5d63eec63e7c63e0c63d9,
        0xc63d2d63cbf63c5163be363b7563b0863a9c63a30639c463959638ee63883638,
        0x19637b063746636de636756360d635a56353e634d7634706340a633a46333f63,
        0x2da6327563210631ac63149630e5630826302062fbe62f5c62efa62e9962e386,
        0x2dd762d7762d1762cb862c5962bfa62b9b62b3d62adf62a8262a24629c76296b,
        0x6290e628b262857627fb627a062745626eb6269162637625dd625846252b624d,
        0x26247a62422623ca623736231b622c46226e62217621c16216b62116620c0620,
        0x6b6201761fc261f6e61f1a61ec661e7361e2061dcd61d7a61d2861cd561c8461,
        0xc3261be161b8f61b3f61aee61a9e61a4d619fe619ae6195f6190f618c0618726,
        0x1823617d56178761739616ec6169f6165261605615b86156c61520614d461488,
        0x6143d613f2613a76135c61311612c76127d61233611e9611a0611566110d610c,
        0x46107c6103360feb60fa360f5b60f1460ecc60e8560e3e60df760db160d6a60d,
        0x2460cde60c9860c5360c0d60bc860b8360b3e60afa60ab560a7160a2d609e960,
        0x9a5609626091f608db608986085660813607d16078f6074c6070b606c9606886,
        0x064660605605c4605836054360502604c2604826044260402603c36038360344,
        0x60305602c660288602496020b601cc6018e6015060113600d5600986005b6001,
        0xe5ffe15ffa45ff675ff2b5feef5feb25fe775fe3b5fdff5fdc45fd885fd4d5fd,
        0x125fcd75fc9d5fc625fc285fbed5fbb35fb795fb405fb065facc5fa935fa5a5f,
        0xa215f9e85f9af5f9765f93e5f9065f8ce5f8955f85e5f8265f7ee5f7b75f77f5,
        0xf7485f7115f6da5f6a45f66d5f6365f6005f5ca5f5945f55e5f5285f4f35f4bd,
        0x5f4885f4525f41d5f3e85f3b35f37f5f34a5f3165f2e15f2ad5f2795f2455f21,
        0x25f1de5f1aa5f1775f1445f1115f0de5f0ab5f0785f0455f0135efe05efae5ef,
        0x7c5ef4a5ef185eee75eeb55ee835ee525ee215edf05edbf5ed8e5ed5d5ed2c5e,
        0xcfc5eccc5ec9b5ec6b5ec3b5ec0b5ebdb5ebac5eb7c5eb4d5eb1d5eaee5eabf5,
        0xea905ea615ea335ea045e9d65e9a75e9795e94b5e91d5e8ef5e8c15e8935e866,
        0x5e8385e80b5e7de5e7b15e7845e7575e72a5e6fd5e6d15e6a45e6785e64c5e62,
        0x05e5f45e5c85e59c5e5705e5455e5195e4ee5e4c35e4985e46d5e4425e4175e3,
        0xec5e3c25e3975e36d5e3425e3185e2ee5e2c45e29a5e2715e2475e21d5e1f45e,
        0x1cb5e1a25e1785e14f5e1265e0fe5e0d55e0ac5e0845e05b5e0335e00b5dfe35,
        0xdfbb5df935df6b5df445df1c5def55decd5dea65de7f5de585de315de0a5dde3,
        0x5ddbc5dd965dd6f5dd495dd235dcfc5dcd65dcb05dc8a5dc655dc3f5dc195dbf,
        0x45dbce5dba95db845db5f5db3a5db155daf05dacb5daa75da825da5e5da395da,
        0x155d9f15d9cd5d9a95d9855d9615d93d5d91a5d8f65d8d35d8af5d88c5d8695d,
        0x8465d8235d8005d7de5d7bb5d7985d7765d7535d7315d70f5d6ed5d6cb5d6a95,
        0xd6875d6655d6445d6225d6015d5df5d5be5d59d5d57b5d55a5d53a5d5195d4f8,
        0x5d4d75d4b75d4965d4765d4555d4355d4155d3f55d3d55d3b55d3955d3765d35,
        0x65d3375d3175d2f85d2d95d2b95d29a5d27b5d25d5d23e5d21f5d2005d1e25d1,
        0xc35d1a55d1875d1685d14a5d12c5d10e5d0f05d0d35d0b55d0975d07a5d05c5d,
        0x03f5d0225d0055cfe85cfcb5cfae5cf915cf745cf575cf3b5cf1e5cf025cee65,
        0xcec95cead5ce915ce755ce595ce3e5ce225ce065cdeb5cdcf5cdb45cd985cd7d,
        0x5cd625cd475cd2c5cd115ccf65ccdc5ccc15cca65cc8c5cc725cc575cc3d5cc2,
        0x35cc095cbef5cbd55cbbb5cba15cb885cb6e5cb555cb3b5cb225cb095caf05ca,
        0xd75cabe5caa55ca8c5ca735ca5a5ca425ca295ca115c9f95c9e05c9c85c9b05c,
        0x9985c9805c9685c9515c9395c9215c90a5c8f25c8db5c8c45c8ad5c8965c87f5,
        0xc8685c8515c83a5c8235c80d5c7f65c7e05c7c95c7b35c79d5c7875c7715c75b,
        0x5c7455c72f5c7195c7045c6ee5c6d85c6c35c6ae5c6995c6835c66e5c6595c64,
        0x45c6305c61b5c6065c5f25c5dd5c5c95c5b45c5a05c58c5c5785c5645c5505c5,
        0x3c5c5285c5145c5015c4ed5c4da5c4c65c4b35c4a05c48d5c47a5c4675c4545c,
        0x4415c42e5c41b5c4095c3f65c3e45c3d25c3bf5c3ad5c39b5c3895c3775c3655,
        0xc3535c3425c3305c31f5c30d5c2fc5c2ea5c2d95c2c85c2b75c2a65c2955c284,
        0x5c2745c2635c2535c2425c2325c2215c2115c2015c1f15c1e15c1d15c1c15c1b,
        0x15c1a25c1925c1835c1735c1645c1545c1455c1365c1275c1185c1095c0fb5c0,
        0xec5c0dd5c0cf5c0c05c0b25c0a45c0955c0875c0795c06b5c05d5c0505c0425c,
        0x0345c0275c0195c00c5bffe5bff15bfe45bfd75bfca5bfbd5bfb05bfa45bf975,
        0xbf8a5bf7e5bf725bf655bf595bf4d5bf415bf355bf295bf1d5bf115bf065befa,
        0x5beef5bee35bed85becd5bec15beb65beab5bea05be965be8b5be805be765be6,
        0xb5be615be565be4c5be425be385be2e5be245be1a5be115be075bdfd5bdf45bd,
        0xeb5bde15bdd85bdcf5bdc65bdbd5bdb45bdab5bda35bd9a5bd915bd895bd815b,
        0xd785bd705bd685bd605bd585bd505bd495bd415bd395bd325bd2a5bd235bd1c5,
        0xbd155bd0e5bd075bd005bcf95bcf25bcec5bce55bcdf5bcd95bcd25bccc5bcc6,
        0x5bcc05bcba5bcb45bcaf5bca95bca35bc9e5bc995bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc765bc715bc6c5bc685bc645bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x485bc445bc405bc3d5bc3a5bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 142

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
        checkHeight grid (reachTick 79 142) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 142 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 142 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 142 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 142 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 142 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P142
