import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fe757fa757f2757e7757d8757c7757b37579c7578175764757447572,
        0x0756fa756d1756a6756777564675612755dc755a3755687552a754ea754a7754,
        0x637541c753d3753887533b752eb7529b75248751f37519e75146750ec7509175,
        0x03574fd774f7874f1874eb674e5374df074d8a74d2474cbe74c5674bed74b837,
        0x4b1974aad74a42749d574968748fa7488c7481d747ae7473f746cf7465e745ee,
        0x7457d7450b7449a74428743b674344742d274260741ee7417b74109740967402,
        0x473fb173f3f73ecd73e5a73de873d7673d0473c9273c2173baf73b3e73acd73a,
        0x5c739eb7397b7390b7389a7382b737bb7374c736dd7366e73600735927352473,
        0x4b673449733dc7337073303732977322c731c173156730eb730817301772fae7,
        0x2f4472edc72e7372e0b72da372d3c72cd572c6e72c0872ba272b3d72ad872a73,
        0x72a0f729ab72947728e4728817281e727bc7275a726f97269872637725d77257,
        0x772518724b97245a723fb7239d72340722e27228572229721cd7217172115720,
        0xba7205f7200571fab71f5171ef871e9f71e4671dee71d9671d3e71ce771c9071,
        0xc3a71be371b8e71b3871ae371a8e71a39719e5719917193e718eb71898718457,
        0x17f3717a17174f716fe716ad7165c7160c715bc7156c7151d714ce7147f71431,
        0x713e27139471347712fa712ad7126071213711c77117b71130710e57109a7104,
        0xf7100570fba70f7170f2770ede70e9570e4c70e0370dbb70d7370d2c70ce470c,
        0x9d70c5670c1070bc970b8370b3d70af870ab270a6d70a29709e4709a07095c70,
        0x918708d4708917084e7080b707c8707867074470702706c07067f7063d705fc7,
        0x05bc7057b7053b704fb704bb7047b7043c703fd703be7037f7034170302702c4,
        0x70286702497020b701ce701917015470118700db7009f70063700276ffec6ffb,
        0x06ff756ff3a6feff6fec56fe8a6fe506fe166fddc6fda36fd696fd306fcf76fc,
        0xbe6fc856fc4d6fc156fbdc6fba56fb6d6fb356fafe6fac76fa906fa596fa226f,
        0x9ec6f9b56f97f6f9496f9136f8de6f8a86f8736f83e6f8096f7d46f7a06f76b6,
        0xf7376f7036f6cf6f69b6f6676f6346f6016f5ce6f59b6f5686f5356f5036f4d0,
        0x6f49e6f46c6f43a6f4086f3d76f3a56f3746f3436f3126f2e16f2b16f2806f25,
        0x06f2206f1ef6f1c06f1906f1606f1316f1016f0d26f0a36f0746f0456f0176ef,
        0xe86efba6ef8c6ef5d6ef306ef026eed46eea66ee796ee4c6ee1f6edf26edc56e,
        0xd986ed6b6ed3f6ed136ece66ecba6ec8e6ec636ec376ec0b6ebe06ebb46eb896,
        0xeb5e6eb336eb086eade6eab36ea896ea5e6ea346ea0a6e9e06e9b66e98d6e963,
        0x6e9396e9106e8e76e8be6e8956e86c6e8436e81a6e7f26e7c96e7a16e7796e75,
        0x16e7296e7016e6d96e6b16e68a6e6626e63b6e6146e5ed6e5c66e59f6e5786e5,
        0x526e52b6e5056e4de6e4b86e4926e46c6e4466e4206e3fa6e3d56e3af6e38a6e,
        0x3656e3406e31a6e2f56e2d16e2ac6e2876e2636e23e6e21a6e1f56e1d16e1ad6,
        0xe1896e1656e1426e11e6e0fa6e0d76e0b36e0906e06d6e04a6e0276e0046dfe1,
        0x6dfbe6df9c6df796df576df346df126def06dece6deac6de8a6de686de476de2,
        0x56de046dde26ddc16dda06dd7e6dd5d6dd3c6dd1b6dcfb6dcda6dcb96dc996dc,
        0x786dc586dc386dc176dbf76dbd76dbb76db986db786db586db396db196dafa6d,
        0xada6dabb6da9c6da7d6da5e6da3f6da206da016d9e36d9c46d9a56d9876d9696,
        0xd94a6d92c6d90e6d8f06d8d26d8b46d8976d8796d85b6d83e6d8206d8036d7e6,
        0x6d7c86d7ab6d78e6d7716d7546d7376d71b6d6fe6d6e16d6c56d6a86d68c6d67,
        0x06d6536d6376d61b6d5ff6d5e36d5c76d5ab6d5906d5746d5596d53d6d5226d5,
        0x066d4eb6d4d06d4b56d49a6d47f6d4646d4496d42e6d4146d3f96d3de6d3c46d,
        0x3a96d38f6d3756d35b6d3416d3276d30d6d2f36d2d96d2bf6d2a56d28c6d2726,
        0xd2596d23f6d2266d20d6d1f36d1da6d1c16d1a86d18f6d1766d15d6d1456d12c,
        0x6d1136d0fb6d0e26d0ca6d0b26d0996d0816d0696d0516d0396d0216d0096cff,
        0x16cfd96cfc26cfaa6cf936cf7b6cf646cf4c6cf356cf1e6cf076ceef6ced86ce,
        0xc16ceaa6ce946ce7d6ce666ce4f6ce396ce226ce0c6cdf56cddf6cdc96cdb36c,
        0xd9c6cd866cd706cd5a6cd446cd2e6cd196cd036cced6ccd86ccc26ccad6cc976,
        0xcc826cc6d6cc576cc426cc2d6cc186cc036cbee6cbd96cbc46cbaf6cb9b6cb86,
        0x6cb726cb5d6cb496cb346cb206cb0b6caf76cae36cacf6cabb6caa76ca936ca7,
        0xf6ca6b6ca576ca446ca306ca1d6ca096c9f56c9e26c9cf6c9bb6c9a86c9956c9,
        0x826c96f6c95c6c9496c9366c9236c9106c8fe6c8eb6c8d86c8c66c8b36c8a16c,
        0x88e6c87c6c86a6c8576c8456c8336c8216c80f6c7fd6c7eb6c7d96c7c86c7b66,
        0xc7a46c7936c7816c7706c75e6c74d6c73b6c72a6c7196c7086c6f66c6e56c6d4,
        0x6c6c36c6b36c6a26c6916c6806c66f6c65f6c64e6c63e6c62d6c61d6c60c6c5f,
        0xc6c5ec6c5dc6c5cc6c5bb6c5ab6c59b6c58b6c57c6c56c6c55c6c54c6c53d6c5,
        0x2d6c51d6c50e6c4fe6c4ef6c4e06c4d06c4c16c4b26c4a36c4946c4856c4766c,
        0x4676c4586c4496c43a6c42c6c41d6c40e6c4006c3f16c3e36c3d46c3c66c3b86,
        0xc3a96c39b6c38d6c37f6c3716c3636c3556c3476c3396c32b6c31e6c3106c302,
        0x6c2f56c2e76c2da6c2cc6c2bf6c2b26c2a46c2976c28a6c27d6c2706c2636c25,
        0x66c2496c23c6c22f6c2226c2166c2096c1fc6c1f06c1e36c1d76c1cb6c1be6c1,
        0xb26c1a66c1996c18d6c1816c1756c1696c15d6c1516c1466c13a6c12e6c1226c,
        0x1176c10b6c1006c0f46c0e96c0dd6c0d26c0c76c0bb6c0b06c0a56c09a6c08f6,
        0xc0846c0796c06e6c0636c0596c04e6c0436c0396c02e6c0236c0196c00f6c004,
        0x6bffa6bff06bfe56bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8c6bf8,
        0x26bf786bf6f6bf656bf5c6bf526bf496bf3f6bf366bf2d6bf246bf1a6bf116bf,
        0x086beff6bef66beed6bee46bedc6bed36beca6bec26beb96beb06bea86be9f6b,
        0xe976be8f6be866be7e6be766be6e6be666be5e6be566be4e6be466be3e6be366,
        0xbe2f6be276be1f6be186be106be096be016bdfa6bdf26bdeb6bde46bddd6bdd6,
        0x6bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9f6bd986bd916bd8b6bd846bd7,
        0xe6bd776bd716bd6b6bd656bd5e6bd586bd526bd4c6bd466bd406bd3a6bd356bd,
        0x2f6bd296bd236bd1e6bd186bd136bd0d6bd086bd036bcfd6bcf86bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccb6bcc66bcc26bcbd6bcb96bcb46bcb06,
        0xbcab6bca76bca36bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc666bc626bc5f6bc5c6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc446bc416bc3e6bc3b6bc396bc366bc346bc326bc2f6bc,
        0x2d6bc2b6bc286bc266bc246bc226bc206bc1e6bc1c6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0e6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757ff757fc757f6757ec757e0757d0757bd757a77578e7577375754757327570,
        0xd756e6756bb7568e7565e7562c755f7755bf75585755497550a754c875485754,
        0x3f753f7753ad7536175313752c3752717521e751c87517175119750bf7506375,
        0x00674fa874f4874ee774e8574e2174dbd74d5774cf174c8974c2174bb874b4e7,
        0x4ae374a7774a0b7499e74931748c374855747e674776747067469674626745b5,
        0x74544744d274461743ef7437d7430b7429974227741b474142740cf7405d73fe,
        0xa73f7873f0673e9373e2173daf73d3d73ccb73c5973be873b7773b0573a9473a,
        0x23739b373942738d273862737f37378373714736a573637735c97355b734ed73,
        0x48073412733a673339732cd73262731f67318b73120730b67304c72fe272f797,
        0x2f1072ea772e3f72dd772d7072d0872ca272c3b72bd572b6f72b0a72aa572a41,
        0x729dd7297972915728b27284f727ed7278b7272a726c87266872607725a77254,
        0x7724e8724897242b723cc7236e72311722b472257721fb7219f72143720e8720,
        0x8d7203271fd871f7e71f2471ecb71e7271e1a71dc271d6a71d1371cbc71c6571,
        0xc0e71bb871b6371b0d71ab871a6471a0f719bb7196771914718c17186e7181c7,
        0x17ca7177871727716d57168571634715e47159471545714f5714a67145871409,
        0x713bb7136e71320712d3712867123a711ed711a1711567110a710bf710747102,
        0xa70fdf70f9570f4c70f0270eb970e7070e2870ddf70d9770d4f70d0870cc170c,
        0x7a70c3370bec70ba670b6070b1a70ad570a9070a4b70a06709c27097e7093a70,
        0x8f6708b27086f7082c707e9707a77076570723706e17069f7065e7061d705dc7,
        0x059b7055b7051b704db7049b7045c7041c703dd7039e7036070321702e3702a5,
        0x702677022a701ed701af7017370136700f9700bd7008170045700096ffce6ff9,
        0x36ff576ff1d6fee26fea76fe6d6fe336fdf96fdbf6fd866fd4d6fd136fcda6fc,
        0xa26fc696fc316fbf86fbc06fb896fb516fb196fae26faab6fa746fa3d6fa076f,
        0x9d06f99a6f9646f92e6f8f96f8c36f88e6f8586f8236f7ef6f7ba6f7856f7516,
        0xf71d6f6e96f6b56f6816f64e6f61a6f5e76f5b46f5816f54e6f51c6f4e96f4b7,
        0x6f4856f4536f4216f3f06f3be6f38d6f35c6f32b6f2fa6f2c96f2986f2686f23,
        0x86f2076f1d76f1a86f1786f1486f1196f0ea6f0ba6f08c6f05d6f02e6efff6ef,
        0xd16efa36ef746ef466ef196eeeb6eebd6ee906ee626ee356ee086eddb6edae6e,
        0xd826ed556ed296ecfc6ecd06eca46ec786ec4d6ec216ebf56ebca6eb9f6eb746,
        0xeb496eb1e6eaf36eac86ea9e6ea736ea496ea1f6e9f56e9cb6e9a16e9786e94e,
        0x6e9256e8fb6e8d26e8a96e8806e8576e82f6e8066e7de6e7b56e78d6e7656e73,
        0xd6e7156e6ed6e6c56e69e6e6766e64f6e6286e6006e5d96e5b26e58c6e5656e5,
        0x3e6e5186e4f16e4cb6e4a56e47f6e4596e4336e40d6e3e86e3c26e39d6e3776e,
        0x3526e32d6e3086e2e36e2be6e2996e2756e2506e22c6e2086e1e36e1bf6e19b6,
        0xe1776e1536e1306e10c6e0e96e0c56e0a26e07f6e05b6e0386e0156dff36dfd0,
        0x6dfad6df8b6df686df466df236df016dedf6debd6de9b6de796de586de366de1,
        0x46ddf36ddd16ddb06dd8f6dd6e6dd4d6dd2c6dd0b6dcea6dcca6dca96dc896dc,
        0x686dc486dc286dc076dbe76dbc76dba76db886db686db486db296db096daea6d,
        0xacb6daab6da8c6da6d6da4e6da2f6da116d9f26d9d36d9b56d9966d9786d95a6,
        0xd93b6d91d6d8ff6d8e16d8c36d8a56d8886d86a6d84c6d82f6d8126d7f46d7d7,
        0x6d7ba6d79d6d7806d7636d7466d7296d70c6d6f06d6d36d6b66d69a6d67e6d66,
        0x16d6456d6296d60d6d5f16d5d56d5b96d59e6d5826d5666d54b6d52f6d5146d4,
        0xf96d4dd6d4c26d4a76d48c6d4716d4566d43c6d4216d4066d3ec6d3d16d3b76d,
        0x39c6d3826d3686d34e6d3346d31a6d3006d2e66d2cc6d2b26d2986d27f6d2656,
        0xd24c6d2326d2196d2006d1e76d1ce6d1b56d19c6d1836d16a6d1516d1386d120,
        0x6d1076d0ef6d0d66d0be6d0a56d08d6d0756d05d6d0456d02d6d0156cffd6cfe,
        0x56cfce6cfb66cf9e6cf876cf6f6cf586cf416cf296cf126cefb6cee46cecd6ce,
        0xb66ce9f6ce886ce716ce5b6ce446ce2e6ce176ce016cdea6cdd46cdbe6cda76c,
        0xd916cd7b6cd656cd4f6cd396cd246cd0e6ccf86cce26cccd6ccb76cca26cc8c6,
        0xcc776cc626cc4d6cc386cc226cc0d6cbf86cbe36cbcf6cbba6cba56cb906cb7c,
        0x6cb676cb536cb3e6cb2a6cb166cb016caed6cad96cac56cab16ca9d6ca896ca7,
        0x56ca616ca4e6ca3a6ca266ca136c9ff6c9ec6c9d86c9c56c9b26c99f6c98b6c9,
        0x786c9656c9526c93f6c92c6c91a6c9076c8f46c8e26c8cf6c8bc6c8aa6c8976c,
        0x8856c8736c8616c84e6c83c6c82a6c8186c8066c7f46c7e26c7d06c7bf6c7ad6,
        0xc79b6c78a6c7786c7676c7556c7446c7336c7216c7106c6ff6c6ee6c6dd6c6cc,
        0x6c6bb6c6aa6c6996c6896c6786c6676c6576c6466c6356c6256c6156c6046c5f,
        0x46c5e46c5d46c5c36c5b36c5a36c5936c5846c5746c5646c5546c5446c5356c5,
        0x256c5166c5066c4f76c4e76c4d86c4c96c4ba6c4aa6c49b6c48c6c47d6c46e6c,
        0x45f6c4506c4426c4336c4246c4166c4076c3f86c3ea6c3db6c3cd6c3bf6c3b06,
        0xc3a26c3946c3866c3786c36a6c35c6c34e6c3406c3326c3256c3176c3096c2fc,
        0x6c2ee6c2e16c2d36c2c66c2b86c2ab6c29e6c2916c2836c2766c2696c25c6c24,
        0xf6c2426c2366c2296c21c6c20f6c2036c1f66c1ea6c1dd6c1d16c1c46c1b86c1,
        0xac6c1a06c1936c1876c17b6c16f6c1636c1576c14b6c1406c1346c1286c11c6c,
        0x1116c1056c0fa6c0ee6c0e36c0d86c0cc6c0c16c0b66c0ab6c0a06c0946c0896,
        0xc07e6c0746c0696c05e6c0536c0486c03e6c0336c0296c01e6c0146c0096bfff,
        0x6bff56bfea6bfe06bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf906bf876bf7,
        0xd6bf736bf6a6bf606bf576bf4d6bf446bf3b6bf316bf286bf1f6bf166bf0d6bf,
        0x046befb6bef26bee96bee06bed76becf6bec66bebd6beb56beac6bea46be9b6b,
        0xe936be8b6be826be7a6be726be6a6be626be5a6be526be4a6be426be3a6be326,
        0xbe2b6be236be1b6be146be0c6be056bdfe6bdf66bdef6bde86bde06bdd96bdd2,
        0x6bdcb6bdc46bdbd6bdb66bdaf6bda96bda26bd9b6bd956bd8e6bd886bd816bd7,
        0xb6bd746bd6e6bd686bd616bd5b6bd556bd4f6bd496bd436bd3d6bd376bd326bd,
        0x2c6bd266bd216bd1b6bd156bd106bd0b6bd056bd006bcfb6bcf56bcf06bceb6b,
        0xce66bce16bcdc6bcd76bcd26bcce6bcc96bcc46bcbf6bcbb6bcb66bcb26bcad6,
        0xbca96bca56bca16bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7d6bc79,
        0x6bc756bc726bc6e6bc6b6bc676bc646bc606bc5d6bc5a6bc576bc546bc516bc4,
        0xe6bc4b6bc486bc456bc426bc3f6bc3d6bc3a6bc386bc356bc336bc306bc2e6bc,
        0x2c6bc2a6bc276bc256bc236bc216bc1f6bc1d6bc1c6bc1a6bc186bc166bc156b,
        0xc136bc126bc106bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc056,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 182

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
        checkHeight grid (reachTick 143 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 143 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 143 182 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 143 182 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 182 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P182
