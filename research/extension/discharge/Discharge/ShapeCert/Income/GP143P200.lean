import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff279fc979f8579f2679eaf79e2179d7979cbe79bf079b0e79a1b7991,
        0xc7980e796f3795cf794a27936d79232790f278fad78e6678d1c78bd078a83789,
        0x36787e97869d7855278407782bf781797803577ef477db677c7977b4077a0a77,
        0x8d6777a77767a775507742977306771e6770c976fb076e9a76d8676c7676b697,
        0x6a5f769587685576753766567655a764627636d7627a7618a7609d75fb275eca,
        0x75de575d0275c2175b4375a687598e758b7757e2757107563f75571754a5753d,
        0xb753137524d75189750c67500674f4874e8b74dd074d1774c6074baa74af674a,
        0x4474994748e5748377478b746e17463874591744eb74446743a3743017426174,
        0x1c2741247408873fed73f5373eba73e2373d8d73cf873c6473bd173b4073aaf7,
        0x3a20739927390573878737ed73763736da73652735cb73545734c07343c733b9,
        0x73336732b573234731b573136730b87303b72fbf72f4472ec972e4f72dd672d5,
        0xe72ce772c7072bfa72b8572b1172a9d72a2b729b872947728d672866727f7727,
        0x887271a726ad72640725d472568724fe724937242a723c172359722f17228a72,
        0x223721bd72158720f37208f7202b71fc871f6571f0371ea171e4071de071d807,
        0x1d2071cc171c6371c0571ba771b4a71aee71a9271a36719db7198071926718cd,
        0x718737181a717c27176a71713716bc716657160f715b9715637150e714ba7146,
        0x671412713bf7136c71319712c77127571224711d37118271132710e271092710,
        0x4370ff470fa570f5770f0a70ebc70e6f70e2270dd670d8a70d3e70cf370ca770,
        0xc5d70c1270bc870b7e70b3570aec70aa370a5a70a12709ca709837093b708f47,
        0x08ad7086770821707db70795707507070b706c6706827063e705fa705b670573,
        0x70530704ed704aa7046870426703e4703a37036170320702e07029f7025f7021,
        0xf701df701a07016070121700e3700a470066700286ffea6ffac6ff6f6ff326fe,
        0xf56feb86fe7b6fe3f6fe036fdc76fd8c6fd506fd156fcda6fc9f6fc656fc2b6f,
        0xbf16fbb76fb7d6fb446fb0a6fad16fa986fa606fa276f9ef6f9b76f97f6f9476,
        0xf9106f8d96f8a16f86b6f8346f7fd6f7c76f7916f75b6f7256f6ef6f6ba6f685,
        0x6f6506f61b6f5e66f5b26f57d6f5496f5156f4e16f4ae6f47a6f4476f4146f3e,
        0x16f3ae6f37b6f3496f3176f2e46f2b26f2816f24f6f21e6f1ec6f1bb6f18a6f1,
        0x596f1296f0f86f0c86f0976f0676f0376f0086efd86efa96ef796ef4a6ef1b6e,
        0xeec6eebe6ee8f6ee616ee326ee046edd66eda86ed7b6ed4d6ed206ecf26ecc56,
        0xec986ec6c6ec3f6ec126ebe66ebb96eb8d6eb616eb356eb0a6eade6eab26ea87,
        0x6ea5c6ea316ea066e9db6e9b06e9866e95b6e9316e9076e8dd6e8b36e8896e85,
        0xf6e8366e80c6e7e36e7ba6e7906e7676e73f6e7166e6ed6e6c56e69c6e6746e6,
        0x4c6e6246e5fc6e5d46e5ad6e5856e55e6e5366e50f6e4e86e4c16e49a6e4746e,
        0x44d6e4266e4006e3da6e3b46e38d6e3676e3426e31c6e2f66e2d16e2ab6e2866,
        0xe2616e23c6e2176e1f26e1cd6e1a86e1846e15f6e13b6e1176e0f26e0ce6e0aa,
        0x6e0866e0636e03f6e01b6dff86dfd56dfb16df8e6df6b6df486df256df036dee,
        0x06debd6de9b6de786de566de346de126ddf06ddce6ddac6dd8a6dd696dd476dd,
        0x266dd056dce36dcc26dca16dc806dc5f6dc3e6dc1e6dbfd6dbdd6dbbc6db9c6d,
        0xb7c6db5b6db3b6db1b6dafb6dadc6dabc6da9c6da7d6da5d6da3e6da1f6d9ff6,
        0xd9e06d9c16d9a26d9846d9656d9466d9276d9096d8eb6d8cc6d8ae6d8906d872,
        0x6d8546d8366d8186d7fa6d7dc6d7bf6d7a16d7846d7666d7496d72c6d70f6d6f,
        0x26d6d56d6b86d69b6d67e6d6626d6456d6296d60c6d5f06d5d46d5b76d59b6d5,
        0x7f6d5636d5476d52c6d5106d4f46d4d96d4bd6d4a26d4866d46b6d4506d4356d,
        0x41a6d3ff6d3e46d3c96d3ae6d3946d3796d35f6d3446d32a6d30f6d2f56d2db6,
        0xd2c16d2a76d28d6d2736d2596d23f6d2266d20c6d1f36d1d96d1c06d1a76d18d,
        0x6d1746d15b6d1426d1296d1106d0f76d0df6d0c66d0ad6d0956d07c6d0646d04,
        0xb6d0336d01b6d0036cfeb6cfd36cfbb6cfa36cf8b6cf736cf5c6cf446cf2c6cf,
        0x156cefe6cee66cecf6ceb86cea16ce896ce726ce5c6ce456ce2e6ce176ce006c,
        0xdea6cdd36cdbd6cda66cd906cd7a6cd636cd4d6cd376cd216cd0b6ccf56ccdf6,
        0xccc96ccb46cc9e6cc886cc736cc5d6cc486cc326cc1d6cc086cbf36cbde6cbc9,
        0x6cbb46cb9f6cb8a6cb756cb606cb4b6cb376cb226cb0e6caf96cae56cad16cab,
        0xc6caa86ca946ca806ca6c6ca586ca446ca306ca1c6ca096c9f56c9e16c9ce6c9,
        0xba6c9a76c9936c9806c96d6c95a6c9466c9336c9206c90d6c8fa6c8e86c8d56c,
        0x8c26c8af6c89d6c88a6c8786c8656c8536c8406c82e6c81c6c80a6c7f86c7e66,
        0xc7d46c7c26c7b06c79e6c78c6c77b6c7696c7576c7466c7346c7236c7116c700,
        0x6c6ef6c6de6c6cd6c6bb6c6aa6c6996c6886c6786c6676c6566c6456c6356c62,
        0x46c6146c6036c5f36c5e26c5d26c5c26c5b16c5a16c5916c5816c5716c5616c5,
        0x516c5416c5326c5226c5126c5036c4f36c4e46c4d46c4c56c4b56c4a66c4976c,
        0x4886c4796c4696c45a6c44b6c43d6c42e6c41f6c4106c4016c3f36c3e46c3d66,
        0xc3c76c3b96c3aa6c39c6c38e6c37f6c3716c3636c3556c3476c3396c32b6c31d,
        0x6c3106c3026c2f46c2e66c2d96c2cb6c2be6c2b06c2a36c2966c2886c27b6c26,
        0xe6c2616c2546c2476c23a6c22d6c2206c2136c2076c1fa6c1ed6c1e16c1d46c1,
        0xc86c1bb6c1af6c1a26c1966c18a6c17e6c1726c1656c1596c14d6c1426c1366c,
        0x12a6c11e6c1126c1076c0fb6c0f06c0e46c0d96c0cd6c0c26c0b66c0ab6c0a06,
        0xc0956c08a6c07f6c0746c0696c05e6c0536c0486c03e6c0336c0286c01e6c013,
        0x6c0096bffe6bff46bfe96bfdf6bfd56bfcb6bfc16bfb76bfad6bfa36bf996bf8,
        0xf6bf856bf7b6bf726bf686bf5e6bf556bf4b6bf426bf386bf2f6bf266bf1d6bf,
        0x136bf0a6bf016bef86beef6bee66bedd6bed46becc6bec36beba6beb26bea96b,
        0xea16be986be906be876be7f6be776be6f6be666be5e6be566be4e6be466be3e6,
        0xbe366be2f6be276be1f6be186be106be086be016bdfa6bdf26bdeb6bde46bddc,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdab6bda46bd9e6bd976bd906bd8a6bd8,
        0x36bd7d6bd766bd706bd6a6bd636bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd276bd226bd1c6bd176bd116bd0c6bd066bd016bcfb6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff979fde79fa779f5679eea79e6779dcc79d1b79c5679b7e79a947999b7989,
        0x37977f796607953779406792ce791917904e78f0878dbf78c7578b28789db788,
        0x8e78742785f6784ab783627821a780d677f9377e5377d1677bdb77aa37796f77,
        0x83d7770f775e4774bb7739777275771577703b76f2376e0f76cfd76bee76ae37,
        0x69db768d5767d3766d4765d7764dd763e7762f376201761137602775f3e75e57,
        0x75d7375c9175bb275ad5759fa759227584c75778756a7755d87550a7543f7537,
        0x6752af751ea751277506674fa674ee974e2d74d7374cbb74c0574b5074a9d749,
        0xec7493c7488e747e1747367468c745e47453d74498743f474352742b17421174,
        0x173740d67403a73fa073f0673e6e73dd873d4273cae73c1a73b8873af773a677,
        0x39d97394b738be73833737a87371f736967360e73588735027347e733fa73377,
        0x732f573274731f473175730f77307972ffd72f8172f0672e8c72e1372d9a72d2,
        0x272cab72c3572bc072b4b72ad772a64729f17297f7290e7289e7282e727bf727,
        0x51726e3726767260a7259e72533724c87245e723f57238d72325722bd7225672,
        0x1f07218a72125720c17205d71ff971f9671f3471ed271e7171e1071db071d507,
        0x1cf171c9271c3471bd671b7971b1c71ac071a6471a09719ae71953718f9718a0,
        0x71847717ee717967173e716e7716907163a715e47158e71539714e4714907143,
        0xc713e87139571342712f07129e7124c711fb711aa7115a7110a710ba7106a710,
        0x1b70fcd70f7e70f3070ee370e9570e4970dfc70db070d6470d1870ccd70c8270,
        0xc3770bed70ba370b5a70b1070ac770a7f70a36709ee709a67095f70918708d17,
        0x088a70844707fe707b8707737072d706e9706a4706607061c705d87059470551,
        0x7050e704cc704897044770405703c3703827034170300702bf7027f7023f701f,
        0xf701bf701807014170102700c37008570047700096ffcb6ff8d6ff506ff136fe,
        0xd66fe9a6fe5d6fe216fde56fda96fd6e6fd336fcf86fcbd6fc826fc486fc0e6f,
        0xbd46fb9a6fb606fb276faee6fab56fa7c6fa436fa0b6f9d36f99b6f9636f92c6,
        0xf8f46f8bd6f8866f84f6f8186f7e26f7ac6f7766f7406f70a6f6d56f69f6f66a,
        0x6f6356f6006f5cc6f5976f5636f52f6f4fb6f4c76f4946f4606f42d6f3fa6f3c,
        0x76f3956f3626f3306f2fd6f2cb6f29a6f2686f2366f2056f1d46f1a36f1726f1,
        0x416f1106f0e06f0b06f07f6f04f6f0206eff06efc06ef916ef626ef336ef046e,
        0xed56eea66ee786ee496ee1b6eded6edbf6ed926ed646ed366ed096ecdc6ecaf6,
        0xec826ec556ec286ebfc6ebd06eba36eb776eb4b6eb1f6eaf46eac86ea9d6ea71,
        0x6ea466ea1b6e9f06e9c66e99b6e9706e9466e91c6e8f26e8c86e89e6e8746e84,
        0xa6e8216e7f76e7ce6e7a56e77c6e7536e72a6e7026e6d96e6b16e6886e6606e6,
        0x386e6106e5e86e5c16e5996e5716e54a6e5236e4fc6e4d56e4ae6e4876e4606e,
        0x43a6e4136e3ed6e3c76e3a06e37a6e3556e32f6e3096e2e36e2be6e2996e2736,
        0xe24e6e2296e2046e1df6e1bb6e1966e1716e14d6e1296e1046e0e06e0bc6e098,
        0x6e0756e0516e02d6e00a6dfe66dfc36dfa06df7d6df5a6df376df146def16dec,
        0xf6deac6de8a6de676de456de236de016dddf6ddbd6dd9b6dd7a6dd586dd376dd,
        0x156dcf46dcd36dcb26dc916dc706dc4f6dc2e6dc0d6dbed6dbcc6dbac6db8c6d,
        0xb6c6db4b6db2b6db0b6daec6dacc6daac6da8d6da6d6da4e6da2e6da0f6d9f06,
        0xd9d16d9b26d9936d9746d9556d9376d9186d8fa6d8db6d8bd6d89f6d8816d863,
        0x6d8456d8276d8096d7eb6d7ce6d7b06d7926d7756d7586d73a6d71d6d7006d6e,
        0x36d6c66d6a96d68d6d6706d6536d6376d61a6d5fe6d5e26d5c56d5a96d58d6d5,
        0x716d5556d53a6d51e6d5026d4e66d4cb6d4af6d4946d4796d45e6d4426d4276d,
        0x40c6d3f16d3d76d3bc6d3a16d3866d36c6d3516d3376d31d6d3026d2e86d2ce6,
        0xd2b46d29a6d2806d2666d24c6d2336d2196d1ff6d1e66d1cd6d1b36d19a6d181,
        0x6d1686d14e6d1356d11d6d1046d0eb6d0d26d0b96d0a16d0886d0706d0586d03,
        0xf6d0276d00f6cff76cfdf6cfc76cfaf6cf976cf7f6cf676cf506cf386cf216cf,
        0x096cef26cedb6cec36ceac6ce956ce7e6ce676ce506ce396ce226ce0c6cdf56c,
        0xdde6cdc86cdb16cd9b6cd856cd6e6cd586cd426cd2c6cd166cd006ccea6ccd46,
        0xccbe6cca96cc936cc7d6cc686cc536cc3d6cc286cc126cbfd6cbe86cbd36cbbe,
        0x6cba96cb946cb7f6cb6b6cb566cb416cb2d6cb186cb036caef6cadb6cac66cab,
        0x26ca9e6ca8a6ca766ca626ca4e6ca3a6ca266ca126c9ff6c9eb6c9d76c9c46c9,
        0xb06c99d6c98a6c9766c9636c9506c93d6c92a6c9176c9046c8f16c8de6c8cb6c,
        0x8b96c8a66c8936c8816c86e6c85c6c84a6c8376c8256c8136c8016c7ef6c7dd6,
        0xc7cb6c7b96c7a76c7956c7836c7726c7606c74f6c73d6c72c6c71a6c7096c6f8,
        0x6c6e66c6d56c6c46c6b36c6a26c6916c6806c66f6c65e6c64e6c63d6c62c6c61,
        0xc6c60b6c5fb6c5ea6c5da6c5ca6c5ba6c5a96c5996c5896c5796c5696c5596c5,
        0x496c53a6c52a6c51a6c50a6c4fb6c4eb6c4dc6c4cc6c4bd6c4ae6c49e6c48f6c,
        0x4806c4716c4626c4536c4446c4356c4266c4186c4096c3fa6c3eb6c3dd6c3ce6,
        0xc3c06c3b26c3a36c3956c3876c3786c36a6c35c6c34e6c3406c3326c3246c316,
        0x6c3096c2fb6c2ed6c2e06c2d26c2c56c2b76c2aa6c29c6c28f6c2826c2756c26,
        0x76c25a6c24d6c2406c2336c2276c21a6c20d6c2006c1f46c1e76c1da6c1ce6c1,
        0xc16c1b56c1a96c19c6c1906c1846c1786c16c6c15f6c1536c1476c13c6c1306c,
        0x1246c1186c10d6c1016c0f56c0ea6c0de6c0d36c0c76c0bc6c0b16c0a66c09a6,
        0xc08f6c0846c0796c06e6c0636c0586c04e6c0436c0386c02e6c0236c0186c00e,
        0x6c0036bff96bfef6bfe46bfda6bfd06bfc66bfbc6bfb26bfa86bf9e6bf946bf8,
        0xa6bf806bf766bf6d6bf636bf5a6bf506bf476bf3d6bf346bf2a6bf216bf186bf,
        0x0f6bf066befd6bef46beeb6bee26bed96bed06bec76bebf6beb66bead6bea56b,
        0xe9c6be946be8b6be836be7b6be736be6a6be626be5a6be526be4a6be426be3a6,
        0xbe336be2b6be236be1b6be146be0c6be056bdfd6bdf66bdef6bde76bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda16bd9a6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd666bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2a6bd256bd1f6bd196bd146bd0e6bd096bd036bcfe6bcf96bcf46bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccc6bcc76bcc26bcbe6bcb96bcb46bcb06,
        0xbcab6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 200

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
        checkHeight grid (reachTick 143 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 200 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 200 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 200 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 200 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 200 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 200 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P200
