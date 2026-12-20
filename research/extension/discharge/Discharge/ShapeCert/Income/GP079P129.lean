import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P129

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000683ff683fb683f5683ec683e1683d3683c3683b16839c683846836a6834,
        0xe683306830f682ec682c76829f68275682496821b681eb681b8681846814d681,
        0x15680da6809e6805f6801f67fdc67f9867f5367f0b67ec267e7767e2a67ddc67,
        0xd8d67d3b67ce967c9467c3f67be867b8f67b3667ada67a7e67a21679c2679626,
        0x79016789f6783c677d8677736770d676a66763f675d66756d67502674976742c,
        0x673bf67352672e467276672076719767127670b66704566fd366f6166eee66e7,
        0xb66e0866d9466d2066cac66c3766bc266b4c66ad766a61669eb66975668fe668,
        0x88668116679a66723666ac66634665bd66546664ce66457663df66368662f066,
        0x2786620166189661126609a6602365fac65f3465ebd65e4665dcf65d5865ce16,
        0x5c6a65bf465b7d65b0765a9165a1b659a56592f658b965844657cf6575a656e5,
        0x65670655fc65587655136549f6542c653b865345652d26525f651ed6517a6510,
        0x8650966502564fb464f4264ed264e6164df164d8064d1164ca164c3264bc264b,
        0x5464ae564a7764a096499b6492d648c064853647e76477a6470e646a26463664,
        0x5cb64560644f56448b64420643b76434d642e36427a64211641a964141640d96,
        0x40716400963fa263f3b63ed563e6e63e0863da363d3d63cd863c7363c0e63baa,
        0x63b4663ae263a7e63a1b639b863955638f3638906382e637cd6376b6370a636a,
        0x963649635e96358863529634c96346a6340b633ac6334e632f06329263234631,
        0xd76317a6311d630c0630646300862fac62f5062ef562e9a62e3f62de562d8a62,
        0xd3062cd662c7d62c2462bca62b7262b1962ac162a6962a11629b9629626290b6,
        0x28b46285e62807627b16275b62706626b06265b62606625b16255d62509624b5,
        0x624616240e623ba6236762314622c26226f6221d621cb6217a62128620d76208,
        0x66203561fe461f9461f4461ef461ea461e5561e0561db661d6761d1961cca61c,
        0x7c61c2e61be061b9361b4561af861aab61a5e61a12619c5619796192d618e261,
        0x8966184b61800617b56176a6171f616d56168b61641615f7615ae615646151b6,
        0x14d26148961441613f8613b06136861320612d9612916124a61203611bc61175,
        0x6112f610e8610a26105c6101760fd160f8b60f4660f0160ebc60e7860e3360de,
        0xf60daa60d6660d2360cdf60c9b60c5860c1560bd260b8f60b4d60b0a60ac860a,
        0x8660a4460a02609c06097f6093e608fc608bc6087b6083a607fa607b96077960,
        0x739606f9606ba6067a6063b605fc605bd6057e6053f60501604c260484604466,
        0x0408603ca6038d6034f60312602d5602986025b6021e601e2601a5601696012d,
        0x600f1600b5600796003e600035ffc75ff8c5ff515ff175fedc5fea15fe675fe2,
        0xd5fdf35fdb95fd7f5fd465fd0c5fcd35fc995fc605fc275fbef5fbb65fb7e5fb,
        0x455fb0d5fad55fa9d5fa655fa2d5f9f65f9be5f9875f9505f9195f8e25f8ab5f,
        0x8755f83e5f8085f7d15f79b5f7655f7305f6fa5f6c45f68f5f65a5f6245f5ef5,
        0xf5ba5f5865f5515f51c5f4e85f4b45f47f5f44b5f4175f3e45f3b05f37c5f349,
        0x5f3165f2e35f2af5f27d5f24a5f2175f1e45f1b25f1805f14e5f11b5f0e95f0b,
        0x85f0865f0545f0235eff15efc05ef8f5ef5e5ef2d5eefc5eecc5ee9b5ee6b5ee,
        0x3a5ee0a5edda5edaa5ed7a5ed4b5ed1b5eceb5ecbc5ec8d5ec5e5ec2f5ec005e,
        0xbd15eba25eb735eb455eb175eae85eaba5ea8c5ea5e5ea305ea035e9d55e9a85,
        0xe97a5e94d5e9205e8f35e8c65e8995e86c5e83f5e8135e7e65e7ba5e78e5e762,
        0x5e7365e70a5e6de5e6b35e6875e65b5e6305e6055e5da5e5af5e5845e5595e52,
        0xe5e5045e4d95e4af5e4845e45a5e4305e4065e3dc5e3b25e3885e35f5e3355e3,
        0x0c5e2e35e2b95e2905e2675e23e5e2155e1ed5e1c45e19c5e1735e14b5e1235e,
        0x0fb5e0d35e0ab5e0835e05b5e0335e00c5dfe45dfbd5df965df6f5df485df215,
        0xdefa5ded35deac5de865de5f5de395de135dded5ddc65dda05dd7b5dd555dd2f,
        0x5dd095dce45dcbe5dc995dc745dc4f5dc2a5dc055dbe05dbbb5db965db725db4,
        0xd5db295db045dae05dabc5da985da745da505da2c5da095d9e55d9c25d99e5d9,
        0x7b5d9585d9355d9115d8ef5d8cc5d8a95d8865d8645d8415d81f5d7fc5d7da5d,
        0x7b85d7965d7745d7525d7305d70e5d6ed5d6cb5d6aa5d6885d6675d6465d6255,
        0xd6045d5e35d5c25d5a15d5815d5605d5405d51f5d4ff5d4df5d4bf5d49e5d47e,
        0x5d45f5d43f5d41f5d3ff5d3e05d3c05d3a15d3825d3635d3435d3245d3055d2e,
        0x75d2c85d2a95d28b5d26c5d24e5d22f5d2115d1f35d1d55d1b75d1995d17b5d1,
        0x5d5d13f5d1225d1045d0e75d0c95d0ac5d08f5d0725d0555d0385d01b5cffe5c,
        0xfe25cfc55cfa85cf8c5cf705cf535cf375cf1b5ceff5cee35cec75ceab5ce905,
        0xce745ce595ce3d5ce225ce065cdeb5cdd05cdb55cd9a5cd7f5cd645cd4a5cd2f,
        0x5cd145ccfa5cce05ccc55ccab5cc915cc775cc5d5cc435cc295cc0f5cbf65cbd,
        0xc5cbc35cba95cb905cb765cb5d5cb445cb2b5cb125caf95cae05cac85caaf5ca,
        0x975ca7e5ca665ca4d5ca355ca1d5ca055c9ed5c9d55c9bd5c9a55c98e5c9765c,
        0x95f5c9475c9305c9195c9015c8ea5c8d35c8bc5c8a55c88f5c8785c8615c84b5,
        0xc8345c81e5c8075c7f15c7db5c7c55c7af5c7995c7835c76d5c7585c7425c72c,
        0x5c7175c7015c6ec5c6d75c6c25c6ad5c6985c6835c66e5c6595c6455c6305c61,
        0xb5c6075c5f35c5de5c5ca5c5b65c5a25c58e5c57a5c5665c5535c53f5c52b5c5,
        0x185c5045c4f15c4de5c4cb5c4b75c4a45c4915c47f5c46c5c4595c4465c4345c,
        0x4215c40f5c3fd5c3ea5c3d85c3c65c3b45c3a25c3905c37f5c36d5c35b5c34a5,
        0xc3385c3275c3165c3045c2f35c2e25c2d15c2c05c2af5c29f5c28e5c27d5c26d,
        0x5c25d5c24c5c23c5c22c5c21c5c20c5c1fc5c1ec5c1dc5c1cc5c1bc5c1ad5c19,
        0xd5c18e5c17f5c16f5c1605c1515c1425c1335c1245c1165c1075c0f85c0ea5c0,
        0xdb5c0cd5c0bf5c0b05c0a25c0945c0865c0785c06b5c05d5c04f5c0425c0345c,
        0x0275c0195c00c5bfff5bff25bfe55bfd85bfcb5bfbe5bfb25bfa55bf985bf8c5,
        0xbf805bf735bf675bf5b5bf4f5bf435bf375bf2b5bf205bf145bf085befd5bef2,
        0x5bee65bedb5bed05bec55beba5beaf5bea45be995be8f5be845be7a5be6f5be6,
        0x55be5b5be505be465be3c5be325be295be1f5be155be0c5be025bdf95bdef5bd,
        0xe65bddd5bdd45bdcb5bdc25bdb95bdb05bda85bd9f5bd975bd8e5bd865bd7e5b,
        0xd765bd6d5bd655bd5e5bd565bd4e5bd465bd3f5bd375bd305bd295bd215bd1a5,
        0xbd135bd0c5bd055bcff5bcf85bcf15bceb5bce45bcde5bcd85bcd15bccb5bcc5,
        0x5bcbf5bcba5bcb45bcae5bca95bca35bc9e5bc985bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc765bc715bc6d5bc685bc645bc605bc5b5bc575bc535bc505bc4c5bc,
        0x485bc445bc415bc3e5bc3a5bc375bc345bc315bc2e5bc2b5bc285bc255bc235b,
        0xc205bc1e5bc1c5bc195bc175bc155bc135bc115bc105bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x683ff683fd683f8683f0683e6683da683cb683ba683a668390683776835c6833,
        0xf68320682fe682d9682b36828a6825f6823268203681d26819e6816968131680,
        0xf7680bc6807e6803f67ffe67fba67f7667f2f67ee767e9c67e5167e0367db467,
        0xd6467d1267cbe67c6967c1367bbb67b6267b0867aac67a4f679f167992679326,
        0x78d06786e6780a677a667740676da676726760a675a167537674cd67461673f5,
        0x673886731b672ad6723e671cf6715f670ee6707d6700c66f9a66f2866eb566e4,
        0x266dce66d5a66ce666c7166bfc66b8766b1266a9c66a26669b066939668c3668,
        0x4c667d56675e666e766670665f9665816650a664926641b663a36632c662b466,
        0x23c661c56614d660d66605e65fe765f7065ef865e8165e0a65d9365d1c65ca56,
        0x5c2f65bb865b4265acc65a55659df6596a658f46587e65809657946571f656aa,
        0x65636655c16554d654d965465653f26537f6530b6529965226651b365141650c,
        0xf6505e64fec64f7b64f0a64e9964e2964db864d4864cd964c6964bfa64b8b64b,
        0x1c64aae64a40649d264964648f76488a6481d647b064744646d86466c6460164,
        0x5956452b644c064456643eb6438264318642af64246641dd641756410d640a56,
        0x403d63fd663f6f63f0863ea163e3b63dd563d7063d0a63ca563c4063bdc63b78,
        0x63b1463ab063a4c639e96398663924638c16385f637fe6379c6373b636da6367,
        0x963619635b863559634f96349a6343a633dc6337d6331f632c16326363205631,
        0xa86314b630ee630926303662fda62f7e62f2362ec762e6c62e1262db762d5d62,
        0xd0362caa62c5062bf762b9e62b4562aed62a9562a3d629e56298e62937628e06,
        0x288962832627dc6278662730626db6268662631625dc6258762533624df6248b,
        0x62437623e4623916233e622eb6229862246621f4621a262151620ff620ae6205,
        0xd6200d61fbc61f6c61f1c61ecc61e7c61e2d61dde61d8f61d4061cf161ca361c,
        0x5561c0761bb961b6c61b1f61ad261a8561a38619ec6199f6195361907618bc61,
        0x87061825617da6178f61745616fa616b0616666161c615d26158961540614f76,
        0x14ae614656141d613d46138c61344612fc612b56126e61226611df6119961152,
        0x6110c610c56107f6103960ff460fae60f6960f2460edf60e9a60e5560e1160dc,
        0xd60d8860d4460d0160cbd60c7a60c3760bf360bb160b6e60b2b60ae960aa760a,
        0x6560a23609e1609a06095e6091d608dc6089b6085a6081a607d9607996075960,
        0x719606da6069a6065b6061b605dc6059d6055f60520604e1604a360465604276,
        0x03e9603ab6036e60331602f3602b6602796023c60200601c3601876014b6010f,
        0x600d3600976005c600205ffe55ffaa5ff6f5ff345fef95febf5fe845fe4a5fe1,
        0x05fdd65fd9c5fd625fd295fcef5fcb65fc7d5fc445fc0b5fbd25fb9a5fb615fb,
        0x295faf15fab95fa815fa495fa115f9da5f9a35f96b5f9345f8fd5f8c75f8905f,
        0x8595f8235f7ed5f7b65f7805f74a5f7155f6df5f6aa5f6745f63f5f60a5f5d55,
        0xf5a05f56b5f5375f5025f4ce5f4995f4655f4315f3fe5f3ca5f3965f3635f32f,
        0x5f2fc5f2c95f2965f2635f2305f1fe5f1cb5f1995f1675f1345f1025f0d15f09,
        0xf5f06d5f03c5f00a5efd95efa85ef775ef465ef155eee45eeb35ee835ee535ee,
        0x225edf25edc25ed925ed625ed335ed035ecd45eca45ec755ec465ec175ebe85e,
        0xbb95eb8b5eb5c5eb2e5eaff5ead15eaa35ea755ea475ea195e9ec5e9be5e9915,
        0xe9635e9365e9095e8dc5e8af5e8825e8565e8295e7fd5e7d05e7a45e7785e74c,
        0x5e7205e6f45e6c85e69d5e6715e6465e61a5e5ef5e5c45e5995e56e5e5435e51,
        0x95e4ee5e4c45e4995e46f5e4455e41b5e3f15e3c75e39d5e3745e34a5e3215e2,
        0xf75e2ce5e2a55e27c5e2535e22a5e2015e1d85e1b05e1875e15f5e1375e10f5e,
        0x0e75e0bf5e0975e06f5e0475e0205dff85dfd15dfa95df825df5b5df345df0d5,
        0xdee65dec05de995de735de4c5de265de005ddd95ddb35dd8d5dd685dd425dd1c,
        0x5dcf75dcd15dcac5dc865dc615dc3c5dc175dbf25dbcd5dba95db845db5f5db3,
        0xb5db175daf25dace5daaa5da865da625da3e5da1b5d9f75d9d35d9b05d98d5d9,
        0x695d9465d9235d9005d8dd5d8ba5d8985d8755d8525d8305d80d5d7eb5d7c95d,
        0x7a75d7855d7635d7415d71f5d6fe5d6dc5d6bb5d6995d6785d6575d6355d6145,
        0xd5f35d5d35d5b25d5915d5705d5505d52f5d50f5d4ef5d4cf5d4ae5d48e5d46f,
        0x5d44f5d42f5d40f5d3f05d3d05d3b15d3915d3725d3535d3345d3155d2f65d2d,
        0x75d2b85d29a5d27b5d25d5d23e5d2205d2025d1e45d1c65d1a85d18a5d16c5d1,
        0x4e5d1315d1135d0f65d0d85d0bb5d09e5d0805d0635d0465d0295d00d5cff05c,
        0xfd35cfb75cf9a5cf7e5cf625cf455cf295cf0d5cef15ced55ceb95ce9e5ce825,
        0xce665ce4b5ce2f5ce145cdf95cdde5cdc35cda85cd8d5cd725cd575cd3c5cd22,
        0x5cd075cced5ccd25ccb85cc9e5cc845cc6a5cc505cc365cc1c5cc025cbe95cbc,
        0xf5cbb65cb9c5cb835cb6a5cb515cb385cb1f5cb065caed5cad45cabb5caa35ca,
        0x8a5ca725ca5a5ca415ca295ca115c9f95c9e15c9c95c9b15c99a5c9825c96a5c,
        0x9535c93b5c9245c90d5c8f65c8df5c8c85c8b15c89a5c8835c86c5c8565c83f5,
        0xc8295c8125c7fc5c7e65c7d05c7ba5c7a45c78e5c7785c7625c74d5c7375c722,
        0x5c70c5c6f75c6e25c6cc5c6b75c6a25c68d5c6785c6645c64f5c63a5c6265c61,
        0x15c5fd5c5e85c5d45c5c05c5ac5c5985c5845c5705c55c5c5495c5355c5225c5,
        0x0e5c4fb5c4e75c4d45c4c15c4ae5c49b5c4885c4755c4625c4505c43d5c42b5c,
        0x4185c4065c3f45c3e15c3cf5c3bd5c3ab5c3995c3885c3765c3645c3535c3415,
        0xc3305c31e5c30d5c2fc5c2eb5c2da5c2c95c2b85c2a75c2965c2865c2755c265,
        0x5c2545c2445c2345c2245c2145c2045c1f45c1e45c1d45c1c45c1b55c1a55c19,
        0x65c1865c1775c1685c1595c14a5c13b5c12c5c11d5c10e5c1005c0f15c0e35c0,
        0xd45c0c65c0b85c0a95c09b5c08d5c07f5c0715c0645c0565c0485c03b5c02d5c,
        0x0205c0135c0065bff85bfeb5bfde5bfd15bfc55bfb85bfab5bf9f5bf925bf865,
        0xbf795bf6d5bf615bf555bf495bf3d5bf315bf255bf1a5bf0e5bf035bef75beec,
        0x5bee15bed55beca5bebf5beb45bea95be9f5be945be895be7f5be745be6a5be6,
        0x05be565be4b5be415be375be2e5be245be1a5be105be075bdfd5bdf45bdeb5bd,
        0xe25bdd85bdcf5bdc65bdbe5bdb55bdac5bda35bd9b5bd925bd8a5bd825bd7a5b,
        0xd715bd695bd615bd5a5bd525bd4a5bd435bd3b5bd345bd2c5bd255bd1e5bd175,
        0xbd105bd095bd025bcfb5bcf55bcee5bce75bce15bcdb5bcd55bcce5bcc85bcc2,
        0x5bcbd5bcb75bcb15bcab5bca65bca05bc9b5bc965bc915bc8c5bc875bc825bc7,
        0xd5bc785bc735bc6f5bc6a5bc665bc625bc5e5bc595bc555bc525bc4e5bc4a5bc,
        0x465bc435bc3f5bc3c5bc395bc355bc325bc2f5bc2c5bc295bc275bc245bc225b,
        0xc1f5bc1d5bc1a5bc185bc165bc145bc125bc105bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 129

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
        checkHeight grid (reachTick 79 129) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 129 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 129 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 129 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 129 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 129 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P129
