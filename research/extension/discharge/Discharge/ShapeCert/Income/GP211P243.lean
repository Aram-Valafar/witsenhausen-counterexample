import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bfe84bf884bee84be084bce84bb984b9f84b8284b6184b3d84b1484ae,
        0x984aba84a8784a5284a19849dd8499e8495c84917848d08488684839847ea847,
        0x9984746846f0846998463f845e48458784528844c884466844038439f8433984,
        0x2d28426b84202841998412e840c38405783feb83f7e83f1083ea283e3483dc58,
        0x3d5683ce683c7783c0783b9783b2783ab783a47839d783967838f78388783818,
        0x837a883739836c98365b835ec8357d8350f834a183434833c78335a832ed8328,
        0x183215831aa8313f830d48306a8300082f9782f2e82ec682e5e82df682d8f82d,
        0x2882cc282c5d82bf782b9382b2e82aca82a6782a04829a282940828df8287e82,
        0x81d827bd8275e826ff826a082642825e5825888252b824cf8247382418823be8,
        0x23638230a822b082257821ff821a782150820f9820a28204c81ff681fa181f4d,
        0x81ef881ea481e5181dfe81dab81d5981d0781cb681c6581c1581bc581b7581b2,
        0x681ad781a8981a3a819ed819a08195381906818ba8186e81823817d88178e817,
        0x43816fa816b0816678161e815d68158e81546814ff814b8814718142b813e581,
        0x3a08135a81315812d18128c8124981205811c28117f8113c810fa810b8810768,
        0x103580ff380fb380f7280f3280ef280eb280e7380e3480df580db780d7980d3b,
        0x80cfd80cc080c8380c4680c0980bcd80b9180b5680b1a80adf80aa480a6980a2,
        0xf809f5809bb80981809488090f808d68089d808658082d807f5807bd80785807,
        0x4e80717806e0806aa806748063e80608805d28059d8056780533804fe804c980,
        0x495804618042d803f9803c6803928035f8032d802fa802c78029580263802318,
        0x0200801ce8019d8016c8013b8010a800da800aa800798004a8001a7ffea7ffbb,
        0x7ff8c7ff5d7ff2e7feff7fed17fea27fe747fe467fe187fdeb7fdbd7fd907fd6,
        0x37fd367fd097fcdd7fcb07fc847fc587fc2c7fc007fbd57fba97fb7e7fb537fb,
        0x287fafd7fad27faa87fa7d7fa537fa297f9ff7f9d57f9ac7f9827f9597f9307f,
        0x9077f8de7f8b57f88c7f8647f83b7f8137f7eb7f7c37f79c7f7747f74c7f7257,
        0xf6fe7f6d77f6b07f6897f6627f63c7f6157f5ef7f5c97f5a37f57d7f5577f531,
        0x7f50c7f4e77f4c17f49c7f4777f4527f42d7f4097f3e47f3c07f39b7f3777f35,
        0x37f32f7f30b7f2e87f2c47f2a17f27d7f25a7f2377f2147f1f17f1ce7f1ac7f1,
        0x897f1677f1447f1227f1007f0de7f0bc7f09a7f0787f0577f0357f0147eff37e,
        0xfd17efb07ef8f7ef6f7ef4e7ef2d7ef0d7eeec7eecc7eeac7ee8c7ee6b7ee4c7,
        0xee2c7ee0c7edec7edcd7edad7ed8e7ed6f7ed4f7ed307ed117ecf37ecd47ecb5,
        0x7ec977ec787ec5a7ec3b7ec1d7ebff7ebe17ebc37eba57eb877eb6a7eb4c7eb2,
        0xe7eb117eaf47ead67eab97ea9c7ea7f7ea627ea467ea297ea0c7e9f07e9d37e9,
        0xb77e99b7e97e7e9627e9467e92a7e90e7e8f27e8d77e8bb7e8a07e8847e8697e,
        0x84d7e8327e8177e7fc7e7e17e7c67e7ab7e7907e7767e75b7e7407e7267e70c7,
        0xe6f17e6d77e6bd7e6a37e6897e66f7e6557e63b7e6227e6087e5ee7e5d57e5bb,
        0x7e5a27e5897e5707e5577e53d7e5247e50c7e4f37e4da7e4c17e4a97e4907e47,
        0x87e45f7e4477e42f7e4167e3fe7e3e67e3ce7e3b67e39e7e3867e36f7e3577e3,
        0x3f7e3287e3107e2f97e2e27e2ca7e2b37e29c7e2857e26e7e2577e2407e2297e,
        0x2137e1fc7e1e57e1cf7e1b87e1a27e18b7e1757e15f7e1497e1337e11c7e1067,
        0xe0f07e0db7e0c57e0af7e0997e0847e06e7e0597e0437e02e7e0187e0037dfee,
        0x7dfd97dfc47dfaf7df9a7df857df707df5b7df467df327df1d7df087def47ded,
        0xf7decb7deb77dea27de8e7de7a7de667de527de3e7de2a7de167de027ddee7dd,
        0xda7ddc77ddb37dd9f7dd8c7dd787dd657dd527dd3e7dd2b7dd187dd057dcf27d,
        0xcdf7dccc7dcb97dca67dc937dc807dc6e7dc5b7dc487dc367dc237dc117dbfe7,
        0xdbec7dbda7dbc77dbb57dba37db917db7f7db6d7db5b7db497db377db257db14,
        0x7db027daf07dadf7dacd7dabc7daaa7da997da877da767da657da547da427da3,
        0x17da207da0f7d9fe7d9ed7d9dd7d9cc7d9bb7d9aa7d99a7d9897d9787d9687d9,
        0x577d9477d9367d9267d9167d9067d8f57d8e57d8d57d8c57d8b57d8a57d8957d,
        0x8857d8757d8657d8567d8467d8367d8277d8177d8087d7f87d7e97d7d97d7ca7,
        0xd7bb7d7ab7d79c7d78d7d77e7d76f7d7607d7517d7427d7337d7247d7157d707,
        0x7d6f87d6e97d6da7d6cc7d6bd7d6af7d6a07d6927d6847d6757d6677d6597d64,
        0xa7d63c7d62e7d6207d6127d6047d5f67d5e87d5da7d5cc7d5bf7d5b17d5a37d5,
        0x967d5887d57a7d56d7d55f7d5527d5447d5377d52a7d51d7d50f7d5027d4f57d,
        0x4e87d4db7d4ce7d4c17d4b47d4a77d49a7d48d7d4807d4737d4677d45a7d44d7,
        0xd4417d4347d4287d41b7d40f7d4027d3f67d3ea7d3de7d3d17d3c57d3b97d3ad,
        0x7d3a17d3957d3897d37d7d3717d3657d3597d34d7d3417d3367d32a7d31e7d31,
        0x37d3077d2fc7d2f07d2e57d2d97d2ce7d2c37d2b77d2ac7d2a17d2967d28b7d2,
        0x7f7d2747d2697d25e7d2537d2487d23e7d2337d2287d21d7d2127d2087d1fd7d,
        0x1f37d1e87d1dd7d1d37d1c87d1be7d1b47d1a97d19f7d1957d18a7d1807d1767,
        0xd16c7d1627d1587d14e7d1447d13a7d1307d1267d11c7d1137d1097d0ff7d0f5,
        0x7d0ec7d0e27d0d97d0cf7d0c67d0bc7d0b37d0a97d0a07d0977d08d7d0847d07,
        0xb7d0727d0697d0607d0577d04e7d0457d03c7d0337d02a7d0217d0187d0107d0,
        0x077cffe7cff57cfed7cfe47cfdc7cfd37cfcb7cfc27cfba7cfb27cfa97cfa17c,
        0xf997cf917cf887cf807cf787cf707cf687cf607cf587cf507cf487cf407cf397,
        0xcf317cf297cf217cf1a7cf127cf0b7cf037cefb7cef47ceed7cee57cede7ced6,
        0x7cecf7cec87cec17ceb97ceb27ceab7cea47ce9d7ce967ce8f7ce887ce817ce7,
        0xa7ce737ce6d7ce667ce5f7ce587ce527ce4b7ce457ce3e7ce377ce317ce2b7ce,
        0x247ce1e7ce177ce117ce0b7ce057cdfe7cdf87cdf27cdec7cde67cde07cdda7c,
        0xdd47cdce7cdc87cdc37cdbd7cdb77cdb17cdac7cda67cda07cd9b7cd957cd907,
        0xcd8a7cd857cd7f7cd7a7cd757cd6f7cd6a7cd657cd607cd5b7cd567cd517cd4c,
        0x7cd477cd427cd3d7cd387cd337cd2e7cd297cd257cd207cd1b7cd177cd127cd0,
        0xd7cd097cd047cd007ccfc7ccf77ccf37ccef7ccea7cce67cce27ccde7ccda7cc,
        0xd67ccd27ccce7ccca7ccc67ccc27ccbe7ccba7ccb67ccb37ccaf7ccab7cca87c,
        0xca47cca17cc9d7cc9a7cc967cc937cc8f7cc8c7cc897cc857cc827cc7f7cc7c7,
        0xcc797cc767cc737cc707cc6d7cc6a7cc677cc647cc617cc5f7cc5c7cc597cc57,
        0x7cc547cc517cc4f7cc4c7cc4a7cc487cc457cc437cc417cc3e7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc267cc257cc237cc217cc,
        0x207cc1e7cc1c7cc1b7cc1a7cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bff84bfb84bf384be784bd784bc484bac84b9184b7284b4f84b2984aff84ad,
        0x184aa184a6c84a35849fb849bd8497d84939848f3848ab8486084812847c2847,
        0x6f8471b846c48466c84611845b584557844f88449784434843d18436c8430684,
        0x29f84236841cd84163840f88408d8402183fb483f4783ed983e6b83dfc83d8d8,
        0x3d1e83cae83c3f83bcf83b5f83aef83a7f83a0f8399f8392f838bf8384f837e0,
        0x83770837018369283623835b483546834d88346a833fd8339083323832b78324,
        0xb831df83174831098309f8303582fcb82f6282efa82e9182e2a82dc282d5b82c,
        0xf582c8f82c2a82bc582b6082afc82a9982a36829d3829718290f828ae8284d82,
        0x7ed8278d8272e826cf8267182613825b682559824fd824a182446823eb823908,
        0x2336822dd822848222b821d38217b82124820cd820778202181fcc81f7781f22,
        0x81ece81e7b81e2781dd481d8281d3081cdf81c8e81c3d81bed81b9d81b4d81af,
        0xe81ab081a6181a14819c6819798192c818e08189481849817fe817b381768817,
        0x1e816d58168b81643815fa815b28156a81522814db814958144e81408813c281,
        0x37d81338812f3812af8126a81227811e3811a08115d8111b810d981097810558,
        0x101480fd380f9280f5280f1280ed280e9380e5380e1580dd680d9880d5a80d1c,
        0x80cde80ca180c6480c2880beb80baf80b7380b3880afc80ac180a8780a4c80a1,
        0x2809d88099e809648092b808f2808b9808818084980811807d9807a18076a807,
        0x33806fc806c58068f8065980623805ed805b7805828054d80518804e3804af80,
        0x47b8044780413803df803ac803798034680313802e1802ae8027c8024a802188,
        0x01e7801b6801848015380123800f2800c2800918006180032800027ffd27ffa3,
        0x7ff747ff457ff167fee87feb97fe8b7fe5d7fe2f7fe027fdd47fda77fd7a7fd4,
        0xd7fd207fcf37fcc67fc9a7fc6e7fc427fc167fbea7fbbf7fb937fb687fb3d7fb,
        0x127fae77fabd7fa927fa687fa3e7fa147f9ea7f9c07f9977f96d7f9447f91b7f,
        0x8f27f8c97f8a17f8787f8507f8277f7ff7f7d77f7af7f7887f7607f7397f7117,
        0xf6ea7f6c37f69c7f6767f64f7f6287f6027f5dc7f5b67f5907f56a7f5447f51f,
        0x7f4f97f4d47f4af7f48a7f4657f4407f41b7f3f67f3d27f3ae7f3897f3657f34,
        0x17f31d7f2fa7f2d67f2b27f28f7f26c7f2487f2257f2027f1e07f1bd7f19a7f1,
        0x787f1557f1337f1117f0ef7f0cd7f0ab7f0897f0687f0467f0257f0037efe27e,
        0xfc17efa07ef7f7ef5e7ef3e7ef1d7eefc7eedc7eebc7ee9c7ee7b7ee5b7ee3c7,
        0xee1c7edfc7eddc7edbd7ed9e7ed7e7ed5f7ed407ed217ed027ece37ecc47eca6,
        0x7ec877ec697ec4a7ec2c7ec0e7ebf07ebd27ebb47eb967eb787eb5b7eb3d7eb2,
        0x07eb027eae57eac87eaab7ea8e7ea717ea547ea377ea1b7e9fe7e9e17e9c57e9,
        0xa97e98c7e9707e9547e9387e91c7e9007e8e57e8c97e8ad7e8927e8767e85b7e,
        0x8407e8247e8097e7ee7e7d37e7b87e79e7e7837e7687e74e7e7337e7197e6fe7,
        0xe6e47e6ca7e6b07e6967e67c7e6627e6487e62e7e6157e5fb7e5e27e5c87e5af,
        0x7e5957e57c7e5637e54a7e5317e5187e4ff7e4e67e4ce7e4b57e49c7e4847e46,
        0xb7e4537e43b7e4227e40a7e3f27e3da7e3c27e3aa7e3927e37b7e3637e34b7e3,
        0x347e31c7e3057e2ed7e2d67e2bf7e2a87e2917e27a7e2637e24c7e2357e21e7e,
        0x2077e1f17e1da7e1c37e1ad7e1977e1807e16a7e1547e13e7e1277e1117e0fb7,
        0xe0e67e0d07e0ba7e0a47e08f7e0797e0637e04e7e0387e0237e00e7dff87dfe3,
        0x7dfce7dfb97dfa47df8f7df7a7df657df517df3c7df277df137defe7deea7ded,
        0x57dec17deac7de987de847de707de5c7de487de347de207de0c7ddf87dde47dd,
        0xd17ddbd7dda97dd967dd827dd6f7dd5b7dd487dd357dd227dd0e7dcfb7dce87d,
        0xcd57dcc27dcaf7dc9c7dc8a7dc777dc647dc527dc3f7dc2c7dc1a7dc087dbf57,
        0xdbe37dbd17dbbe7dbac7db9a7db887db767db647db527db407db2e7db1d7db0b,
        0x7daf97dae77dad67dac47dab37daa17da907da7f7da6d7da5c7da4b7da3a7da2,
        0x97da187da077d9f67d9e57d9d47d9c37d9b37d9a27d9917d9817d9707d9607d9,
        0x4f7d93f7d92e7d91e7d90e7d8fd7d8ed7d8dd7d8cd7d8bd7d8ad7d89d7d88d7d,
        0x87d7d86d7d85e7d84e7d83e7d82f7d81f7d80f7d8007d7f07d7e17d7d27d7c27,
        0xd7b37d7a47d7957d7867d7767d7677d7587d7497d73a7d72c7d71d7d70e7d6ff,
        0x7d6f07d6e27d6d37d6c57d6b67d6a87d6997d68b7d67c7d66e7d6607d6527d64,
        0x37d6357d6277d6197d60b7d5fd7d5ef7d5e17d5d37d5c67d5b87d5aa7d59c7d5,
        0x8f7d5817d5747d5667d5597d54b7d53e7d5307d5237d5167d5097d4fb7d4ee7d,
        0x4e17d4d47d4c77d4ba7d4ad7d4a07d4937d4877d47a7d46d7d4607d4547d4477,
        0xd43b7d42e7d4227d4157d4097d3fc7d3f07d3e47d3d77d3cb7d3bf7d3b37d3a7,
        0x7d39b7d38f7d3837d3777d36b7d35f7d3537d3477d33c7d3307d3247d3197d30,
        0xd7d3017d2f67d2ea7d2df7d2d47d2c87d2bd7d2b27d2a67d29b7d2907d2857d2,
        0x7a7d26f7d2647d2597d24e7d2437d2387d22d7d2237d2187d20d7d2027d1f87d,
        0x1ed7d1e37d1d87d1ce7d1c37d1b97d1ae7d1a47d19a7d1907d1857d17b7d1717,
        0xd1677d15d7d1537d1497d13f7d1357d12b7d1217d1177d10e7d1047d0fa7d0f1,
        0x7d0e77d0dd7d0d47d0ca7d0c17d0b77d0ae7d0a57d09b7d0927d0897d0807d07,
        0x67d06d7d0647d05b7d0527d0497d0407d0377d02e7d0257d01d7d0147d00b7d0,
        0x027cffa7cff17cfe97cfe07cfd77cfcf7cfc77cfbe7cfb67cfad7cfa57cf9d7c,
        0xf957cf8c7cf847cf7c7cf747cf6c7cf647cf5c7cf547cf4c7cf447cf3d7cf357,
        0xcf2d7cf257cf1e7cf167cf0e7cf077ceff7cef87cef07cee97cee17ceda7ced3,
        0x7cecb7cec47cebd7ceb67ceaf7cea87cea07ce997ce927ce8b7ce857ce7e7ce7,
        0x77ce707ce697ce627ce5c7ce557ce4e7ce487ce417ce3b7ce347ce2e7ce277ce,
        0x217ce1b7ce147ce0e7ce087ce027cdfb7cdf57cdef7cde97cde37cddd7cdd77c,
        0xdd17cdcb7cdc57cdc07cdba7cdb47cdae7cda97cda37cd9e7cd987cd927cd8d7,
        0xcd887cd827cd7d7cd777cd727cd6d7cd687cd627cd5d7cd587cd537cd4e7cd49,
        0x7cd447cd3f7cd3a7cd357cd317cd2c7cd277cd227cd1e7cd197cd147cd107cd0,
        0xb7cd077cd027ccfe7ccf97ccf57ccf17ccec7cce87cce47cce07ccdc7ccd87cc,
        0xd47ccd07cccc7ccc87ccc47ccc07ccbc7ccb87ccb57ccb17ccad7cca97cca67c,
        0xca27cc9f7cc9b7cc987cc947cc917cc8e7cc8a7cc877cc847cc817cc7e7cc7a7,
        0xcc777cc747cc717cc6e7cc6b7cc687cc667cc637cc607cc5d7cc5b7cc587cc55,
        0x7cc537cc507cc4e7cc4b7cc497cc467cc447cc427cc3f7cc3d7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc257cc247cc227cc207cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc177cc167cc157cc137cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 243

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
        checkHeight grid (reachTick 211 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P243
