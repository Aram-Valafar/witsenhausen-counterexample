import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ffa78fe978fcd78fa578f7378f3778eef78e9d78e4278ddd78d6f78cf,
        0x878c7978bf278b6378ace78a317898f788e77883978787786d07861578555784,
        0x93783cd783057823a7816d7809d77fcd77efb77e2877d5477c7e77ba977ad377,
        0x9fd77927778507777a776a4775cf774fb774267735377280771ae770dd7700d7,
        0x6f3e76e7076da376cd776c0d76b4376a7b769b4768ee7682a76767766a5765e4,
        0x7652576467763ab762f0762367617d760c67601075f5b75ea875df675d4675c9,
        0x675be875b3c75a90759e67593d75896757ef7574a756a67560375562754c1754,
        0x2275384752e77524c751b1751177507f74fe874f5274ebd74e2974d9674d0474,
        0xc7374be374b5474ac674a39749ad74923748997481074787747007467a745f57,
        0x4570744ed7446a743e874367742e774268741e97416b740ef7407373ff773f7d,
        0x73f0373e8a73e1273d9b73d2473cae73c3973bc473b5073add73a6b739f97398,
        0x873918738a873839737cb7375d736f07368373618735ad73542734d87346f734,
        0x067339e73336732cf73268732037319d73138730d4730717300d72fab72f4972,
        0xee772e8672e2672dc672d6672d0772ca972c4b72bed72b9072b3372ad772a7c7,
        0x2a21729c67296c72912728b87286072807727af7275772700726aa72653725fd,
        0x725a872553724fe724aa7245672402723af7235d7230a722b87226772216721c,
        0x57217572125720d5720867203771fe871f9a71f4c71efe71eb171e6471e1871d,
        0xcb71d8071d3471ce971c9e71c5371c0971bbf71b7671b2d71ae471a9b71a5371,
        0xa0b719c37197b71934718ed718a7718617181b717d5717907174b71706716c17,
        0x167d71639715f5715b27156f7152c714e9714a77146571423713e1713a07135f,
        0x7131e712dd7129d7125d7121d711de7119e7115f71120710e2710a3710657102,
        0x770fea70fac70f6f70f3270ef570eb970e7d70e4070e0570dc970d8e70d5270d,
        0x1770cdd70ca270c6870c2e70bf470bba70b8170b4770b0e70ad570a9d70a6470,
        0xa2c709f4709bc709847094d70915708de708a7708717083a70804707ce707987,
        0x07627072c706f7706c27068d7065870623705ef705ba70586705527051e704eb,
        0x704b770484704517041e703eb703b9703867035470322702f0702be7028c7025,
        0xb7022a701f9701c870197701667013670105700d5700a57007570046700166ff,
        0xe76ffb76ff886ff596ff2a6fefc6fecd6fe9f6fe716fe436fe156fde76fdb96f,
        0xd8c6fd5e6fd316fd046fcd76fcaa6fc7e6fc516fc256fbf96fbcc6fba06fb756,
        0xfb496fb1d6faf26fac76fa9b6fa706fa466fa1b6f9f06f9c66f99b6f9716f947,
        0x6f91d6f8f36f8c96f89f6f8766f84d6f8236f7fa6f7d16f7a86f7806f7576f72,
        0xe6f7066f6de6f6b56f68d6f6656f63e6f6166f5ee6f5c76f5a06f5786f5516f5,
        0x2a6f5036f4dc6f4b66f48f6f4696f4426f41c6f3f66f3d06f3aa6f3846f35f6f,
        0x3396f3146f2ee6f2c96f2a46f27f6f25a6f2356f2116f1ec6f1c76f1a36f17f6,
        0xf15b6f1366f1136f0ef6f0cb6f0a76f0846f0606f03d6f0196eff66efd36efb0,
        0x6ef8d6ef6b6ef486ef256ef036eee06eebe6ee9c6ee7a6ee586ee366ee146edf,
        0x26edd16edaf6ed8e6ed6c6ed4b6ed2a6ed096ece86ecc76eca66ec856ec656ec,
        0x446ec246ec046ebe36ebc36eba36eb836eb636eb436eb246eb046eae46eac56e,
        0xaa66ea866ea676ea486ea296ea0a6e9eb6e9cc6e9ae6e98f6e9706e9526e9346,
        0xe9156e8f76e8d96e8bb6e89d6e87f6e8626e8446e8266e8096e7eb6e7ce6e7b1,
        0x6e7936e7766e7596e73c6e71f6e7026e6e66e6c96e6ac6e6906e6746e6576e63,
        0xb6e61f6e6036e5e76e5cb6e5af6e5936e5776e55c6e5406e5246e5096e4ee6e4,
        0xd26e4b76e49c6e4816e4666e44b6e4306e4166e3fb6e3e06e3c66e3ab6e3916e,
        0x3766e35c6e3426e3286e30e6e2f46e2da6e2c06e2a66e28d6e2736e25a6e2406,
        0xe2276e20d6e1f46e1db6e1c26e1a96e1906e1776e15e6e1456e12d6e1146e0fb,
        0x6e0e36e0ca6e0b26e09a6e0816e0696e0516e0396e0216e0096dff16dfda6dfc,
        0x26dfaa6df936df7b6df646df4c6df356df1e6df076def06ded96dec26deab6de,
        0x946de7d6de666de506de396de226de0c6ddf66dddf6ddc96ddb36dd9d6dd866d,
        0xd706dd5a6dd456dd2f6dd196dd036dcee6dcd86dcc26dcad6dc986dc826dc6d6,
        0xdc586dc436dc2d6dc186dc036dbee6dbda6dbc56dbb06db9b6db876db726db5e,
        0x6db496db356db216db0c6daf86dae46dad06dabc6daa86da946da806da6c6da5,
        0x96da456da316da1e6da0a6d9f76d9e36d9d06d9bd6d9aa6d9966d9836d9706d9,
        0x5d6d94a6d9386d9256d9126d8ff6d8ed6d8da6d8c86d8b56d8a36d8906d87e6d,
        0x86c6d85a6d8476d8356d8236d8116d7ff6d7ee6d7dc6d7ca6d7b86d7a76d7956,
        0xd7846d7726d7616d74f6d73e6d72d6d71c6d70b6d6f96d6e86d6d76d6c76d6b6,
        0x6d6a56d6946d6836d6736d6626d6526d6416d6316d6206d6106d6006d5f06d5d,
        0xf6d5cf6d5bf6d5af6d59f6d58f6d5806d5706d5606d5506d5416d5316d5226d5,
        0x126d5036d4f36d4e46d4d56d4c66d4b76d4a76d4986d4896d47a6d46c6d45d6d,
        0x44e6d43f6d4316d4226d4136d4056d3f66d3e86d3da6d3cb6d3bd6d3af6d3a16,
        0xd3926d3846d3766d3686d35b6d34d6d33f6d3316d3236d3166d3086d2fb6d2ed,
        0x6d2e06d2d26d2c56d2b86d2ab6d29d6d2906d2836d2766d2696d25c6d24f6d24,
        0x36d2366d2296d21c6d2106d2036d1f76d1ea6d1de6d1d16d1c56d1b96d1ad6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14d6d1416d1356d12a6d11e6d1126d,
        0x1076d0fb6d0f06d0e56d0d96d0ce6d0c36d0b86d0ad6d0a26d0976d08c6d0816,
        0xd0766d06b6d0606d0566d04b6d0406d0366d02b6d0216d0166d00c6d0026cff7,
        0x6cfed6cfe36cfd96cfcf6cfc56cfbb6cfb16cfa76cf9d6cf946cf8a6cf806cf7,
        0x76cf6d6cf646cf5a6cf516cf486cf3e6cf356cf2c6cf236cf1a6cf106cf076ce,
        0xff6cef66ceed6cee46cedb6ced36ceca6cec16ceb96ceb06cea86ce9f6ce976c,
        0xe8f6ce866ce7e6ce766ce6e6ce666ce5e6ce566ce4e6ce466ce3f6ce376ce2f6,
        0xce276ce206ce186ce116ce096ce026cdfb6cdf36cdec6cde56cdde6cdd76cdd0,
        0x6cdc96cdc26cdbb6cdb46cdad6cda76cda06cd996cd936cd8c6cd866cd7f6cd7,
        0x96cd736cd6c6cd666cd606cd5a6cd546cd4e6cd486cd426cd3c6cd366cd316cd,
        0x2b6cd256cd206cd1a6cd156cd0f6cd0a6cd046ccff6ccfa6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd26cccd6ccc96ccc46ccbf6ccbb6ccb66ccb26ccad6,
        0xcca96cca56cca16cc9c6cc986cc946cc906cc8c6cc886cc846cc816cc7d6cc79,
        0x6cc766cc726cc6e6cc6b6cc686cc646cc616cc5e6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffd78ff278fdb78fb978f8c78f5578f1278ec678e7078e0f78da678d3378cb,
        0x878c3578baa78b1878a7f789e07893b78890787df7872b78672785b5784f4784,
        0x30783697829f781d3781047803577f6377e9177dbd77ce877c1377b3d77a6777,
        0x991778bb777e57770f776397756477490773bc772e977216771457707476fa57,
        0x6ed676e0976d3d76c7176ba776ade76a17769507688b767c8767057664476584,
        0x764c6764097634d76292761d9761217606b75fb575f0175e4f75d9e75cee75c3,
        0xf75b9275ae675a3b75991758e9758427579c756f875654755b27551175471753,
        0xd37533575299751fe75164750cb7503374f9d74f0774e7274ddf74d4c74cbb74,
        0xc2b74b9b74b0d74a80749f374968748dd74854747cb74744746bd74637745b27,
        0x452e744ab74429743a774327742a774228741aa7412d740b07403573fba73f40,
        0x73ec673e4e73dd673d5f73ce973c7373bfe73b8a73b1773aa473a32739c17395,
        0x0738e073871738027379473726736ba7364d735e2735777350d734a37343a733,
        0xd27336a733027329c73235731d07316b73106730a27303f72fdc72f7a72f1872,
        0xeb772e5672df672d9672d3672cd872c7972c1c72bbe72b6272b0572aa972a4e7,
        0x29f3729997293f728e57288c72833727db727837272c726d57267e72628725d2,
        0x7257d72528724d4724807242c723d97238672333722e1722907223e721ed7219,
        0xd7214c720fd720ad7205e7200f71fc171f7371f2571ed871e8b71e3e71df171d,
        0xa571d5a71d0e71cc371c7971c2e71be471b9b71b5171b0871abf71a7771a2e71,
        0x9e77199f7195871911718ca718847183e717f8717b27176d71728716e37169f7,
        0x165b71617715d3715907154d7150a714c8714867144471402713c07137f7133e,
        0x712fe712bd7127d7123d711fd711be7117f7114071101710c371084710467100,
        0x970fcb70f8e70f5170f1470ed770e9b70e5e70e2370de770dab70d7070d3570c,
        0xfa70cbf70c8570c4b70c1170bd770b9d70b6470b2b70af270ab970a8070a4870,
        0xa10709d8709a07096870931708fa708c37088c708557081f707e9707b37077d7,
        0x074770712706dc706a7706727063d70609705d4705a07056c7053870505704d1,
        0x7049e7046a7043770405703d27039f7036d7033b70309702d7702a5702747024,
        0x270211701e0701af7017f7014e7011e700ed700bd7008d7005d7002e6fffe6ff,
        0xcf6ffa06ff716ff426ff136fee56feb66fe886fe5a6fe2c6fdfe6fdd06fda26f,
        0xd756fd486fd1b6fcee6fcc16fc946fc676fc3b6fc0f6fbe26fbb66fb8b6fb5f6,
        0xfb336fb086fadc6fab16fa866fa5b6fa306fa056f9db6f9b06f9866f95c6f932,
        0x6f9086f8de6f8b46f88b6f8616f8386f80f6f7e66f7bd6f7946f76b6f7436f71,
        0xa6f6f26f6ca6f6a16f6796f6526f62a6f6026f5db6f5b36f58c6f5656f53e6f5,
        0x176f4f06f4c96f4a36f47c6f4566f42f6f4096f3e36f3bd6f3976f3726f34c6f,
        0x3266f3016f2dc6f2b76f2926f26d6f2486f2236f1fe6f1da6f1b56f1916f16d6,
        0xf1496f1246f1016f0dd6f0b96f0956f0726f04e6f02b6f0086efe56efc26ef9f,
        0x6ef7c6ef596ef376ef146eef26eecf6eead6ee8b6ee696ee476ee256ee036ede,
        0x16edc06ed9e6ed7d6ed5c6ed3a6ed196ecf86ecd76ecb76ec966ec756ec556ec,
        0x346ec146ebf36ebd36ebb36eb936eb736eb536eb336eb146eaf46ead56eab56e,
        0xa966ea776ea576ea386ea196e9fb6e9dc6e9bd6e99e6e9806e9616e9436e9256,
        0xe9066e8e86e8ca6e8ac6e88e6e8706e8536e8356e8176e7fa6e7dd6e7bf6e7a2,
        0x6e7856e7686e74b6e72e6e7116e6f46e6d76e6bb6e69e6e6826e6656e6496e62,
        0xd6e6116e5f56e5d96e5bd6e5a16e5856e5696e54e6e5326e5176e4fb6e4e06e4,
        0xc56e4aa6e48f6e4736e4596e43e6e4236e4086e3ed6e3d36e3b86e39e6e3846e,
        0x3696e34f6e3356e31b6e3016e2e76e2cd6e2b36e29a6e2806e2666e24d6e2336,
        0xe21a6e2016e1e86e1ce6e1b56e19c6e1836e16a6e1526e1396e1206e1086e0ef,
        0x6e0d76e0be6e0a66e08e6e0756e05d6e0456e02d6e0156dffd6dfe66dfce6dfb,
        0x66df9f6df876df706df586df416df2a6df126defb6dee46decd6deb66de9f6de,
        0x886de726de5b6de446de2e6de176de016ddea6ddd46ddbe6dda86dd926dd7b6d,
        0xd656dd506dd3a6dd246dd0e6dcf86dce36dccd6dcb86dca26dc8d6dc786dc626,
        0xdc4d6dc386dc236dc0e6dbf96dbe46dbcf6dbba6dba66db916db7c6db686db53,
        0x6db3f6db2b6db166db026daee6dada6dac66dab26da9e6da8a6da766da626da4,
        0xf6da3b6da276da146da006d9ed6d9da6d9c66d9b36d9a06d98d6d97a6d9676d9,
        0x546d9416d92e6d91b6d9096d8f66d8e36d8d16d8be6d8ac6d8996d8876d8756d,
        0x8636d8506d83e6d82c6d81a6d8086d7f76d7e56d7d36d7c16d7b06d79e6d78c6,
        0xd77b6d7696d7586d7476d7356d7246d7136d7026d6f16d6e06d6cf6d6be6d6ad,
        0x6d69d6d68c6d67b6d66a6d65a6d6496d6396d6296d6186d6086d5f86d5e86d5d,
        0x76d5c76d5b76d5a76d5976d5886d5786d5686d5586d5496d5396d5296d51a6d5,
        0x0b6d4fb6d4ec6d4dd6d4cd6d4be6d4af6d4a06d4916d4826d4736d4646d4556d,
        0x4476d4386d4296d41b6d40c6d3fe6d3ef6d3e16d3d26d3c46d3b66d3a86d39a6,
        0xd38b6d37d6d36f6d3626d3546d3466d3386d32a6d31d6d30f6d3016d2f46d2e7,
        0x6d2d96d2cc6d2be6d2b16d2a46d2976d28a6d27d6d2706d2636d2566d2496d23,
        0xc6d22f6d2236d2166d2096d1fd6d1f06d1e46d1d86d1cb6d1bf6d1b36d1a76d1,
        0x9a6d18e6d1826d1766d16a6d15e6d1536d1476d13b6d12f6d1246d1186d10d6d,
        0x1016d0f66d0ea6d0df6d0d46d0c86d0bd6d0b26d0a76d09c6d0916d0866d07b6,
        0xd0706d0666d05b6d0506d0466d03b6d0316d0266d01c6d0116d0076cffd6cff2,
        0x6cfe86cfde6cfd46cfca6cfc06cfb66cfac6cfa26cf996cf8f6cf856cf7c6cf7,
        0x26cf686cf5f6cf566cf4c6cf436cf3a6cf306cf276cf1e6cf156cf0c6cf036ce,
        0xfa6cef16cee86cee06ced76cece6cec66cebd6ceb46ceac6cea46ce9b6ce936c,
        0xe8b6ce826ce7a6ce726ce6a6ce626ce5a6ce526ce4a6ce426ce3b6ce336ce2b6,
        0xce246ce1c6ce156ce0d6ce066cdfe6cdf76cdf06cde96cde16cdda6cdd36cdcc,
        0x6cdc56cdbe6cdb86cdb16cdaa6cda36cd9d6cd966cd906cd896cd836cd7c6cd7,
        0x66cd706cd696cd636cd5d6cd576cd516cd4b6cd456cd3f6cd396cd336cd2e6cd,
        0x286cd226cd1d6cd176cd126cd0d6cd076cd026ccfd6ccf76ccf26cced6cce86c,
        0xce36ccde6ccd96ccd46ccd06cccb6ccc66ccc26ccbd6ccb96ccb46ccb06ccab6,
        0xcca76cca36cc9e6cc9a6cc966cc926cc8e6cc8a6cc866cc836cc7f6cc7b6cc77,
        0x6cc746cc706cc6d6cc696cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc396cc376cc346cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 196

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
        checkHeight grid (reachTick 147 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 196 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 196 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 196 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 196 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 196 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 196 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P196
