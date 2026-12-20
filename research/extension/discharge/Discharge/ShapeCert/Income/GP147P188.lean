import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffe76ff776fed76fdd76fca76fb376f9776f7776f5476f2c76f0076ed,
        0x076e9d76e6676e2b76dec76daa76d6576d1d76cd176c8276c3076bdc76b8476b,
        0x2a76acd76a6d76a0c769a776941768d87686e768017679376723766b17663e76,
        0x5c976553764db76462763e87636d762f176274761f676178760f87607875ff77,
        0x5f7575ef375e7175dee75d6b75ce775c6475be075b5b75ad775a52759ce75949,
        0x758c575840757bb75737756b37562e755aa75526754a37541f7539c753197529,
        0x67521475192751107508f7500e74f8d74f0d74e8d74e0d74d8e74d1074c9174c,
        0x1474b9674b1a74a9d74a21749a67492b748b074836747bd74743746cb7465374,
        0x5db74564744ee74477744027438d74318742a474231741be7414b740d9740687,
        0x3ff773f8673f1673ea773e3873dca73d5c73cee73c8173c1573ba973b3d73ad2,
        0x73a68739fe739957392c738c37385b737f47378d73726736c07365a735f57359,
        0x07352c734c87346573402733a07333e732dc7327b7321b731ba7315b730fb730,
        0x9d7303e72fe072f8372f2572ec972e6c72e1072db572d5a72cff72ca572c4b72,
        0xbf272b9972b4072ae872a9072a38729e17298a72934728de7288972833727de7,
        0x278a72736726e27268f7263c725e97259772545724f3724a27245172400723b0,
        0x7236072311722c17227272224721d6721887213a720ed720a0720537200771fb,
        0xb71f6f71f2471ed971e8e71e4371df971daf71d6671d1c71cd371c8b71c4271b,
        0xfa71bb271b6b71b2371adc71a9671a4f71a09719c37197e71938718f3718ae71,
        0x86a71825717e17179e7175a71717716d4716917164f7160c715ca71589715477,
        0x1506714c5714847144471403713c3713837134471304712c5712867124871209,
        0x711cb7118d7114f71112710d5710977105b7101e70fe270fa570f6970f2e70ef,
        0x270eb770e7b70e4070e0670dcb70d9170d5770d1d70ce370ca970c7070c3770b,
        0xfe70bc570b8d70b5470b1c70ae470aac70a7570a3d70a06709cf709987096270,
        0x92b708f5708bf70889708537081e707e8707b37077e7074970714706e0706ab7,
        0x0677706437060f705dc705a870575705427050f704dc704a9704777044470412,
        0x703e0703ae7037d7034b7031a702e8702b7702867025670225701f5701c47019,
        0x4701647013470105700d5700a67007670047700186ffe96ffbb6ff8c6ff5e6ff,
        0x306ff026fed46fea66fe786fe4b6fe1d6fdf06fdc36fd966fd696fd3c6fd106f,
        0xce36fcb76fc8b6fc5f6fc336fc076fbdb6fbb06fb846fb596fb2e6fb036fad86,
        0xfaad6fa836fa586fa2e6fa046f9d96f9af6f9866f95c6f9326f9096f8df6f8b6,
        0x6f88d6f8646f83b6f8126f7ea6f7c16f7996f7706f7486f7206f6f86f6d06f6a,
        0x86f6816f6596f6326f60b6f5e36f5bc6f5956f56f6f5486f5216f4fb6f4d46f4,
        0xae6f4886f4626f43c6f4166f3f06f3cb6f3a56f3806f35b6f3356f3106f2eb6f,
        0x2c66f2a26f27d6f2586f2346f20f6f1eb6f1c76f1a36f17f6f15b6f1376f1146,
        0xf0f06f0cd6f0a96f0866f0636f0406f01d6effa6efd76efb46ef926ef6f6ef4d,
        0x6ef2a6ef086eee66eec46eea26ee806ee5e6ee3d6ee1b6edfa6edd86edb76ed9,
        0x66ed756ed546ed336ed126ecf16ecd16ecb06ec906ec6f6ec4f6ec2f6ec0f6eb,
        0xee6ebcf6ebaf6eb8f6eb6f6eb506eb306eb116eaf16ead26eab36ea946ea756e,
        0xa566ea376ea186e9fa6e9db6e9bc6e99e6e9806e9616e9436e9256e9076e8e96,
        0xe8cb6e8ae6e8906e8726e8556e8376e81a6e7fd6e7df6e7c26e7a56e7886e76b,
        0x6e74e6e7326e7156e6f86e6dc6e6c06e6a36e6876e66b6e64f6e6326e6176e5f,
        0xb6e5df6e5c36e5a76e58c6e5706e5556e5396e51e6e5036e4e86e4cd6e4b26e4,
        0x976e47c6e4616e4466e42c6e4116e3f76e3dc6e3c26e3a76e38d6e3736e3596e,
        0x33f6e3256e30b6e2f16e2d86e2be6e2a46e28b6e2716e2586e23f6e2266e20c6,
        0xe1f36e1da6e1c16e1a86e18f6e1776e15e6e1456e12d6e1146e0fc6e0e46e0cb,
        0x6e0b36e09b6e0836e06b6e0536e03b6e0236e00b6dff46dfdc6dfc46dfad6df9,
        0x56df7e6df676df4f6df386df216df0a6def36dedc6dec56deaf6de986de816de,
        0x6b6de546de3e6de276de116ddfa6dde46ddce6ddb86dda26dd8c6dd766dd606d,
        0xd4a6dd356dd1f6dd096dcf46dcde6dcc96dcb36dc9e6dc896dc746dc5e6dc496,
        0xdc346dc1f6dc0b6dbf66dbe16dbcc6dbb86dba36db8e6db7a6db666db516db3d,
        0x6db296db156db006daec6dad86dac46dab06da9d6da896da756da616da4e6da3,
        0xa6da276da136da006d9ed6d9da6d9c66d9b36d9a06d98d6d97a6d9676d9546d9,
        0x426d92f6d91c6d9096d8f76d8e46d8d26d8bf6d8ad6d89b6d8896d8766d8646d,
        0x8526d8406d82e6d81c6d80a6d7f96d7e76d7d56d7c46d7b26d7a06d78f6d77e6,
        0xd76c6d75b6d74a6d7386d7276d7166d7056d6f46d6e36d6d26d6c26d6b16d6a0,
        0x6d68f6d67f6d66e6d65e6d64d6d63d6d62d6d61c6d60c6d5fc6d5ec6d5dc6d5c,
        0xc6d5bc6d5ac6d59c6d58c6d57c6d56d6d55d6d54d6d53e6d52e6d51f6d5106d5,
        0x006d4f16d4e26d4d36d4c36d4b46d4a56d4966d4886d4796d46a6d45b6d44c6d,
        0x43e6d42f6d4216d4126d4046d3f56d3e76d3d96d3ca6d3bc6d3ae6d3a06d3926,
        0xd3846d3766d3686d35a6d34c6d33f6d3316d3236d3166d3086d2fb6d2ed6d2e0,
        0x6d2d36d2c56d2b86d2ab6d29e6d2916d2846d2776d26a6d25d6d2506d2436d23,
        0x76d22a6d21d6d2116d2046d1f86d1eb6d1df6d1d36d1c66d1ba6d1ae6d1a26d1,
        0x966d18a6d17e6d1726d1666d15a6d14e6d1436d1376d12b6d1206d1146d1096d,
        0x0fd6d0f26d0e76d0db6d0d06d0c56d0ba6d0af6d0a46d0996d08e6d0836d0786,
        0xd06d6d0636d0586d04d6d0436d0386d02e6d0236d0196d00f6d0056cffa6cff0,
        0x6cfe66cfdc6cfd26cfc86cfbe6cfb46cfaa6cfa16cf976cf8d6cf836cf7a6cf7,
        0x06cf676cf5d6cf546cf4b6cf416cf386cf2f6cf266cf1d6cf146cf0b6cf026ce,
        0xf96cef06cee76cedf6ced66cecd6cec56cebc6ceb46ceab6cea36ce9b6ce926c,
        0xe8a6ce826ce7a6ce726ce6a6ce626ce5a6ce526ce4a6ce426ce3a6ce336ce2b6,
        0xce246ce1c6ce156ce0d6ce066cdfe6cdf76cdf06cde96cde26cdda6cdd36cdcc,
        0x6cdc66cdbf6cdb86cdb16cdaa6cda46cd9d6cd966cd906cd896cd836cd7d6cd7,
        0x66cd706cd6a6cd646cd5e6cd586cd516cd4c6cd466cd406cd3a6cd346cd2e6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd16cccc6ccc76ccc36ccbe6ccb96ccb56ccb16ccac6,
        0xcca86cca46cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc846cc806cc7c6cc78,
        0x6cc756cc716cc6e6cc6a6cc676cc636cc606cc5d6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc426cc406cc3d6cc3a6cc386cc356cc336cc316cc2e6cc,
        0x2c6cc2a6cc286cc266cc236cc216cc206cc1e6cc1c6cc1a6cc186cc176cc156c,
        0xc146cc126cc116cc0f6cc0e6cc0d6cc0c6cc0b6cc096cc086cc076cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76fff76ffb76ff276fe576fd476fbe76fa576f8776f6576f4076f1676ee876eb,
        0x776e8176e4876e0b76dcb76d8876d4176cf776ca976c5976c0676bb076b5776a,
        0xfb76a9d76a3c769d9769747690c768a376837767ca7675b766ea766777660376,
        0x58e765177649f76425763ab7632f762b276235761b776137760b87603775fb67,
        0x5f3475eb275e2f75dac75d2975ca575c2175b9d75b1975a9475a107598b75907,
        0x75882757fd75779756f575670755ec75568754e475461753dd7535a752d77525,
        0x5751d375151750cf7504e74fcd74f4d74ecd74e4d74dce74d4f74cd074c5274b,
        0xd574b5874adb74a5f749e374968748ed74873747f974780747077468f7461774,
        0x59f74529744b27443d743c774352742de7426a741f77418474112740a07402f7,
        0x3fbe73f4e73ede73e6f73e0173d9273d2573cb873c4b73bdf73b7373b0873a9d,
        0x73a33739c973960738f77388f73827737c073759736f37368d73627735c37355,
        0xe734fa7349773433733d17336f7330d732ac7324b731ea7318a7312b730cc730,
        0x6d7300f72fb172f5472ef772e9a72e3e72de372d8772d2c72cd272c7872c1e72,
        0xbc572b6c72b1472abc72a6472a0d729b67295f72909728b37285e72809727b47,
        0x27607270c726b87266572612725c07256e7251c724ca7247972429723d872388,
        0x72338722e97229a7224b721fd721af7216172113720c6720797202d71fe171f9,
        0x571f4971efe71eb371e6971e1e71dd471d8a71d4171cf871caf71c6671c1e71b,
        0xd671b8e71b4771b0071ab971a7271a2c719e6719a07195b71916718d17188c71,
        0x84871803717bf7177c71738716f5716b2716707162d715eb715a971568715267,
        0x14e5714a47146471423713e3713a37136471324712e5712a67126771229711ea,
        0x711ac7116e71131710f3710b6710797103c7100070fc370f8770f4b70f1070ed,
        0x470e9970e5e70e2370de870dae70d7470d3a70d0070cc670c8d70c5470c1a70b,
        0xe270ba970b7170b3870b0070ac870a9170a5970a22709eb709b47097d7094670,
        0x910708da708a47086e7083870803707ce70798707637072f706fa706c6706917,
        0x065d70629705f6705c27058f7055b70528704f5704c3704907045e7042b703f9,
        0x703c770395703647033270301702d07029f7026e7023d7020d701dc701ac7017,
        0xc7014c7011c700ed700bd7008e7005f70030700016ffd26ffa46ff756ff476ff,
        0x196feeb6febd6fe8f6fe616fe346fe066fdd96fdac6fd7f6fd536fd266fcf96f,
        0xccd6fca16fc756fc496fc1d6fbf16fbc56fb9a6fb6f6fb436fb186faed6fac36,
        0xfa986fa6d6fa436fa196f9ee6f9c46f99b6f9716f9476f91d6f8f46f8cb6f8a1,
        0x6f8786f84f6f8276f7fe6f7d56f7ad6f7846f75c6f7346f70c6f6e46f6bc6f69,
        0x56f66d6f6466f61e6f5f76f5d06f5a96f5826f55b6f5356f50e6f4e86f4c16f4,
        0x9b6f4756f44f6f4296f4036f3de6f3b86f3936f36d6f3486f3236f2fe6f2d96f,
        0x2b46f28f6f26b6f2466f2226f1fd6f1d96f1b56f1916f16d6f1496f1256f1026,
        0xf0de6f0bb6f0976f0746f0516f02e6f00b6efe86efc66efa36ef806ef5e6ef3c,
        0x6ef196eef76eed56eeb36ee916ee6f6ee4e6ee2c6ee0b6ede96edc86eda66ed8,
        0x56ed646ed436ed226ed026ece16ecc06eca06ec7f6ec5f6ec3f6ec1f6ebfe6eb,
        0xdf6ebbf6eb9f6eb7f6eb5f6eb406eb206eb016eae26eac26eaa36ea846ea656e,
        0xa466ea286ea096e9ea6e9cc6e9ad6e98f6e9716e9526e9346e9166e8f86e8da6,
        0xe8bc6e89f6e8816e8636e8466e8296e80b6e7ee6e7d16e7b46e7976e77a6e75d,
        0x6e7406e7236e7076e6ea6e6ce6e6b16e6956e6796e65d6e6416e6246e6096e5e,
        0xd6e5d16e5b56e59a6e57e6e5626e5476e52c6e5106e4f56e4da6e4bf6e4a46e4,
        0x896e46e6e4546e4396e41e6e4046e3e96e3cf6e3b56e39a6e3806e3666e34c6e,
        0x3326e3186e2fe6e2e46e2cb6e2b16e2986e27e6e2656e24b6e2326e2196e2006,
        0xe1e76e1ce6e1b56e19c6e1836e16a6e1526e1396e1216e1086e0f06e0d76e0bf,
        0x6e0a76e08f6e0776e05f6e0476e02f6e0176dfff6dfe86dfd06dfb96dfa16df8,
        0xa6df726df5b6df446df2d6df166deff6dee86ded16deba6dea36de8c6de766de,
        0x5f6de496de326de1c6de066ddef6ddd96ddc36ddad6dd976dd816dd6b6dd556d,
        0xd3f6dd2a6dd146dcfe6dce96dcd36dcbe6dca96dc936dc7e6dc696dc546dc3f6,
        0xdc2a6dc156dc006dbeb6dbd76dbc26dbad6db996db846db706db5b6db476db33,
        0x6db1f6db0a6daf66dae26dace6daba6daa76da936da7f6da6b6da586da446da3,
        0x16da1d6da0a6d9f66d9e36d9d06d9bd6d9aa6d9976d9846d9716d95e6d94b6d9,
        0x386d9256d9136d9006d8ee6d8db6d8c96d8b66d8a46d8926d87f6d86d6d85b6d,
        0x8496d8376d8256d8136d8026d7f06d7de6d7cc6d7bb6d7a96d7986d7866d7756,
        0xd7646d7526d7416d7306d71f6d70e6d6fd6d6ec6d6db6d6ca6d6b96d6a86d698,
        0x6d6876d6776d6666d6566d6456d6356d6256d6146d6046d5f46d5e46d5d46d5c,
        0x46d5b46d5a46d5946d5846d5756d5656d5556d5466d5366d5276d5176d5086d4,
        0xf96d4e96d4da6d4cb6d4bc6d4ad6d49e6d48f6d4806d4716d4626d4546d4456d,
        0x4366d4286d4196d40b6d3fc6d3ee6d3e06d3d16d3c36d3b56d3a76d3996d38b6,
        0xd37d6d36f6d3616d3536d3456d3386d32a6d31d6d30f6d3016d2f46d2e76d2d9,
        0x6d2cc6d2bf6d2b16d2a46d2976d28a6d27d6d2706d2636d2566d24a6d23d6d23,
        0x06d2246d2176d20a6d1fe6d1f26d1e56d1d96d1cc6d1c06d1b46d1a86d19c6d1,
        0x906d1846d1786d16c6d1606d1546d1496d13d6d1316d1266d11a6d10f6d1036d,
        0x0f86d0ec6d0e16d0d66d0cb6d0c06d0b46d0a96d09e6d0936d0896d07e6d0736,
        0xd0686d05d6d0536d0486d03e6d0336d0296d01e6d0146d00a6cfff6cff56cfeb,
        0x6cfe16cfd76cfcd6cfc36cfb96cfaf6cfa56cf9c6cf926cf886cf7f6cf756cf6,
        0xc6cf626cf596cf4f6cf466cf3d6cf346cf2a6cf216cf186cf0f6cf066cefd6ce,
        0xf56ceec6cee36ceda6ced26cec96cec06ceb86ceb06cea76ce9f6ce966ce8e6c,
        0xe866ce7e6ce766ce6e6ce666ce5e6ce566ce4e6ce466ce3e6ce376ce2f6ce276,
        0xce206ce186ce116ce096ce026cdfb6cdf36cdec6cde56cdde6cdd76cdd06cdc9,
        0x6cdc26cdbb6cdb46cdae6cda76cda06cd9a6cd936cd8d6cd866cd806cd7a6cd7,
        0x36cd6d6cd676cd616cd5b6cd546cd4f6cd496cd436cd3d6cd376cd316cd2c6cd,
        0x266cd206cd1b6cd156cd106cd0b6cd056cd006ccfb6ccf66ccf16cceb6cce66c,
        0xce26ccdd6ccd86ccd36ccce6ccc96ccc56ccc06ccbc6ccb76ccb36ccae6ccaa6,
        0xcca66cca26cc9d6cc996cc956cc916cc8d6cc896cc856cc826cc7e6cc7a6cc77,
        0x6cc736cc6f6cc6c6cc696cc656cc626cc5f6cc5b6cc586cc556cc526cc4f6cc4,
        0xc6cc496cc466cc446cc416cc3e6cc3c6cc396cc376cc346cc326cc2f6cc2d6cc,
        0x2b6cc296cc276cc246cc226cc216cc1f6cc1d6cc1b6cc196cc186cc166cc146c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 188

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
        checkHeight grid (reachTick 147 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 188 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 188 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 188 :=
    (Slice.join 150975
        range331_0
        range331_1)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 188 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 188 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 188 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P188
