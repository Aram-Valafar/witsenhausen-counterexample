import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P119

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000065bff65bfe65bfb65bf765bf265bec65be565bdd65bd365bc965bbd65bb,
        0x165ba365b9465b8565b7465b6265b4f65b3b65b2665b1065af965ae165ac865a,
        0xae65a9365a7765a5a65a3c65a1e659fe659dd659bc6599965976659516592c65,
        0x906658df658b76588f658656583b65810657e4657b7657896575b6572c656fc6,
        0x56cb6569a656686563565602655ce65599655636552d654f6654bf654876544e,
        0x65414653da653a06536565329652ed652b06527265234651f6651b7651786513,
        0x8650f7650b6650756503364ff164fae64f6b64f2764ee364e9f64e5a64e1564d,
        0xcf64d8a64d4364cfd64cb664c6e64c2764bdf64b9764b4e64b0564abc64a7364,
        0xa29649df649956494b64900648b56486a6481f647d3647876473b646ef646a36,
        0x46566460a645bd6457064523644d5644886443a643ec6439e6435064302642b4,
        0x6426664217641c96417a6412b640dc6408e6403f63fef63fa063f5163f0263eb,
        0x363e6363e1463dc563d7563d2663cd663c8763c3763be863b9863b4863af963a,
        0xa963a5a63a0a639ba6396b6391b638cc6387c6382d637dd6378e6373e636ef63,
        0x69f6365063601635b16356263513634c46347563426633d76338863339632ea6,
        0x329b6324d631fe631b06316163113630c4630766302862fda62f8c62f3e62ef0,
        0x62ea262e5562e0762dba62d6c62d1f62cd262c8462c3762bea62b9e62b5162b0,
        0x462ab862a6b62a1f629d3629866293a628ee628a3628576280b627c062774627,
        0x29626de6269362648625fd625b2625686251d624d3624896243f623f5623ab62,
        0x36162317622ce622846223b621f2621a96216062117620ce620866203d61ff56,
        0x1fad61f6561f1d61ed561e8d61e4661dff61db761d7061d2961ce261c9b61c55,
        0x61c0e61bc861b8261b3b61af561aaf61a6a61a24619df61999619546190f618c,
        0xa6188561840617fc617b7617736172f616eb616a7616636161f615dc61598615,
        0x5561512614cf6148c6144961407613c46138261340612fe612bc6127a6123861,
        0x1f6611b56117461133610f1610b1610706102f60fef60fae60f6e60f2e60eee6,
        0x0eae60e6e60e2e60def60db060d7060d3160cf260cb360c7560c3660bf760bb9,
        0x60b7b60b3d60aff60ac160a8360a4660a08609cb6098e6095160914608d76089,
        0xa6085d60821607e5607a86076c60730606f5606b96067d6064260606605cb605,
        0x90605556051a604e0604a56046b60430603f6603bc60382603486030e602d560,
        0x29b6026260228601ef601b66017d601456010c600d36009b600636002a5fff25,
        0xffba5ff825ff4b5ff135fedc5fea45fe6d5fe365fdff5fdc85fd915fd5a5fd24,
        0x5fced5fcb75fc815fc4b5fc155fbdf5fba95fb745fb3e5fb095fad35fa9e5fa6,
        0x95fa345f9ff5f9cb5f9965f9615f92d5f8f95f8c55f8905f85d5f8295f7f55f7,
        0xc15f78e5f75a5f7275f6f45f6c15f68e5f65b5f6285f5f65f5c35f5915f55e5f,
        0x52c5f4fa5f4c85f4965f4645f4335f4015f3d05f39e5f36d5f33c5f30b5f2da5,
        0xf2a95f2795f2485f2175f1e75f1b75f1875f1565f1275f0f75f0c75f0975f068,
        0x5f0385f0095efda5efaa5ef7b5ef4c5ef1d5eeef5eec05ee925ee635ee355ee0,
        0x75edd85edaa5ed7c5ed4f5ed215ecf35ecc65ec985ec6b5ec3e5ec105ebe35eb,
        0xb65eb8a5eb5d5eb305eb045ead75eaab5ea7f5ea525ea265e9fa5e9ce5e9a35e,
        0x9775e94b5e9205e8f55e8c95e89e5e8735e8485e81d5e7f25e7c75e79d5e7725,
        0xe7485e71d5e6f35e6c95e69f5e6755e64b5e6215e5f85e5ce5e5a55e57b5e552,
        0x5e5295e4ff5e4d65e4ad5e4855e45c5e4335e40b5e3e25e3ba5e3915e3695e34,
        0x15e3195e2f15e2c95e2a15e27a5e2525e22b5e2035e1dc5e1b55e18e5e1675e1,
        0x405e1195e0f25e0cb5e0a55e07e5e0585e0315e00b5dfe55dfbf5df995df735d,
        0xf4d5df275df025dedc5deb75de915de6c5de475de225ddfd5ddd85ddb35dd8e5,
        0xdd6a5dd455dd205dcfc5dcd85dcb35dc8f5dc6b5dc475dc235dbff5dbdc5dbb8,
        0x5db955db715db4e5db2a5db075dae45dac15da9e5da7b5da585da355da135d9f,
        0x05d9ce5d9ab5d9895d9675d9455d9235d9015d8df5d8bd5d89b5d8795d8585d8,
        0x365d8155d7f45d7d25d7b15d7905d76f5d74e5d72d5d70d5d6ec5d6cb5d6ab5d,
        0x68b5d66a5d64a5d62a5d60a5d5ea5d5ca5d5aa5d58a5d56a5d54b5d52b5d50c5,
        0xd4ec5d4cd5d4ae5d48f5d4705d4515d4325d4135d3f45d3d65d3b75d3985d37a,
        0x5d35c5d33d5d31f5d3015d2e35d2c55d2a75d2895d26c5d24e5d2315d2135d1f,
        0x65d1d85d1bb5d19e5d1815d1645d1475d12a5d10d5d0f15d0d45d0b75d09b5d0,
        0x7f5d0625d0465d02a5d00e5cff25cfd65cfba5cf9e5cf835cf675cf4b5cf305c,
        0xf155cef95cede5cec35cea85ce8d5ce725ce575ce3c5ce225ce075cded5cdd25,
        0xcdb85cd9d5cd835cd695cd4f5cd355cd1b5cd015cce75ccce5ccb45cc9a5cc81,
        0x5cc685cc4e5cc355cc1c5cc035cbea5cbd15cbb85cb9f5cb865cb6e5cb555cb3,
        0xd5cb245cb0c5caf45cadc5cac35caab5ca935ca7c5ca645ca4c5ca345ca1d5ca,
        0x055c9ee5c9d75c9bf5c9a85c9915c97a5c9635c94c5c9355c91e5c9085c8f15c,
        0x8db5c8c45c8ae5c8975c8815c86b5c8555c83f5c8295c8135c7fd5c7e85c7d25,
        0xc7bc5c7a75c7925c77c5c7675c7525c73d5c7285c7135c6fe5c6e95c6d45c6bf,
        0x5c6ab5c6965c6825c66e5c6595c6455c6315c61d5c6095c5f55c5e15c5cd5c5b,
        0xa5c5a65c5925c57f5c56c5c5585c5455c5325c51f5c50c5c4f95c4e65c4d35c4,
        0xc05c4ae5c49b5c4895c4765c4645c4525c43f5c42d5c41b5c4095c3f75c3e55c,
        0x3d45c3c25c3b05c39f5c38d5c37c5c36b5c35a5c3485c3375c3265c3155c3045,
        0xc2f45c2e35c2d25c2c25c2b15c2a15c2915c2805c2705c2605c2505c2405c230,
        0x5c2205c2115c2015c1f15c1e25c1d25c1c35c1b45c1a55c1965c1865c1785c16,
        0x95c15a5c14b5c13c5c12e5c11f5c1115c1025c0f45c0e65c0d85c0ca5c0bc5c0,
        0xae5c0a05c0925c0855c0775c0695c05c5c04f5c0415c0345c0275c01a5c00d5c,
        0x0005bff35bfe65bfda5bfcd5bfc15bfb45bfa85bf9b5bf8f5bf835bf775bf6b5,
        0xbf5f5bf535bf485bf3c5bf305bf255bf195bf0e5bf035bef75beec5bee15bed6,
        0x5becb5bec15beb65beab5bea15be965be8c5be815be775be6d5be635be595be4,
        0xf5be455be3b5be315be285be1e5be155be0b5be025bdf95bdf05bde75bdde5bd,
        0xd55bdcc5bdc35bdba5bdb25bda95bda15bd995bd905bd885bd805bd785bd705b,
        0xd685bd605bd595bd515bd495bd425bd3b5bd335bd2c5bd255bd1e5bd175bd105,
        0xbd095bd035bcfc5bcf55bcef5bce95bce25bcdc5bcd65bcd05bcca5bcc45bcbe,
        0x5bcb95bcb35bcad5bca85bca35bc9d5bc985bc935bc8e5bc895bc845bc7f5bc7,
        0xb5bc765bc725bc6d5bc695bc645bc605bc5c5bc585bc545bc505bc4d5bc495bc,
        0x465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc275bc245bc225b,
        0xc1f5bc1d5bc1b5bc185bc165bc145bc125bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x65c0065bff65bfc65bf965bf565bef65be865be165bd865bce65bc365bb765ba,
        0xa65b9c65b8d65b7c65b6b65b5865b4565b3165b1b65b0565aed65ad565abb65a,
        0xa165a8565a6965a4b65a2d65a0e659ee659cc659aa65987659636593f6591965,
        0x8f3658cb658a36587a6585065825657fa657cd657a0657726574465714656e46,
        0x56b3656816564f6561c655e8655b36557e6554865512654da654a36546a65431,
        0x653f7653bd65382653476530b652ce652916525365215651d765197651586511,
        0x7650d765096650546501264fcf64f8c64f4964f0564ec164e7d64e3864df264d,
        0xad64d6664d2064cd964c9264c4b64c0364bbb64b7264b2a64ae164a9864a4e64,
        0xa04649ba6497064925648da6489064844647f9647ad6476164715646c96467d6,
        0x4630645e36459664549644fc644ae6446164413643c56437764329642db6428d,
        0x6423e641f0641a16415364104640b5640666401763fc863f7963f2a63eda63e8,
        0xb63e3c63dec63d9d63d4d63cfe63cae63c5f63c0f63bc063b7063b2163ad163a,
        0x8163a32639e26399363943638f3638a46385463805637b56376663716636c763,
        0x67863628635d96358a6353b634eb6349c6344d633fe633af6336063312632c36,
        0x327463225631d7631886313a630ec6309d6304f6300162fb362f6562f1762ec9,
        0x62e7b62e2e62de062d9362d4562cf862cab62c5e62c1162bc462b7762b2a62ad,
        0xe62a9162a45629f9629ac6296062914628c86287d62831627e56279a6274f627,
        0x03626b86266d62622625d86258d62543624f8624ae624646241a623d06238662,
        0x33c622f2622a96226062216621cd621846213b620f3620aa620626201961fd16,
        0x1f8961f4161ef961eb161e6a61e2261ddb61d9461d4d61d0661cbf61c7861c31,
        0x61beb61ba561b5e61b1861ad261a8d61a4761a01619bc6197761931618ec618a,
        0x8618636181e617da61795617516170d616c96168561641615fe615ba61577615,
        0x34614f1614ae6146b61428613e5613a3613616131f612dd6129b612596121761,
        0x1d6611946115361112610d1610906104f6100f60fce60f8e60f4e60f0e60ece6,
        0x0e8e60e4e60e0f60dcf60d9060d5160d1260cd360c9460c5560c1760bd860b9a,
        0x60b5c60b1e60ae060aa260a6460a27609e9609ac6096f60932608f5608b86087,
        0xc6083f60803607c76078a6074e60712606d76069b6066060624605e9605ae605,
        0x7360538604fd604c2604886044d60413603d96039f603656032b602f1602b860,
        0x27e602456020c601d36019a6016160128600f0600b76007f600466000e5ffd65,
        0xff9e5ff675ff2f5fef75fec05fe895fe515fe1a5fde35fdad5fd765fd3f5fd09,
        0x5fcd25fc9c5fc665fc305fbfa5fbc45fb8e5fb595fb235faee5fab95fa845fa4,
        0xf5fa1a5f9e55f9b05f97c5f9475f9135f8df5f8ab5f8765f8435f80f5f7db5f7,
        0xa85f7745f7415f70e5f6da5f6a75f6745f6425f60f5f5dc5f5aa5f5785f5455f,
        0x5135f4e15f4af5f47d5f44c5f41a5f3e85f3b75f3865f3555f3245f2f35f2c25,
        0xf2915f2605f2305f1ff5f1cf5f19f5f16f5f13e5f10f5f0df5f0af5f07f5f050,
        0x5f0205eff15efc25ef935ef645ef355ef065eed75eea95ee7a5ee4c5ee1e5ede,
        0xf5edc15ed935ed655ed385ed0a5ecdc5ecaf5ec815ec545ec275ebfa5ebcd5eb,
        0xa05eb735eb465eb1a5eaed5eac15ea955ea685ea3c5ea105e9e45e9b95e98d5e,
        0x9615e9365e90a5e8df5e8b45e8885e85d5e8325e8085e7dd5e7b25e7885e75d5,
        0xe7335e7085e6de5e6b45e68a5e6605e6365e60d5e5e35e5b95e5905e5665e53d,
        0x5e5145e4eb5e4c25e4995e4705e4485e41f5e3f65e3ce5e3a65e37d5e3555e32,
        0xd5e3055e2dd5e2b55e28e5e2665e23e5e2175e1f05e1c85e1a15e17a5e1535e1,
        0x2c5e1055e0df5e0b85e0915e06b5e0455e01e5dff85dfd25dfac5df865df605d,
        0xf3a5df155deef5deca5dea45de7f5de5a5de345de0f5ddea5ddc55dda15dd7c5,
        0xdd575dd335dd0e5dcea5dcc65dca15dc7d5dc595dc355dc115dbee5dbca5dba6,
        0x5db835db5f5db3c5db195daf55dad25daaf5da8c5da6a5da475da245da015d9d,
        0xf5d9bd5d99a5d9785d9565d9345d9125d8f05d8ce5d8ac5d88a5d8695d8475d8,
        0x265d8045d7e35d7c25d7a15d7805d75f5d73e5d71d5d6fc5d6dc5d6bb5d69b5d,
        0x67a5d65a5d63a5d61a5d5fa5d5da5d5ba5d59a5d57a5d55b5d53b5d51b5d4fc5,
        0xd4dd5d4bd5d49e5d47f5d4605d4415d4225d4045d3e55d3c65d3a85d3895d36b,
        0x5d34d5d32e5d3105d2f25d2d45d2b65d2985d27b5d25d5d23f5d2225d2045d1e,
        0x75d1ca5d1ad5d18f5d1725d1555d1395d11c5d0ff5d0e25d0c65d0a95d08d5d0,
        0x705d0545d0385d01c5d0005cfe45cfc85cfac5cf905cf755cf595cf3e5cf225c,
        0xf075ceec5ced15ceb55ce9a5ce7f5ce655ce4a5ce2f5ce145cdfa5cddf5cdc55,
        0xcdab5cd905cd765cd5c5cd425cd285cd0e5ccf45ccdb5ccc15cca75cc8e5cc74,
        0x5cc5b5cc425cc285cc0f5cbf65cbdd5cbc45cbac5cb935cb7a5cb625cb495cb3,
        0x15cb185cb005cae85cad05cab75ca9f5ca885ca705ca585ca405ca295ca115c9,
        0xfa5c9e25c9cb5c9b45c99c5c9855c96e5c9575c9415c92a5c9135c8fc5c8e65c,
        0x8cf5c8b95c8a35c88c5c8765c8605c84a5c8345c81e5c8085c7f25c7dd5c7c75,
        0xc7b25c79c5c7875c7725c75c5c7475c7325c71d5c7085c6f35c6df5c6ca5c6b5,
        0x5c6a15c68c5c6785c6635c64f5c63b5c6275c6135c5ff5c5eb5c5d75c5c35c5b,
        0x05c59c5c5895c5755c5625c54f5c53b5c5285c5155c5025c4ef5c4dc5c4ca5c4,
        0xb75c4a45c4925c47f5c46d5c45b5c4485c4365c4245c4125c4005c3ee5c3dd5c,
        0x3cb5c3b95c3a85c3965c3855c3735c3625c3515c3405c32f5c31e5c30d5c2fc5,
        0xc2eb5c2db5c2ca5c2ba5c2a95c2995c2885c2785c2685c2585c2485c2385c228,
        0x5c2195c2095c1f95c1ea5c1da5c1cb5c1bb5c1ac5c19d5c18e5c17f5c1705c16,
        0x15c1525c1445c1355c1275c1185c10a5c0fb5c0ed5c0df5c0d15c0c35c0b55c0,
        0xa75c0995c08b5c07e5c0705c0635c0555c0485c03b5c02e5c0205c0135c0065b,
        0xffa5bfed5bfe05bfd35bfc75bfba5bfae5bfa25bf955bf895bf7d5bf715bf655,
        0xbf595bf4d5bf425bf365bf2b5bf1f5bf145bf085befd5bef25bee75bedc5bed1,
        0x5bec65bebb5beb05bea65be9b5be915be865be7c5be725be685be5e5be545be4,
        0xa5be405be365be2d5be235be195be105be075bdfd5bdf45bdeb5bde25bdd95bd,
        0xd05bdc75bdbf5bdb65bdae5bda55bd9d5bd945bd8c5bd845bd7c5bd745bd6c5b,
        0xd645bd5c5bd555bd4d5bd465bd3e5bd375bd305bd295bd225bd1b5bd145bd0d5,
        0xbd065bcff5bcf95bcf25bcec5bce55bcdf5bcd95bcd35bccd5bcc75bcc15bcbb,
        0x5bcb65bcb05bcab5bca55bca05bc9b5bc965bc905bc8b5bc875bc825bc7d5bc7,
        0x85bc745bc6f5bc6b5bc675bc625bc5e5bc5a5bc565bc525bc4f5bc4b5bc475bc,
        0x445bc405bc3d5bc3a5bc375bc335bc305bc2e5bc2b5bc285bc255bc235bc205b,
        0xc1e5bc1c5bc195bc175bc155bc135bc125bc105bc0e5bc0d5bc0b5bc0a5bc085,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 119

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
        checkHeight grid (reachTick 79 119) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 119 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 119 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 119 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P119
