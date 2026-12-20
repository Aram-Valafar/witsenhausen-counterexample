import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fb787ec787d4787b2787867875278713786cd7867d78625785c57855,
        0xe784ef78478783fa78377782ec7825d781c87812d7808e77feb77f4377e9777d,
        0xe877d3577c8077bc877b0d77a5077992778d17780f7774d77688775c3774fd77,
        0x4367736f772a8771e0771187705176f8976ec276dfb76d3476c6e76ba876ae37,
        0x6a1f7695b76899767d7767167665676596764d87641b7635f762a3761e976130,
        0x7607875fc175f0b75e5775da375cf175c4075b9075ae175a3375986758db7583,
        0x175787756e07563975593754ee7544b753a87530775267751c87512a7508d74f,
        0xf174f5774ebd74e2474d8d74cf674c6174bcc74b3974aa674a1574984748f574,
        0x866747d97474c746c074635745ac745237449b744137438d7430874283741ff7,
        0x417d740fb7407973ff973f7a73efb73e7d73e0073d8373d0873c8d73c1373b9a,
        0x73b2173aa973a32739bc73946738d17385d737ea73777737047369373622735b,
        0x273542734d373465733f87338b7331e732b273247731dd7317373109730a1730,
        0x3872fd172f6a72f0372e9d72e3872dd372d6f72d0b72ca872c4572be372b8172,
        0xb2072ac072a5f72a00729a172942728e47288672829727cc7277072714726b97,
        0x265e72603725a972550724f77249e72446723ee7239772340722e9722937223d,
        0x721e8721937213f720ea720977204371ff071f9e71f4c71efa71ea971e5771e0,
        0x771db771d6771d1771cc871c7971c2a71bdc71b8e71b4171af471aa771a5a71a,
        0x0e719c2719777192c718e1718967184c71802717b97177071727716de7169671,
        0x64e71606715be7157771530714ea714a47145e71418713d37138e71349713047,
        0x12c07127c71238711f5711b17116e7112c710e9710a7710657102470fe270fa1,
        0x70f6070f2070edf70e9f70e5f70e2070de070da170d6270d2470ce570ca770c6,
        0x970c2b70bee70bb070b7370b3670afa70abd70a8170a4570a0a709ce70993709,
        0x587091d708e2708a87086e70834707fa707c0707877074e70715706dc706a370,
        0x66b70633705fb705c37058b705547051d704e6704af70478704427040c703d67,
        0x03a07036a70334702ff702ca70295702607022b701f7701c37018f7015b70127,
        0x700f3700c07008d7005a700276fff46ffc26ff8f6ff5d6ff2b6fef96fec76fe9,
        0x66fe646fe336fe026fdd16fda06fd706fd3f6fd0f6fcdf6fcaf6fc7f6fc4f6fc,
        0x206fbf06fbc16fb926fb636fb346fb056fad76faa96fa7a6fa4c6fa1e6f9f16f,
        0x9c36f9956f9686f93b6f90e6f8e16f8b46f8876f85b6f82e6f8026f7d66f7aa6,
        0xf77e6f7536f7276f6fc6f6d06f6a56f67a6f64f6f6246f5fa6f5cf6f5a56f57a,
        0x6f5506f5266f4fc6f4d36f4a96f47f6f4566f42d6f4046f3db6f3b26f3896f36,
        0x06f3386f30f6f2e76f2bf6f2976f26f6f2476f21f6f1f86f1d06f1a96f1816f1,
        0x5a6f1336f10c6f0e66f0bf6f0986f0726f04b6f0256efff6efd96efb36ef8d6e,
        0xf686ef426ef1c6eef76eed26eead6ee886ee636ee3e6ee196edf46edd06edab6,
        0xed876ed636ed3f6ed1b6ecf76ecd36ecaf6ec8c6ec686ec456ec216ebfe6ebdb,
        0x6ebb86eb956eb726eb506eb2d6eb0b6eae86eac66eaa46ea816ea5f6ea3d6ea1,
        0xb6e9fa6e9d86e9b66e9956e9746e9526e9316e9106e8ef6e8ce6e8ad6e88c6e8,
        0x6c6e84b6e82b6e80a6e7ea6e7ca6e7aa6e78a6e76a6e74a6e72a6e70a6e6eb6e,
        0x6cb6e6ac6e68d6e66d6e64e6e62f6e6106e5f16e5d26e5b46e5956e5766e5586,
        0xe53a6e51b6e4fd6e4df6e4c16e4a36e4856e4676e4496e42c6e40e6e3f16e3d3,
        0x6e3b66e3996e37b6e35e6e3416e3246e3076e2eb6e2ce6e2b16e2956e2786e25,
        0xc6e2406e2236e2076e1eb6e1cf6e1b36e1976e17c6e1606e1446e1296e10d6e0,
        0xf26e0d66e0bb6e0a06e0856e06a6e04f6e0346e0196dffe6dfe46dfc96dfaf6d,
        0xf946df7a6df606df456df2b6df116def76dedd6dec36deaa6de906de766de5d6,
        0xde436de2a6de106ddf76ddde6ddc46ddab6dd926dd796dd616dd486dd2f6dd16,
        0x6dcfe6dce56dccd6dcb46dc9c6dc846dc6b6dc536dc3b6dc236dc0b6dbf36dbd,
        0xb6dbc46dbac6db946db7d6db656db4e6db376db1f6db086daf16dada6dac36da,
        0xac6da956da7e6da676da516da3a6da236da0d6d9f66d9e06d9ca6d9b36d99d6d,
        0x9876d9716d95b6d9456d92f6d9196d9046d8ee6d8d86d8c36d8ad6d8986d8826,
        0xd86d6d8586d8436d82d6d8186d8036d7ee6d7d96d7c56d7b06d79b6d7866d772,
        0x6d75d6d7496d7346d7206d70c6d6f76d6e36d6cf6d6bb6d6a76d6936d67f6d66,
        0xb6d6586d6446d6306d61d6d6096d5f66d5e26d5cf6d5bc6d5a86d5956d5826d5,
        0x6f6d55c6d5496d5366d5236d5106d4fe6d4eb6d4d86d4c66d4b36d4a16d48f6d,
        0x47c6d46a6d4586d4466d4336d4216d40f6d3fd6d3ec6d3da6d3c86d3b66d3a56,
        0xd3936d3816d3706d35e6d34d6d33c6d32a6d3196d3086d2f76d2e66d2d56d2c4,
        0x6d2b36d2a26d2916d2816d2706d25f6d24f6d23e6d22e6d21e6d20d6d1fd6d1e,
        0xd6d1dc6d1cc6d1bc6d1ac6d19c6d18c6d17c6d16d6d15d6d14d6d13e6d12e6d1,
        0x1e6d10f6d0ff6d0f06d0e16d0d16d0c26d0b36d0a46d0956d0866d0776d0686d,
        0x0596d04a6d03c6d02d6d01e6d0106d0016cff36cfe46cfd66cfc76cfb96cfab6,
        0xcf9d6cf8f6cf806cf726cf646cf576cf496cf3b6cf2d6cf1f6cf126cf046cef7,
        0x6cee96cedc6cece6cec16ceb46cea66ce996ce8c6ce7f6ce726ce656ce586ce4,
        0xb6ce3e6ce316ce256ce186ce0b6cdff6cdf26cde66cdd96cdcd6cdc16cdb46cd,
        0xa86cd9c6cd906cd846cd786cd6c6cd606cd546cd486cd3c6cd316cd256cd196c,
        0xd0e6cd026ccf76cceb6cce06ccd56ccc96ccbe6ccb36cca86cc9d6cc926cc876,
        0xcc7c6cc716cc666cc5b6cc516cc466cc3b6cc316cc266cc1c6cc126cc076cbfd,
        0x6cbf36cbe86cbde6cbd46cbca6cbc06cbb66cbac6cba26cb996cb8f6cb856cb7,
        0xb6cb726cb686cb5f6cb556cb4c6cb436cb396cb306cb276cb1e6cb156cb0c6cb,
        0x036cafa6caf16cae86cadf6cad66cace6cac56cabc6cab46caab6caa36ca9b6c,
        0xa926ca8a6ca826ca7a6ca716ca696ca616ca596ca516ca496ca426ca3a6ca326,
        0xca2a6ca236ca1b6ca146ca0c6ca056c9fd6c9f66c9ef6c9e86c9e06c9d96c9d2,
        0x6c9cb6c9c46c9bd6c9b66c9b06c9a96c9a26c99c6c9956c98e6c9886c9816c97,
        0xb6c9756c96e6c9686c9626c95c6c9566c9506c94a6c9446c93e6c9386c9326c9,
        0x2d6c9276c9216c91c6c9166c9116c90b6c9066c9016c8fb6c8f66c8f16c8ec6c,
        0x8e76c8e26c8dd6c8d86c8d36c8ce6c8ca6c8c56c8c06c8bc6c8b76c8b36c8ae6,
        0xc8aa6c8a66c8a16c89d6c8996c8956c8916c88d6c8896c8856c8816c87e6c87a,
        0x6c8766c8736c86f6c86c6c8686c8656c8616c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8406c83e6c83b6c8386c8366c8346c8316c82f6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fe787f4787e0787c37879c7876c78732786f0786a578651785f5785917852,
        0x6784b378439783b878331782a4782127817a780dd7803c77f9677eec77e3f77d,
        0x8e77cda77c2377b6a77aae779f07793177870777ad776ea776257755f7749977,
        0x3d27730b772437717b770b476fec76f2576e5e76d9776cd076c0b76b4576a817,
        0x69bd768fa7683776776766b5765f57653776479763bc76301762467618c760d4,
        0x7601c75f6675eb175dfd75d4a75c9875be775b3875a8a759dc7593075885757d,
        0xc757337568c755e5755407549c753f975357752b77521775179750db7503f74f,
        0xa474f0974e7074dd874d4174cab74c1674b8274aef74a5d749cc7493c748ad74,
        0x81f74792747067467b745f074567744de74457743d07434a742c574241741be7,
        0x413b740ba7403973fb973f3a73ebc73e3e73dc173d4573cca73c5073bd673b5d,
        0x73ae573a6e739f7739817390c7389773823737b07373d736cc7365a735ea7357,
        0xa7350b7349c7342e733c173354732e87327d73212731a87313e730d57306c730,
        0x0572f9d72f3672ed072e6b72e0572da172d3d72cd972c7672c1472bb272b5172,
        0xaf072a8f72a2f729d07297172913728b572857727fa7279e72742726e67268b7,
        0x2631725d67257d72523724ca724727241a723c27236b72314722be7226872213,
        0x721bd7216972114720c17206d7201a71fc771f7571f2371ed171e8071e2f71dd,
        0xf71d8e71d3f71cef71ca071c5171c0371bb571b6771b1a71acd71a8171a34719,
        0xe87199d7195171906718bc7187171827717de717947174b71702716ba7167271,
        0x62a715e27159b715547150d714c7714817143b713f5713b07136b71326712e27,
        0x129e7125a71216711d3711907114d7110a710c871086710447100370fc270f81,
        0x70f4070eff70ebf70e7f70e3f70e0070dc170d8270d4370d0470cc670c8870c4,
        0xa70c0c70bcf70b9270b5570b1870adc70a9f70a6370a28709ec709b170975709,
        0x3a70900708c57088b7085170817707dd707a47076a70731706f8706c07068770,
        0x64f70617705df705a7705707053870501704ca704947045d70427703f1703bb7,
        0x03857034f7031a702e4702af7027a7024670211701dd701a970175701417010d,
        0x700da700a670073700407000d6ffdb6ffa86ff766ff446ff126fee06feae6fe7,
        0xd6fe4c6fe1a6fde96fdb86fd886fd576fd276fcf76fcc76fc976fc676fc376fc,
        0x086fbd86fba96fb7a6fb4b6fb1d6faee6fac06fa916fa636fa356fa076f9da6f,
        0x9ac6f97f6f9516f9246f8f76f8ca6f89e6f8716f8456f8186f7ec6f7c06f7946,
        0xf7686f73d6f7116f6e66f6bb6f6906f6656f63a6f60f6f5e46f5ba6f5906f565,
        0x6f53b6f5116f4e86f4be6f4946f46b6f4416f4186f3ef6f3c66f39d6f3756f34,
        0xc6f3236f2fb6f2d36f2ab6f2836f25b6f2336f20b6f1e46f1bc6f1956f16e6f1,
        0x476f1206f0f96f0d26f0ac6f0856f05f6f0386f0126efec6efc66efa06ef7a6e,
        0xf556ef2f6ef0a6eee46eebf6ee9a6ee756ee506ee2b6ee076ede26edbe6ed996,
        0xed756ed516ed2d6ed096ece56ecc16ec9e6ec7a6ec566ec336ec106ebed6ebca,
        0x6eba76eb846eb616eb3e6eb1c6eaf96ead76eab56ea926ea706ea4e6ea2c6ea0,
        0xb6e9e96e9c76e9a66e9846e9636e9426e9216e8ff6e8de6e8be6e89d6e87c6e8,
        0x5b6e83b6e81b6e7fa6e7da6e7ba6e79a6e77a6e75a6e73a6e71a6e6fb6e6db6e,
        0x6bc6e69c6e67d6e65e6e63f6e6206e6016e5e26e5c36e5a46e5866e5676e5496,
        0xe52a6e50c6e4ee6e4d06e4b26e4946e4766e4586e43a6e41d6e3ff6e3e26e3c4,
        0x6e3a76e38a6e36d6e3506e3336e3166e2f96e2dc6e2c06e2a36e2866e26a6e24,
        0xe6e2316e2156e1f96e1dd6e1c16e1a56e1896e16e6e1526e1366e11b6e0ff6e0,
        0xe46e0c96e0ae6e0926e0776e05c6e0416e0276e00c6dff16dfd76dfbc6dfa16d,
        0xf876df6d6df526df386df1e6df046deea6ded06deb66de9d6de836de696de506,
        0xde366de1d6de046ddea6ddd16ddb86dd9f6dd866dd6d6dd546dd3b6dd236dd0a,
        0x6dcf16dcd96dcc06dca86dc906dc776dc5f6dc476dc2f6dc176dbff6dbe76dbd,
        0x06dbb86dba06db896db716db5a6db426db2b6db146dafd6dae56dace6dab76da,
        0xa06da8a6da736da5c6da456da2f6da186da026d9eb6d9d56d9bf6d9a86d9926d,
        0x97c6d9666d9506d93a6d9246d90f6d8f96d8e36d8ce6d8b86d8a26d88d6d8786,
        0xd8626d84d6d8386d8236d80e6d7f96d7e46d7cf6d7ba6d7a56d7916d77c6d768,
        0x6d7536d73f6d72a6d7166d7026d6ed6d6d96d6c56d6b16d69d6d6896d6756d66,
        0x26d64e6d63a6d6276d6136d5ff6d5ec6d5d96d5c56d5b26d59f6d58c6d5786d5,
        0x656d5526d5406d52d6d51a6d5076d4f46d4e26d4cf6d4bd6d4aa6d4986d4856d,
        0x4736d4616d44f6d43c6d42a6d4186d4066d3f46d3e36d3d16d3bf6d3ad6d39c6,
        0xd38a6d3796d3676d3566d3446d3336d3226d3116d3006d2ee6d2dd6d2cc6d2bc,
        0x6d2ab6d29a6d2896d2786d2686d2576d2476d2366d2266d2156d2056d1f56d1e,
        0x56d1d46d1c46d1b46d1a46d1946d1846d1756d1656d1556d1456d1366d1266d1,
        0x176d1076d0f86d0e86d0d96d0ca6d0bb6d0ab6d09c6d08d6d07e6d06f6d0616d,
        0x0526d0436d0346d0266d0176d0086cffa6cfeb6cfdd6cfcf6cfc06cfb26cfa46,
        0xcf966cf886cf796cf6b6cf5e6cf506cf426cf346cf266cf196cf0b6cefd6cef0,
        0x6cee26ced56cec86ceba6cead6cea06ce936ce856ce786ce6b6ce5e6ce516ce4,
        0x56ce386ce2b6ce1e6ce126ce056cdf86cdec6cddf6cdd36cdc76cdba6cdae6cd,
        0xa26cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd366cd2b6cd1f6cd136c,
        0xd086ccfc6ccf16cce66ccda6cccf6ccc46ccb96ccad6cca26cc976cc8c6cc816,
        0xcc766cc6c6cc616cc566cc4b6cc416cc366cc2c6cc216cc176cc0c6cc026cbf8,
        0x6cbee6cbe36cbd96cbcf6cbc56cbbb6cbb16cba76cb9e6cb946cb8a6cb806cb7,
        0x76cb6d6cb646cb5a6cb516cb476cb3e6cb356cb2b6cb226cb196cb106cb076ca,
        0xfe6caf56caec6cae46cadb6cad26cac96cac16cab86cab06caa76ca9f6ca966c,
        0xa8e6ca866ca7e6ca756ca6d6ca656ca5d6ca556ca4d6ca466ca3e6ca366ca2e6,
        0xca276ca1f6ca176ca106ca096ca016c9fa6c9f26c9eb6c9e46c9dd6c9d66c9cf,
        0x6c9c86c9c16c9ba6c9b36c9ac6c9a66c99f6c9986c9926c98b6c9856c97e6c97,
        0x86c9726c96b6c9656c95f6c9596c9536c94d6c9476c9416c93b6c9356c92f6c9,
        0x2a6c9246c91e6c9196c9136c90e6c9096c9036c8fe6c8f96c8f46c8ee6c8e96c,
        0x8e46c8df6c8da6c8d66c8d16c8cc6c8c76c8c36c8be6c8ba6c8b56c8b16c8ac6,
        0xc8a86c8a46c89f6c89b6c8976c8936c88f6c88b6c8876c8836c87f6c87c6c878,
        0x6c8746c8716c86d6c86a6c8666c8636c8606c85d6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 194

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
        checkHeight grid (reachTick 146 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 194 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 194 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 194 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 194 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 194 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 194 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P194
