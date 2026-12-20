import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fd783f4783e6783d1783b778398783727834878318782e2782a77826,
        0x878223781da7818c78139780e2780877802877fc477f5e77ef377e8577e1477d,
        0xa077d2877cae77c3177bb277b3077aac77a267799e7791477888777fb7776d77,
        0x6dd7764c775b97752677492773fd77367772d077239771a2771097707176fd87,
        0x6f3f76ea676e0d76d7476cdb76c4276ba876b1076a77769df76946768ae76817,
        0x7677f766e976652765bc7652676491763fd76369762d576242761b07611e7608,
        0xd75ffc75f6c75edd75e4e75dc075d3375ca675c1a75b8e75b0475a79759f0759,
        0x67758df75858757d17574b756c675641755bd7553a754b875436753b47533475,
        0x2b475235751b675139750bc7503f74fc374f4874ece74e5474ddb74d6274ceb7,
        0x4c7374bfd74b8774b1274a9d74a29749b674943748d17485f747ee7477e7470e,
        0x7469f74631745c374555744e87447c74410743a57433b742d174267741ff7419,
        0x67412e740c77406073ffa73f9573f2f73ecb73e6773e0373da073d3d73cdb73c,
        0x7a73c1873bb873b5873af873a9973a3a739dc7397e73920738c4738677380b73,
        0x7b073754736fa736a073646735ec735937353b734e37348b73434733dd733867,
        0x3330732db7328573230731dc7318873134730e17308e7303b72fe972f9772f46,
        0x72ef572ea472e5372e0372db472d6472d1672cc772c7972c2b72bdd72b9072b4,
        0x372af672aaa72a5e72a12729c77297c72931728e77289d728537280a727c1727,
        0x7872730726e77269f7265872611725ca725837253c724f6724b07246b7242572,
        0x3e07239c7235772313722cf7228b7224872205721c27217f7213d720fb720b97,
        0x20787203671ff571fb471f7471f3471ef471eb471e7471e3571df671db771d78,
        0x71d3a71cfc71cbe71c8071c4371c0571bc871b8c71b4f71b1371ad771a9b71a5,
        0xf71a23719e8719ad7197271938718fd718c3718897184f71816717dd717a3717,
        0x6a71732716f9716c1716897165171619715e1715aa715737153c71505714ce71,
        0x498714627142c713f6713c07138b7135571320712eb712b7712827124e712197,
        0x11e5711b17117e7114a71117710e4710b07107e7104b7101870fe670fb470f82,
        0x70f5070f1e70eed70ebb70e8a70e5970e2870df770dc770d9670d6670d3670d0,
        0x670cd670ca770c7770c4870c1870be970bbb70b8c70b5d70b2f70b0070ad270a,
        0xa470a7670a4970a1b709ed709c07099370966709397090c708e0708b37088770,
        0x85b7082f70803707d7707ab707807075470729706fe706d3706a87067d706537,
        0x0628705fe705d4705a97057f705567052c70502704d9704af704867045d70434,
        0x7040b703e3703ba70391703697034170319702f1702c9702a170279702527022,
        0xa70203701dc701b57018e701677014070119700f3700cc700a6700807005a700,
        0x347000e6ffe86ffc26ff9d6ff776ff526ff2d6ff086fee36febe6fe996fe746f,
        0xe506fe2b6fe076fde36fdbf6fd9a6fd766fd536fd2f6fd0b6fce86fcc46fca16,
        0xfc7e6fc5a6fc376fc146fbf16fbcf6fbac6fb896fb676fb456fb226fb006fade,
        0x6fabc6fa9a6fa786fa576fa356fa136f9f26f9d16f9af6f98e6f96d6f94c6f92,
        0xb6f90a6f8ea6f8c96f8a96f8886f8686f8486f8276f8076f7e76f7c76f7a86f7,
        0x886f7686f7496f7296f70a6f6eb6f6cb6f6ac6f68d6f66e6f64f6f6316f6126f,
        0x5f36f5d56f5b66f5986f57a6f55b6f53d6f51f6f5016f4e46f4c66f4a86f48a6,
        0xf46d6f44f6f4326f4156f3f76f3da6f3bd6f3a06f3836f3676f34a6f32d6f311,
        0x6f2f46f2d86f2bb6f29f6f2836f2676f24b6f22f6f2136f1f76f1db6f1bf6f1a,
        0x46f1886f16d6f1526f1366f11b6f1006f0e56f0ca6f0af6f0946f0796f05e6f0,
        0x446f0296f00f6eff46efda6efc06efa66ef8b6ef716ef576ef3d6ef246ef0a6e,
        0xef06eed66eebd6eea36ee8a6ee716ee576ee3e6ee256ee0c6edf36edda6edc16,
        0xeda86ed8f6ed776ed5e6ed466ed2d6ed156ecfc6ece46eccc6ecb46ec9c6ec84,
        0x6ec6c6ec546ec3c6ec246ec0d6ebf56ebde6ebc66ebaf6eb976eb806eb696eb5,
        0x26eb3a6eb236eb0c6eaf66eadf6eac86eab16ea9b6ea846ea6e6ea576ea416ea,
        0x2a6ea146e9fe6e9e86e9d26e9bc6e9a66e9906e97a6e9646e94e6e9396e9236e,
        0x90e6e8f86e8e36e8cd6e8b86e8a36e88e6e8796e8646e84f6e83a6e8256e8106,
        0xe7fb6e7e76e7d26e7bd6e7a96e7946e7806e76c6e7576e7436e72f6e71b6e707,
        0x6e6f36e6df6e6cb6e6b76e6a46e6906e67c6e6696e6556e6426e62e6e61b6e60,
        0x86e5f46e5e16e5ce6e5bb6e5a86e5956e5826e56f6e55d6e54a6e5376e5256e5,
        0x126e5006e4ed6e4db6e4c86e4b66e4a46e4926e4806e46e6e45c6e44a6e4386e,
        0x4266e4146e4026e3f16e3df6e3ce6e3bc6e3ab6e3996e3886e3776e3656e3546,
        0xe3436e3326e3216e3106e2ff6e2ee6e2dd6e2cd6e2bc6e2ab6e29b6e28a6e27a,
        0x6e2696e2596e2486e2386e2286e2186e2086e1f86e1e86e1d86e1c86e1b86e1a,
        0x86e1986e1896e1796e1696e15a6e14a6e13b6e12c6e11c6e10d6e0fe6e0ef6e0,
        0xdf6e0d06e0c16e0b26e0a36e0956e0866e0776e0686e05a6e04b6e03c6e02e6e,
        0x01f6e0116e0036dff46dfe66dfd86dfca6dfbc6dfae6dfa06df926df846df766,
        0xdf686df5a6df4d6df3f6df316df246df166df096defc6deee6dee16ded46dec7,
        0x6deb96deac6de9f6de926de856de786de6c6de5f6de526de456de396de2c6de2,
        0x06de136de076ddfa6ddee6dde26ddd56ddc96ddbd6ddb16dda56dd996dd8d6dd,
        0x816dd756dd696dd5e6dd526dd466dd3b6dd2f6dd246dd186dd0d6dd016dcf66d,
        0xceb6dce06dcd46dcc96dcbe6dcb36dca86dc9d6dc936dc886dc7d6dc726dc686,
        0xdc5d6dc526dc486dc3d6dc336dc296dc1e6dc146dc0a6dc006dbf66dbeb6dbe1,
        0x6dbd76dbce6dbc46dbba6dbb06dba66db9d6db936db896db806db766db6d6db6,
        0x36db5a6db516db486db3e6db356db2c6db236db1a6db116db086daff6daf76da,
        0xee6dae56dadd6dad46dacb6dac36daba6dab26daaa6daa16da996da916da896d,
        0xa816da786da706da686da616da596da516da496da416da3a6da326da2b6da236,
        0xda1c6da146da0d6da056d9fe6d9f76d9f06d9e96d9e26d9da6d9d46d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9ab6d9a46d99d6d9976d9906d98a6d9846d97d6d9776d97,
        0x16d96b6d9656d95e6d9586d9526d94d6d9476d9416d93b6d9356d9306d92a6d9,
        0x246d91f6d9196d9146d90f6d9096d9046d8ff6d8fa6d8f56d8ef6d8ea6d8e66d,
        0x8e16d8dc6d8d76d8d26d8cd6d8c96d8c46d8c06d8bb6d8b76d8b26d8ae6d8aa6,
        0xd8a56d8a16d89d6d8996d8956d8916d88d6d8896d8856d8826d87e6d87a6d877,
        0x6d8736d8706d86c6d8696d8656d8626d85f6d85c6d8586d8556d8526d84f6d84,
        0xc6d84a6d8476d8446d8416d83f6d83c6d8396d8376d8356d8326d8306d82e6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81b6d81a6d8186d8166d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8066d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783ff783f9783ed783db783c4783a7783857835d78330782fd782c5782887824,
        0x6781ff781b3781627810e780b47805777ff677f9177f2877ebc77e4c77dda77d,
        0x6477ceb77c7077bf177b7177aee77a69779e277959778ce77842777b47772577,
        0x694776027756f774db77447773b17731b77284771ed77155770bd7702476f8b7,
        0x6ef276e5976dc076d2776c8e76bf576b5c76ac376a2a76992768fa76862767cb,
        0x767347669d7660776571764dc76447763b37631f7628c761f976167760d57604,
        0x475fb475f2475e9575e0775d7975cec75c6075bd475b4975abe75a34759ab759,
        0x237589b758147578e7570875683755ff7557b754f975476753f575374752f475,
        0x274751f575177750fa7507d7500174f8674f0b74e9174e1774d9e74d2674caf7,
        0x4c3874bc274b4c74ad774a63749ef7497c7490a7489874827747b674746746d6,
        0x74668745f97458c7451f744b274446743db74370743067429c74233741ca7416,
        0x2740fb740947402d73fc773f6273efd73e9973e3573dd173d6e73d0c73caa73c,
        0x4973be873b8873b2873ac873a6973a0b739ad7394f738f27389573839737dd73,
        0x78273727736cd7367273619735c0735677350f734b77345f73408733b17335b7,
        0x3305732b07325b73206731b27315e7310a730b7730647301272fc072f6e72f1d,
        0x72ecc72e7c72e2b72ddc72d8c72d3d72cee72ca072c5272c0472bb672b6972b1,
        0xc72ad072a8472a38729ed729a2729577290c728c2728787282f727e57279c727,
        0x547270b726c37267c72634725ed725a67256072519724d37248e724487240372,
        0x3be7237972335722f1722ad7226a72226721e3721a17215e7211c720da720987,
        0x20577201671fd571f9471f5471f1471ed471e9471e5471e1571dd671d9771d59,
        0x71d1b71cdd71c9f71c6171c2471be771baa71b6d71b3171af571ab971a7d71a4,
        0x171a06719cb71990719557191b718e0718a67186c71833717f9717c071787717,
        0x4e71715716dd716a57166d71635715fd715c67158e7155771520714ea714b371,
        0x47d7144771411713db713a5713707133b71306712d17129c7126871233711ff7,
        0x11cb711977116471130710fd710ca71097710647103270fff70fcd70f9b70f69,
        0x70f3770f0570ed470ea370e7270e4170e1070ddf70daf70d7e70d4e70d1e70ce,
        0xe70cbe70c8f70c5f70c3070c0170bd270ba370b7470b4670b1770ae970abb70a,
        0x8d70a5f70a3270a04709d7709aa7097c7095070923708f6708c97089d7087170,
        0x84570819707ed707c1707957076a7073f70713706e8706bd70693706687063d7,
        0x0613705e9705be705947056b7054170517704ee704c47049b704727044970420,
        0x703f7703ce703a67037d703557032d70305702dd702b57028d702657023e7021,
        0x7701ef701c8701a17017a701537012d70106700e0700b9700937006d70047700,
        0x216fffb6ffd56ffb06ff8a6ff656ff406ff1a6fef56fed06feac6fe876fe626f,
        0xe3e6fe196fdf56fdd16fdac6fd886fd656fd416fd1d6fcf96fcd66fcb26fc8f6,
        0xfc6c6fc496fc266fc036fbe06fbbd6fb9b6fb786fb566fb336fb116faef6facd,
        0x6faab6fa896fa676fa466fa246fa036f9e16f9c06f99f6f97e6f95d6f93c6f91,
        0xb6f8fa6f8d96f8b96f8986f8786f8586f8376f8176f7f76f7d76f7b86f7986f7,
        0x786f7586f7396f71a6f6fa6f6db6f6bc6f69d6f67e6f65f6f6406f6216f6036f,
        0x5e46f5c66f5a76f5896f56b6f54c6f52e6f5106f4f26f4d56f4b76f4996f47c6,
        0xf45e6f4416f4236f4066f3e96f3cc6f3af6f3926f3756f3586f33b6f31f6f302,
        0x6f2e66f2c96f2ad6f2916f2756f2596f23d6f2216f2056f1e96f1cd6f1b26f19,
        0x66f17b6f15f6f1446f1296f10d6f0f26f0d76f0bc6f0a16f0876f06c6f0516f0,
        0x376f01c6f0026efe76efcd6efb36ef986ef7e6ef646ef4a6ef306ef176eefd6e,
        0xee36eeca6eeb06ee976ee7d6ee646ee4b6ee316ee186edff6ede66edcd6edb56,
        0xed9c6ed836ed6a6ed526ed396ed216ed096ecf06ecd86ecc06eca86ec906ec78,
        0x6ec606ec486ec306ec186ec016ebe96ebd26ebba6eba36eb8c6eb746eb5d6eb4,
        0x66eb2f6eb186eb016eaea6ead36eabd6eaa66ea8f6ea796ea626ea4c6ea356ea,
        0x1f6ea096e9f36e9dd6e9c76e9b16e99b6e9856e96f6e9596e9446e92e6e9186e,
        0x9036e8ed6e8d86e8c36e8ae6e8986e8836e86e6e8596e8446e82f6e81a6e8066,
        0xe7f16e7dc6e7c86e7b36e79f6e78a6e7766e7626e74d6e7396e7256e7116e6fd,
        0x6e6e96e6d56e6c16e6ad6e69a6e6866e6726e65f6e64b6e6386e6256e6116e5f,
        0xe6e5eb6e5d86e5c56e5b26e59f6e58c6e5796e5666e5536e5416e52e6e51b6e5,
        0x096e4f66e4e46e4d26e4bf6e4ad6e49b6e4896e4776e4656e4536e4416e42f6e,
        0x41d6e40b6e3fa6e3e86e3d66e3c56e3b36e3a26e3906e37f6e36e6e35d6e34c6,
        0xe33a6e3296e3186e3076e2f76e2e66e2d56e2c46e2b46e2a36e2926e2826e271,
        0x6e2616e2516e2406e2306e2206e2106e2006e1f06e1e06e1d06e1c06e1b06e1a,
        0x06e1916e1816e1716e1626e1526e1436e1336e1246e1156e1056e0f66e0e76e0,
        0xd86e0c96e0ba6e0ab6e09c6e08d6e07e6e0706e0616e0526e0446e0356e0276e,
        0x0186e00a6dffc6dfed6dfdf6dfd16dfc36dfb56dfa76df996df8b6df7d6df6f6,
        0xdf616df546df466df386df2b6df1d6df106df026def56dee86deda6decd6dec0,
        0x6deb36dea66de996de8c6de7f6de726de656de586de4c6de3f6de326de266de1,
        0x96de0d6de006ddf46dde86dddc6ddcf6ddc36ddb76ddab6dd9f6dd936dd876dd,
        0x7b6dd6f6dd646dd586dd4c6dd406dd356dd296dd1e6dd126dd076dcfc6dcf06d,
        0xce56dcda6dccf6dcc46dcb96dcae6dca36dc986dc8d6dc826dc786dc6d6dc626,
        0xdc586dc4d6dc436dc386dc2e6dc236dc196dc0f6dc056dbfb6dbf06dbe66dbdc,
        0x6dbd26dbc96dbbf6dbb56dbab6dba16db986db8e6db856db7b6db726db686db5,
        0xf6db566db4c6db436db3a6db316db286db1f6db166db0d6db046dafb6daf26da,
        0xea6dae16dad86dad06dac76dabf6dab66daae6daa56da9d6da956da8d6da856d,
        0xa7c6da746da6c6da656da5d6da556da4d6da456da3e6da366da2e6da276da1f6,
        0xda186da106da096da026d9fb6d9f36d9ec6d9e56d9de6d9d76d9d06d9c96d9c2,
        0x6d9bb6d9b56d9ae6d9a76d9a16d99a6d9946d98d6d9876d9806d97a6d9746d96,
        0xe6d9686d9616d95b6d9556d94f6d94a6d9446d93e6d9386d9326d92d6d9276d9,
        0x226d91c6d9176d9116d90c6d9076d9016d8fc6d8f76d8f26d8ed6d8e86d8e36d,
        0x8de6d8d96d8d56d8d06d8cb6d8c76d8c26d8bd6d8b96d8b56d8b06d8ac6d8a86,
        0xd8a36d89f6d89b6d8976d8936d88f6d88b6d8876d8836d8806d87c6d8786d875,
        0x6d8716d86e6d86a6d8676d8646d8606d85d6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8456d8436d8406d83d6d83b6d8386d8366d8336d8316d82f6d82c6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 193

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
        checkHeight grid (reachTick 150 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 193 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 193 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 193 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 193 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P193
