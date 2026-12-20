import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfd77bf277be177bc977bab77b8677b5b77b2977af177ab377a6f77a2,
        0x5779d67798177926778c777863777fa7778d7771b776a57762b775ae7752c774,
        0xa877420773967730877278771e677151770bb7702276f8876eeb76e4e76daf76,
        0xd0e76c6d76bcb76b2776a83769df7693a76894767ee76747766a1765fa765537,
        0x64ac764057635f762b8762117616b760c57602075f7b75ed675e3275d8f75ceb,
        0x75c4975ba775b0575a64759c47592575886757e87574a756ae7561275576754d,
        0xc75442753a9753117527a751e37514d750b87502474f9174efe74e6c74ddb74d,
        0x4b74cbc74c2d74b9f74b1274a86749fa74970748e67485d747d57474d746c674,
        0x640745bb74537744b374430743ae7432d742ac7422c741ad7412f740b1740347,
        0x3fb873f3c73ec173e4773dcd73d5573cdc73c6573bee73b7873b0373a8e73a1a,
        0x739a673933738c173850737df7376e736fe7368f73621735b373546734d97346,
        0xd73401733967332c732c273259731f07318873120730b97305272fec72f8772f,
        0x2272ebe72e5a72df672d9372d3172ccf72c6e72c0d72bac72b4c72aed72a8e72,
        0xa2f729d17297472917728ba7285e72802727a77274c726f1726977263e725e47,
        0x258c72533724dc724847242d723d6723807232a722d5722807222b721d772183,
        0x7212f720dc720897203771fe571f9371f4271ef171ea171e5071e0071db171d6,
        0x271d1371cc571c7671c2971bdb71b8e71b4171af571aa971a5d71a11719c6719,
        0x7b71931718e77189d718537180a717c17177871730716e8716a0716587161171,
        0x5ca715847153d714f7714b17146c71427713e27139d7135971315712d17128d7,
        0x124a71207711c4711817113f710fd710bb7107a7103870ff770fb770f7670f36,
        0x70ef670eb670e7670e3770df870db970d7a70d3c70cfe70cc070c8270c4570c0,
        0x870bcb70b8e70b5170b1570ad970a9d70a6170a26709ea709af709747093a708,
        0xff708c57088b7085170818707de707a57076c70733706fb706c27068a7065270,
        0x61a705e3705ab705747053d70506704d070499704637042d703f7703c17038b7,
        0x035670321702ec702b7702827024e70219701e5701b17017d7014a70116700e3,
        0x700b07007d7004a700186ffe56ffb36ff816ff4f6ff1d6feeb6feba6fe886fe5,
        0x76fe266fdf56fdc56fd946fd646fd346fd036fcd46fca46fc746fc456fc156fb,
        0xe66fbb76fb886fb5a6fb2b6fafc6face6faa06fa726fa446fa166f9e96f9bb6f,
        0x98e6f9616f9346f9076f8da6f8ae6f8816f8556f8296f7fd6f7d16f7a56f7796,
        0xf74e6f7226f6f76f6cc6f6a16f6766f64b6f6206f5f66f5cc6f5a16f5776f54d,
        0x6f5236f4fa6f4d06f4a66f47d6f4546f42b6f4026f3d96f3b06f3876f35f6f33,
        0x66f30e6f2e66f2be6f2966f26e6f2466f21f6f1f76f1d06f1a96f1816f15a6f1,
        0x336f10d6f0e66f0bf6f0996f0736f04c6f0266f0006efda6efb46ef8f6ef696e,
        0xf446ef1e6eef96eed46eeaf6ee8a6ee656ee406ee1b6edf76edd26edae6ed8a6,
        0xed666ed426ed1e6ecfa6ecd66ecb36ec8f6ec6c6ec486ec256ec026ebdf6ebbc,
        0x6eb996eb766eb546eb316eb0f6eaec6eaca6eaa86ea866ea646ea426ea206e9f,
        0xf6e9dd6e9bb6e99a6e9796e9576e9366e9156e8f46e8d36e8b36e8926e8716e8,
        0x516e8316e8106e7f06e7d06e7b06e7906e7706e7506e7306e7116e6f16e6d26e,
        0x6b26e6936e6746e6556e6366e6176e5f86e5d96e5bb6e59c6e57d6e55f6e5416,
        0xe5226e5046e4e66e4c86e4aa6e48c6e46e6e4516e4336e4166e3f86e3db6e3bd,
        0x6e3a06e3836e3666e3496e32c6e30f6e2f36e2d66e2b96e29d6e2806e2646e24,
        0x86e22c6e20f6e1f36e1d76e1bc6e1a06e1846e1686e14d6e1316e1166e0fa6e0,
        0xdf6e0c46e0a96e08e6e0736e0586e03d6e0226e0076dfed6dfd26dfb86df9d6d,
        0xf836df696df4e6df346df1a6df006dee66decd6deb36de996de7f6de666de4c6,
        0xde336de1a6de006dde76ddce6ddb56dd9c6dd836dd6a6dd516dd386dd206dd07,
        0x6dcef6dcd66dcbe6dca56dc8d6dc756dc5d6dc456dc2d6dc156dbfd6dbe56dbc,
        0xe6dbb66db9e6db876db6f6db586db416db296db126dafb6dae46dacd6dab66da,
        0x9f6da886da716da5b6da446da2d6da176da016d9ea6d9d46d9be6d9a76d9916d,
        0x97b6d9656d94f6d9396d9246d90e6d8f86d8e36d8cd6d8b76d8a26d88d6d8776,
        0xd8626d84d6d8386d8236d80e6d7f96d7e46d7cf6d7ba6d7a56d7916d77c6d768,
        0x6d7536d73f6d72a6d7166d7026d6ee6d6da6d6c56d6b16d69d6d68a6d6766d66,
        0x26d64e6d63b6d6276d6146d6006d5ed6d5d96d5c66d5b36d5a06d58c6d5796d5,
        0x666d5536d5406d52e6d51b6d5086d4f56d4e36d4d06d4be6d4ab6d4996d4866d,
        0x4746d4626d4506d43e6d42c6d41a6d4086d3f66d3e46d3d26d3c06d3af6d39d6,
        0xd38c6d37a6d3696d3576d3466d3356d3236d3126d3016d2f06d2df6d2ce6d2bd,
        0x6d2ac6d29c6d28b6d27a6d26a6d2596d2486d2386d2286d2176d2076d1f76d1e,
        0x66d1d66d1c66d1b66d1a66d1966d1866d1776d1676d1576d1476d1386d1286d1,
        0x196d1096d0fa6d0eb6d0db6d0cc6d0bd6d0ae6d09f6d0906d0816d0726d0636d,
        0x0546d0456d0376d0286d0196d00b6cffc6cfee6cfdf6cfd16cfc36cfb46cfa66,
        0xcf986cf8a6cf7c6cf6e6cf606cf526cf446cf376cf296cf1b6cf0e6cf006cef2,
        0x6cee56ced86ceca6cebd6ceb06cea26ce956ce886ce7b6ce6e6ce616ce546ce4,
        0x76ce3a6ce2e6ce216ce146ce086cdfb6cdef6cde26cdd66cdc96cdbd6cdb16cd,
        0xa56cd996cd8c6cd806cd746cd686cd5d6cd516cd456cd396cd2e6cd226cd166c,
        0xd0b6ccff6ccf46cce86ccdd6ccd26ccc76ccbb6ccb06cca56cc9a6cc8f6cc846,
        0xcc796cc6e6cc646cc596cc4e6cc446cc396cc2f6cc246cc1a6cc0f6cc056cbfb,
        0x6cbf06cbe66cbdc6cbd26cbc86cbbe6cbb46cbaa6cba06cb976cb8d6cb836cb7,
        0x96cb706cb666cb5d6cb536cb4a6cb416cb376cb2e6cb256cb1c6cb136cb0a6cb,
        0x016caf86caef6cae66cadd6cad56cacc6cac36cabb6cab26caaa6caa16ca996c,
        0xa916ca896ca806ca786ca706ca686ca606ca586ca506ca486ca406ca396ca316,
        0xca296ca226ca1a6ca136ca0b6ca046c9fc6c9f56c9ee6c9e76c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b66c9af6c9a86c9a16c99b6c9946c98e6c9876c9816c97,
        0xa6c9746c96e6c9676c9616c95b6c9556c94f6c9496c9436c93d6c9376c9326c9,
        0x2c6c9266c9216c91b6c9166c9106c90b6c9056c9006c8fb6c8f66c8f06c8eb6c,
        0x8e66c8e16c8dc6c8d86c8d36c8ce6c8c96c8c56c8c06c8bb6c8b76c8b26c8ae6,
        0xc8aa6c8a56c8a16c89d6c8996c8956c8916c88d6c8896c8856c8816c87d6c87a,
        0x6c8766c8726c86f6c86b6c8686c8656c8616c85e6c85b6c8586c8546c8516c84,
        0xe6c84b6c8496c8466c8436c8406c83e6c83b6c8386c8366c8336c8316c82f6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfe77bf777bea77bd577bba77b9977b7177b4277b0d77ad277a9177a4a779f,
        0xd779ab77953778f7778957782e777c377753776df77668775ec7756d774ea774,
        0x64773db7734f772c07722f7719b771067706e76fd476f3976e9c76dfe76d5e76,
        0xcbd76c1c76b7976ad576a317698c768e6768407679a766f47664d765a6764ff7,
        0x6458763b17630b76264761be761187607275fcd75f2875e8475de075d3d75c9a,
        0x75bf775b5675ab575a1475974758d57583775799756fc7565f755c4755297548,
        0xf753f57535d752c57522e75198751037506e74fda74f4774eb574e2374d9374d,
        0x0374c7474be674b5874acc74a40749b57492b748a174819747917470a7468374,
        0x5fe74579744f574472743ef7436d742ec7426c741ec7416e740f07407273ff57,
        0x3f7a73efe73e8473e0a73d9173d1873ca073c2973bb373b3d73ac873a54739e0,
        0x7396d738fa7388873817737a673736736c773658735ea7357c7350f734a37343,
        0x7733cc73361732f77328d73224731bc73154730ec730867301f72fba72f5472e,
        0xf072e8b72e2872dc572d6272d0072c9e72c3d72bdc72b7c72b1c72abd72a5e72,
        0xa00729a272945728e87288c72830727d4727797271e726c47266a72611725b87,
        0x255f72507724b07245872402723ab72355722ff722aa7225572201721ad72159,
        0x72106720b3720607200e71fbc71f6b71f1971ec971e7871e2871dd971d8971d3,
        0xa71cec71c9d71c4f71c0271bb571b6871b1b71acf71a8371a37719ec719a1719,
        0x567190c718c2718787182e717e57179c717547170c716c47167c71635715ee71,
        0x5a7715607151a714d47148f7144971404713bf7137b71337712f3712af7126b7,
        0x1228711e5711a3711607111e710dc7109a710597101870fd770f9670f5670f16,
        0x70ed670e9670e5770e1770dd870d9a70d5b70d1d70cdf70ca170c6470c2670be,
        0x970bac70b6f70b3370af770abb70a7f70a4370a08709cd70992709577091d708,
        0xe2708a87086e70835707fb707c2707897075070717706df706a67066e7063670,
        0x5ff705c7705907055970522704eb704b47047e7044870412703dc703a6703717,
        0x033b70306702d17029d7026870234701ff701cb701977016470130700fd700c9,
        0x7009670064700316fffe6ffcc6ff9a6ff686ff366ff046fed26fea16fe706fe3,
        0xf6fe0e6fddd6fdac6fd7c6fd4c6fd1b6fceb6fcbc6fc8c6fc5c6fc2d6fbfe6fb,
        0xcf6fba06fb716fb426fb146fae56fab76fa896fa5b6fa2d6fa006f9d26f9a56f,
        0x9776f94a6f91d6f8f16f8c46f8976f86b6f83f6f8136f7e76f7bb6f78f6f7636,
        0xf7386f70c6f6e16f6b66f68b6f6606f6366f60b6f5e16f5b66f58c6f5626f538,
        0x6f50e6f4e56f4bb6f4926f4686f43f6f4166f3ed6f3c46f39c6f3736f34b6f32,
        0x26f2fa6f2d26f2aa6f2826f25a6f2326f20b6f1e36f1bc6f1956f16e6f1476f1,
        0x206f0f96f0d36f0ac6f0866f05f6f0396f0136efed6efc76efa26ef7c6ef566e,
        0xf316ef0c6eee66eec16ee9c6ee776ee526ee2e6ee096ede56edc06ed9c6ed786,
        0xed546ed306ed0c6ece86ecc46eca16ec7d6ec5a6ec376ec146ebf06ebcd6ebab,
        0x6eb886eb656eb426eb206eafe6eadb6eab96ea976ea756ea536ea316ea0f6e9e,
        0xe6e9cc6e9ab6e9896e9686e9476e9266e9056e8e46e8c36e8a26e8826e8616e8,
        0x416e8206e8006e7e06e7c06e7a06e7806e7606e7406e7216e7016e6e16e6c26e,
        0x6a36e6836e6646e6456e6266e6076e5e96e5ca6e5ab6e58d6e56e6e5506e5316,
        0xe5136e4f56e4d76e4b96e49b6e47d6e4606e4426e4246e4076e3e96e3cc6e3af,
        0x6e3926e3756e3586e33b6e31e6e3016e2e46e2c86e2ab6e28f6e2726e2566e23,
        0xa6e21d6e2016e1e56e1c96e1ae6e1926e1766e15a6e13f6e1236e1086e0ed6e0,
        0xd16e0b66e09b6e0806e0656e04a6e02f6e0156dffa6dfdf6dfc56dfaa6df906d,
        0xf766df5c6df416df276df0d6def36ded96dec06dea66de8c6de736de596de406,
        0xde266de0d6ddf46ddda6ddc16dda86dd8f6dd766dd5e6dd456dd2c6dd146dcfb,
        0x6dce26dcca6dcb26dc996dc816dc696dc516dc396dc216dc096dbf16dbd96dbc,
        0x26dbaa6db926db7b6db646db4c6db356db1e6db066daef6dad86dac16daaa6da,
        0x946da7d6da666da4f6da396da226da0c6d9f56d9df6d9c96d9b36d99c6d9866d,
        0x9706d95a6d9446d92e6d9196d9036d8ed6d8d86d8c26d8ad6d8976d8826d86d6,
        0xd8576d8426d82d6d8186d8036d7ee6d7d96d7c56d7b06d79b6d7866d7726d75d,
        0x6d7496d7356d7206d70c6d6f86d6e46d6cf6d6bb6d6a76d6946d6806d66c6d65,
        0x86d6446d6316d61d6d60a6d5f66d5e36d5d06d5bc6d5a96d5966d5836d5706d5,
        0x5d6d54a6d5376d5246d5116d4ff6d4ec6d4d96d4c76d4b46d4a26d4906d47d6d,
        0x46b6d4596d4476d4356d4236d4116d3ff6d3ed6d3db6d3c96d3b86d3a66d3946,
        0xd3836d3716d3606d34f6d33d6d32c6d31b6d30a6d2f96d2e86d2d76d2c66d2b5,
        0x6d2a46d2936d2836d2726d2616d2516d2406d2306d21f6d20f6d1ff6d1ef6d1d,
        0xe6d1ce6d1be6d1ae6d19e6d18e6d17f6d16f6d15f6d14f6d1406d1306d1216d1,
        0x116d1026d0f26d0e36d0d46d0c46d0b56d0a66d0976d0886d0796d06a6d05b6d,
        0x04d6d03e6d02f6d0216d0126d0036cff56cfe76cfd86cfca6cfbc6cfad6cf9f6,
        0xcf916cf836cf756cf676cf596cf4b6cf3d6cf306cf226cf146cf076cef96ceec,
        0x6cede6ced16cec36ceb66cea96ce9c6ce8f6ce826ce746ce686ce5b6ce4e6ce4,
        0x16ce346ce276ce1b6ce0e6ce016cdf56cde86cddc6cdd06cdc36cdb76cdab6cd,
        0x9f6cd936cd866cd7a6cd6e6cd636cd576cd4b6cd3f6cd336cd286cd1c6cd116c,
        0xd056ccfa6ccee6cce36ccd76cccc6ccc16ccb66ccab6cca06cc956cc8a6cc7f6,
        0xcc746cc696cc5e6cc546cc496cc3e6cc346cc296cc1f6cc146cc0a6cc006cbf5,
        0x6cbeb6cbe16cbd76cbcd6cbc36cbb96cbaf6cba56cb9b6cb926cb886cb7e6cb7,
        0x56cb6b6cb626cb586cb4f6cb456cb3c6cb336cb2a6cb216cb176cb0e6cb056ca,
        0xfc6caf46caeb6cae26cad96cad06cac86cabf6cab76caae6caa66ca9d6ca956c,
        0xa8d6ca846ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca356ca2d6,
        0xca256ca1e6ca166ca0f6ca076ca006c9f96c9f16c9ea6c9e36c9dc6c9d56c9ce,
        0x6c9c76c9c06c9b96c9b26c9ab6c9a56c99e6c9976c9916c98a6c9846c97d6c97,
        0x76c9716c96a6c9646c95e6c9586c9526c94c6c9466c9406c93a6c9346c92f6c9,
        0x296c9236c91e6c9186c9136c90d6c9086c9036c8fd6c8f86c8f36c8ee6c8e96c,
        0x8e46c8df6c8da6c8d56c8d06c8cc6c8c76c8c26c8be6c8b96c8b56c8b06c8ac6,
        0xc8a76c8a36c89f6c89b6c8976c8936c88f6c88b6c8876c8836c87f6c87b6c878,
        0x6c8746c8716c86d6c86a6c8666c8636c8606c85c6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 191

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
        checkHeight grid (reachTick 146 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 191 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 191 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 191 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 191 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 191 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 191 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P191
