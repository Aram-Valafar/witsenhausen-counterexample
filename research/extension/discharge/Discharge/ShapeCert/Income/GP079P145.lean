import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P145

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006c3fb6c3ec6c3d36c3b06c3836c34d6c30d6c2c46c2726c2176c1b36c14,
        0x86c0d46c0576bfd36bf496beb76be1f6bd806bcda6bc306bb806bacb6ba106b9,
        0x516b88e6b7c76b6fc6b62e6b55c6b4886b3b06b2d66b1fb6b11c6b03c6af5b6a,
        0xe776ad936acad6abc66aade6a9f66a90d6a8246a73a6a6506a5656a47b6a3916,
        0xa2a76a1bd6a0d469fea69f0269e1969d3169c4a69b6469a7e69999698b5697d2,
        0x696ef6960d6952c6944c6936d6928f691b3690d768ffc68f2268e4968d7168c9,
        0xb68bc568af068a1d6894b68879687a9686da6860c6853f68474683a9682df682,
        0x17681506808a67fc567f0067e3d67d7c67cbb67bfb67b3d67a7f679c26790767,
        0x84d67793676db676246756d674b867404673516729e671ed6713d6708d66fdf6,
        0x6f3166e8566dd966d2f66c8566bdc66b3466a8d669e7669426689e667fa66758,
        0x666b66661566575664d6664386639a662fd66261661c66612c6609365ffa65f6,
        0x265ecb65e3465d9f65d0a65c7665be265b4f65abd65a2c6599c6590c6587d657,
        0xee65760656d365647655bb65530654a66541c653936530a65283651fb6517565,
        0x0ef6506a64fe564f6164edd64e5a64dd864d5664cd564c5564bd564b5564ad66,
        0x4a58649da6495d648e164865647e96476e646f46467a64600645876450f64497,
        0x6441f643a964332642bc64247641d26415e640ea640766400363f9163f1e63ea,
        0xd63e3c63dcb63d5b63ceb63c7c63c0d63b9e63b3063ac363a55639e96397c639,
        0x10638a56383a637cf63765636fb6369263629635c063558634f0634886342163,
        0x3bb63354632ee6328963224631bf6315a630f6630936302f62fcc62f6a62f076,
        0x2ea662e4462de362d8262d2162cc162c6162c0262ba362b4462ae562a8762a29,
        0x629cc6296f62912628b562859627fd627a162746626eb6269062636625dc6258,
        0x262529624cf624776241e623c66236e62316622bf6226762211621ba62164621,
        0x0e620b8620636200d61fb961f6461f1061ebb61e6861e1461dc161d6e61d1b61,
        0xcc961c7661c2461bd361b8161b3061adf61a8e61a3e619ee6199e6194e618ff6,
        0x18af6186061812617c36177561727616d96168c6163e615f1615a4615586150b,
        0x614bf6147361428613dc6139161346612fb612b1612666121c611d2611886113,
        0xf610f6610ad610646101b60fd360f8a60f4260efb60eb360e6c60e2460dde60d,
        0x9760d5060d0a60cc460c7e60c3860bf260bad60b6860b2360ade60a9960a5560,
        0xa11609cd609896094560902608be6087b60839607f6607b3607716072f606ed6,
        0x06ab6066960628605e7605a66056560524604e3604a36046360423603e3603a3,
        0x6036460325602e5602a66026860229601ea601ac6016e60130600f2600b56007,
        0x76003a5fffd5ffc05ff835ff465ff0a5fecd5fe915fe555fe195fddd5fda25fd,
        0x665fd2b5fcf05fcb55fc7a5fc405fc055fbcb5fb915fb575fb1d5fae35faaa5f,
        0xa705fa375f9fe5f9c55f98c5f9535f91b5f8e35f8aa5f8725f83a5f8025f7cb5,
        0xf7935f75c5f7255f6ee5f6b75f6805f6495f6135f5dc5f5a65f5705f53a5f504,
        0x5f4cf5f4995f4645f42e5f3f95f3c45f38f5f35b5f3265f2f15f2bd5f2895f25,
        0x55f2215f1ed5f1b95f1865f1525f11f5f0ec5f0b95f0865f0535f0215efee5ef,
        0xbc5ef895ef575ef255eef35eec25ee905ee5f5ee2d5edfc5edcb5ed9a5ed695e,
        0xd385ed075ecd75eca75ec765ec465ec165ebe65ebb65eb875eb575eb285eaf85,
        0xeac95ea9a5ea6b5ea3c5ea0e5e9df5e9b05e9825e9545e9265e8f85e8ca5e89c,
        0x5e86e5e8415e8135e7e65e7b95e78c5e75f5e7325e7055e6d85e6ac5e67f5e65,
        0x35e6275e5fb5e5cf5e5a35e5775e54b5e5205e4f45e4c95e49e5e4735e4485e4,
        0x1d5e3f25e3c75e39d5e3725e3485e31e5e2f35e2c95e29f5e2765e24c5e2225e,
        0x1f95e1cf5e1a65e17d5e1545e12b5e1025e0d95e0b05e0885e05f5e0375e00f5,
        0xdfe75dfbe5df965df6f5df475df1f5def85ded05dea95de825de5a5de335de0c,
        0x5dde65ddbf5dd985dd725dd4b5dd255dcfe5dcd85dcb25dc8c5dc665dc415dc1,
        0xb5dbf55dbd05dbab5db855db605db3b5db165daf15dacc5daa85da835da5e5da,
        0x3a5da165d9f25d9cd5d9a95d9855d9625d93e5d91a5d8f75d8d35d8b05d88c5d,
        0x8695d8465d8235d8005d7dd5d7bb5d7985d7765d7535d7315d70e5d6ec5d6ca5,
        0xd6a85d6865d6655d6435d6215d6005d5de5d5bd5d59c5d57a5d5595d5385d518,
        0x5d4f75d4d65d4b55d4955d4745d4545d4345d4145d3f35d3d35d3b45d3945d37,
        0x45d3545d3355d3155d2f65d2d75d2b75d2985d2795d25a5d23c5d21d5d1fe5d1,
        0xe05d1c15d1a35d1845d1665d1485d12a5d10c5d0ee5d0d05d0b25d0955d0775d,
        0x05a5d03c5d01f5d0025cfe55cfc85cfab5cf8e5cf715cf545cf385cf1b5ceff5,
        0xcee35cec65ceaa5ce8e5ce725ce565ce3a5ce1e5ce035cde75cdcc5cdb05cd95,
        0x5cd7a5cd5e5cd435cd285cd0d5ccf35ccd85ccbd5cca35cc885cc6e5cc535cc3,
        0x95cc1f5cc055cbeb5cbd15cbb75cb9d5cb845cb6a5cb515cb375cb1e5cb055ca,
        0xec5cad25cab95caa05ca885ca6f5ca565ca3e5ca255ca0d5c9f45c9dc5c9c45c,
        0x9ac5c9945c97c5c9645c94c5c9355c91d5c9055c8ee5c8d75c8bf5c8a85c8915,
        0xc87a5c8635c84c5c8355c81f5c8085c7f15c7db5c7c55c7ae5c7985c7825c76c,
        0x5c7565c7405c72a5c7145c6ff5c6e95c6d45c6be5c6a95c6945c67f5c6695c65,
        0x45c6405c62b5c6165c6015c5ed5c5d85c5c45c5af5c59b5c5875c5735c55f5c5,
        0x4b5c5375c5235c50f5c4fc5c4e85c4d55c4c15c4ae5c49b5c4885c4755c4625c,
        0x44f5c43c5c4295c4165c4045c3f15c3df5c3cd5c3ba5c3a85c3965c3845c3725,
        0xc3605c34f5c33d5c32b5c31a5c3085c2f75c2e65c2d45c2c35c2b25c2a15c290,
        0x5c2805c26f5c25e5c24e5c23d5c22d5c21c5c20c5c1fc5c1ec5c1dc5c1cc5c1b,
        0xc5c1ac5c19d5c18d5c17e5c16e5c15f5c1505c1415c1315c1225c1135c1055c0,
        0xf65c0e75c0d95c0ca5c0bc5c0ad5c09f5c0915c0835c0755c0675c0595c04b5c,
        0x03d5c0305c0225c0155c0075bffa5bfed5bfe05bfd35bfc65bfb95bfac5bf9f5,
        0xbf935bf865bf7a5bf6d5bf615bf555bf485bf3c5bf305bf255bf195bf0d5bf01,
        0x5bef65beea5bedf5bed45bec85bebd5beb25bea75be9c5be925be875be7c5be7,
        0x25be675be5d5be535be485be3e5be345be2a5be205be175be0d5be035bdfa5bd,
        0xf05bde75bdde5bdd45bdcb5bdc25bdb95bdb15bda85bd9f5bd975bd8e5bd865b,
        0xd7d5bd755bd6d5bd655bd5d5bd555bd4d5bd455bd3e5bd365bd2f5bd275bd205,
        0xbd195bd125bd0b5bd045bcfd5bcf65bcf05bce95bce35bcdc5bcd65bcd05bcc9,
        0x5bcc35bcbd5bcb85bcb25bcac5bca75bca15bc9c5bc965bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc735bc6f5bc6a5bc665bc625bc5d5bc595bc555bc515bc4d5bc,
        0x4a5bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc245b,
        0xc215bc1e5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6c3fd6c3f36c3df6c3c16c3996c3686c32d6c2e96c29b6c2456c1e56c17d6c10,
        0xd6c0956c0156bf8e6bf006be6a6bdcf6bd2d6bc856bbd76bb256ba6d6b9b06b8,
        0xef6b82a6b7616b6956b5c46b4f16b41c6b3436b2686b18b6b0ac6afcb6aee86a,
        0xe046ad1f6ac396ab526aa6a6a9816a8986a7ae6a6c46a5da6a4f06a4056a31b6,
        0xa2316a1486a05e69f7569e8d69da569cbd69bd769af169a0b699276984369760,
        0x6967e6959c694bc693dc692fe69221691446906968f8e68eb568ddd68d0568c2,
        0xf68b5a68a86689b3688e1688116874168673685a5684d96840e683446827b681,
        0xb3680ec6802767f6267e9f67ddc67d1b67c5b67b9c67add67a2067964678aa67,
        0x7f0677376767f675c8675126745e673aa672f76724567194670e56703666f886,
        0x6edb66e2f66d8466cda66c3066b8866ae066a3a66994668f06684c667a966707,
        0x66665665c56652566487663e96634b662af6621466179660df6604665fae65f1,
        0x665e7f65de965d5465cbf65c2c65b9965b0665a75659e465953658c465835657,
        0xa76571a6568d6560165575654eb65461653d76534f652c66523f651b86513265,
        0x0ac6502764fa364f1f64e9c64e1964d9764d1664c9564c1564b9564b1664a976,
        0x4a196499c6491f648a264827647ab64731646b66463d645c46454b644d36445b,
        0x643e46436d642f7642816420c6419864123640b06403c63fca63f5763ee663e7,
        0x463e0363d9363d2363cb363c4463bd563b6763af963a8c63a1f639b263946638,
        0xdb6386f638046379a63730636c66365d635f46358c63524634bc63455633ee63,
        0x38763321632bc63256631f16318d63128630c46306162ffe62f9b62f3962ed66,
        0x2e7562e1362db262d5262cf162c9162c3262bd262b7362b1462ab662a58629fa,
        0x6299d62940628e3628876282b627cf6277462718626be6266362609625af6255,
        0x5624fc624a36244a623f26239a62342622ea622936223c621e56218f62139620,
        0xe36208d6203861fe361f8e61f3a61ee561e9261e3e61dea61d9761d4461cf261,
        0xc9f61c4d61bfc61baa61b5961b0861ab761a6661a16619c66197661926618d76,
        0x188861839617ea6179c6174e61700616b26166561618615cb6157e61532614e5,
        0x614996144e61402613b76136b61321612d66128b61241611f7611ad611646111,
        0xa610d1610886103f60ff760faf60f6660f1f60ed760e8f60e4860e0160dba60d,
        0x7360d2d60ce760ca160c5b60c1560bd060b8a60b4560b0060abc60a7760a3360,
        0x9ef609ab6096760923608e06089d6085a60817607d460792607506070e606cc6,
        0x068a6064960607605c6605856054460504604c3604836044360403603c360384,
        0x6034460305602c660287602486020a601cb6018d6014f60111600d3600966005,
        0x86001b5ffde5ffa15ff645ff285feeb5feaf5fe735fe375fdfb5fdc05fd845fd,
        0x495fd0e5fcd35fc985fc5d5fc235fbe85fbae5fb745fb3a5fb005fac65fa8d5f,
        0xa545fa1a5f9e15f9a95f9705f9375f8ff5f8c65f88e5f8565f81e5f7e75f7af5,
        0xf7785f7405f7095f6d25f69b5f6655f62e5f5f85f5c15f58b5f5555f51f5f4e9,
        0x5f4b45f47e5f4495f4145f3df5f3aa5f3755f3405f30c5f2d75f2a35f26f5f23,
        0xb5f2075f1d35f1a05f16c5f1395f1065f0d25f09f5f06d5f03a5f0075efd55ef,
        0xa35ef705ef3e5ef0c5eedb5eea95ee775ee465ee155ede35edb25ed815ed505e,
        0xd205ecef5ecbf5ec8e5ec5e5ec2e5ebfe5ebce5eb9f5eb6f5eb3f5eb105eae15,
        0xeab25ea835ea545ea255e9f65e9c85e9995e96b5e93d5e90f5e8e15e8b35e885,
        0x5e8575e82a5e7fd5e7cf5e7a25e7755e7485e71b5e6ef5e6c25e6955e6695e63,
        0xd5e6115e5e55e5b95e58d5e5615e5365e50a5e4df5e4b35e4885e45d5e4325e4,
        0x075e3dd5e3b25e3875e35d5e3335e3085e2de5e2b45e28b5e2615e2375e20d5e,
        0x1e45e1bb5e1915e1685e13f5e1165e0ed5e0c55e09c5e0745e04b5e0235dffb5,
        0xdfd25dfaa5df835df5b5df335df0b5dee45debc5de955de6e5de475de205ddf9,
        0x5ddd25ddab5dd855dd5e5dd385dd125dceb5dcc55dc9f5dc795dc545dc2e5dc0,
        0x85dbe35dbbd5db985db735db4e5db295db045dadf5daba5da955da715da4c5da,
        0x285da045d9df5d9bb5d9975d9735d9505d92c5d9085d8e55d8c15d89e5d87b5d,
        0x8585d8355d8125d7ef5d7cc5d7a95d7875d7645d7425d7205d6fd5d6db5d6b95,
        0xd6975d6755d6545d6325d6105d5ef5d5ce5d5ac5d58b5d56a5d5495d5285d507,
        0x5d4e65d4c65d4a55d4855d4645d4445d4245d4045d3e35d3c45d3a45d3845d36,
        0x45d3455d3255d3065d2e65d2c75d2a85d2895d26a5d24b5d22c5d20d5d1ef5d1,
        0xd05d1b25d1935d1755d1575d1395d11b5d0fd5d0df5d0c15d0a45d0865d0685d,
        0x04b5d02e5d0105cff35cfd65cfb95cf9c5cf7f5cf635cf465cf2a5cf0d5cef15,
        0xced45ceb85ce9c5ce805ce645ce485ce2c5ce115cdf55cdd95cdbe5cda35cd87,
        0x5cd6c5cd515cd365cd1b5cd005cce55cccb5ccb05cc955cc7b5cc615cc465cc2,
        0xc5cc125cbf85cbde5cbc45cbaa5cb915cb775cb5d5cb445cb2b5cb115caf85ca,
        0xdf5cac65caad5ca945ca7b5ca635ca4a5ca315ca195ca015c9e85c9d05c9b85c,
        0x9a05c9885c9705c9585c9405c9295c9115c8fa5c8e25c8cb5c8b45c89d5c8855,
        0xc86e5c8585c8415c82a5c8135c7fd5c7e65c7d05c7b95c7a35c78d5c7775c761,
        0x5c74b5c7355c71f5c70a5c6f45c6de5c6c95c6b45c69e5c6895c6745c65f5c64,
        0xa5c6355c6205c60c5c5f75c5e25c5ce5c5ba5c5a55c5915c57d5c5695c5555c5,
        0x415c52d5c5195c5065c4f25c4de5c4cb5c4b85c4a45c4915c47e5c46b5c4585c,
        0x4455c4335c4205c40d5c3fb5c3e85c3d65c3c45c3b15c39f5c38d5c37b5c3695,
        0xc3575c3465c3345c3225c3115c3005c2ee5c2dd5c2cc5c2bb5c2aa5c2995c288,
        0x5c2775c2665c2565c2455c2355c2255c2145c2045c1f45c1e45c1d45c1c45c1b,
        0x45c1a55c1955c1855c1765c1675c1575c1485c1395c12a5c11b5c10c5c0fd5c0,
        0xee5c0e05c0d15c0c35c0b45c0a65c0985c08a5c07c5c06e5c0605c0525c0445c,
        0x0365c0295c01b5c00e5c0015bff35bfe65bfd95bfcc5bfbf5bfb25bfa65bf995,
        0xbf8c5bf805bf735bf675bf5b5bf4f5bf425bf365bf2a5bf1f5bf135bf075befc,
        0x5bef05bee55bed95bece5bec35beb85bead5bea25be975be8c5be825be775be6,
        0xc5be625be585be4d5be435be395be2f5be255be1b5be125be085bdfe5bdf55bd,
        0xec5bde25bdd95bdd05bdc75bdbe5bdb55bdac5bda35bd9b5bd925bd8a5bd815b,
        0xd795bd715bd695bd615bd595bd515bd495bd425bd3a5bd335bd2b5bd245bd1d5,
        0xbd155bd0e5bd075bd005bcfa5bcf35bcec5bce65bcdf5bcd95bcd35bccd5bcc6,
        0x5bcc05bcbb5bcb55bcaf5bca95bca45bc9e5bc995bc945bc8e5bc895bc845bc7,
        0xf5bc7b5bc765bc715bc6d5bc685bc645bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x485bc445bc415bc3d5bc3a5bc365bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 145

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
        checkHeight grid (reachTick 79 145) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 145 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 145 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 145 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 145 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 145 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P145
