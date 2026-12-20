import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff978fe478fc278f9278f5578f0c78eb578e5378de578d6b78ce778c5,
        0xa78bc378b2278a79789c878910788527878e786c3785f478520784487836c782,
        0x8d781ac780c877fe277ef977e1077d2577c3a77b4d77a6177974778877779b77,
        0x6ae775c3774d7773ed773037721a771337704c76f6776e8376da076cbf76bde7,
        0x6b0076a23769487686d76795766be765e9765157644376373762a4761d77610b,
        0x7604175f7975eb275ded75d2975c6775ba775ae875a2b7596f758b5757fc7574,
        0x57568f755db7552875477753c7753197526b751c0751157506c74fc574f1e74e,
        0x7974dd674d3374c9274bf274b5374ab674a197497e748e47484b747b47471d74,
        0x688745f374560744ce7443d743ad7431e742907420374177740ec7406273fd97,
        0x3f5173eca73e4473dbf73d3b73cb773c3573bb373b3273ab273a33739b573937,
        0x738bb7383f737c47374a736d073658735e073569734f27347c73408733937332,
        0x0732ad7323b731ca73159730e9730797300b72f9d72f2f72ec272e5672deb72d,
        0x8072d1672cac72c4372bda72b7272b0b72aa472a3e729d9729747290f728ab72,
        0x848727e57278372721726c07265f725ff7259f72540724e17248372425723c87,
        0x236b7230f722b372258721fd721a272148720ef720967203d71fe571f8d71f36,
        0x71edf71e8871e3271ddc71d8771d3271cde71c8a71c3671be371b9071b3e71ae,
        0xb71a9a71a48719f7719a77195771907718b77186871819717cb7177d7172f716,
        0xe27169571648715fc715b07156471519714ce7148371439713ee713a57135b71,
        0x312712c97128171239711f1711a9711627111b710d47108e710487100270fbc7,
        0x0f7770f3270eed70ea970e6570e2170ddd70d9a70d5770d1470cd270c8f70c4d,
        0x70c0c70bca70b8970b4870b0770ac770a8670a4670a07709c770988709497090,
        0xa708cc7088d7084f70811707d470796707597071c706e0706a3706677062b705,
        0xef705b4705787053d70502704c87048d7045370419703df703a57036c7033270,
        0x2f9702c1702887024f70217701df701a7701707013870101700ca700937005c7,
        0x00266ffef6ffb96ff836ff4e6ff186fee36fead6fe786fe446fe0f6fdda6fda6,
        0x6fd726fd3e6fd0a6fcd76fca36fc706fc3d6fc0a6fbd76fba46fb726fb406fb0,
        0xe6fadc6faaa6fa786fa476fa166f9e46f9b36f9836f9526f9216f8f16f8c16f8,
        0x916f8616f8316f8026f7d26f7a36f7746f7456f7166f6e76f6b96f68a6f65c6f,
        0x62e6f6006f5d26f5a56f5776f54a6f51d6f4ef6f4c26f4966f4696f43c6f4106,
        0xf3e46f3b86f38c6f3606f3346f3086f2dd6f2b26f2866f25b6f2306f2066f1db,
        0x6f1b06f1866f15c6f1316f1076f0dd6f0b46f08a6f0606f0376f00e6efe56efb,
        0xc6ef936ef6a6ef416ef196eef06eec86eea06ee776ee4f6ee286ee006edd86ed,
        0xb16ed896ed626ed3b6ed146eced6ecc66ec9f6ec796ec526ec2c6ec066ebdf6e,
        0xbb96eb936eb6e6eb486eb226eafd6ead76eab26ea8d6ea686ea436ea1e6e9f96,
        0xe9d56e9b06e98c6e9676e9436e91f6e8fb6e8d76e8b36e88f6e86c6e8486e825,
        0x6e8016e7de6e7bb6e7986e7756e7526e7306e70d6e6ea6e6c86e6a66e6836e66,
        0x16e63f6e61d6e5fb6e5da6e5b86e5966e5756e5536e5326e5116e4f06e4cf6e4,
        0xae6e48d6e46c6e44b6e42b6e40a6e3ea6e3ca6e3aa6e3896e3696e3496e32a6e,
        0x30a6e2ea6e2ca6e2ab6e28b6e26c6e24d6e22e6e20f6e1f06e1d16e1b26e1936,
        0xe1756e1566e1376e1196e0fb6e0dc6e0be6e0a06e0826e0646e0476e0296e00b,
        0x6dfee6dfd06dfb36df956df786df5b6df3e6df216df046dee76deca6dead6de9,
        0x16de746de586de3b6de1f6de036dde76ddcb6ddaf6dd936dd776dd5b6dd3f6dd,
        0x246dd086dced6dcd16dcb66dc9b6dc7f6dc646dc496dc2e6dc136dbf96dbde6d,
        0xbc36dba96db8e6db746db596db3f6db256db0b6daf16dad76dabd6daa36da896,
        0xda6f6da566da3c6da236da096d9f06d9d66d9bd6d9a46d98b6d9726d9596d940,
        0x6d9276d90e6d8f66d8dd6d8c56d8ac6d8946d87b6d8636d84b6d8336d81b6d80,
        0x36d7eb6d7d36d7bb6d7a36d78c6d7746d75d6d7456d72e6d7166d6ff6d6e86d6,
        0xd16d6ba6d6a36d68c6d6756d65e6d6476d6316d61a6d6036d5ed6d5d66d5c06d,
        0x5aa6d5936d57d6d5676d5516d53b6d5256d50f6d4f96d4e46d4ce6d4b86d4a36,
        0xd48d6d4786d4636d44d6d4386d4236d40e6d3f96d3e46d3cf6d3ba6d3a56d390,
        0x6d37b6d3676d3526d33e6d3296d3156d3016d2ec6d2d86d2c46d2b06d29c6d28,
        0x86d2746d2606d24c6d2386d2256d2116d1fd6d1ea6d1d76d1c36d1b06d19c6d1,
        0x896d1766d1636d1506d13d6d12a6d1176d1046d0f26d0df6d0cc6d0ba6d0a76d,
        0x0956d0826d0706d05e6d04b6d0396d0276d0156d0036cff16cfdf6cfcd6cfbb6,
        0xcfaa6cf986cf866cf756cf636cf526cf406cf2f6cf1e6cf0c6cefb6ceea6ced9,
        0x6cec86ceb76cea66ce956ce846ce746ce636ce526ce426ce316ce216ce106ce0,
        0x06cdf06cddf6cdcf6cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd5f6cd4f6cd406cd,
        0x306cd216cd116cd016ccf26cce36ccd36ccc46ccb56cca66cc966cc876cc786c,
        0xc696cc5a6cc4c6cc3d6cc2e6cc1f6cc116cc026cbf36cbe56cbd66cbc86cbba6,
        0xcbab6cb9d6cb8f6cb816cb736cb656cb576cb496cb3b6cb2d6cb1f6cb126cb04,
        0x6caf66cae96cadb6cace6cac16cab36caa66ca996ca8b6ca7e6ca716ca646ca5,
        0x76ca4a6ca3d6ca316ca246ca176ca0a6c9fe6c9f16c9e56c9d86c9cc6c9bf6c9,
        0xb36c9a76c99b6c98e6c9826c9766c96a6c95e6c9526c9466c93b6c92f6c9236c,
        0x9176c90c6c9006c8f56c8e96c8de6c8d36c8c76c8bc6c8b16c8a66c89b6c8906,
        0xc8856c87a6c86f6c8646c8596c84e6c8446c8396c82e6c8246c8196c80f6c805,
        0x6c7fa6c7f06c7e66c7dc6c7d16c7c76c7bd6c7b36c7a96c7a06c7966c78c6c78,
        0x26c7796c76f6c7656c75c6c7526c7496c7406c7366c72d6c7246c71b6c7116c7,
        0x086c6ff6c6f66c6ee6c6e56c6dc6c6d36c6ca6c6c26c6b96c6b16c6a86c6a06c,
        0x6976c68f6c6876c67e6c6766c66e6c6666c65e6c6566c64e6c6466c63e6c6366,
        0xc62f6c6276c61f6c6186c6106c6096c6016c5fa6c5f36c5eb6c5e46c5dd6c5d6,
        0x6c5cf6c5c86c5c16c5ba6c5b36c5ac6c5a56c59f6c5986c5916c58b6c5846c57,
        0xe6c5776c5716c56b6c5656c55e6c5586c5526c54c6c5466c5406c53a6c5356c5,
        0x2f6c5296c5236c51e6c5186c5136c50d6c5086c5036c4fd6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cb6c4c66c4c26c4bd6c4b96c4b46c4b06,
        0xc4ab6c4a76c4a36c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47f6c47b,
        0x6c4776c4736c4706c46c6c4696c4656c4626c45f6c45c6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffd78fef78fd378faa78f7378f3078ee078e8478e1c78da878d2978ca078c0,
        0xe78b7278acd78a207896c788b1787ef787287865b78589784b4783da782fc782,
        0x1c781397805477f6d77e8477d9977cae77bc377ad6779ea778fd778107772477,
        0x6377754c77461773777728e771a6770bf76fd976ef476e1176d2f76c4e76b6e7,
        0x6a91769b5768da7680176729766537657e764ab763da7630b7623d76170760a6,
        0x75fdc75f1575e4f75d8b75cc875c0775b4775a89759cd7591275858757a0756e,
        0xa7563575581754cf7541f7536f752c2752157516a750c07501874f7174ecb74e,
        0x2774d8474ce274c4174ba274b0474a67749cb7493174898747ff74768746d274,
        0x63d745aa7451774485743f574365742d77424a741bd74132740a77401e73f957,
        0x3f0e73e8773e0173d7d73cf973c7673bf473b7273af273a72739f473976738f9,
        0x7387d73801737877370d736947361b735a47352d734b773442733cd73359732e,
        0x673274732027319173121730b17304272fd372f6672ef972e8c72e2072db572d,
        0x4b72ce172c7772c0e72ba672b3f72ad872a7172a0b729a672941728dd7287972,
        0x816727b472752726f07268f7262f725cf7256f72510724b272454723f6723997,
        0x233d722e1722857222a721cf721757211b720c2720697201171fb971f6171f0a,
        0x71eb371e5d71e0771db271d5d71d0871cb471c6071c0c71bb971b6771b1471ac,
        0x371a7171a20719cf7197f7192f718df7189071841717f2717a47175671708716,
        0xbb7166e71622715d67158a7153e714f3714a87145e71413713ca713807133771,
        0x2ee712a57125d71215711cd711857113e710f7710b17106b7102570fdf70f9a7,
        0x0f5470f1070ecb70e8770e4370dff70dbc70d7870d3570cf370cb070c6e70c2c,
        0x70beb70ba970b6870b2770ae770aa670a6670a26709e7709a77096870929708e,
        0xb708ac7086e70830707f3707b5707787073b706fe706c170685706497060d705,
        0xd1705967055b70520704e5704aa7047070436703fc703c2703887034f7031670,
        0x2dd702a47026c70233701fb701c37018b701547011d700e5700ae70078700417,
        0x000b6ffd46ff9e6ff686ff336fefd6fec86fe936fe5e6fe296fdf56fdc06fd8c,
        0x6fd586fd246fcf06fcbd6fc896fc566fc236fbf06fbbe6fb8b6fb596fb276faf,
        0x56fac36fa916fa5f6fa2e6f9fd6f9cc6f99b6f96a6f93a6f9096f8d96f8a96f8,
        0x796f8496f8196f7ea6f7bb6f78b6f75c6f72d6f6ff6f6d06f6a26f6736f6456f,
        0x6176f5e96f5bb6f58e6f5606f5336f5066f4d96f4ac6f47f6f4536f4266f3fa6,
        0xf3ce6f3a26f3766f34a6f31e6f2f36f2c76f29c6f2716f2466f21b6f1f06f1c6,
        0x6f19b6f1716f1466f11c6f0f26f0c96f09f6f0756f04c6f0226eff96efd06efa,
        0x76ef7e6ef556ef2d6ef046eedc6eeb46ee8b6ee636ee3c6ee146edec6edc46ed,
        0x9d6ed766ed4e6ed276ed006ecd96ecb36ec8c6ec656ec3f6ec196ebf36ebcc6e,
        0xba66eb816eb5b6eb356eb106eaea6eac56eaa06ea7a6ea556ea306ea0c6e9e76,
        0xe9c26e99e6e9796e9556e9316e90d6e8e96e8c56e8a16e87e6e85a6e8376e813,
        0x6e7f06e7cd6e7aa6e7876e7646e7416e71e6e6fc6e6d96e6b76e6946e6726e65,
        0x06e62e6e60c6e5ea6e5c96e5a76e5866e5646e5436e5216e5006e4df6e4be6e4,
        0x9d6e47d6e45c6e43b6e41b6e3fa6e3da6e3ba6e3996e3796e3596e3396e31a6e,
        0x2fa6e2da6e2bb6e29b6e27c6e25d6e23d6e21e6e1ff6e1e06e1c16e1a36e1846,
        0xe1656e1476e1286e10a6e0ec6e0cd6e0af6e0916e0736e0556e0386e01a6dffc,
        0x6dfdf6dfc16dfa46df876df696df4c6df2f6df126def56ded86debc6de9f6de8,
        0x26de666de4a6de2d6de116ddf56ddd96ddbd6dda16dd856dd696dd4d6dd316dd,
        0x166dcfa6dcdf6dcc46dca86dc8d6dc726dc576dc3c6dc216dc066dbeb6dbd16d,
        0xbb66db9b6db816db676db4c6db326db186dafe6dae46daca6dab06da966da7c6,
        0xda626da496da2f6da166d9fc6d9e36d9ca6d9b16d9976d97e6d9656d94d6d934,
        0x6d91b6d9026d8ea6d8d16d8b86d8a06d8886d86f6d8576d83f6d8276d80f6d7f,
        0x76d7df6d7c76d7af6d7986d7806d7686d7516d7396d7226d70b6d6f36d6dc6d6,
        0xc56d6ae6d6976d6806d6696d6536d63c6d6256d60f6d5f86d5e26d5cb6d5b56d,
        0x59f6d5886d5726d55c6d5466d5306d51a6d5046d4ef6d4d96d4c36d4ae6d4986,
        0xd4836d46d6d4586d4436d42d6d4186d4036d3ee6d3d96d3c46d3af6d39b6d386,
        0x6d3716d35d6d3486d3336d31f6d30b6d2f66d2e26d2ce6d2ba6d2a66d2926d27,
        0xe6d26a6d2566d2426d22f6d21b6d2076d1f46d1e06d1cd6d1b96d1a66d1936d1,
        0x806d16d6d1596d1466d1336d1216d10e6d0fb6d0e86d0d66d0c36d0b06d09e6d,
        0x08b6d0796d0676d0546d0426d0306d01e6d00c6cffa6cfe86cfd66cfc46cfb26,
        0xcfa16cf8f6cf7d6cf6c6cf5a6cf496cf386cf266cf156cf046cef36cee26ced0,
        0x6cebf6ceaf6ce9e6ce8d6ce7c6ce6b6ce5b6ce4a6ce396ce296ce196ce086cdf,
        0x86cde86cdd76cdc76cdb76cda76cd976cd876cd776cd676cd576cd486cd386cd,
        0x286cd196cd096ccfa6ccea6ccdb6cccc6ccbc6ccad6cc9e6cc8f6cc806cc716c,
        0xc626cc536cc446cc356cc276cc186cc096cbfb6cbec6cbde6cbcf6cbc16cbb36,
        0xcba46cb966cb886cb7a6cb6c6cb5e6cb506cb426cb346cb266cb196cb0b6cafd,
        0x6caf06cae26cad56cac76caba6caad6ca9f6ca926ca856ca786ca6b6ca5e6ca5,
        0x16ca446ca376ca2a6ca1d6ca116ca046c9f76c9eb6c9de6c9d26c9c66c9b96c9,
        0xad6c9a16c9946c9886c97c6c9706c9646c9586c94c6c9416c9356c9296c91d6c,
        0x9126c9066c8fb6c8ef6c8e46c8d86c8cd6c8c26c8b66c8ab6c8a06c8956c88a6,
        0xc87f6c8746c8696c85f6c8546c8496c83e6c8346c8296c81f6c8146c80a6c7ff,
        0x6c7f56c7eb6c7e16c7d76c7cc6c7c26c7b86c7ae6c7a46c79b6c7916c7876c77,
        0xd6c7746c76a6c7616c7576c74e6c7446c73b6c7326c7286c71f6c7166c70d6c7,
        0x046c6fb6c6f26c6e96c6e06c6d76c6cf6c6c66c6bd6c6b56c6ac6c6a46c69b6c,
        0x6936c68b6c6826c67a6c6726c66a6c6626c65a6c6526c64a6c6426c63a6c6326,
        0xc62b6c6236c61c6c6146c60c6c6056c5fe6c5f66c5ef6c5e86c5e06c5d96c5d2,
        0x6c5cb6c5c46c5bd6c5b66c5b06c5a96c5a26c59b6c5956c58e6c5886c5816c57,
        0xb6c5746c56e6c5686c5626c55b6c5556c54f6c5496c5436c53d6c5376c5326c5,
        0x2c6c5266c5216c51b6c5156c5106c50b6c5056c5006c4fb6c4f56c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4ce6c4c96c4c46c4bf6c4bb6c4b66c4b26c4ad6,
        0xc4a96c4a56c4a16c49c6c4986c4946c4906c48c6c4886c4846c4806c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4606c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c43f6c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 196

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
        checkHeight grid (reachTick 145 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 196 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 196 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 196 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 196 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 196 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 196 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P196
