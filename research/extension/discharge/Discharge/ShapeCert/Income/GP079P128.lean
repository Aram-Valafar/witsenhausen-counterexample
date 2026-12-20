import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P128

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000067fff67ffb67ff667fee67fe367fd767fc867fb767fa467f8e67f7667f5,
        0xc67f4067f2267f0267edf67ebb67e9467e6c67e4167e1467de667db567d8367d,
        0x4e67d1867ce067ca667c6b67c2d67bee67bae67b6b67b2767ae167a9a67a5267,
        0xa07679bc6796f67920678d1678806782d677d9677846772e676d76767e676256,
        0x75ca6756e67511674b367455673f56739467333672d06726d67209671a56713f,
        0x670d9670726700a66fa266f3966ecf66e6566dfb66d9066d2466cb866c4b66bd,
        0xe66b7166b0366a9466a26669b766947668d866868667f86678766716666a5666,
        0x34665c366551664e06646e663fc6638966317662a566232661c06614d660db66,
        0x06865ff565f8265f0f65e9d65e2a65db765d4465cd165c5f65bec65b7a65b076,
        0x5a9565a22659b06593e658cc6585a657e865776657046569365621655b06553f,
        0x654ce6545d653ed6537c6530c6529c6522c651bc6514d650dd6506e64fff64f9,
        0x064f2264eb364e4564dd764d6964cfc64c8e64c2164bb564b4864adb64a6f64a,
        0x03649976492c648c164856647eb6478064716646ac64642645d86456f6450664,
        0x49d64435643cc64364642fc642956422d641c66415f640f9640926402c63fc66,
        0x3f6163efc63e9763e3263dcd63d6963d0563ca163c3e63bda63b7763b1563ab2,
        0x63a50639ee6398c6392b638c96386963808637a763747636e76368863628635c,
        0x96356a6350b634ad6344f633f16339363336632d96327c6321f631c363167631,
        0x0b630af6305462ff962f9e62f4362ee862e8e62e3462ddb62d8162d2862ccf62,
        0xc7662c1e62bc562b6d62b1662abe62a6762a10629b9629626290c628b6628606,
        0x280a627b5627606270b626b6626616260d625b96256562512624be6246b62418,
        0x623c56237362321622ce6227d6222b621da6218862137620e7620966204661ff,
        0x661fa661f5661f0761eb761e6861e1a61dcb61d7d61d2e61ce061c9361c4561b,
        0xf861baa61b5d61b1161ac461a7861a2c619e06199461948618fd618b26186761,
        0x81c617d1617876173d616f3616a96165f61616615cd615846153b614f2614aa6,
        0x146161419613d16138a61342612fb612b46126d61226611df61199611526110c,
        0x610c6610816103b60ff660fb160f6c60f2760ee260e9e60e5960e1560dd160d8,
        0xd60d4a60d0660cc360c8060c3d60bfa60bb860b7560b3360af160aaf60a6d60a,
        0x2b609ea609a96096860927608e6608a56086560825607e4607a4607656072560,
        0x6e5606a66066760628605e9605aa6056c6052d604ef604b16047360435603f86,
        0x03ba6037d6034060303602c6602896024c60210601d4601986015c60120600e4,
        0x600a86006d600325fff75ffbc5ff815ff465ff0c5fed15fe975fe5d5fe235fde,
        0x95fdaf5fd765fd3c5fd035fcca5fc915fc585fc1f5fbe75fbae5fb765fb3e5fb,
        0x065face5fa965fa5f5fa275f9f05f9b95f9815f94a5f9145f8dd5f8a65f8705f,
        0x83a5f8035f7cd5f7975f7625f72c5f6f75f6c15f68c5f6575f6225f5ed5f5b85,
        0xf5835f54f5f51a5f4e65f4b25f47e5f44a5f4165f3e35f3af5f37c5f3495f315,
        0x5f2e25f2b05f27d5f24a5f2185f1e55f1b35f1815f14f5f11d5f0eb5f0b95f08,
        0x85f0565f0255eff35efc25ef915ef605ef305eeff5eecf5ee9e5ee6e5ee3e5ee,
        0x0e5edde5edae5ed7e5ed4e5ed1f5ecef5ecc05ec915ec625ec335ec045ebd65e,
        0xba75eb785eb4a5eb1c5eaee5eac05ea925ea645ea365ea085e9db5e9ad5e9805,
        0xe9535e9265e8f95e8cc5e89f5e8735e8465e81a5e7ed5e7c15e7955e7695e73d,
        0x5e7115e6e65e6ba5e68f5e6635e6385e60d5e5e25e5b75e58c5e5615e5365e50,
        0xc5e4e15e4b75e48d5e4635e4395e40f5e3e55e3bb5e3915e3685e33e5e3155e2,
        0xec5e2c35e29a5e2715e2485e21f5e1f75e1ce5e1a65e17d5e1555e12d5e1055e,
        0x0dd5e0b55e08d5e0655e03e5e0165dfef5dfc85dfa15df7a5df535df2c5df055,
        0xdede5deb85de915de6b5de445de1e5ddf85ddd25ddac5dd865dd605dd3b5dd15,
        0x5dcf05dcca5dca55dc805dc5b5dc365dc115dbec5dbc75dba25db7e5db595db3,
        0x55db115daed5dac85daa45da815da5d5da395da155d9f25d9ce5d9ab5d9885d9,
        0x645d9415d91e5d8fb5d8d95d8b65d8935d8715d84e5d82c5d8095d7e75d7c55d,
        0x7a35d7815d75f5d73d5d71c5d6fa5d6d95d6b75d6965d6755d6545d6325d6115,
        0xd5f15d5d05d5af5d58e5d56e5d54d5d52d5d50d5d4ec5d4cc5d4ac5d48c5d46c,
        0x5d44d5d42d5d40d5d3ee5d3ce5d3af5d3905d3715d3525d3335d3145d2f55d2d,
        0x65d2b75d2995d27a5d25c5d23d5d21f5d2015d1e35d1c55d1a75d1895d16b5d1,
        0x4e5d1305d1135d0f55d0d85d0bb5d09d5d0805d0635d0465d02a5d00d5cff05c,
        0xfd35cfb75cf9b5cf7e5cf625cf465cf2a5cf0e5cef25ced65ceba5ce9e5ce835,
        0xce675ce4c5ce305ce155cdfa5cddf5cdc45cda95cd8e5cd735cd585cd3e5cd23,
        0x5cd095ccee5ccd45ccba5cc9f5cc855cc6b5cc515cc385cc1e5cc045cbeb5cbd,
        0x15cbb85cb9e5cb855cb6c5cb535cb3a5cb215cb085caef5cad65cabe5caa55ca,
        0x8d5ca745ca5c5ca445ca2b5ca135c9fb5c9e35c9cc5c9b45c99c5c9855c96d5c,
        0x9565c93e5c9275c9105c8f95c8e15c8ca5c8b45c89d5c8865c86f5c8595c8425,
        0xc82c5c8155c7ff5c7e95c7d35c7bd5c7a75c7915c77b5c7665c7505c73a5c725,
        0x5c70f5c6fa5c6e55c6d05c6bb5c6a65c6915c67c5c6675c6525c63e5c6295c61,
        0x55c6005c5ec5c5d85c5c45c5b05c59c5c5885c5745c5605c54c5c5395c5255c5,
        0x125c4fe5c4eb5c4d85c4c55c4b25c49f5c48c5c4795c4665c4545c4415c42f5c,
        0x41c5c40a5c3f75c3e55c3d35c3c15c3af5c39d5c38b5c37a5c3685c3575c3455,
        0xc3345c3225c3115c3005c2ef5c2de5c2cd5c2bc5c2ab5c29a5c28a5c2795c269,
        0x5c2585c2485c2385c2285c2185c2085c1f85c1e85c1d85c1c85c1b95c1a95c19,
        0xa5c18a5c17b5c16c5c15d5c14e5c13f5c1305c1215c1125c1045c0f55c0e75c0,
        0xd85c0ca5c0bc5c0ad5c09f5c0915c0835c0765c0685c05a5c04c5c03f5c0315c,
        0x0245c0175c00a5bffc5bfef5bfe25bfd55bfc95bfbc5bfaf5bfa35bf965bf8a5,
        0xbf7d5bf715bf655bf595bf4d5bf415bf355bf295bf1e5bf125bf065befb5bef0,
        0x5bee45bed95bece5bec35beb85bead5bea25be985be8d5be825be785be6e5be6,
        0x35be595be4f5be455be3b5be315be275be1e5be145be0a5be015bdf75bdee5bd,
        0xe55bddc5bdd35bdca5bdc15bdb85bdaf5bda75bd9e5bd965bd8d5bd855bd7d5b,
        0xd755bd6d5bd655bd5d5bd555bd4d5bd465bd3e5bd375bd2f5bd285bd215bd1a5,
        0xbd135bd0c5bd055bcfe5bcf75bcf15bcea5bce45bcdd5bcd75bcd15bccb5bcc5,
        0x5bcbf5bcb95bcb35bcae5bca85bca35bc9d5bc985bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc755bc715bc6c5bc685bc645bc5f5bc5b5bc575bc535bc4f5bc4c5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc345bc315bc2e5bc2b5bc285bc255bc235b,
        0xc205bc1e5bc1b5bc195bc175bc155bc135bc115bc105bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x67fff67ffd67ff967ff267fe867fdd67fcf67fbf67fad67f9967f8267f6967f4,
        0xe67f3167f1267ef167ecd67ea767e8067e5667e2b67dfd67dcd67d9c67d6867d,
        0x3367cfc67cc367c8867c4c67c0e67bce67b8c67b4967b0467abe67a7667a2d67,
        0x9e26799567948678f8678a86785667803677af6775967702676aa67651675f76,
        0x759c67540674e26748467425673c567363673026729f6723b671d7671726710c,
        0x670a56703e66fd666f6d66f0466e9a66e3066dc566d5a66cee66c8166c1566ba,
        0x766b3a66acc66a5d669ee6697f66910668a066830667bf6674f666de6666d665,
        0xfb6658a66518664a766435663c266350662de6626b661f96618666114660a166,
        0x02e65fbb65f4965ed665e6365df065d7e65d0b65c9865c2565bb365b4065ace6,
        0x5a5b659e965977659056589365821657af6573d656cb6565a655e96557865507,
        0x6549665425653b465344652d465264651f46518465115650a66503764fc864f5,
        0x964eea64e7c64e0e64da064d3364cc564c5864beb64b7e64b1264aa564a39649,
        0xcd64962648f66488b64820647b56474b646e1646776460d645a46453a644d164,
        0x469644006439864330642c864261641fa641936412c640c56405f63ff963f946,
        0x3f2e63ec963e6463dff63d9b63d3763cd363c6f63c0c63ba963b4663ae363a81,
        0x63a1f639bd6395b638fa6389963838637d86377763717636b763658635f96359,
        0xa6353b634dc6347e63420633c26336563307632aa6324d631f16319563139630,
        0xdd630816302662fcb62f7062f1662ebb62e6162e0762dae62d5462cfb62ca362,
        0xc4a62bf262b9962b4162aea62a9262a3b629e46298e62937628e16288b628356,
        0x27df6278a62735626e06268c62637625e36258f6253b624e86249462441623ef,
        0x6239c6234a622f7622a56225462202621b1621606210f620be6206e6201e61fc,
        0xe61f7e61f2e61edf61e9061e4161df261da461d5561d0761cb961c6c61c1e61b,
        0xd161b8461b3761aea61a9e61a5261a05619ba6196e61922618d76188c6184161,
        0x7f7617ac6176261718616ce616846163b615f1615a86155f61516614ce614856,
        0x143d613f5613ad613666131e612d7612906124961202611bc611756112f610e9,
        0x610a46105e6101860fd360f8e60f4960f0460ec060e7b60e3760df360daf60d6,
        0xc60d2860ce560ca160c5e60c1c60bd960b9660b5460b1260ad060a8e60a4c60a,
        0x0b609c9609886094760906608c6608856084560804607c460784607456070560,
        0x6c6606866064760608605ca6058b6054d6050e604d0604926045460416603d96,
        0x039b6035e60321602e4602a76026b6022e601f2601b66017a6013e60102600c6,
        0x6008b6004f600145ffd95ff9e5ff635ff295feee5feb45fe7a5fe405fe065fdc,
        0xc5fd935fd595fd205fce75fcad5fc755fc3c5fc035fbcb5fb925fb5a5fb225fa,
        0xea5fab25fa7a5fa435fa0b5f9d45f99d5f9665f92f5f8f85f8c25f88b5f8555f,
        0x81e5f7e85f7b25f77d5f7475f7115f6dc5f6a65f6715f63c5f6075f5d25f59e5,
        0xf5695f5355f5005f4cc5f4985f4645f4305f3fd5f3c95f3965f3625f32f5f2fc,
        0x5f2c95f2965f2635f2315f1fe5f1cc5f19a5f1685f1365f1045f0d25f0a05f06,
        0xf5f03d5f00c5efdb5efaa5ef795ef485ef175eee75eeb65ee865ee565ee265ed,
        0xf65edc65ed965ed665ed375ed075ecd85eca95ec7a5ec4b5ec1c5ebed5ebbe5e,
        0xb905eb615eb335eb055ead75eaa95ea7b5ea4d5ea1f5e9f25e9c45e9975e96a5,
        0xe93c5e90f5e8e35e8b65e8895e85c5e8305e8045e7d75e7ab5e77f5e7535e727,
        0x5e6fc5e6d05e6a45e6795e64e5e6225e5f75e5cc5e5a15e5765e54c5e5215e4f,
        0x75e4cc5e4a25e4785e44e5e4245e3fa5e3d05e3a65e37d5e3535e32a5e3015e2,
        0xd75e2ae5e2855e25c5e2345e20b5e1e25e1ba5e1915e1695e1415e1195e0f15e,
        0x0c95e0a15e0795e0525e02a5e0035dfdb5dfb45df8d5df665df3f5df185def15,
        0xdecb5dea45de7e5de575de315de0b5dde55ddbf5dd995dd735dd4d5dd285dd02,
        0x5dcdd5dcb85dc925dc6d5dc485dc235dbfe5dbd95dbb55db905db6c5db475db2,
        0x35daff5dada5dab65da925da6f5da4b5da275da045d9e05d9bd5d9995d9765d9,
        0x535d9305d90d5d8ea5d8c75d8a45d8825d85f5d83d5d81b5d7f85d7d65d7b45d,
        0x7925d7705d74e5d72d5d70b5d6e95d6c85d6a75d6855d6645d6435d6225d6015,
        0xd5e05d5bf5d59f5d57e5d55e5d53d5d51d5d4fd5d4dc5d4bc5d49c5d47c5d45d,
        0x5d43d5d41d5d3fe5d3de5d3bf5d39f5d3805d3615d3425d3235d3045d2e55d2c,
        0x75d2a85d2895d26b5d24d5d22e5d2105d1f25d1d45d1b65d1985d17a5d15d5d1,
        0x3f5d1215d1045d0e75d0c95d0ac5d08f5d0725d0555d0385d01b5cffe5cfe25c,
        0xfc55cfa95cf8c5cf705cf545cf385cf1c5cf005cee45cec85ceac5ce905ce755,
        0xce595ce3e5ce235ce075cdec5cdd15cdb65cd9b5cd805cd665cd4b5cd305cd16,
        0x5ccfb5cce15ccc75ccad5cc925cc785cc5e5cc455cc2b5cc115cbf75cbde5cbc,
        0x45cbab5cb925cb785cb5f5cb465cb2d5cb145cafb5cae35caca5cab15ca995ca,
        0x805ca685ca505ca385ca1f5ca075c9ef5c9d85c9c05c9a85c9905c9795c9615c,
        0x94a5c9335c91b5c9045c8ed5c8d65c8bf5c8a85c8915c87b5c8645c84e5c8375,
        0xc8215c80a5c7f45c7de5c7c85c7b25c79c5c7865c7705c75b5c7455c7305c71a,
        0x5c7055c6ef5c6da5c6c55c6b05c69b5c6865c6715c65d5c6485c6335c61f5c60,
        0xb5c5f65c5e25c5ce5c5ba5c5a65c5925c57e5c56a5c5565c5435c52f5c51b5c5,
        0x085c4f55c4e25c4ce5c4bb5c4a85c4955c4825c4705c45d5c44a5c4385c4255c,
        0x4135c4015c3ee5c3dc5c3ca5c3b85c3a65c3945c3835c3715c35f5c34e5c33c5,
        0xc32b5c31a5c3085c2f75c2e65c2d55c2c45c2b45c2a35c2925c2825c2715c261,
        0x5c2505c2405c2305c2205c2105c2005c1f05c1e05c1d05c1c15c1b15c1a25c19,
        0x25c1835c1745c1645c1555c1465c1375c1295c11a5c10b5c0fc5c0ee5c0df5c0,
        0xd15c0c35c0b55c0a65c0985c08a5c07c5c06f5c0615c0535c0465c0385c02b5c,
        0x01d5c0105c0035bff65bfe95bfdc5bfcf5bfc25bfb65bfa95bf9c5bf905bf845,
        0xbf775bf6b5bf5f5bf535bf475bf3b5bf2f5bf235bf185bf0c5bf015bef55beea,
        0x5bedf5bed45bec95bebe5beb35bea85be9d5be925be885be7d5be735be685be5,
        0xe5be545be4a5be405be365be2c5be225be195be0f5be065bdfc5bdf35bdea5bd,
        0xe05bdd75bdce5bdc55bdbc5bdb45bdab5bda25bd9a5bd915bd895bd815bd795b,
        0xd715bd695bd615bd595bd515bd495bd425bd3a5bd335bd2c5bd245bd1d5bd165,
        0xbd0f5bd085bd015bcfb5bcf45bced5bce75bce15bcda5bcd45bcce5bcc85bcc2,
        0x5bcbc5bcb65bcb15bcab5bca55bca05bc9b5bc955bc905bc8b5bc865bc815bc7,
        0xd5bc785bc735bc6f5bc6a5bc665bc625bc5d5bc595bc555bc515bc4d5bc4a5bc,
        0x465bc435bc3f5bc3c5bc385bc355bc325bc2f5bc2c5bc295bc275bc245bc215b,
        0xc1f5bc1d5bc1a5bc185bc165bc145bc125bc105bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 128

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
        checkHeight grid (reachTick 79 128) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 128 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 128 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 128 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 128 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 128 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P128
