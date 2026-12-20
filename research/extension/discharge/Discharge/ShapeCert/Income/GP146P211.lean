import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbd67cb587ca8b7c9757c81e7c6937c4d37c2f17c0ef7bed67bcab7ba7,
        0x97b83f7b6027b3c47b18c7af587ad2c7ab077a8e97a6d67a4cd7a2cd7a0d679e,
        0xea79d0979b30799617979c795df7942d79283790e178f4978db778c2e78aad78,
        0x933787c078654784ee7839078238780e577f9877e5277d1177bd577a9e7796d7,
        0x784077718775f5774d6773bc772a6771947708676f7c76e7676d7476c7576b79,
        0x76a817698d7689b767ad766c1765d9764f47641276332762557617b760a375fc,
        0xe75efb75e2b75d5d75c9175bc875b0175a3c75979758b9757fa7573d75682755,
        0xca755137545e753aa752f9752497519b750ee7504374f9a74ef374e4c74da874,
        0xd0574c6374bc374b2474a87749eb74950748b77481f74788746f37465f745cc7,
        0x453a744a97441a7438b742fe74272741e77415d740d47404d73fc673f4073ebb,
        0x73e3773db473d3373cb273c3273bb273b3473ab773a3b739bf73944738ca7385,
        0x1737d973762736eb73675736007358c73518734a673434733c273352732e2732,
        0x73732047319773129730bd7305172fe672f7c72f1272ea972e4072dd872d7172,
        0xd0a72ca472c3f72bda72b7572b1272aae72a4c729ea7298872927728c7728677,
        0x2807727a87274a726ec7268f72632725d67257a7251e724c3724697240f723b5,
        0x7235c72304722ac72254721fd721a672150720fa720a47204f71ffa71fa671f5,
        0x271eff71eac71e5971e0771db571d6471d1371cc271c7271c2271bd271b8371b,
        0x3471ae671a9871a4a719fd719b07196371917718cb7187f71834717e97179e71,
        0x7547170a716c1716777162e715e67159d715557150d714c67147f71438713f27,
        0x13ab7136571320712da71295712517120c711c87118471140710fd710ba71077,
        0x7103470ff270fb070f6e70f2d70eec70eab70e6a70e2a70de970da970d6a70d2,
        0xa70ceb70cac70c6d70c2f70bf170bb370b7570b3770afa70abd70a8070a4470a,
        0x07709cb7098f7095470918708dd708a2708677082c707f2707b87077e7074470,
        0x70b706d1706987065f70627705ee705b67057e705467050e704d7704a0704687,
        0x0431703fb703c47038e7035870322702ec702b7702817024c70217701e2701ad,
        0x701797014570110700dd700a970075700427000f6ffdb6ffa96ff766ff436ff1,
        0x16fedf6fead6fe7b6fe496fe176fde66fdb56fd846fd536fd226fcf16fcc16fc,
        0x916fc616fc316fc016fbd16fba26fb726fb436fb146fae56fab76fa886fa5a6f,
        0xa2b6f9fd6f9cf6f9a16f9736f9466f9196f8eb6f8be6f8916f8646f8386f80b6,
        0xf7df6f7b26f7866f75a6f72e6f7026f6d76f6ab6f6806f6556f62a6f5ff6f5d4,
        0x6f5a96f57f6f5546f52a6f5006f4d66f4ac6f4826f4586f42f6f4056f3dc6f3b,
        0x36f38a6f3616f3386f30f6f2e76f2be6f2966f26e6f2466f21e6f1f66f1ce6f1,
        0xa76f17f6f1586f1316f10a6f0e26f0bc6f0956f06e6f0486f0216effb6efd56e,
        0xfae6ef886ef636ef3d6ef176eef16eecc6eea76ee816ee5c6ee376ee126edee6,
        0xedc96eda46ed806ed5b6ed376ed136ecef6eccb6eca76ec836ec5f6ec3c6ec18,
        0x6ebf56ebd26ebaf6eb8c6eb696eb466eb236eb006eade6eabb6ea996ea776ea5,
        0x46ea326ea106e9ee6e9cd6e9ab6e9896e9686e9466e9256e9046e8e36e8c26e8,
        0xa16e8806e85f6e83e6e81e6e7fd6e7dd6e7bc6e79c6e77c6e75c6e73c6e71c6e,
        0x6fc6e6dd6e6bd6e69e6e67e6e65f6e63f6e6206e6016e5e26e5c36e5a46e5866,
        0xe5676e5486e52a6e50c6e4ed6e4cf6e4b16e4936e4756e4576e4396e41b6e3fe,
        0x6e3e06e3c36e3a56e3886e36b6e34d6e3306e3136e2f66e2d96e2bd6e2a06e28,
        0x36e2676e24a6e22e6e2126e1f56e1d96e1bd6e1a16e1856e16a6e14e6e1326e1,
        0x166e0fb6e0df6e0c46e0a96e08e6e0726e0576e03c6e0216e0066dfec6dfd16d,
        0xfb66df9c6df816df676df4d6df326df186defe6dee46deca6deb06de966de7c6,
        0xde636de496de2f6de166ddfd6dde36ddca6ddb16dd986dd7f6dd666dd4d6dd34,
        0x6dd1b6dd026dcea6dcd16dcb86dca06dc886dc6f6dc576dc3f6dc276dc0f6dbf,
        0x76dbdf6dbc76dbaf6db986db806db686db516db396db226db0b6daf36dadc6da,
        0xc56daae6da976da806da696da536da3c6da256da0f6d9f86d9e26d9cb6d9b56d,
        0x99f6d9886d9726d95c6d9466d9306d91a6d9046d8ef6d8d96d8c36d8ae6d8986,
        0xd8836d86d6d8586d8436d82d6d8186d8036d7ee6d7d96d7c46d7af6d79b6d786,
        0x6d7716d75d6d7486d7346d71f6d70b6d6f76d6e26d6ce6d6ba6d6a66d6926d67,
        0xe6d66a6d6566d6426d62f6d61b6d6086d5f46d5e16d5cd6d5ba6d5a66d5936d5,
        0x806d56d6d55a6d5476d5346d5216d50e6d4fb6d4e96d4d66d4c36d4b16d49e6d,
        0x48c6d4796d4676d4556d4436d4316d41e6d40c6d3fa6d3e86d3d76d3c56d3b36,
        0xd3a16d3906d37e6d36d6d35b6d34a6d3386d3276d3166d3046d2f36d2e26d2d1,
        0x6d2c06d2af6d29e6d28e6d27d6d26c6d25b6d24b6d23a6d22a6d2196d2096d1f,
        0x96d1e86d1d86d1c86d1b86d1a86d1986d1886d1786d1686d1586d1496d1396d1,
        0x296d11a6d10a6d0fb6d0eb6d0dc6d0cd6d0bd6d0ae6d09f6d0906d0816d0726d,
        0x0636d0546d0456d0376d0286d0196d00b6cffc6cfed6cfdf6cfd16cfc26cfb46,
        0xcfa66cf976cf896cf7b6cf6d6cf5f6cf516cf436cf366cf286cf1a6cf0c6ceff,
        0x6cef16cee46ced66cec96cebb6ceae6cea16ce946ce866ce796ce6c6ce5f6ce5,
        0x26ce456ce396ce2c6ce1f6ce126ce066cdf96cded6cde06cdd46cdc76cdbb6cd,
        0xaf6cda26cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd376cd2b6cd1f6c,
        0xd136cd086ccfc6ccf16cce66ccda6cccf6ccc46ccb86ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc606cc566cc4b6cc406cc366cc2b6cc216cc166cc0c6cc01,
        0x6cbf76cbed6cbe36cbd96cbce6cbc46cbba6cbb06cba76cb9d6cb936cb896cb7,
        0xf6cb766cb6c6cb636cb596cb506cb466cb3d6cb346cb2a6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cada6cad16cac86cac06cab76caae6caa66ca9d6c,
        0xa956ca8d6ca856ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca356,
        0xca2d6ca256ca1e6ca166ca0e6ca076ca006c9f86c9f16c9ea6c9e36c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b26c9ab6c9a46c99d6c9976c9906c98a6c9836c97,
        0xd6c9766c9706c96a6c9636c95d6c9576c9516c94b6c9456c93f6c9396c9346c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bd6c8b86c8b46c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c8706c86c6c8696c8656c8626c85f6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbeb7cb977caf17c9ff7c8c77c7567c5b07c3de7c1ec7bfde7bdbc7bb8d7b95,
        0x77b71b7b4de7b2a37b06d7ae3d7ac157a9f37a7db7a5cd7a3c97a1ce79fdd79d,
        0xf679c1979a457987b796ba7950379355791b07901378e7e78cf078b6b789ee78,
        0x877787087859f7843d782e27818d7803d77ef377db077c7177b3877a04778d57,
        0x77ab776867756577448773307721c7710c7700076ef876df476cf376bf676afc,
        0x76a067691376823767367664d7656676482763a1762c3761e77610e7603875f6,
        0x475e9275dc375cf775c2c75b6475a9e759da75918758597579b756df75625755,
        0x6e754b87540375351752a0751f1751447509874fee74f4674e9f74dfa74d5674,
        0xcb474c1374b7374ad574a397499d749047486b747d37473d746a974615745827,
        0x44f174461743d274345742b87422c741a274119740907400973f8373efd73e79,
        0x73df673d7373cf273c7173bf273b7373af573a79739fc73981739077388e7381,
        0x57379d73726736b07363b735c673552734df7346c733fb7338a7331a732aa732,
        0x3b731cd73160730f3730877301c72fb172f4772edd72e7472e0c72da572d3d72,
        0xcd772c7172c0c72ba772b4372ae072a7d72a1b729b972957728f772897728377,
        0x27d8727797271b726bd7266072604725a87254c724f1724967243c723e272389,
        0x72330722d87228072228721d17217b72125720cf7207a7202571fd071f7c71f2,
        0x971ed571e8371e3071dde71d8c71d3b71cea71c9a71c4a71bfa71bab71b5c71b,
        0x0d71abf71a7171a23719d6719897193d718f1718a57185a7180e717c47177971,
        0x72f716e57169c716537160a715c17157971531714ea714a27145b71415713ce7,
        0x138871342712fd712b8712737122e711ea711a6711627111f710db7109871056,
        0x7101370fd170f8f70f4e70f0c70ecb70e8a70e4a70e0970dc970d8970d4a70d0,
        0xb70ccc70c8d70c4e70c1070bd270b9470b5670b1970adc70a9f70a6270a25709,
        0xe9709ad7097170936708fa708bf708847084a7080f707d57079b707617072770,
        0x6ee706b57067c706437060a705d27059a705627052a704f2704bb704847044d7,
        0x0416703df703a9703737033d70307702d17029c7026670231701fc701c870193,
        0x7015f7012b700f6700c37008f7005b700286fff56ffc26ff8f6ff5d6ff2a6fef,
        0x86fec66fe946fe626fe306fdff6fdcd6fd9c6fd6b6fd3a6fd0a6fcd96fca96fc,
        0x796fc496fc196fbe96fbb96fb8a6fb5b6fb2c6fafd6face6fa9f6fa716fa426f,
        0xa146f9e66f9b86f98a6f95d6f92f6f9026f8d56f8a86f87b6f84e6f8216f7f56,
        0xf7c86f79c6f7706f7446f7186f6ed6f6c16f6966f66a6f63f6f6146f5e96f5be,
        0x6f5946f5696f53f6f5156f4eb6f4c16f4976f46d6f4436f41a6f3f16f3c76f39,
        0xe6f3756f34c6f3246f2fb6f2d36f2aa6f2826f25a6f2326f20a6f1e26f1bb6f1,
        0x936f16c6f1446f11d6f0f66f0cf6f0a86f0816f05b6f0346f00e6efe86efc16e,
        0xf9b6ef756ef506ef2a6ef046eedf6eeb96ee946ee6f6ee4a6ee256ee006eddb6,
        0xedb66ed926ed6d6ed496ed256ed016ecdd6ecb96ec956ec716ec4e6ec2a6ec07,
        0x6ebe36ebc06eb9d6eb7a6eb576eb346eb126eaef6eacc6eaaa6ea886ea656ea4,
        0x36ea216e9ff6e9dd6e9bc6e99a6e9786e9576e9366e9146e8f36e8d26e8b16e8,
        0x906e86f6e84f6e82e6e80d6e7ed6e7cd6e7ac6e78c6e76c6e74c6e72c6e70c6e,
        0x6ec6e6cd6e6ad6e68e6e66e6e64f6e6306e6116e5f26e5d36e5b46e5956e5766,
        0xe5586e5396e51b6e4fc6e4de6e4c06e4a26e4846e4666e4486e42a6e40c6e3ef,
        0x6e3d16e3b46e3966e3796e35c6e33f6e3226e3056e2e86e2cb6e2ae6e2926e27,
        0x56e2596e23c6e2206e2046e1e76e1cb6e1af6e1936e1776e15c6e1406e1246e1,
        0x096e0ed6e0d26e0b66e09b6e0806e0656e04a6e02f6e0146dff96dfde6dfc46d,
        0xfa96df8f6df746df5a6df3f6df256df0b6def16ded76debd6dea36de896de6f6,
        0xde566de3c6de236de096ddf06ddd76ddbd6dda46dd8b6dd726dd596dd406dd27,
        0x6dd0f6dcf66dcdd6dcc56dcac6dc946dc7b6dc636dc4b6dc336dc1b6dc036dbe,
        0xb6dbd36dbbb6dba36db8c6db746db5d6db456db2e6db166daff6dae86dad16da,
        0xba6daa36da8c6da756da5e6da476da316da1a6da036d9ed6d9d66d9c06d9aa6d,
        0x9936d97d6d9676d9516d93b6d9256d90f6d8fa6d8e46d8ce6d8b86d8a36d88d6,
        0xd8786d8636d84d6d8386d8236d80e6d7f96d7e46d7cf6d7ba6d7a56d7906d77c,
        0x6d7676d7526d73e6d7296d7156d7016d6ec6d6d86d6c46d6b06d69c6d6886d67,
        0x46d6606d64c6d6396d6256d6116d5fe6d5ea6d5d76d5c36d5b06d59d6d58a6d5,
        0x766d5636d5506d53d6d52a6d5186d5056d4f26d4df6d4cd6d4ba6d4a86d4956d,
        0x4836d4706d45e6d44c6d43a6d4276d4156d4036d3f16d3e06d3ce6d3bc6d3aa6,
        0xd3986d3876d3756d3646d3526d3416d3306d31e6d30d6d2fc6d2eb6d2da6d2c9,
        0x6d2b86d2a76d2966d2856d2746d2646d2536d2436d2326d2226d2116d2016d1f,
        0x16d1e06d1d06d1c06d1b06d1a06d1906d1806d1706d1606d1516d1416d1316d1,
        0x226d1126d1036d0f36d0e46d0d46d0c56d0b66d0a76d0986d0886d0796d06b6d,
        0x05c6d04d6d03e6d02f6d0216d0126d0036cff56cfe66cfd86cfc96cfbb6cfad6,
        0xcf9f6cf906cf826cf746cf666cf586cf4a6cf3c6cf2f6cf216cf136cf066cef8,
        0x6ceea6cedd6cecf6cec26ceb56cea76ce9a6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce326ce256ce196ce0c6cdff6cdf36cde66cdda6cdcd6cdc16cdb56cd,
        0xa86cd9c6cd906cd846cd786cd6c6cd606cd546cd486cd3c6cd316cd256cd196c,
        0xd0e6cd026ccf76cceb6cce06ccd46ccc96ccbe6ccb36cca86cc9d6cc916cc866,
        0xcc7c6cc716cc666cc5b6cc506cc466cc3b6cc306cc266cc1b6cc116cc076cbfc,
        0x6cbf26cbe86cbde6cbd36cbc96cbbf6cbb56cbab6cba26cb986cb8e6cb846cb7,
        0xb6cb716cb676cb5e6cb546cb4b6cb426cb386cb2f6cb266cb1d6cb146cb0a6cb,
        0x016caf96caf06cae76cade6cad56cacc6cac46cabb6cab36caaa6caa26ca996c,
        0xa916ca896ca806ca786ca706ca686ca606ca586ca506ca486ca406ca386ca316,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9676c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9156c90f6c90a6c9046c8ff6c8fa6c8f56c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 211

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
        checkHeight grid (reachTick 146 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 211 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 211 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 211 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 211 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 211 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 211 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 211 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P211
