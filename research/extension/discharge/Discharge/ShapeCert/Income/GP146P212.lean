import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfd07cf417ce587cd1e7cb9b7c9e27c7f07c5dc7c3a97c15f7bf077bca,
        0x97ba477b7e57b5857b32d7b0dc7ae957ac587aa247a7fc7a5e17a3d07a1c979f,
        0xcf79de079bfb79a21798517968b794d07931e7917478fd578e3d78cad78b2778,
        0x9a77882f786be78554783f1782957813f77fef77ea577d6177c2277ae9779b47,
        0x78857775b7763677515773f9772e1771cd770bd76fb276eaa76da676ca576ba9,
        0x76aaf769b9768c7767d7766eb766017651b7643876357762797619e760c575fe,
        0xf75f1c75e4b75d7c75cb075be675b1e75a5975995758d475815757577569c755,
        0xe37552b75476753c2753107525f751b1751047505974faf74f0774e6174dbc74,
        0xd1874c7674bd674b3774a99749fd74962748c87483074799747037466f745db7,
        0x4549744b9744297439a7430d74280741f57416b740e27405a73fd373f4d73ec8,
        0x73e4473dc173d3f73cbe73c3e73bbe73b4073ac273a46739ca7394f738d57385,
        0xc737e47376c736f57367f7360a7359673522734af7343d733cc7335b732eb732,
        0x7c7320d7319f73132730c67305a72fef72f8472f1a72eb172e4872de072d7972,
        0xd1272cac72c4672be172b7d72b1972ab672a53729f17298f7292e728cd7286d7,
        0x280e727af72751726f37269572638725dc7258072524724c97246f72415723bb,
        0x723627230a722b17225a72202721ac72155720ff720aa720547200071fab71f5,
        0x871f0471eb171e5e71e0c71dba71d6971d1871cc771c7771c2771bd771b8871b,
        0x3971aeb71a9c71a4f71a01719b4719687191b718cf7188471838717ed717a371,
        0x7587170e716c57167b71632715ea715a17155971511714ca714837143c713f57,
        0x13af7136971323712de712997125471210711cb711877114471100710bd7107a,
        0x7103870ff570fb370f7270f3070eef70eae70e6d70e2d70dec70dac70d6d70d2,
        0xd70cee70caf70c7070c3270bf470bb670b7870b3a70afd70ac070a8370a4670a,
        0x0a709ce70992709567091b708e0708a47086a7082f707f5707ba707817074770,
        0x70d706d47069b7066270629705f1705b8705807054870511704d9704a27046b7,
        0x0434703fd703c6703907035a70324702ee702b9702837024e70219701e4701af,
        0x7017b7014770113700df700ab7007770044700116ffdd6ffab6ff786ff456ff1,
        0x36fee16feae6fe7d6fe4b6fe196fde86fdb76fd866fd556fd246fcf36fcc36fc,
        0x936fc626fc326fc036fbd36fba36fb746fb456fb166fae76fab86fa8a6fa5b6f,
        0xa2d6f9ff6f9d16f9a36f9756f9476f91a6f8ed6f8c06f8936f8666f8396f80c6,
        0xf7e06f7b46f7886f75b6f7306f7046f6d86f6ad6f6816f6566f62b6f6006f5d5,
        0x6f5ab6f5806f5566f52b6f5016f4d76f4ad6f4836f45a6f4306f4076f3dd6f3b,
        0x46f38b6f3626f3396f3116f2e86f2c06f2976f26f6f2476f21f6f1f76f1d06f1,
        0xa86f1806f1596f1326f10b6f0e46f0bd6f0966f06f6f0496f0226effc6efd66e,
        0xfaf6ef896ef646ef3e6ef186eef36eecd6eea86ee826ee5d6ee386ee136edef6,
        0xedca6eda56ed816ed5c6ed386ed146ecf06eccc6eca86ec846ec606ec3d6ec19,
        0x6ebf66ebd36ebb06eb8c6eb696eb476eb246eb016eadf6eabc6ea9a6ea776ea5,
        0x56ea336ea116e9ef6e9cd6e9ac6e98a6e9696e9476e9266e9056e8e36e8c26e8,
        0xa16e8816e8606e83f6e81e6e7fe6e7de6e7bd6e79d6e77d6e75d6e73d6e71d6e,
        0x6fd6e6dd6e6be6e69e6e67f6e65f6e6406e6216e6026e5e36e5c46e5a56e5866,
        0xe5686e5496e52b6e50c6e4ee6e4d06e4b26e4936e4756e4586e43a6e41c6e3fe,
        0x6e3e16e3c36e3a66e3886e36b6e34e6e3316e3146e2f76e2da6e2bd6e2a16e28,
        0x46e2676e24b6e22f6e2126e1f66e1da6e1be6e1a26e1866e16a6e14e6e1336e1,
        0x176e0fb6e0e06e0c56e0a96e08e6e0736e0586e03d6e0226e0076dfec6dfd26d,
        0xfb76df9c6df826df676df4d6df336df196defe6dee46deca6deb06de976de7d6,
        0xde636de496de306de166ddfd6dde46ddca6ddb16dd986dd7f6dd666dd4d6dd34,
        0x6dd1b6dd036dcea6dcd16dcb96dca06dc886dc706dc586dc3f6dc276dc0f6dbf,
        0x76dbdf6dbc76dbb06db986db806db696db516db3a6db226db0b6daf46dadd6da,
        0xc66daaf6da986da816da6a6da536da3c6da266da0f6d9f86d9e26d9cc6d9b56d,
        0x99f6d9896d9736d95c6d9466d9306d91b6d9056d8ef6d8d96d8c46d8ae6d8986,
        0xd8836d86e6d8586d8436d82e6d8196d8046d7ef6d7da6d7c56d7b06d79b6d786,
        0x6d7726d75d6d7486d7346d7206d70b6d6f76d6e36d6ce6d6ba6d6a66d6926d67,
        0xe6d66a6d6576d6436d62f6d61b6d6086d5f46d5e16d5cd6d5ba6d5a76d5936d5,
        0x806d56d6d55a6d5476d5346d5216d50e6d4fc6d4e96d4d66d4c46d4b16d49f6d,
        0x48c6d47a6d4676d4556d4436d4316d41f6d40d6d3fb6d3e96d3d76d3c56d3b36,
        0xd3a26d3906d37e6d36d6d35b6d34a6d3386d3276d3166d3056d2f46d2e26d2d1,
        0x6d2c06d2af6d29f6d28e6d27d6d26c6d25c6d24b6d23b6d22a6d21a6d2096d1f,
        0x96d1e96d1d86d1c86d1b86d1a86d1986d1886d1786d1686d1596d1496d1396d1,
        0x2a6d11a6d10a6d0fb6d0ec6d0dc6d0cd6d0be6d0ae6d09f6d0906d0816d0726d,
        0x0636d0546d0456d0376d0286d0196d00b6cffc6cfee6cfdf6cfd16cfc26cfb46,
        0xcfa66cf986cf896cf7b6cf6d6cf5f6cf516cf446cf366cf286cf1a6cf0c6ceff,
        0x6cef16cee46ced66cec96cebc6ceae6cea16ce946ce876ce796ce6c6ce5f6ce5,
        0x26ce466ce396ce2c6ce1f6ce126ce066cdf96cded6cde06cdd46cdc76cdbb6cd,
        0xaf6cda26cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd376cd2b6cd1f6c,
        0xd146cd086ccfc6ccf16cce66ccda6cccf6ccc46ccb86ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc616cc566cc4b6cc406cc366cc2b6cc216cc166cc0c6cc01,
        0x6cbf76cbed6cbe36cbd96cbce6cbc46cbba6cbb06cba76cb9d6cb936cb896cb7,
        0xf6cb766cb6c6cb636cb596cb506cb466cb3d6cb346cb2a6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cada6cad16cac86cac06cab76caae6caa66ca9e6c,
        0xa956ca8d6ca856ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca356,
        0xca2d6ca256ca1e6ca166ca0f6ca076ca006c9f86c9f16c9ea6c9e36c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b26c9ab6c9a46c99d6c9976c9906c98a6c9836c97,
        0xd6c9766c9706c96a6c9636c95d6c9576c9516c94b6c9456c93f6c9396c9346c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8cb6c8c66c8c16c8bd6c8b86c8b46c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c8706c86c6c8696c8656c8626c85f6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfe87cf887cecb7cdb97cc5a7cabb7c8e57c6e17c4bd7c27e7c02d7bdd27bb7,
        0x27b9107b6af7b4537b1ff7afb37ad717ab397a90b7a6ea7a4d47a2c87a0c879e,
        0xd479cea79b0b799367976b795ab793f479246790a278f0678d7378be878a6478,
        0x8e97877578607784a178341781e87809577f4877e0177cc077b8477a4d7791c7,
        0x77ef776c7775a4774867736c77256771447703676f2d76e2776d2576c2676b2b,
        0x76a337693f7684e76760766757658d764a9763c7762e77620b761317605a75f8,
        0x575eb375de375d1575c4a75b8175abb759f67593475874757b5756f97563f755,
        0x86754d07541b75368752b7752087515a750ae7500474f5b74eb374e0e74d6a74,
        0xcc774c2674b8674ae874a4b749af749157487c747e47474e746b974625745927,
        0x450174470743e174353742c67423b741b0741267409e7401673f9073f0a73e86,
        0x73e0273d8073cfe73c7d73bfe73b7f73b0173a8473a087398c73912738987382,
        0x0737a873731736ba73645735d07355c734e973476734047339373323732b3732,
        0x44731d673169730fc730907302472fb972f4f72ee572e7c72e1472dac72d4572,
        0xcdf72c7972c1472baf72b4b72ae772a8472a22729c07295e728fe7289d7283e7,
        0x27de7278072721726c4726677260a725ae72552724f77249c72442723e87238f,
        0x72336722dd722857222e721d7721807212a720d47207f7202a71fd671f8171f2,
        0xe71eda71e8871e3571de371d9171d4071cef71c9f71c4f71bff71baf71b6071b,
        0x1271ac371a7671a28719db7198e71941718f5718a97185e71813717c87177d71,
        0x733716e9716a0716577160e715c57157d71535714ed714a67145f71418713d27,
        0x138c7134671301712bb7127671232711ed711a97116571122710df7109c71059,
        0x7101770fd470f9270f5170f0f70ece70e8d70e4d70e0c70dcc70d8d70d4d70d0,
        0xe70ccf70c9070c5170c1370bd570b9770b5970b1c70ade70aa170a6570a28709,
        0xec709b07097470938708fd708c2708877084c70812707d87079d707647072a70,
        0x6f1706b77067e706457060d705d47059c705647052c704f5704bd704867044f7,
        0x0418703e2703ab703757033f70309702d37029e7026970233701ff701ca70195,
        0x701617012d700f9700c5700917005d7002a6fff76ffc46ff916ff5e6ff2c6fef,
        0xa6fec76fe966fe646fe326fe016fdcf6fd9e6fd6d6fd3c6fd0c6fcdb6fcab6fc,
        0x7a6fc4a6fc1b6fbeb6fbbb6fb8c6fb5c6fb2d6fafe6fad06faa16fa726fa446f,
        0xa166f9e86f9ba6f98c6f95e6f9316f9036f8d66f8a96f87c6f84f6f8236f7f66,
        0xf7ca6f79e6f7716f7466f71a6f6ee6f6c26f6976f66c6f6416f6166f5eb6f5c0,
        0x6f5956f56b6f5406f5166f4ec6f4c26f4986f46e6f4456f41b6f3f26f3c96f3a,
        0x06f3776f34e6f3256f2fc6f2d46f2ab6f2836f25b6f2336f20b6f1e36f1bc6f1,
        0x946f16d6f1456f11e6f0f76f0d06f0a96f0836f05c6f0356f00f6efe96efc36e,
        0xf9c6ef776ef516ef2b6ef056eee06eeba6ee956ee706ee4b6ee266ee016eddc6,
        0xedb86ed936ed6e6ed4a6ed266ed026ecde6ecba6ec966ec726ec4f6ec2b6ec08,
        0x6ebe46ebc16eb9e6eb7b6eb586eb356eb126eaf06eacd6eaab6ea896ea666ea4,
        0x46ea226ea006e9de6e9bd6e99b6e9796e9586e9366e9156e8f46e8d36e8b26e8,
        0x916e8706e84f6e82f6e80e6e7ee6e7cd6e7ad6e78d6e76d6e74d6e72d6e70d6e,
        0x6ed6e6ce6e6ae6e68f6e66f6e6506e6316e6116e5f26e5d36e5b56e5966e5776,
        0xe5586e53a6e51b6e4fd6e4df6e4c16e4a26e4846e4666e4496e42b6e40d6e3f0,
        0x6e3d26e3b46e3976e37a6e35d6e33f6e3226e3056e2e96e2cc6e2af6e2926e27,
        0x66e2596e23d6e2206e2046e1e86e1cc6e1b06e1946e1786e15c6e1406e1256e1,
        0x096e0ee6e0d26e0b76e09c6e0806e0656e04a6e02f6e0146dffa6dfdf6dfc46d,
        0xfaa6df8f6df756df5a6df406df266df0b6def16ded76debd6dea46de8a6de706,
        0xde566de3d6de236de0a6ddf06ddd76ddbe6dda56dd8b6dd726dd5a6dd416dd28,
        0x6dd0f6dcf66dcde6dcc56dcad6dc946dc7c6dc646dc4b6dc336dc1b6dc036dbe,
        0xb6dbd36dbbc6dba46db8c6db756db5d6db466db2e6db176daff6dae86dad16da,
        0xba6daa36da8c6da756da5e6da486da316da1a6da046d9ed6d9d76d9c06d9aa6d,
        0x9946d97e6d9686d9516d93b6d9266d9106d8fa6d8e46d8ce6d8b96d8a36d88e6,
        0xd8786d8636d84e6d8386d8236d80e6d7f96d7e46d7cf6d7ba6d7a56d7916d77c,
        0x6d7676d7536d73e6d72a6d7156d7016d6ed6d6d96d6c46d6b06d69c6d6886d67,
        0x46d6606d64d6d6396d6256d6126d5fe6d5eb6d5d76d5c46d5b06d59d6d58a6d5,
        0x776d5646d5516d53e6d52b6d5186d5056d4f26d4e06d4cd6d4ba6d4a86d4956d,
        0x4836d4716d45e6d44c6d43a6d4286d4166d4046d3f26d3e06d3ce6d3bc6d3aa6,
        0xd3996d3876d3766d3646d3536d3416d3306d31f6d30d6d2fc6d2eb6d2da6d2c9,
        0x6d2b86d2a76d2966d2856d2756d2646d2536d2436d2326d2226d2116d2016d1f,
        0x16d1e06d1d06d1c06d1b06d1a06d1906d1806d1706d1606d1516d1416d1316d1,
        0x226d1126d1036d0f36d0e46d0d56d0c56d0b66d0a76d0986d0896d07a6d06b6d,
        0x05c6d04d6d03e6d02f6d0216d0126d0036cff56cfe66cfd86cfca6cfbb6cfad6,
        0xcf9f6cf916cf826cf746cf666cf586cf4a6cf3d6cf2f6cf216cf136cf066cef8,
        0x6ceeb6cedd6ced06cec26ceb56cea86ce9a6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce326ce256ce196ce0c6cdff6cdf36cde66cdda6cdce6cdc16cdb56cd,
        0xa96cd9c6cd906cd846cd786cd6c6cd606cd546cd486cd3d6cd316cd256cd196c,
        0xd0e6cd026ccf76cceb6cce06ccd56ccc96ccbe6ccb36cca86cc9d6cc926cc876,
        0xcc7c6cc716cc666cc5b6cc506cc466cc3b6cc306cc266cc1b6cc116cc076cbfc,
        0x6cbf26cbe86cbde6cbd46cbc96cbbf6cbb56cbac6cba26cb986cb8e6cb846cb7,
        0xb6cb716cb676cb5e6cb546cb4b6cb426cb386cb2f6cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cade6cad56cacd6cac46cabb6cab36caaa6caa26ca996c,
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

private def grid := tile 146 212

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
        checkHeight grid (reachTick 146 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 212 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 212 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 212 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 212 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 212 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 212 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 212 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P212
