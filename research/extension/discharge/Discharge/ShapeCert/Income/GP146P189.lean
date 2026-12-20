import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fd773f5773e8773d5773bd773a07737e773567732a772f9772c37728,
        0x87724977205771bc771707711f770cb770727701676fb676f5376eed76e8376e,
        0x1676da676d3476cbf76c4776bcd76b5176ad276a52769d07694c768c67683f76,
        0x7b67672c766a17661576587764f97646a763da76349762b87622576193761007,
        0x606d75fd975f4675eb275e1e75d8a75cf575c6175bcd75b3975aa575a127597e,
        0x758eb75858757c575733756a07560f7557d754ec7545c753cc7533c752ad7521,
        0xf75191751037507674fea74f5e74ed274e4874dbd74d3474cab74c2274b9a74b,
        0x1374a8d74a0774981748fd74878747f574772746f07466e745ed7456d744ed74,
        0x46e743f074372742f574278741fc74181741067408c7401373f9a73f2273eaa7,
        0x3e3373dbd73d4773cd273c5e73bea73b7673b0373a9173a20739af7393e738ce,
        0x7385f737f07378273715736a77363b735cf73564734f97348e73425733bb7335,
        0x3732ea732837321b731b57314f730e9730847301f72fbb72f5772ef472e9172e,
        0x2f72dcd72d6c72d0b72cab72c4b72bec72b8d72b2e72ad072a7372a15729b972,
        0x95c72901728a57284a727f0727967273c726e27268a72631725d9725817252a7,
        0x24d37247d72427723d17237c72327722d27227e7222a721d77218472131720df,
        0x7208d7203b71fea71f9971f4871ef871ea871e5971e0a71dbb71d6c71d1e71cd,
        0x071c8371c3671be971b9c71b5071b0471ab971a6d71a22719d87198d71943718,
        0xfa718b0718677181e717d67178d71746716fe716b77166f71629715e27159c71,
        0x55671510714cb7148671441713fc713b87137471330712ed712a971266712247,
        0x11e17119f7115d7111b710da71098710577101770fd670f9670f5670f1670ed6,
        0x70e9770e5870e1970ddb70d9c70d5e70d2070ce270ca570c6870c2b70bee70bb,
        0x170b7570b3970afd70ac170a8570a4a70a0f709d4709997095f70925708eb708,
        0xb1708777083e70804707cb707937075a70721706e9706b170679706427060a70,
        0x5d37059c705657052e704f7704c17048b704557041f703e9703b47037e703497,
        0x0314702e0702ab70277702427020e701da701a770173701407010d700d9700a7,
        0x70074700417000f6ffdd6ffab6ff796ff476ff156fee46feb36fe816fe516fe2,
        0x06fdef6fdbf6fd8e6fd5e6fd2e6fcfe6fcce6fc9f6fc6f6fc406fc116fbe26fb,
        0xb36fb846fb566fb276faf96facb6fa9d6fa6f6fa416fa146f9e66f9b96f98c6f,
        0x95f6f9326f9056f8d96f8ac6f8806f8546f8286f7fc6f7d06f7a46f7796f74d6,
        0xf7226f6f76f6cc6f6a16f6766f64c6f6216f5f76f5cc6f5a26f5786f54e6f525,
        0x6f4fb6f4d26f4a86f47f6f4566f42d6f4046f3db6f3b26f38a6f3616f3396f31,
        0x16f2e96f2c16f2996f2716f24a6f2226f1fb6f1d36f1ac6f1856f15e6f1386f1,
        0x116f0ea6f0c46f09d6f0776f0516f02b6f0056efdf6efb96ef946ef6e6ef496e,
        0xf236eefe6eed96eeb46ee8f6ee6b6ee466ee216edfd6edd86edb46ed906ed6c6,
        0xed486ed246ed006ecdd6ecb96ec966ec726ec4f6ec2c6ec096ebe66ebc36eba0,
        0x6eb7e6eb5b6eb386eb166eaf46ead26eaaf6ea8d6ea6b6ea4a6ea286ea066e9e,
        0x56e9c36e9a26e9816e95f6e93e6e91d6e8fc6e8dc6e8bb6e89a6e87a6e8596e8,
        0x396e8196e7f86e7d86e7b86e7986e7796e7596e7396e71a6e6fa6e6db6e6bb6e,
        0x69c6e67d6e65e6e63f6e6206e6016e5e26e5c46e5a56e5876e5686e54a6e52c6,
        0xe50e6e4f06e4d26e4b46e4966e4786e45a6e43d6e41f6e4026e3e56e3c76e3aa,
        0x6e38d6e3706e3536e3366e3196e2fd6e2e06e2c36e2a76e28b6e26e6e2526e23,
        0x66e21a6e1fe6e1e26e1c66e1aa6e18e6e1736e1576e13c6e1206e1056e0ea6e0,
        0xce6e0b36e0986e07d6e0626e0476e02d6e0126dff76dfdd6dfc26dfa86df8e6d,
        0xf736df596df3f6df256df0b6def16ded76debe6dea46de8a6de716de576de3e6,
        0xde256de0b6ddf26ddd96ddc06dda76dd8e6dd756dd5c6dd446dd2b6dd126dcfa,
        0x6dce16dcc96dcb16dc986dc806dc686dc506dc386dc206dc086dbf06dbd96dbc,
        0x16dba96db926db7a6db636db4c6db346db1d6db066daef6dad86dac16daaa6da,
        0x936da7d6da666da4f6da396da226da0c6d9f56d9df6d9c96d9b36d99d6d9876d,
        0x9716d95b6d9456d92f6d9196d9036d8ee6d8d86d8c36d8ad6d8986d8836d86d6,
        0xd8586d8436d82e6d8196d8046d7ef6d7da6d7c56d7b16d79c6d7876d7736d75e,
        0x6d74a6d7366d7216d70d6d6f96d6e56d6d16d6bd6d6a96d6956d6816d66d6d65,
        0xa6d6466d6326d61f6d60b6d5f86d5e46d5d16d5be6d5ab6d5986d5846d5716d5,
        0x5e6d54c6d5396d5266d5136d5016d4ee6d4db6d4c96d4b66d4a46d4926d47f6d,
        0x46d6d45b6d4496d4376d4256d4136d4016d3ef6d3dd6d3cb6d3ba6d3a86d3976,
        0xd3856d3746d3626d3516d3406d32e6d31d6d30c6d2fb6d2ea6d2d96d2c86d2b7,
        0x6d2a66d2966d2856d2746d2646d2536d2436d2326d2226d2126d2016d1f16d1e,
        0x16d1d16d1c16d1b16d1a16d1916d1816d1716d1626d1526d1426d1336d1236d1,
        0x146d1046d0f56d0e66d0d66d0c76d0b86d0a96d09a6d08b6d07c6d06d6d05e6d,
        0x04f6d0416d0326d0236d0156d0066cff86cfe96cfdb6cfcd6cfbe6cfb06cfa26,
        0xcf946cf866cf786cf6a6cf5c6cf4e6cf406cf336cf256cf176cf0a6cefc6ceef,
        0x6cee16ced46cec76ceb96ceac6ce9f6ce926ce856ce786ce6b6ce5e6ce516ce4,
        0x46ce376ce2a6ce1e6ce116ce056cdf86cdec6cddf6cdd36cdc66cdba6cdae6cd,
        0xa26cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd366cd2b6cd1f6cd146c,
        0xd086ccfd6ccf16cce66ccdb6cccf6ccc46ccb96ccae6cca36cc986cc8d6cc826,
        0xcc776cc6c6cc616cc576cc4c6cc416cc376cc2c6cc226cc176cc0d6cc036cbf9,
        0x6cbee6cbe46cbda6cbd06cbc66cbbc6cbb26cba86cb9e6cb956cb8b6cb816cb7,
        0x86cb6e6cb656cb5b6cb526cb486cb3f6cb366cb2d6cb236cb1a6cb116cb086ca,
        0xff6caf66caee6cae56cadc6cad36cacb6cac26cab96cab16caa96caa06ca986c,
        0xa8f6ca876ca7f6ca776ca6f6ca676ca5f6ca576ca4f6ca476ca3f6ca376ca306,
        0xca286ca216ca196ca116ca0a6ca036c9fb6c9f46c9ed6c9e66c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b56c9ae6c9a76c9a06c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9676c9606c95a6c9546c94e6c9486c9426c93d6c9376c9316c9,
        0x2b6c9266c9206c91a6c9156c9106c90a6c9056c9006c8fa6c8f56c8f06c8eb6c,
        0x8e66c8e16c8dc6c8d76c8d26c8ce6c8c96c8c46c8c06c8bb6c8b66c8b26c8ae6,
        0xc8a96c8a56c8a16c89d6c8986c8946c8906c88c6c8896c8856c8816c87d6c879,
        0x6c8766c8726c86f6c86b6c8686c8646c8616c85e6c85b6c8576c8546c8516c84,
        0xe6c84b6c8486c8466c8436c8406c83d6c83b6c8386c8366c8336c8316c82f6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773ff773f9773ef773de773c9773af7738f7736a7734077311772de772a57726,
        0x877227771e17719677148770f57709e7704476fe676f8576f2076eb876e4c76d,
        0xde76d6d76cf976c8376c0a76b8f76b1176a9276a117698e7690976882767fa76,
        0x771766e67665a765cd76540764b17642176391763007626e761dc76149760b67,
        0x602375f8f75efc75e6775dd375d3f75cab75c1775b8375aef75a5b759c775934,
        0x758a17580e7577b756e975657755c675535754a47541475384752f575266751d,
        0x77514a750bc7503074fa374f1874e8d74e0274d7874cef74c6674bde74b5774a,
        0xd074a49749c47493f748ba74836747b374731746af7462e745ad7452d744ae74,
        0x42f743b174333742b67423a741bf74144740c97404f73fd673f5e73ee673e6f7,
        0x3df873d8273d0d73c9873c2373bb073b3d73aca73a58739e7739767390673897,
        0x73828737b97374b736de7367173605735997352e734c373459733f0733877331,
        0xe732b67324f731e8731827311c730b67305172fed72f8972f2672ec372e6072d,
        0xfe72d9d72d3c72cdb72c7b72c1b72bbc72b5d72aff72aa172a44729e77298b72,
        0x92e728d3728787281d727c2727697270f726b67265d72605725ad72556724ff7,
        0x24a872452723fc723a672351722fc722a87225472200721ad7215a72108720b6,
        0x720647201271fc171f7071f2071ed071e8071e3171de271d9371d4571cf771ca,
        0x971c5c71c0f71bc271b7671b2a71ade71a9371a48719fd719b2719687191e718,
        0xd57188c71843717fa717b27176971722716da716937164c71605715bf7157971,
        0x533714ee714a8714637141f713da71396713527130e712cb7128871245712027,
        0x11c07117e7113c710fa710b9710787103770ff670fb670f7670f3670ef670eb7,
        0x70e7870e3970dfa70dbb70d7d70d3f70d0170cc470c8670c4970c0c70bcf70b9,
        0x370b5770b1b70adf70aa370a6870a2d709f2709b77097c7094270908708ce708,
        0x947085a70821707e8707af707767073e70705706cd706957065d70626705ee70,
        0x5b7705807054970513704dc704a6704707043a70404703ce70399703647032f7,
        0x02fa702c5702917025c70228701f4701c17018d7015970126700f3700c07008d,
        0x7005b700286fff66ffc46ff926ff606ff2e6fefd6fecb6fe9a6fe696fe386fe0,
        0x76fdd76fda66fd766fd466fd166fce66fcb76fc876fc586fc286fbf96fbca6fb,
        0x9c6fb6d6fb3f6fb106fae26fab46fa866fa586fa2b6f9fd6f9d06f9a36f9756f,
        0x9486f91c6f8ef6f8c26f8966f86a6f83e6f8126f7e66f7ba6f78e6f7636f7386,
        0xf70c6f6e16f6b66f68c6f6616f6366f60c6f5e26f5b76f58d6f5636f53a6f510,
        0x6f4e66f4bd6f4946f46a6f4416f4186f3ef6f3c76f39e6f3766f34d6f3256f2f,
        0xd6f2d56f2ad6f2856f25d6f2366f20e6f1e76f1c06f1996f1726f14b6f1246f0,
        0xfe6f0d76f0b16f08a6f0646f03e6f0186eff26efcc6efa76ef816ef5b6ef366e,
        0xf116eeec6eec76eea26ee7d6ee586ee346ee0f6edeb6edc66eda26ed7e6ed5a6,
        0xed366ed126ecef6eccb6eca76ec846ec616ec3d6ec1a6ebf76ebd46ebb26eb8f,
        0x6eb6c6eb4a6eb276eb056eae36eac06ea9e6ea7c6ea5b6ea396ea176e9f66e9d,
        0x46e9b36e9916e9706e94f6e92e6e90d6e8ec6e8cb6e8ab6e88a6e86a6e8496e8,
        0x296e8096e7e86e7c86e7a86e7886e7696e7496e7296e70a6e6ea6e6cb6e6ac6e,
        0x68c6e66d6e64e6e62f6e6116e5f26e5d36e5b46e5966e5786e5596e53b6e51d6,
        0xe4ff6e4e16e4c36e4a56e4876e4696e44c6e42e6e4116e3f36e3d66e3b96e39c,
        0x6e37e6e3616e3456e3286e30b6e2ee6e2d26e2b56e2996e27c6e2606e2446e22,
        0x86e20c6e1f06e1d46e1b86e19c6e1806e1656e1496e12e6e1126e0f76e0dc6e0,
        0xc16e0a66e08b6e0706e0556e03a6e01f6e0056dfea6dfd06dfb56df9b6df816d,
        0xf666df4c6df326df186defe6dee46deca6deb16de976de7e6de646de4b6de316,
        0xde186ddff6dde56ddcc6ddb36dd9a6dd816dd696dd506dd376dd1f6dd066dcee,
        0x6dcd56dcbd6dca46dc8c6dc746dc5c6dc446dc2c6dc146dbfc6dbe56dbcd6dbb,
        0x56db9e6db866db6f6db576db406db296db126dafb6dae46dacd6dab66da9f6da,
        0x886da716da5b6da446da2e6da176da016d9ea6d9d46d9be6d9a86d9926d97c6d,
        0x9666d9506d93a6d9246d90e6d8f96d8e36d8ce6d8b86d8a36d88d6d8786d8636,
        0xd84e6d8386d8236d80e6d7fa6d7e56d7d06d7bb6d7a66d7926d77d6d7696d754,
        0x6d7406d72c6d7176d7036d6ef6d6db6d6c76d6b36d69f6d68b6d6776d6636d65,
        0x06d63c6d6296d6156d6026d5ee6d5db6d5c86d5b46d5a16d58e6d57b6d5686d5,
        0x556d5426d52f6d51d6d50a6d4f76d4e56d4d26d4c06d4ad6d49b6d4886d4766d,
        0x4646d4526d4406d42e6d41c6d40a6d3f86d3e66d3d46d3c36d3b16d39f6d38e6,
        0xd37c6d36b6d35a6d3486d3376d3266d3156d3036d2f26d2e16d2d16d2c06d2af,
        0x6d29e6d28d6d27d6d26c6d25b6d24b6d23b6d22a6d21a6d2096d1f96d1e96d1d,
        0x96d1c96d1b96d1a96d1996d1896d1796d1696d15a6d14a6d13b6d12b6d11b6d1,
        0x0c6d0fd6d0ed6d0de6d0cf6d0c06d0b16d0a16d0926d0836d0756d0666d0576d,
        0x0486d0396d02b6d01c6d00e6cfff6cff16cfe26cfd46cfc66cfb76cfa96cf9b6,
        0xcf8d6cf7f6cf716cf636cf556cf476cf3a6cf2c6cf1e6cf116cf036cef56cee8,
        0x6cedb6cecd6cec06ceb36cea56ce986ce8b6ce7e6ce716ce646ce576ce4a6ce3,
        0xe6ce316ce246ce176ce0b6cdfe6cdf26cde56cdd96cdcd6cdc06cdb46cda86cd,
        0x9c6cd906cd846cd786cd6c6cd606cd546cd486cd3c6cd316cd256cd196cd0e6c,
        0xd026ccf76ccec6cce06ccd56ccca6ccbe6ccb36cca86cc9d6cc926cc876cc7c6,
        0xcc726cc676cc5c6cc516cc476cc3c6cc326cc276cc1d6cc126cc086cbfe6cbf3,
        0x6cbe96cbdf6cbd56cbcb6cbc16cbb76cbad6cba36cb9a6cb906cb866cb7d6cb7,
        0x36cb696cb606cb566cb4d6cb446cb3a6cb316cb286cb1f6cb166cb0d6cb046ca,
        0xfb6caf26cae96cae06cad86cacf6cac66cabe6cab56caad6caa46ca9c6ca946c,
        0xa8b6ca836ca7b6ca736ca6b6ca636ca5b6ca536ca4b6ca436ca3b6ca346ca2c6,
        0xca246ca1d6ca156ca0e6ca066c9ff6c9f86c9f06c9e96c9e26c9db6c9d46c9cd,
        0x6c9c66c9bf6c9b86c9b16c9ab6c9a46c99d6c9976c9906c9896c9836c97d6c97,
        0x66c9706c96a6c9646c95d6c9576c9516c94b6c9456c93f6c93a6c9346c92e6c9,
        0x286c9236c91d6c9186c9126c90d6c9076c9026c8fd6c8f86c8f36c8ed6c8e86c,
        0x8e36c8de6c8da6c8d56c8d06c8cb6c8c66c8c26c8bd6c8b96c8b46c8b06c8ab6,
        0xc8a76c8a36c89f6c89b6c8966c8926c88e6c88a6c8876c8836c87f6c87b6c878,
        0x6c8746c8706c86d6c8696c8666c8636c85f6c85c6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8416c83f6c83c6c83a6c8376c8356c8326c8306c82d6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 189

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
        checkHeight grid (reachTick 146 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 189 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 189 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 189 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 189 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 189 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 189 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P189
