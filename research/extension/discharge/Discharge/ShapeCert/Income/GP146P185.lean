import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fe763f9763f1763e5763d6763c4763af763967637a7635b763397631,
        0x4762ec762c076292762617622d761f7761be761827614376102760bf76079760,
        0x3175fe775f9a75f4b75efb75ea875e5375dfd75da475d4b75cef75c9275c3375,
        0xbd375b7175b0e75aaa75a44759de759767590d758a375838757cd75760756f37,
        0x568575616755a775537754c675455753e375371752ff7528c75219751a575132,
        0x750bd7504974fd574f6074eec74e7774e0274d8d74d1874ca374c2e74bba74b4,
        0x574ad074a5b749e774972748fe7488a74816747a27472f746bb74648745d5745,
        0x63744f07447e7440c7439b7432a742b974248741d874168740f8740887401973,
        0xfab73f3c73ece73e6173df373d8773d1a73cae73c4273bd773b6c73b0173a977,
        0x3a2d739c37395a738f17388973821737ba73752736ec736857361f735ba73555,
        0x734f07348b73427733c473361732fe7329b73239731d87317773116730b57305,
        0x572ff672f9672f3772ed972e7b72e1d72dc072d6372d0672caa72c4e72bf372b,
        0x9872b3d72ae272a8872a2f729d67297d72924728cc728747281d727c67276f72,
        0x719726c37266d72618725c37256e7251a724c6724727241f723cc72379723277,
        0x22d57228372232721e17219072140720f0720a0720517200271fb371f6571f17,
        0x71ec971e7b71e2e71de171d9571d4871cfc71cb171c6571c1a71bcf71b8571b3,
        0xb71af171aa771a5e71a14719cc719837193b718f3718ab718647181c717d5717,
        0x8f7174871702716bc7167771632715ec715a8715637151f714db714977145371,
        0x410713cd7138a7134871305712c37128171240711fe711bd7117c7113c710fb7,
        0x10bb7107b7103b70ffc70fbd70f7d70f3f70f0070ec270e8370e4570e0870dca,
        0x70d8d70d5070d1370cd670c9a70c5e70c2270be670baa70b6f70b3370af870ab,
        0xe70a8370a4970a0e709d47099b7096170927708ee708b57087c708447080b707,
        0xd37079b707637072b706f4706bc706857064e70617705e1705aa705747053e70,
        0x508704d27049d7046770432703fd703c8703937035f7032b702f6702c27028e7,
        0x025b70227701f4701c17018e7015b70128700f6700c3700917005f7002d6fffb,
        0x6ffca6ff986ff676ff366ff056fed46fea36fe736fe426fe126fde26fdb26fd8,
        0x26fd526fd236fcf46fcc46fc956fc666fc386fc096fbda6fbac6fb7e6fb506fb,
        0x226faf46fac66fa996fa6b6fa3e6fa116f9e46f9b76f98b6f95e6f9326f9056f,
        0x8d96f8ad6f8816f8556f82a6f7fe6f7d36f7a76f77c6f7516f7266f6fc6f6d16,
        0xf6a66f67c6f6526f6286f5fe6f5d46f5aa6f5806f5576f52d6f5046f4db6f4b2,
        0x6f4896f4606f4376f40f6f3e66f3be6f3956f36d6f3456f31d6f2f66f2ce6f2a,
        0x66f27f6f2586f2306f2096f1e26f1bb6f1956f16e6f1476f1216f0fa6f0d46f0,
        0xae6f0886f0626f03c6f0176eff16efcc6efa66ef816ef5c6ef376ef126eeed6e,
        0xec86eea36ee7f6ee5a6ee366ee126eded6edc96eda56ed816ed5e6ed3a6ed166,
        0xecf36ecd06ecac6ec896ec666ec436ec206ebfd6ebdb6ebb86eb966eb736eb51,
        0x6eb2f6eb0c6eaea6eac86eaa76ea856ea636ea426ea206e9ff6e9dd6e9bc6e99,
        0xb6e97a6e9596e9386e9176e8f76e8d66e8b66e8956e8756e8556e8346e8146e7,
        0xf46e7d56e7b56e7956e7756e7566e7366e7176e6f86e6d86e6b96e69a6e67b6e,
        0x65c6e63e6e61f6e6006e5e26e5c36e5a56e5876e5686e54a6e52c6e50e6e4f06,
        0xe4d26e4b56e4976e4796e45c6e43f6e4216e4046e3e76e3ca6e3ad6e3906e373,
        0x6e3566e3396e31d6e3006e2e46e2c76e2ab6e28f6e2726e2566e23a6e21e6e20,
        0x26e1e76e1cb6e1af6e1946e1786e15d6e1416e1266e10b6e0f06e0d56e0ba6e0,
        0x9f6e0846e0696e04e6e0346e0196dfff6dfe46dfca6dfaf6df956df7b6df616d,
        0xf476df2d6df136def96dee06dec66deac6de936de7a6de606de476de2e6de146,
        0xddfb6dde26ddc96ddb06dd986dd7f6dd666dd4d6dd356dd1c6dd046dcec6dcd3,
        0x6dcbb6dca36dc8b6dc736dc5b6dc436dc2b6dc136dbfc6dbe46dbcc6dbb56db9,
        0xd6db866db6f6db576db406db296db126dafb6dae46dacd6dab66daa06da896da,
        0x726da5c6da456da2f6da196da026d9ec6d9d66d9c06d9aa6d9946d97e6d9686d,
        0x9526d93c6d9276d9116d8fb6d8e66d8d06d8bb6d8a66d8906d87b6d8666d8516,
        0xd83c6d8276d8126d7fd6d7e86d7d46d7bf6d7aa6d7966d7816d76d6d7596d744,
        0x6d7306d71c6d7086d6f46d6df6d6cc6d6b86d6a46d6906d67c6d6696d6556d64,
        0x16d62e6d61a6d6076d5f46d5e06d5cd6d5ba6d5a76d5946d5816d56e6d55b6d5,
        0x486d5356d5236d5106d4fd6d4eb6d4d86d4c66d4b46d4a16d48f6d47d6d46b6d,
        0x4596d4476d4356d4236d4116d3ff6d3ed6d3db6d3ca6d3b86d3a76d3956d3846,
        0xd3726d3616d3506d33e6d32d6d31c6d30b6d2fa6d2e96d2d86d2c76d2b76d2a6,
        0x6d2956d2856d2746d2646d2536d2436d2326d2226d2126d2016d1f16d1e16d1d,
        0x16d1c16d1b16d1a16d1926d1826d1726d1626d1536d1436d1346d1246d1156d1,
        0x056d0f66d0e76d0d86d0c86d0b96d0aa6d09b6d08c6d07e6d06f6d0606d0516d,
        0x0426d0346d0256d0176d0086cffa6cfeb6cfdd6cfcf6cfc16cfb26cfa46cf966,
        0xcf886cf7a6cf6c6cf5e6cf516cf436cf356cf286cf1a6cf0c6ceff6cef16cee4,
        0x6ced76cec96cebc6ceaf6cea26ce956ce886ce7b6ce6e6ce616ce546ce476ce3,
        0xa6ce2e6ce216ce146ce086cdfb6cdef6cde36cdd66cdca6cdbe6cdb16cda56cd,
        0x996cd8d6cd816cd756cd696cd5d6cd526cd466cd3a6cd2f6cd236cd176cd0c6c,
        0xd016ccf56ccea6ccde6ccd36ccc86ccbd6ccb26cca76cc9c6cc916cc866cc7b6,
        0xcc706cc666cc5b6cc506cc466cc3b6cc316cc266cc1c6cc116cc076cbfd6cbf3,
        0x6cbe86cbde6cbd46cbca6cbc06cbb66cbad6cba36cb996cb8f6cb866cb7c6cb7,
        0x36cb696cb606cb566cb4d6cb446cb3a6cb316cb286cb1f6cb166cb0d6cb046ca,
        0xfb6caf26cae96cae16cad86cacf6cac76cabe6cab56caad6caa56ca9c6ca946c,
        0xa8c6ca846ca7b6ca736ca6b6ca636ca5b6ca536ca4b6ca446ca3c6ca346ca2d6,
        0xca256ca1d6ca166ca0e6ca076ca006c9f86c9f16c9ea6c9e36c9dc6c9d56c9ce,
        0x6c9c76c9c06c9b96c9b26c9ab6c9a56c99e6c9986c9916c98a6c9846c97e6c97,
        0x76c9716c96b6c9656c95e6c9586c9526c94c6c9466c9416c93b6c9356c92f6c9,
        0x2a6c9246c91e6c9196c9136c90e6c9096c9036c8fe6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cc6c8c86c8c36c8be6c8ba6c8b56c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8726c86e6c86b6c8676c8646c8606c85d6c85a6c8576c8546c8516c84,
        0xe6c84b6c8486c8456c8426c8406c83d6c83a6c8386c8356c8336c8316c82e6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c80f6c80e6c80d6c80c6c80b6c80a6c8086c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763ff763fc763f5763eb763de763cd763b9763a2763887636b7634a763267630,
        0x0762d6762a97627a7624776212761da761a07616276123760e17609c76055760,
        0x0c75fc075f7375f2375ed175e7d75e2875dd175d7775d1d75cc075c6275c0375,
        0xba275b3f75adc75a7775a11759aa75941758d87586e758027579675729756bc7,
        0x564d755de7556e754fe7548d7541c753aa75338752c575252751df7516b750f7,
        0x750837500f74f9a74f2674eb174e3c74dc774d5374cde74c6974bf474b7f74b0,
        0xa74a9574a21749ac74938748c474850747dc74768746f5746827460f7459c745,
        0x29744b774445743d374362742f174280742107419f74130740c07405173fe273,
        0xf7373f0573e9773e2a73dbd73d5073ce473c7873c0c73ba173b3673acc73a627,
        0x39f87398f73926738bd73855737ed737867371f736b873652735ec7358773522,
        0x734be73459733f6733927332f732cd7326a73208731a773146730e5730857302,
        0x572fc672f6772f0872eaa72e4c72dee72d9172d3472cd872c7c72c2072bc572b,
        0x6a72b0f72ab572a5c72a02729a972950728f8728a072848727f17279a7274472,
        0x6ed7269872642725ed7259872544724f07249c72448723f5723a272350722fe7,
        0x22ac7225b7220a721b97216872118720c8720797202971fdb71f8c71f3e71ef0,
        0x71ea271e5571e0871dbb71d6f71d2271cd771c8b71c4071bf571baa71b6071b1,
        0x671acc71a8271a39719f0719a77195f71917718cf7188771840717f9717b2717,
        0x6c71725716df7169a716547160f715ca7158571541714fd714b9714757143271,
        0x3ee713ac7136971326712e4712a2712607121f711de7119d7115c7111b710db7,
        0x109b7105b7101c70fdc70f9d70f5e70f1f70ee170ea270e6470e2770de970dac,
        0x70d6e70d3170cf570cb870c7c70c3f70c0470bc870b8c70b5170b1670adb70aa,
        0x070a6670a2b709f1709b77097e709447090b708d2708997086070827707ef707,
        0xb77077f707477070f706d8706a17066a70633705fc705c57058f705597052370,
        0x4ed704b7704827044d70418703e3703ae703797034570310702dc702a8702757,
        0x02417020e701da701a770174701417010f700dc700aa7007870046700146ffe2,
        0x6ffb16ff7f6ff4e6ff1d6feec6febb6fe8b6fe5a6fe2a6fdfa6fdca6fd9a6fd6,
        0xa6fd3b6fd0b6fcdc6fcad6fc7e6fc4f6fc206fbf26fbc36fb956fb676fb396fb,
        0x0b6fadd6fab06fa826fa556fa286f9fb6f9ce6f9a16f9746f9486f91b6f8ef6f,
        0x8c36f8976f86b6f83f6f8146f7e86f7bd6f7926f7676f73c6f7116f6e66f6bc6,
        0xf6916f6676f63d6f6136f5e96f5bf6f5956f56b6f5426f5196f4ef6f4c66f49d,
        0x6f4746f44b6f4236f3fa6f3d26f3aa6f3816f3596f3316f3096f2e26f2ba6f29,
        0x36f26b6f2446f21d6f1f66f1cf6f1a86f1816f15b6f1346f10e6f0e76f0c16f0,
        0x9b6f0756f04f6f0296f0046efde6efb96ef936ef6e6ef496ef246eeff6eeda6e,
        0xeb66ee916ee6c6ee486ee246edff6eddb6edb76ed936ed706ed4c6ed286ed056,
        0xece16ecbe6ec9b6ec786ec556ec326ec0f6ebec6ebc96eba76eb846eb626eb40,
        0x6eb1e6eafb6ead96eab86ea966ea746ea526ea316ea0f6e9ee6e9cd6e9ac6e98,
        0xa6e96a6e9496e9286e9076e8e66e8c66e8a56e8856e8656e8456e8246e8046e7,
        0xe46e7c56e7a56e7856e7666e7466e7276e7076e6e86e6c96e6aa6e68b6e66c6e,
        0x64d6e62e6e6106e5f16e5d26e5b46e5966e5776e5596e53b6e51d6e4ff6e4e16,
        0xe4c46e4a66e4886e46b6e44d6e4306e4136e3f56e3d86e3bb6e39e6e3816e364,
        0x6e3486e32b6e30e6e2f26e2d56e2b96e29d6e2806e2646e2486e22c6e2106e1f,
        0x46e1d96e1bd6e1a16e1866e16a6e14f6e1346e1186e0fd6e0e26e0c76e0ac6e0,
        0x916e0766e05c6e0416e0266e00c6dff16dfd76dfbd6dfa26df886df6e6df546d,
        0xf3a6df206df066deed6ded36deb96dea06de866de6d6de536de3a6de216de086,
        0xddef6ddd66ddbd6dda46dd8b6dd726dd5a6dd416dd296dd106dcf86dcdf6dcc7,
        0x6dcaf6dc976dc7f6dc676dc4f6dc376dc1f6dc076dbf06dbd86dbc16dba96db9,
        0x26db7a6db636db4c6db356db1e6db076daf06dad96dac26daab6da946da7e6da,
        0x676da516da3a6da246da0d6d9f76d9e16d9cb6d9b56d99f6d9896d9736d95d6d,
        0x9476d9316d91c6d9066d8f16d8db6d8c66d8b06d89b6d8866d8716d85b6d8466,
        0xd8316d81c6d8086d7f36d7de6d7c96d7b56d7a06d78c6d7776d7636d74e6d73a,
        0x6d7266d7126d6fe6d6e96d6d56d6c26d6ae6d69a6d6866d6726d65f6d64b6d63,
        0x86d6246d6116d5fd6d5ea6d5d76d5c46d5b06d59d6d58a6d5776d5646d5526d5,
        0x3f6d52c6d5196d5076d4f46d4e26d4cf6d4bd6d4aa6d4986d4866d4746d4626d,
        0x4506d43e6d42c6d41a6d4086d3f66d3e46d3d36d3c16d3af6d39e6d38c6d37b6,
        0xd36a6d3586d3476d3366d3256d3146d3036d2f26d2e16d2d06d2bf6d2ae6d29e,
        0x6d28d6d27c6d26c6d25b6d24b6d23a6d22a6d21a6d20a6d1f96d1e96d1d96d1c,
        0x96d1b96d1a96d1996d18a6d17a6d16a6d15b6d14b6d13b6d12c6d11c6d10d6d0,
        0xfe6d0ee6d0df6d0d06d0c16d0b26d0a36d0946d0856d0766d0676d0596d04a6d,
        0x03b6d02d6d01e6d00f6d0016cff36cfe46cfd66cfc86cfba6cfab6cf9d6cf8f6,
        0xcf816cf736cf656cf586cf4a6cf3c6cf2e6cf216cf136cf066cef86ceeb6cedd,
        0x6ced06cec36ceb56cea86ce9b6ce8e6ce816ce746ce676ce5a6ce4d6ce416ce3,
        0x46ce276ce1b6ce0e6ce026cdf56cde96cddc6cdd06cdc46cdb86cdab6cd9f6cd,
        0x936cd876cd7b6cd6f6cd636cd586cd4c6cd406cd346cd296cd1d6cd126cd066c,
        0xcfb6ccef6cce46ccd96ccce6ccc26ccb76ccac6cca16cc966cc8b6cc816cc766,
        0xcc6b6cc606cc566cc4b6cc406cc366cc2b6cc216cc176cc0c6cc026cbf86cbee,
        0x6cbe36cbd96cbcf6cbc56cbbb6cbb26cba86cb9e6cb946cb8b6cb816cb776cb6,
        0xe6cb646cb5b6cb526cb486cb3f6cb366cb2d6cb236cb1a6cb116cb086caff6ca,
        0xf76caee6cae56cadc6cad36cacb6cac26caba6cab16caa96caa06ca986ca906c,
        0xa886ca7f6ca776ca6f6ca676ca5f6ca576ca4f6ca486ca406ca386ca306ca296,
        0xca216ca1a6ca126ca0b6ca036c9fc6c9f56c9ee6c9e66c9df6c9d86c9d16c9ca,
        0x6c9c36c9bc6c9b66c9af6c9a86c9a16c99b6c9946c98e6c9876c9816c97a6c97,
        0x46c96e6c9686c9626c95b6c9556c94f6c9496c9446c93e6c9386c9326c92c6c9,
        0x276c9216c91c6c9166c9116c90b6c9066c9016c8fb6c8f66c8f16c8ec6c8e76c,
        0x8e26c8dd6c8d86c8d36c8cf6c8ca6c8c56c8c16c8bc6c8b86c8b36c8af6c8ab6,
        0xc8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87b6c877,
        0x6c8736c8706c86c6c8696c8656c8626c85f6c85c6c8586c8556c8526c84f6c84,
        0xc6c8496c8476c8446c8416c83e6c83c6c8396c8376c8346c8326c82f6c82d6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c8196c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 185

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
        checkHeight grid (reachTick 146 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 185 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 185 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 185 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P185
