import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fe767f9767f1767e5767d5767c3767ad767947677876758767357670,
        0xf766e7766bb7668b7665a76625765ee765b37657676537764f5764b076469764,
        0x20763d47638776337762e5762917623b761e3761897612e760d1760727601275,
        0xfb175f4e75eea75e8475e1d75db575d4c75ce275c7775c0b75b9e75b3075ac17,
        0x5a52759e275972759007588f7581d757aa75737756c37564f755db75566754f2,
        0x7547d75408753927531d752a775231751bc75146750d07505a74fe574f6f74ef,
        0x974e8474e0f74d9974d2474caf74c3a74bc674b5174add74a69749f674982749,
        0x0f7489c74829747b774745746d374662745f174580745107449f74430743c074,
        0x351742e27427474206741987412b740be7405273fe673f7a73f0f73ea473e397,
        0x3dcf73d6673cfc73c9373c2b73bc373b5b73af473a8d73a26739c07395a738f5,
        0x738907382c737c873764737017369e7363b735d97357873516734b573455733f,
        0x57339573336732d7732787321a731bc7315f73102730a67304972fed72f9272f,
        0x3772edc72e8272e2872dce72d7572d1c72cc472c6c72c1472bbd72b6672b0f72,
        0xab972a6372a0d729b8729637290e728ba7286672813727c07276d7271a726c87,
        0x267672625725d47258372532724e27249272443723f3723a47235672308722ba,
        0x7226c7221f721d17218572138720ec720a0720557200971fbe71f7471f2971ed,
        0xf71e9571e4c71e0371dba71d7171d2971ce171c9971c5171c0a71bc371b7c71b,
        0x3671aef71aa971a6471a1e719d971994719507190b718c77188371840717fc71,
        0x7b97177671734716f1716af7166d7162b715ea715a97156871527714e7714a67,
        0x146671427713e7713a8713697132a712eb712ad7126f71231711f3711b571178,
        0x7113b710fe710c171085710487100c70fd070f9570f5970f1e70ee370ea870e6,
        0xe70e3370df970dbf70d8570d4c70d1270cd970ca070c6770c2e70bf670bbe70b,
        0x8670b4e70b1670ade70aa770a7070a3970a02709cc709957095f70929708f370,
        0x8bd70888708527081d707e8707b37077e7074a70716706e1706ad7067a706467,
        0x0612705df705ac705797054670513704e1704af7047c7044a70418703e7703b5,
        0x703847035270321702f0702c07028f7025e7022e701fe701ce7019e7016e7013,
        0xf7010f700e0700b17008270053700246fff56ffc76ff996ff6a6ff3c6ff0e6fe,
        0xe16feb36fe866fe586fe2b6fdfe6fdd16fda46fd786fd4b6fd1f6fcf26fcc66f,
        0xc9a6fc6e6fc436fc176fbec6fbc06fb956fb6a6fb3f6fb146fae96fabf6fa946,
        0xfa6a6fa406fa166f9ec6f9c26f9986f96f6f9456f91c6f8f36f8c96f8a06f877,
        0x6f84f6f8266f7fe6f7d56f7ad6f7856f75d6f7356f70d6f6e56f6bd6f6966f66,
        0xf6f6476f6206f5f96f5d26f5ab6f5856f55e6f5376f5116f4eb6f4c56f49e6f4,
        0x786f4536f42d6f4076f3e26f3bc6f3976f3726f34d6f3286f3036f2de6f2b96f,
        0x2956f2706f24c6f2276f2036f1df6f1bb6f1976f1736f1506f12c6f1086f0e56,
        0xf0c26f09f6f07b6f0586f0356f0136eff06efcd6efab6ef886ef666ef446ef22,
        0x6eeff6eedd6eebc6ee9a6ee786ee576ee356ee146edf26edd16edb06ed8f6ed6,
        0xe6ed4d6ed2c6ed0b6eceb6ecca6ecaa6ec896ec696ec496ec296ec096ebe96eb,
        0xc96eba96eb8a6eb6a6eb4b6eb2b6eb0c6eaed6eace6eaaf6ea906ea716ea526e,
        0xa336ea156e9f66e9d76e9b96e99b6e97d6e95e6e9406e9226e9046e8e76e8c96,
        0xe8ab6e88e6e8706e8536e8356e8186e7fb6e7de6e7c16e7a46e7876e76a6e74d,
        0x6e7316e7146e6f76e6db6e6bf6e6a26e6866e66a6e64e6e6326e6166e5fa6e5d,
        0xf6e5c36e5a76e58c6e5706e5556e53a6e51e6e5036e4e86e4cd6e4b26e4976e4,
        0x7d6e4626e4476e42d6e4126e3f86e3dd6e3c36e3a96e38f6e3756e35b6e3416e,
        0x3276e30d6e2f36e2da6e2c06e2a76e28d6e2746e25a6e2416e2286e20f6e1f66,
        0xe1dd6e1c46e1ab6e1926e17a6e1616e1486e1306e1176e0ff6e0e76e0cf6e0b6,
        0x6e09e6e0866e06e6e0566e03e6e0276e00f6dff76dfe06dfc86dfb16df996df8,
        0x26df6b6df546df3c6df256df0e6def76dee16deca6deb36de9c6de866de6f6de,
        0x596de426de2c6de156ddff6dde96ddd36ddbd6dda76dd916dd7b6dd656dd4f6d,
        0xd3a6dd246dd0e6dcf96dce36dcce6dcb96dca36dc8e6dc796dc646dc4f6dc3a6,
        0xdc256dc106dbfb6dbe76dbd26dbbd6dba96db946db806db6b6db576db436db2f,
        0x6db1a6db066daf26dade6daca6dab76daa36da8f6da7b6da686da546da416da2,
        0xd6da1a6da066d9f36d9e06d9cd6d9ba6d9a76d9946d9816d96e6d95b6d9486d9,
        0x356d9236d9106d8fe6d8eb6d8d96d8c66d8b46d8a26d88f6d87d6d86b6d8596d,
        0x8476d8356d8236d8116d8006d7ee6d7dc6d7cb6d7b96d7a86d7966d7856d7736,
        0xd7626d7516d7406d72e6d71d6d70c6d6fb6d6ea6d6da6d6c96d6b86d6a76d697,
        0x6d6866d6766d6656d6556d6446d6346d6246d6136d6036d5f36d5e36d5d36d5c,
        0x36d5b36d5a36d5946d5846d5746d5656d5556d5456d5366d5266d5176d5086d4,
        0xf86d4e96d4da6d4cb6d4bc6d4ad6d49e6d48f6d4806d4716d4636d4546d4456d,
        0x4376d4286d41a6d40b6d3fd6d3ee6d3e06d3d26d3c46d3b56d3a76d3996d38b6,
        0xd37d6d3706d3626d3546d3466d3386d32b6d31d6d3106d3026d2f56d2e76d2da,
        0x6d2cd6d2c06d2b26d2a56d2986d28b6d27e6d2716d2646d2586d24b6d23e6d23,
        0x16d2256d2186d20c6d1ff6d1f36d1e66d1da6d1ce6d1c26d1b56d1a96d19d6d1,
        0x916d1856d1796d16d6d1616d1566d14a6d13e6d1336d1276d11c6d1106d1056d,
        0x0f96d0ee6d0e36d0d76d0cc6d0c16d0b66d0ab6d0a06d0956d08a6d07f6d0756,
        0xd06a6d05f6d0556d04a6d03f6d0356d02a6d0206d0166d00b6d0016cff76cfed,
        0x6cfe36cfd96cfcf6cfc56cfbb6cfb16cfa76cf9e6cf946cf8a6cf816cf776cf6,
        0xe6cf646cf5b6cf516cf486cf3f6cf366cf2c6cf236cf1a6cf116cf086ceff6ce,
        0xf76ceee6cee56cedc6ced46cecb6cec36ceba6ceb26cea96cea16ce986ce906c,
        0xe886ce806ce786ce706ce686ce606ce586ce506ce486ce406ce396ce316ce296,
        0xce226ce1a6ce136ce0b6ce046cdfd6cdf66cdee6cde76cde06cdd96cdd26cdcb,
        0x6cdc46cdbd6cdb66cdb06cda96cda26cd9c6cd956cd8f6cd886cd826cd7b6cd7,
        0x56cd6f6cd696cd636cd5c6cd566cd506cd4a6cd456cd3f6cd396cd336cd2e6cd,
        0x286cd226cd1d6cd176cd126cd0c6cd076cd026ccfd6ccf76ccf26cced6cce86c,
        0xce36ccde6ccd96ccd56ccd06cccb6ccc76ccc26ccbd6ccb96ccb46ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc676cc636cc606cc5d6cc5a6cc566cc536cc506cc4,
        0xd6cc4a6cc486cc456cc426cc3f6cc3d6cc3a6cc386cc356cc336cc306cc2e6cc,
        0x2c6cc2a6cc276cc256cc236cc216cc1f6cc1e6cc1c6cc1a6cc186cc176cc156c,
        0xc146cc126cc116cc0f6cc0e6cc0d6cc0c6cc0b6cc096cc086cc076cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767ff767fc767f5767eb767dd767cc767b8767a076786767687674776722766f,
        0xb766d0766a3766737663f76609765d0765957655676516764d37648d76445763,
        0xfa763ad7635f7630e762bb762667620f761b67615c760ff760a27604275fe175,
        0xf7f75f1c75eb775e5075de975d8075d1775cac75c4175bd475b6775af975a8a7,
        0x5a1a759aa75939758c775855757e375770756fd7568975615755a17552c754b7,
        0x75442753cd75357752e27526c751f6751817510b750957501f74faa74f3474eb,
        0xe74e4974dd474d5f74cea74c7574c0074b8b74b1774aa374a2f749bc74948748,
        0xd574863747f07477e7470c7469a74629745b874548744d774467743f87438874,
        0x31a742ab7423d741cf74162740f5740887401c73fb073f4473ed973e6f73e047,
        0x3d9a73d3173cc873c5f73bf773b8f73b2773ac073a59739f37398d73928738c3,
        0x7385e737fa7379673732736cf7366c7360a735a873547734e67348573425733c,
        0x57336573306732a773249731eb7318e73130730d4730777301b72fc072f6472f,
        0x0a72eaf72e5572dfb72da272d4972cf072c9872c4072be872b9172b3a72ae472,
        0xa8e72a38729e27298d72939728e4728907283d727e97279672744726f17269f7,
        0x264d725fc725ab7255a7250a724ba7246a7241b723cc7237d7232f722e072293,
        0x72245721f8721ab7215e72112720c67207a7202f71fe471f9971f4f71f0471eb,
        0xa71e7171e2771dde71d9571d4d71d0571cbd71c7571c2d71be671b9f71b5971b,
        0x1271acc71a8771a41719fc719b7719727192d718e9718a5718617181e717db71,
        0x7987175571712716d07168e7164c7160b715c9715887154771507714c7714867,
        0x144671407713c771388713497130a712cc7128e7124f71212711d47119671159,
        0x7111c710df710a3710667102a70fee70fb370f7770f3c70f0170ec670e8b70e5,
        0x070e1670ddc70da270d6870d2f70cf670cbc70c8370c4b70c1270bda70ba270b,
        0x6a70b3270afa70ac370a8b70a5470a1d709e7709b07097a709447090e708d870,
        0x8a27086d7083870802707ce707997076470730706fc706c770694706607062c7,
        0x05f9705c6705927055f7052d704fa704c8704957046370431703ff703ce7039c,
        0x7036b7033a70309702d8702a7702777024670216701e6701b670186701567012,
        0x7700f7700c8700997006a7003b7000d6ffde6ffb06ff816ff536ff256fef86fe,
        0xca6fe9c6fe6f6fe426fe156fde86fdbb6fd8e6fd616fd356fd096fcdc6fcb06f,
        0xc846fc596fc2d6fc016fbd66fbab6fb806fb546fb2a6faff6fad46faaa6fa7f6,
        0xfa556fa2b6fa016f9d76f9ad6f9836f95a6f9306f9076f8de6f8b56f88c6f863,
        0x6f83a6f8126f7e96f7c16f7996f7716f7496f7216f6f96f6d16f6aa6f6826f65,
        0xb6f6346f60d6f5e66f5bf6f5986f5716f54b6f5246f4fe6f4d86f4b16f48b6f4,
        0x666f4406f41a6f3f46f3cf6f3aa6f3846f35f6f33a6f3156f2f06f2cb6f2a76f,
        0x2826f25e6f2396f2156f1f16f1cd6f1a96f1856f1616f13e6f11a6f0f76f0d36,
        0xf0b06f08d6f06a6f0476f0246f0016efdf6efbc6ef9a6ef776ef556ef336ef10,
        0x6eeee6eecd6eeab6ee896ee676ee466ee246ee036ede26edc06ed9f6ed7e6ed5,
        0xd6ed3d6ed1c6ecfb6ecdb6ecba6ec9a6ec796ec596ec396ec196ebf96ebd96eb,
        0xb96eb9a6eb7a6eb5a6eb3b6eb1c6eafc6eadd6eabe6ea9f6ea806ea616ea436e,
        0xa246ea056e9e76e9c86e9aa6e98c6e96d6e94f6e9316e9136e8f56e8d86e8ba6,
        0xe89c6e87f6e8616e8446e8276e8096e7ec6e7cf6e7b26e7956e7786e75c6e73f,
        0x6e7226e7066e6e96e6cd6e6b16e6946e6786e65c6e6406e6246e6086e5ec6e5d,
        0x16e5b56e59a6e57e6e5636e5476e52c6e5116e4f66e4db6e4c06e4a56e48a6e4,
        0x6f6e4556e43a6e41f6e4056e3eb6e3d06e3b66e39c6e3826e3686e34e6e3346e,
        0x31a6e3006e2e66e2cd6e2b36e29a6e2806e2676e24e6e2356e21b6e2026e1e96,
        0xe1d06e1b76e19f6e1866e16d6e1556e13c6e1246e10b6e0f36e0db6e0c26e0aa,
        0x6e0926e07a6e0626e04a6e0336e01b6e0036dfec6dfd46dfbc6dfa56df8e6df7,
        0x66df5f6df486df316df1a6df036deec6ded56debe6dea86de916de7a6de646de,
        0x4d6de376de216de0a6ddf46ddde6ddc86ddb26dd9c6dd866dd706dd5a6dd446d,
        0xd2f6dd196dd046dcee6dcd96dcc36dcae6dc996dc846dc6f6dc596dc446dc2f6,
        0xdc1b6dc066dbf16dbdc6dbc86dbb36db9f6db8a6db766db616db4d6db396db25,
        0x6db106dafc6dae86dad46dac16daad6da996da856da726da5e6da4a6da376da2,
        0x36da106d9fd6d9ea6d9d66d9c36d9b06d99d6d98a6d9776d9646d9516d93f6d9,
        0x2c6d9196d9076d8f46d8e26d8cf6d8bd6d8ab6d8986d8866d8746d8626d8506d,
        0x83e6d82c6d81a6d8086d7f76d7e56d7d36d7c26d7b06d79f6d78d6d77c6d76b6,
        0xd7596d7486d7376d7266d7156d7046d6f36d6e26d6d16d6c06d6b06d69f6d68e,
        0x6d67e6d66d6d65d6d64c6d63c6d62c6d61c6d60b6d5fb6d5eb6d5db6d5cb6d5b,
        0xb6d5ab6d59b6d58c6d57c6d56c6d55d6d54d6d53e6d52e6d51f6d50f6d5006d4,
        0xf16d4e26d4d36d4c36d4b46d4a56d4966d4886d4796d46a6d45b6d44d6d43e6d,
        0x42f6d4216d4126d4046d3f66d3e76d3d96d3cb6d3bd6d3ae6d3a06d3926d3846,
        0xd3766d3696d35b6d34d6d33f6d3326d3246d3166d3096d2fc6d2ee6d2e16d2d3,
        0x6d2c66d2b96d2ac6d29f6d2926d2856d2786d26b6d25e6d2516d2446d2386d22,
        0xb6d21e6d2126d2056d1f96d1ed6d1e06d1d46d1c86d1bb6d1af6d1a36d1976d1,
        0x8b6d17f6d1736d1676d15c6d1506d1446d1386d12d6d1216d1166d10a6d0ff6d,
        0x0f46d0e86d0dd6d0d26d0c76d0bc6d0b16d0a66d09b6d0906d0856d07a6d06f6,
        0xd0656d05a6d04f6d0456d03a6d0306d0256d01b6d0116d0066cffc6cff26cfe8,
        0x6cfde6cfd46cfca6cfc06cfb66cfac6cfa26cf996cf8f6cf856cf7c6cf726cf6,
        0x96cf5f6cf566cf4d6cf436cf3a6cf316cf286cf1f6cf166cf0d6cf046cefb6ce,
        0xf26cee96cee16ced86cecf6cec76cebe6ceb66cead6cea56ce9d6ce946ce8c6c,
        0xe846ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3d6ce356ce2d6ce266,
        0xce1e6ce176ce0f6ce086ce006cdf96cdf26cdeb6cde46cddd6cdd66cdcf6cdc8,
        0x6cdc16cdba6cdb36cdac6cda66cd9f6cd986cd926cd8b6cd856cd7f6cd786cd7,
        0x26cd6c6cd666cd606cd596cd536cd4d6cd486cd426cd3c6cd366cd306cd2b6cd,
        0x256cd206cd1a6cd156cd0f6cd0a6cd046ccff6ccfa6ccf56ccf06cceb6cce66c,
        0xce16ccdc6ccd76ccd26ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6ccaa6,
        0xcca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7e6cc7a6cc76,
        0x6cc736cc6f6cc6c6cc686cc656cc626cc5e6cc5b6cc586cc556cc526cc4f6cc4,
        0xc6cc496cc466cc436cc416cc3e6cc3b6cc396cc366cc346cc326cc2f6cc2d6cc,
        0x2b6cc296cc266cc246cc226cc206cc1f6cc1d6cc1b6cc196cc186cc166cc146c,
        0xc136cc116cc106cc0f6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 186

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
        checkHeight grid (reachTick 147 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 186 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 186 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 186 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P186
