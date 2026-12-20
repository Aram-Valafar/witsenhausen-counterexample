import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7ec7b7b07b74e7b6c67b61a7b5507b4657b3607b2427b10e7afc77ae7,
        0x17ad0d7ab9d7aa237a8a37a71d7a5957a40a7a27c7a0ef79f6479dda79c5079a,
        0xca79948797c97964d794d679362791f47908a78f2478dc478c6778b10789be78,
        0x86f78726785e1784a1783657822e780fb77fcd77ea277d7c77c5977b3b77a217,
        0x790a777f7776e8775dd774d5773d0772cf771d1770d676fdf76eea76df976d0b,
        0x76c1f76b3676a507696d7688d767af766d4765fb76524764507637f762af761e,
        0x2761177604f75f8875ec475e0175d4175c8375bc675b0b75a537599c758e7758,
        0x3375782756d27562375577754cc754227537a752d47522f7518b750e97504974,
        0xfaa74f0c74e7074dd474d3b74ca274c0b74b7574ae074a4d749ba74929748997,
        0x480a7477c746f074664745da74550744c874440743ba74335742b07422d741aa,
        0x74129740a87402873faa73f2c73eaf73e3373db773d3d73cc373c4a73bd273b5,
        0xb73ae573a6f739fa7398673913738a07382f737bd7374d736dd7366e73600735,
        0x9273525734b97344e733e3733787330f732a57323d731d57316e73107730a173,
        0x03c72fd772f7372f0f72eac72e4972de772d8672d2572cc572c6572c0572ba77,
        0x2b4872aeb72a8d72a30729d4729787291d728c2728687280e727b47275b72703,
        0x726ab72653725fc725a57254f724f9724a47244e723fa723a672352722fe722a,
        0xb7225972207721b57216472113720c2720727202271fd271f8371f3471ee671e,
        0x9871e4a71dfd71db071d6371d1771ccb71c8071c3471be971b9f71b5571b0b71,
        0xac171a7871a2f719e67199e719567190e718c77188071839717f2717ac717667,
        0x1721716db71696716517160d715c97158571541714fe714bb7147871436713f3,
        0x713b1713707132e712ed712ac7126b7122b711eb711ab7116b7112c710ed710a,
        0xe7106f7103170ff270fb570f7770f3970efc70ebf70e8270e4670e0970dcd70d,
        0x9170d5670d1a70cdf70ca470c6970c2f70bf470bba70b8070b4770b0d70ad470,
        0xa9b70a6270a29709f1709b9709817094970911708da708a27086b70835707fe7,
        0x07c7707917075b70725706ef706ba706847064f7061a705e5705b17057c70548,
        0x70514704e0704ac704797044670412703df703ac7037a7034770315702e3702b,
        0x17027f7024d7021c701ea701b9701887015770126700f6700c67009570065700,
        0x35700066ffd66ffa66ff776ff486ff196feea6febb6fe8d6fe5f6fe306fe026f,
        0xdd46fda66fd796fd4b6fd1e6fcf16fcc46fc976fc6a6fc3d6fc116fbe46fbb86,
        0xfb8c6fb606fb346fb086fadd6fab16fa866fa5b6fa306fa056f9da6f9af6f985,
        0x6f95a6f9306f9066f8dc6f8b26f8886f85f6f8356f80c6f7e36f7ba6f7916f76,
        0x86f73f6f7166f6ee6f6c56f69d6f6756f64d6f6256f5fd6f5d66f5ae6f5876f5,
        0x5f6f5386f5116f4ea6f4c36f49c6f4766f44f6f4296f4036f3dc6f3b66f3906f,
        0x36a6f3456f31f6f2fa6f2d46f2af6f28a6f2656f2406f21b6f1f66f1d16f1ad6,
        0xf1886f1646f1406f11b6f0f76f0d36f0b06f08c6f0686f0456f0216effe6efdb,
        0x6efb86ef956ef726ef4f6ef2c6ef096eee76eec56eea26ee806ee5e6ee3c6ee1,
        0xa6edf86edd66edb56ed936ed716ed506ed2f6ed0e6ecec6eccb6ecab6ec8a6ec,
        0x696ec486ec286ec076ebe76ebc76eba66eb866eb666eb466eb276eb076eae76e,
        0xac86eaa86ea896ea696ea4a6ea2b6ea0c6e9ed6e9ce6e9af6e9916e9726e9546,
        0xe9356e9176e8f86e8da6e8bc6e89e6e8806e8626e8446e8276e8096e7ec6e7ce,
        0x6e7b16e7936e7766e7596e73c6e71f6e7026e6e56e6c96e6ac6e68f6e6736e65,
        0x66e63a6e61e6e6026e5e56e5c96e5ad6e5926e5766e55a6e53e6e5236e5076e4,
        0xec6e4d16e4b56e49a6e47f6e4646e4496e42e6e4136e3f86e3de6e3c36e3a96e,
        0x38e6e3746e3596e33f6e3256e30b6e2f16e2d76e2bd6e2a36e2896e2706e2566,
        0xe23d6e2236e20a6e1f16e1d76e1be6e1a56e18c6e1736e15a6e1416e1286e110,
        0x6e0f76e0df6e0c66e0ae6e0956e07d6e0656e04d6e0356e01d6e0056dfed6dfd,
        0x56dfbd6dfa66df8e6df766df5f6df476df306df196df026deea6ded36debc6de,
        0xa56de8e6de786de616de4a6de346de1d6de066ddf06ddda6ddc36ddad6dd976d,
        0xd816dd6b6dd556dd3f6dd296dd136dcfd6dce86dcd26dcbc6dca76dc916dc7c6,
        0xdc676dc516dc3c6dc276dc126dbfd6dbe86dbd36dbbe6dbaa6db956db806db6c,
        0x6db576db436db2e6db1a6db066daf16dadd6dac96dab56daa16da8d6da796da6,
        0x56da526da3e6da2a6da176da036d9f06d9dc6d9c96d9b66d9a26d98f6d97c6d9,
        0x696d9566d9436d9306d91d6d90b6d8f86d8e56d8d36d8c06d8ae6d89b6d8896d,
        0x8776d8646d8526d8406d82e6d81c6d80a6d7f86d7e66d7d46d7c36d7b16d79f6,
        0xd78e6d77c6d76b6d7596d7486d7376d7256d7146d7036d6f26d6e16d6d06d6bf,
        0x6d6ae6d69d6d68c6d67c6d66b6d65a6d64a6d6396d6296d6196d6086d5f86d5e,
        0x86d5d86d5c86d5b76d5a76d5986d5886d5786d5686d5586d5496d5396d5296d5,
        0x1a6d50a6d4fb6d4ec6d4dc6d4cd6d4be6d4af6d4a06d4916d4826d4736d4646d,
        0x4556d4466d4376d4296d41a6d40b6d3fd6d3ee6d3e06d3d26d3c36d3b56d3a76,
        0xd3996d38b6d37d6d36f6d3616d3536d3456d3376d3296d31c6d30e6d3006d2f3,
        0x6d2e56d2d86d2cb6d2bd6d2b06d2a36d2966d2886d27b6d26e6d2616d2546d24,
        0x86d23b6d22e6d2216d2156d2086d1fb6d1ef6d1e26d1d66d1ca6d1bd6d1b16d1,
        0xa56d1996d18d6d1816d1756d1696d15d6d1516d1456d1396d12e6d1226d1166d,
        0x10b6d0ff6d0f46d0e96d0dd6d0d26d0c76d0bb6d0b06d0a56d09a6d08f6d0846,
        0xd0796d06f6d0646d0596d04e6d0446d0396d02f6d0246d01a6d00f6d0056cffb,
        0x6cff06cfe66cfdc6cfd26cfc86cfbe6cfb46cfaa6cfa06cf976cf8d6cf836cf7,
        0x96cf706cf666cf5d6cf536cf4a6cf416cf376cf2e6cf256cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee66cedd6ced56cecc6cec36cebb6ceb26ceaa6cea16ce996c,
        0xe916ce886ce806ce786ce706ce686ce606ce586ce506ce486ce406ce396ce316,
        0xce296ce226ce1a6ce126ce0b6ce046cdfc6cdf56cdee6cde66cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb56cdaf6cda86cda16cd9b6cd946cd8d6cd876cd816cd7,
        0xa6cd746cd6e6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd,
        0x2c6cd266cd216cd1b6cd156cd106cd0b6cd056cd006ccfb6ccf66ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd36ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f67b7ce7b77f7b7097b66f7b5b47b4da7b3e17b2d07b1a77b0697af1a7adb,
        0xd7ac537aadd7a9617a7de7a6577a4cd7a3407a1b37a02779e9c79d1379b8b79a,
        0x0779886797097958f7941a792a97913d78fd578e7278d1478bba78a657891578,
        0x7c9786827854078402782c8781937806377f3677e0e77ce977bc977aad779947,
        0x78807776f7766177558774517734e7724f771537705a76f6476e7176d8176c94,
        0x76baa76ac3769de768fc7681d76740766667658f764ba763e776316762487617,
        0xc760b375feb75f2675e6275da175ce175c2475b6875aaf759f7759417588d757,
        0xda757297567a755cd7552175476753ce7532775281751dd7513a7509974ff974,
        0xf5b74ebd74e2274d8774cee74c5674bc074b2a74a9674a0374971748e1748517,
        0x47c374736746aa7461f745957450c74484743fd74377742f27426e741eb74169,
        0x740e87406873fe973f6a73eed73e7073df573d7a73d0073c8773c0e73b9773b2,
        0x073aaa73a35739c07394c738da73867737f67378573715736a673637735c9735,
        0x5c734ef7348373418733ad73343732da7327173209731a27313b730d47306f73,
        0x00972fa572f4172ede72e7b72e1872db772d5572cf572c9572c3572bd672b777,
        0x2b1972abc72a5f72a02729a67294b728ef728957283b727e1727887272f726d7,
        0x7267f72627725d07257a72524724ce7247972424723d07237c72328722d57228,
        0x272230721de7218c7213b720ea7209a7204a71ffa71fab71f5c71f0d71ebf71e,
        0x7171e2471dd671d8a71d3d71cf171ca571c5a71c0f71bc471b7a71b3071ae671,
        0xa9c71a5371a0a719c27197a71932718ea718a37185c71815717cf71789717437,
        0x16fe716b9716747162f715eb715a77156371520714dc7149a7145771414713d2,
        0x713907134f7130e712cd7128c7124b7120b711cb7118b7114c7110c710cd7108,
        0xe710507101270fd370f9670f5870f1b70edd70ea170e6470e2870deb70daf70d,
        0x7470d3870cfd70cc270c8770c4c70c1270bd770b9d70b6470b2a70af170ab770,
        0xa7e70a4670a0d709d57099d709657092d708f5708be708877085070819707e37,
        0x07ac70776707407070a706d57069f7066a7063570600705cb70597705627052e,
        0x704fa704c6704937045f7042c703f9703c670393703607032e702fc702ca7029,
        0x8702667023470203701d2701a1701707013f7010e700de700ad7007d7004d700,
        0x1d6ffee6ffbe6ff8f6ff606ff316ff026fed36fea46fe766fe476fe196fdeb6f,
        0xdbd6fd906fd626fd356fd076fcda6fcad6fc806fc536fc276fbfa6fbce6fba26,
        0xfb766fb4a6fb1e6faf26fac76fa9c6fa706fa456fa1a6f9ef6f9c56f99a6f970,
        0x6f9456f91b6f8f16f8c76f89d6f8746f84a6f8216f7f76f7ce6f7a56f77c6f75,
        0x36f72b6f7026f6da6f6b16f6896f6616f6396f6116f5e96f5c26f59a6f5736f5,
        0x4c6f5246f4fd6f4d76f4b06f4896f4626f43c6f4166f3ef6f3c96f3a36f37d6f,
        0x3586f3326f30c6f2e76f2c16f29c6f2776f2526f22d6f2086f1e46f1bf6f19a6,
        0xf1766f1526f12e6f1096f0e56f0c26f09e6f07a6f0566f0336f0106efec6efc9,
        0x6efa66ef836ef606ef3d6ef1b6eef86eed66eeb36ee916ee6f6ee4d6ee2b6ee0,
        0x96ede76edc56eda46ed826ed616ed3f6ed1e6ecfd6ecdc6ecbb6ec9a6ec796ec,
        0x596ec386ec186ebf76ebd76ebb76eb966eb766eb566eb376eb176eaf76ead76e,
        0xab86ea986ea796ea5a6ea3b6ea1c6e9fd6e9de6e9bf6e9a06e9816e9636e9446,
        0xe9266e9086e8e96e8cb6e8ad6e88f6e8716e8536e8366e8186e7fa6e7dd6e7bf,
        0x6e7a26e7856e7686e74b6e72d6e7116e6f46e6d76e6ba6e69e6e6816e6656e64,
        0x86e62c6e6106e5f36e5d76e5bb6e5a06e5846e5686e54c6e5316e5156e4fa6e4,
        0xde6e4c36e4a86e48c6e4716e4566e43b6e4216e4066e3eb6e3d06e3b66e39b6e,
        0x3816e3676e34c6e3326e3186e2fe6e2e46e2ca6e2b06e2966e27d6e2636e2496,
        0xe2306e2176e1fd6e1e46e1cb6e1b26e1986e17f6e1676e14e6e1356e11c6e103,
        0x6e0eb6e0d26e0ba6e0a26e0896e0716e0596e0416e0296e0116dff96dfe16dfc,
        0x96dfb16df9a6df826df6b6df536df3c6df246df0d6def66dedf6dec86deb16de,
        0x9a6de836de6c6de566de3f6de286de126ddfb6dde56ddce6ddb86dda26dd8c6d,
        0xd766dd606dd4a6dd346dd1e6dd086dcf26dcdd6dcc76dcb26dc9c6dc876dc716,
        0xdc5c6dc476dc326dc1d6dc086dbf36dbde6dbc96dbb46db9f6db8b6db766db61,
        0x6db4d6db386db246db106dafb6dae76dad36dabf6daab6da976da836da6f6da5,
        0xc6da486da346da216da0d6d9f96d9e66d9d36d9bf6d9ac6d9996d9866d9736d9,
        0x606d94d6d93a6d9276d9146d9016d8ef6d8dc6d8c96d8b76d8a46d8926d8806d,
        0x86d6d85b6d8496d8376d8256d8136d8016d7ef6d7dd6d7cb6d7ba6d7a86d7966,
        0xd7856d7736d7626d7506d73f6d72e6d71d6d70b6d6fa6d6e96d6d86d6c76d6b6,
        0x6d6a66d6956d6846d6736d6636d6526d6426d6316d6216d6106d6006d5f06d5e,
        0x06d5d06d5bf6d5af6d59f6d5906d5806d5706d5606d5506d5416d5316d5226d5,
        0x126d5036d4f36d4e46d4d56d4c56d4b66d4a76d4986d4896d47a6d46b6d45c6d,
        0x44d6d43f6d4306d4216d4136d4046d3f66d3e76d3d96d3cb6d3bc6d3ae6d3a06,
        0xd3926d3846d3766d3686d35a6d34c6d33e6d3306d3236d3156d3076d2fa6d2ec,
        0x6d2df6d2d16d2c46d2b76d2a96d29c6d28f6d2826d2756d2686d25b6d24e6d24,
        0x16d2346d2286d21b6d20e6d2026d1f56d1e96d1dc6d1d06d1c46d1b76d1ab6d1,
        0x9f6d1936d1876d17b6d16f6d1636d1576d14b6d13f6d1346d1286d11c6d1116d,
        0x1056d0fa6d0ee6d0e36d0d86d0cc6d0c16d0b66d0ab6d0a06d0956d08a6d07f6,
        0xd0746d0696d05e6d0546d0496d03e6d0346d0296d01f6d0146d00a6d0006cff6,
        0x6cfeb6cfe16cfd76cfcd6cfc36cfb96cfaf6cfa56cf9b6cf926cf886cf7e6cf7,
        0x56cf6b6cf626cf586cf4f6cf456cf3c6cf336cf2a6cf206cf176cf0e6cf056ce,
        0xfc6cef36ceeb6cee26ced96ced06cec86cebf6ceb76ceae6cea66ce9d6ce956c,
        0xe8d6ce846ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3c6ce356ce2d6,
        0xce256ce1e6ce166ce0f6ce076ce006cdf96cdf16cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdab6cda56cd9e6cd976cd916cd8a6cd846cd7d6cd7,
        0x76cd716cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 206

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
        checkHeight grid (reachTick 147 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 206 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 206 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 206 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 206 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 206 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 206 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P206
