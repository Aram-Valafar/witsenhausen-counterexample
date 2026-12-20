import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3ed7b3b37b3537b2cf7b2287b1647b07f7af817ae6b7ad3e7abfe7aab,
        0x07a9537a7ea7a6777a4fe7a37f7a1fd7a07779eef79d6879be179a5b798d6797,
        0x54795d579459792e17916c78ffb78e8f78d2878bc478a667890b787b57866478,
        0x517783cf7828b7814c7801177edb77da877c7a77b5077a2a77908777eb776d07,
        0x75ba774a7773987728d771857708076f7f76e8176d8676c8f76b9a76aa9769ba,
        0x768ce767e5766ff7661c7653b7645d76381762a8761d1760fd7602b75f5b75e8,
        0xe75dc375cfa75c3375b6e75aab759ea7592b7586e757b3756fa756437558d754,
        0xd97542775377752c87521b7516f750c67501d74f7674ed174e2d74d8b74cea74,
        0xc4a74bac74b0f74a73749d974940748a8748127477d746e974656745c4745347,
        0x44a47441674389742fd74272741e87415f740d77405073fcb73f4673ec273e3f,
        0x73dbd73d3c73cbc73c3c73bbe73b4073ac473a48739cd73953738da73861737e,
        0xa73773736fd73688736137359f7352c734ba73448733d873368732f873289732,
        0x1b731ae73141730d57306a72fff72f9572f2b72ec372e5a72df372d8c72d2572,
        0xcbf72c5a72bf572b9172b2e72acb72a6872a07729a572944728e472884728257,
        0x27c6727687270b726ad72651725f4725997253d724e3724887242f723d57237c,
        0x72324722cc722747221d721c6721707211a720c5720707201b71fc771f7371f2,
        0x071ecd71e7b71e2871dd771d8571d3471ce471c9371c4471bf471ba571b5671b,
        0x0871aba71a6c71a1f719d27198571939718ed718a1718567180b717c17177671,
        0x72c716e37169a7165171608715c07157871530714e8714a17145a71414713ce7,
        0x138871342712fd712b8712737122e711ea711a6711637111f710dc7109971057,
        0x7101470fd270f9170f4f70f0e70ecd70e8c70e4c70e0b70dcc70d8c70d4c70d0,
        0xd70cce70c8f70c5170c1370bd570b9770b5970b1c70adf70aa270a6570a29709,
        0xed709b1709757093a708fe708c3708897084e70814707d97079f707667072c70,
        0x6f3706ba70681706487060f705d77059f705677052f704f8704c070489704527,
        0x041c703e5703af70378703427030d702d7702a27026c7023770202701ce70199,
        0x7016570131700fd700c970095700627002e6fffb6ffc86ff966ff636ff316fef,
        0xe6fecc6fe9a6fe696fe376fe066fdd46fda36fd726fd416fd116fce06fcb06fc,
        0x806fc506fc206fbf06fbc16fb916fb626fb336fb046fad56faa76fa786fa4a6f,
        0xa1c6f9ed6f9c06f9926f9646f9376f9096f8dc6f8af6f8826f8566f8296f7fc6,
        0xf7d06f7a46f7786f74c6f7206f6f46f6c96f69d6f6726f6476f61c6f5f16f5c6,
        0x6f59c6f5716f5476f51d6f4f36f4c96f49f6f4756f44c6f4226f3f96f3d06f3a,
        0x66f37d6f3556f32c6f3036f2db6f2b26f28a6f2626f23a6f2126f1ea6f1c36f1,
        0x9b6f1746f14d6f1256f0fe6f0d76f0b16f08a6f0636f03d6f0166eff06efca6e,
        0xfa46ef7e6ef586ef326ef0d6eee76eec26ee9c6ee776ee526ee2d6ee086ede46,
        0xedbf6ed9a6ed766ed526ed2d6ed096ece56ecc16ec9d6ec7a6ec566ec336ec0f,
        0x6ebec6ebc96eba66eb836eb606eb3d6eb1a6eaf76ead56eab36ea906ea6e6ea4,
        0xc6ea2a6ea086e9e66e9c46e9a36e9816e9606e93e6e91d6e8fc6e8db6e8ba6e8,
        0x996e8786e8576e8366e8166e7f56e7d56e7b56e7956e7756e7556e7356e7156e,
        0x6f56e6d56e6b66e6966e6776e6586e6386e6196e5fa6e5db6e5bc6e59e6e57f6,
        0xe5606e5426e5236e5056e4e76e4c86e4aa6e48c6e46e6e4506e4336e4156e3f7,
        0x6e3da6e3bc6e39f6e3826e3646e3476e32a6e30d6e2f06e2d36e2b76e29a6e27,
        0xd6e2616e2456e2286e20c6e1f06e1d46e1b86e19c6e1806e1646e1486e12d6e1,
        0x116e0f56e0da6e0bf6e0a36e0886e06d6e0526e0376e01c6e0016dfe76dfcc6d,
        0xfb16df976df7c6df626df486df2d6df136def96dedf6dec56deab6de916de786,
        0xde5e6de446de2b6de116ddf86dddf6ddc56ddac6dd936dd7a6dd616dd486dd2f,
        0x6dd176dcfe6dce56dccd6dcb46dc9c6dc836dc6b6dc536dc3b6dc236dc0b6dbf,
        0x36dbdb6dbc36dbab6db946db7c6db646db4d6db356db1e6db076daf06dad86da,
        0xc16daaa6da936da7c6da666da4f6da386da226da0b6d9f46d9de6d9c86d9b16d,
        0x99b6d9856d96f6d9596d9436d92d6d9176d9016d8eb6d8d66d8c06d8aa6d8956,
        0xd87f6d86a6d8556d83f6d82a6d8156d8006d7eb6d7d66d7c16d7ac6d7986d783,
        0x6d76e6d75a6d7456d7316d71c6d7086d6f46d6df6d6cb6d6b76d6a36d68f6d67,
        0xb6d6676d6546d6406d62c6d6186d6056d5f16d5de6d5ca6d5b76d5a46d5916d5,
        0x7d6d56a6d5576d5446d5316d51e6d50c6d4f96d4e66d4d46d4c16d4ae6d49c6d,
        0x48a6d4776d4656d4536d4406d42e6d41c6d40a6d3f86d3e66d3d46d3c36d3b16,
        0xd39f6d38e6d37c6d36a6d3596d3486d3366d3256d3146d3026d2f16d2e06d2cf,
        0x6d2be6d2ad6d29c6d28c6d27b6d26a6d25a6d2496d2386d2286d2186d2076d1f,
        0x76d1e76d1d66d1c66d1b66d1a66d1966d1866d1766d1666d1576d1476d1376d1,
        0x286d1186d1096d0f96d0ea6d0da6d0cb6d0bc6d0ad6d09e6d08e6d07f6d0706d,
        0x0626d0536d0446d0356d0266d0186d0096cffb6cfec6cfde6cfcf6cfc16cfb36,
        0xcfa46cf966cf886cf7a6cf6c6cf5e6cf506cf426cf346cf276cf196cf0b6cefe,
        0x6cef06cee26ced56cec86ceba6cead6cea06ce926ce856ce786ce6b6ce5e6ce5,
        0x16ce446ce376ce2b6ce1e6ce116ce056cdf86cdec6cddf6cdd36cdc66cdba6cd,
        0xae6cda16cd956cd896cd7d6cd716cd656cd596cd4d6cd416cd366cd2a6cd1e6c,
        0xd136cd076ccfc6ccf06cce56ccd96ccce6ccc36ccb86ccac6cca16cc966cc8b6,
        0xcc806cc756cc6a6cc606cc556cc4a6cc406cc356cc2a6cc206cc156cc0b6cc01,
        0x6cbf66cbec6cbe26cbd86cbce6cbc46cbba6cbb06cba66cb9c6cb926cb896cb7,
        0xf6cb756cb6c6cb626cb596cb4f6cb466cb3c6cb336cb2a6cb216cb186cb0f6cb,
        0x056cafc6caf46caeb6cae26cad96cad06cac86cabf6cab66caae6caa56ca9d6c,
        0xa956ca8c6ca846ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca346,
        0xca2c6ca256ca1d6ca166ca0e6ca076c9ff6c9f86c9f16c9e96c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9aa6c9a46c99d6c9966c9906c9896c9836c97,
        0xc6c9766c9706c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bc6c8b86c8b36c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f67b3d07b3837b3117b27b7b1c67b0f17afff7aef57add37ac9c7ab557a9f,
        0xf7a89c7a72f7a5b97a43d7a2bc7a13879fb179e2979ca279b1c7999679813796,
        0x93795157939b79225790b278f4378dda78c7478b13789b77885e7870b785bc78,
        0x4717832c781ea780ad77f7477e4077d1077be477abc77998778787775c776447,
        0x752f7741f77311772087710176fff76eff76e0376d0a76c1476b2176a3076943,
        0x76859767717668d765ab764cb763ee763147623c761677609375fc375ef475e2,
        0x875d5e75c9675bd075b0c75a4a7598a758cc75810757567569e755e875533754,
        0x80753cf7531f75271751c57511a7507174fc974f2374e7f74ddb74d3a74c9974,
        0xbfa74b5d74ac174a267498c748f47485d747c7747327469f7460d7457c744ec7,
        0x445d743cf74343742b77422d741a37411b740947400d73f8873f0373e8073dfe,
        0x73d7c73cfb73c7c73bfd73b7f73b0273a8673a0a73990739167389d73825737a,
        0xe73738736c27364d735d973566734f373481734107339f73330732c173252731,
        0xe4731777310b7309f7303472fca72f6072ef772e8e72e2672dbf72d5872cf272,
        0xc8d72c2872bc372b5f72afc72a9a72a37729d67297572914728b472855727f67,
        0x279772739726dc7267f72622725c67256b72510724b57245b72402723a972350,
        0x722f8722a072249721f27219b72145720f07209a7204671ff171f9d71f4a71ef,
        0x771ea471e5171dff71dae71d5d71d0c71cbc71c6b71c1c71bcd71b7e71b2f71a,
        0xe171a9371a45719f8719ac7195f71913718c77187c71831717e67179b7175171,
        0x708716be716757162c715e47159b715547150c714c57147e71437713f1713ab7,
        0x13657131f712da71295712517120c711c87118471141710fe710bb7107871036,
        0x70ff370fb170f7070f2e70eed70eac70e6c70e2c70deb70dac70d6c70d2d70ce,
        0xe70caf70c7070c3270bf470bb670b7870b3b70afd70ac070a8470a4770a0b709,
        0xcf70993709577091c708e1708a67086b70831707f6707bc70782707497070f70,
        0x6d67069d706647062c705f3705bb705837054b70513704dc704a57046e704377,
        0x0400703ca703937035d70328702f2702bc70287702527021d701e8701b37017f,
        0x7014b70117700e3700af7007b70048700156ffe26ffaf6ff7c6ff4a6ff176fee,
        0x56feb36fe816fe506fe1e6fded6fdbc6fd8b6fd5a6fd296fcf86fcc86fc986fc,
        0x686fc386fc086fbd86fba96fb7a6fb4a6fb1b6faed6fabe6fa8f6fa616fa336f,
        0xa046f9d76f9a96f97b6f94d6f9206f8f36f8c66f8996f86c6f83f6f8136f7e66,
        0xf7ba6f78e6f7626f7366f70a6f6df6f6b36f6886f65d6f6326f6076f5dc6f5b1,
        0x6f5876f55c6f5326f5086f4de6f4b46f48a6f4606f4376f40d6f3e46f3bb6f39,
        0x26f3696f3406f3186f2ef6f2c76f29e6f2766f24e6f2266f1fe6f1d76f1af6f1,
        0x886f1606f1396f1126f0eb6f0c46f09d6f0766f0506f0296f0036efdd6efb76e,
        0xf916ef6b6ef456ef1f6eefa6eed46eeaf6ee8a6ee656ee406ee1b6edf66edd16,
        0xedad6ed886ed646ed3f6ed1b6ecf76ecd36ecaf6ec8c6ec686ec446ec216ebfe,
        0x6ebda6ebb76eb946eb716eb4e6eb2b6eb096eae66eac46eaa16ea7f6ea5d6ea3,
        0xb6ea196e9f76e9d56e9b36e9926e9706e94f6e92d6e90c6e8eb6e8ca6e8a96e8,
        0x886e8676e8476e8266e8066e7e56e7c56e7a56e7856e7646e7456e7256e7056e,
        0x6e56e6c66e6a66e6876e6676e6486e6296e60a6e5eb6e5cc6e5ad6e58e6e5706,
        0xe5516e5326e5146e4f66e4d76e4b96e49b6e47d6e45f6e4416e4246e4066e3e8,
        0x6e3cb6e3ae6e3906e3736e3566e3396e31c6e2ff6e2e26e2c56e2a86e28c6e26,
        0xf6e2536e2366e21a6e1fe6e1e26e1c66e1aa6e18e6e1726e1566e13a6e11f6e1,
        0x036e0e86e0cc6e0b16e0966e07b6e0606e0456e02a6e00f6dff46dfd96dfbf6d,
        0xfa46df896df6f6df556df3a6df206df066deec6ded26deb86de9e6de846de6b6,
        0xde516de386de1e6de056ddeb6ddd26ddb96dda06dd876dd6e6dd556dd3c6dd23,
        0x6dd0a6dcf26dcd96dcc06dca86dc906dc776dc5f6dc476dc2f6dc176dbff6dbe,
        0x76dbcf6dbb76db9f6db886db706db596db416db2a6db126dafb6dae46dacd6da,
        0xb66da9f6da886da716da5a6da446da2d6da166da006d9e96d9d36d9bc6d9a66d,
        0x9906d97a6d9646d94e6d9386d9226d90c6d8f66d8e06d8cb6d8b56d8a06d88a6,
        0xd8756d85f6d84a6d8356d8206d80b6d7f66d7e16d7cc6d7b76d7a26d78d6d779,
        0x6d7646d74f6d73b6d7276d7126d6fe6d6ea6d6d56d6c16d6ad6d6996d6856d67,
        0x16d65d6d64a6d6366d6226d60f6d5fb6d5e86d5d46d5c16d5ad6d59a6d5876d5,
        0x746d5616d54e6d53b6d5286d5156d5026d4f06d4dd6d4ca6d4b86d4a56d4936d,
        0x4806d46e6d45c6d4496d4376d4256d4136d4016d3ef6d3dd6d3cb6d3ba6d3a86,
        0xd3966d3856d3736d3626d3506d33f6d32e6d31c6d30b6d2fa6d2e96d2d86d2c7,
        0x6d2b66d2a56d2946d2836d2736d2626d2516d2416d2306d2206d20f6d1ff6d1e,
        0xf6d1df6d1ce6d1be6d1ae6d19e6d18e6d17e6d16e6d15f6d14f6d13f6d1306d1,
        0x206d1106d1016d0f16d0e26d0d36d0c46d0b46d0a56d0966d0876d0786d0696d,
        0x05a6d04b6d03c6d02e6d01f6d0106d0026cff36cfe56cfd66cfc86cfba6cfab6,
        0xcf9d6cf8f6cf816cf736cf656cf576cf496cf3b6cf2d6cf206cf126cf046cef7,
        0x6cee96cedc6cece6cec16ceb46cea66ce996ce8c6ce7f6ce726ce656ce586ce4,
        0xb6ce3e6ce316ce246ce186ce0b6cdfe6cdf26cde56cdd96cdcc6cdc06cdb46cd,
        0xa76cd9b6cd8f6cd836cd776cd6b6cd5f6cd536cd476cd3c6cd306cd246cd186c,
        0xd0d6cd016ccf66ccea6ccdf6ccd46ccc86ccbd6ccb26cca76cc9c6cc916cc866,
        0xcc7b6cc706cc656cc5a6cc506cc456cc3a6cc306cc256cc1b6cc106cc066cbfc,
        0x6cbf16cbe76cbdd6cbd36cbc96cbbf6cbb56cbab6cba16cb976cb8d6cb846cb7,
        0xa6cb706cb676cb5d6cb546cb4a6cb416cb386cb2f6cb256cb1c6cb136cb0a6cb,
        0x016caf86caef6cae66cadd6cad56cacc6cac36cabb6cab26caaa6caa16ca996c,
        0xa916ca886ca806ca786ca706ca686ca606ca586ca506ca486ca406ca386ca306,
        0xca296ca216ca196ca126ca0a6ca036c9fc6c9f46c9ed6c9e66c9df6c9d86c9d0,
        0x6c9c96c9c26c9bc6c9b56c9ae6c9a76c9a06c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9306c9,
        0x2b6c9256c91f6c91a6c9146c90f6c90a6c9046c8ff6c8fa6c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 205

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
        checkHeight grid (reachTick 146 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 205 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 205 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 205 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 205 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 205 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 205 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P205
