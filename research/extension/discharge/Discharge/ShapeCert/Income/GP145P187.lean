import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfe76bf776beb76bdb76bc676bad76b8e76b6c76b4676b1b76aeb76ab,
        0x876a8176a4576a05769c27697b76931768e3768927683d767e57678a7672c766,
        0xcc76668766027659a7652e764c176452763e07636d762f776280762077618d76,
        0x111760937601575f9575f1375e9175e0e75d8a75d0575c8075bf975b7275aea7,
        0x5a62759da75951758c77583e757b47572a7569f756157558b7550075475753eb,
        0x75361752d67524c751c275138750ae7502574f9c74f1374e8a74e0274d7a74cf,
        0x274c6b74be474b5e74ad874a52749cd74948748c474840747bd7473a746b7746,
        0x36745b474533744b374433743b474335742b774239741bc7413f740c37404873,
        0xfcd73f5273ed873e5f73de673d6e73cf673c7f73c0873b9273b1d73aa873a337,
        0x39bf7394c738d973867737f57378473714736a373634735c573556734e87347b,
        0x7340e733a273336732ca7325f731f57318b73122730b97305172fe972f8272f1,
        0xb72eb472e4e72de972d8472d2072cbc72c5872bf572b9272b3072acf72a6d72a,
        0x0d729ac7294c728ed7288e7282f727d17277472717726ba7265d72601725a672,
        0x54b724f0724967243c723e27238972330722d87228072229721d27217b721247,
        0x20ce720797202471fcf71f7a71f2671ed271e7f71e2c71dd971d8771d3571ce3,
        0x71c9271c4171bf171ba071b5071b0171ab271a6371a14719c6719787192b718d,
        0xd7189071844717f7717ab7176071714716c97167e71634715ea715a071556715,
        0x0d714c47147b71433713eb713a37135c71314712cd7128771240711fa711b471,
        0x16f71129710e47109f7105b7101770fd370f8f70f4b70f0870ec570e8270e407,
        0x0dfe70dbc70d7a70d3870cf770cb670c7570c3570bf570bb570b7570b3570af6,
        0x70ab770a7870a39709fb709bd7097f7094170903708c6708897084c7080f707d,
        0x3707977075b7071f706e3706a87066d70632705f7705bc70582705487050e704,
        0xd47049b7046170428703ef703b67037e703467030d702d57029e702667022f70,
        0x1f7701c070189701537011c700e6700b07007a700447000e6ffd96ffa46ff6f6,
        0xff3a6ff056fed16fe9c6fe686fe346fe006fdcc6fd996fd666fd326fcff6fccc,
        0x6fc9a6fc676fc356fc036fbd16fb9f6fb6d6fb3b6fb0a6fad96faa86fa776fa4,
        0x66fa156f9e56f9b46f9846f9546f9246f8f46f8c56f8956f8666f8376f8086f7,
        0xd96f7aa6f77c6f74d6f71f6f6f16f6c36f6956f6676f63a6f60c6f5df6f5b26f,
        0x5856f5586f52b6f4fe6f4d26f4a66f4796f44d6f4216f3f56f3ca6f39e6f3736,
        0xf3476f31c6f2f16f2c66f29b6f2716f2466f21c6f1f16f1c76f19d6f1736f14a,
        0x6f1206f0f66f0cd6f0a46f07a6f0516f0286efff6efd76efae6ef866ef5d6ef3,
        0x56ef0d6eee56eebd6ee956ee6e6ee466ee1e6edf76edd06eda96ed826ed5b6ed,
        0x346ed0e6ece76ecc16ec9a6ec746ec4e6ec286ec026ebdc6ebb66eb916eb6b6e,
        0xb466eb216eafc6ead66eab26ea8d6ea686ea436ea1f6e9fa6e9d66e9b26e98e6,
        0xe96a6e9466e9226e8fe6e8da6e8b76e8936e8706e84d6e82a6e8076e7e46e7c1,
        0x6e79e6e77b6e7596e7366e7146e6f26e6d06e6ad6e68b6e66a6e6486e6266e60,
        0x46e5e36e5c16e5a06e57f6e55e6e53d6e51c6e4fb6e4da6e4b96e4996e4786e4,
        0x586e4376e4176e3f76e3d76e3b76e3976e3776e3576e3376e3186e2f86e2d96e,
        0x2ba6e29a6e27b6e25c6e23d6e21e6e1ff6e1e16e1c26e1a46e1856e1676e1486,
        0xe12a6e10c6e0ee6e0d06e0b26e0946e0766e0596e03b6e01e6e0006dfe36dfc6,
        0x6dfa86df8b6df6e6df516df346df186defb6dede6dec26dea56de896de6c6de5,
        0x06de346de186ddfc6dde06ddc46dda86dd8c6dd716dd556dd3a6dd1e6dd036dc,
        0xe86dccc6dcb16dc966dc7b6dc606dc456dc2b6dc106dbf56dbdb6dbc06dba66d,
        0xb8c6db716db576db3d6db236db096daef6dad56dabb6daa26da886da6e6da556,
        0xda3c6da226da096d9f06d9d76d9bd6d9a46d98c6d9736d95a6d9416d9286d910,
        0x6d8f76d8df6d8c66d8ae6d8966d87e6d8656d84d6d8356d81d6d8066d7ee6d7d,
        0x66d7be6d7a76d78f6d7786d7606d7496d7326d71a6d7036d6ec6d6d56d6be6d6,
        0xa76d6906d67a6d6636d64c6d6366d61f6d6096d5f26d5dc6d5c66d5b06d5996d,
        0x5836d56d6d5576d5416d52c6d5166d5006d4eb6d4d56d4bf6d4aa6d4956d47f6,
        0xd46a6d4556d4406d42a6d4156d4006d3ec6d3d76d3c26d3ad6d3986d3846d36f,
        0x6d35b6d3466d3326d31e6d3096d2f56d2e16d2cd6d2b96d2a56d2916d27d6d26,
        0x96d2566d2426d22e6d21b6d2076d1f46d1e06d1cd6d1ba6d1a76d1936d1806d1,
        0x6d6d15a6d1476d1356d1226d10f6d0fc6d0ea6d0d76d0c56d0b26d0a06d08d6d,
        0x07b6d0696d0566d0446d0326d0206d00e6cffc6cfea6cfd96cfc76cfb56cfa46,
        0xcf926cf806cf6f6cf5e6cf4c6cf3b6cf2a6cf186cf076cef66cee56ced46cec3,
        0x6ceb26cea26ce916ce806ce6f6ce5f6ce4e6ce3e6ce2d6ce1d6ce0d6cdfc6cde,
        0xc6cddc6cdcc6cdbc6cdac6cd9c6cd8c6cd7c6cd6c6cd5d6cd4d6cd3d6cd2e6cd,
        0x1e6cd0f6ccff6ccf06cce16ccd16ccc26ccb36cca46cc956cc866cc776cc686c,
        0xc596cc4a6cc3b6cc2d6cc1e6cc106cc016cbf36cbe46cbd66cbc76cbb96cbab6,
        0xcb9d6cb8f6cb816cb736cb656cb576cb496cb3b6cb2d6cb206cb126cb046caf7,
        0x6cae96cadc6cace6cac16cab46caa66ca996ca8c6ca7f6ca726ca656ca586ca4,
        0xb6ca3e6ca326ca256ca186ca0c6c9ff6c9f26c9e66c9da6c9cd6c9c16c9b56c9,
        0xa86c99c6c9906c9846c9786c96c6c9606c9546c9486c93d6c9316c9256c91a6c,
        0x90e6c9026c8f76c8ec6c8e06c8d56c8ca6c8be6c8b36c8a86c89d6c8926c8876,
        0xc87c6c8716c8676c85c6c8516c8466c83c6c8316c8276c81c6c8126c8086c7fd,
        0x6c7f36c7e96c7df6c7d46c7ca6c7c06c7b66c7ad6c7a36c7996c78f6c7856c77,
        0xc6c7726c7696c75f6c7566c74c6c7436c73a6c7306c7276c71e6c7156c70c6c7,
        0x036c6fa6c6f16c6e86c6df6c6d76c6ce6c6c56c6bd6c6b46c6ac6c6a36c69b6c,
        0x6936c68a6c6826c67a6c6726c66a6c6626c65a6c6526c64a6c6426c63a6c6326,
        0xc62b6c6236c61b6c6146c60c6c6056c5fe6c5f66c5ef6c5e86c5e16c5da6c5d2,
        0x6c5cb6c5c46c5be6c5b76c5b06c5a96c5a26c59c6c5956c58f6c5886c5826c57,
        0xb6c5756c56f6c5686c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4ca6c4c56c4c06c4bc6c4b76c4b36c4ae6,
        0xc4aa6c4a66c4a26c49d6c4996c4956c4916c48d6c4896c4856c4816c47e6c47a,
        0x6c4766c4736c46f6c46c6c4686c4656c4616c45e6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4436c4406c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41a6c4196c4176c4156c,
        0x4146c4126c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bff76bfa76bf176be376bd076bb976b9d76b7d76b5976b3076b0376ad276a9,
        0xc76a6376a25769e47699f769567690a768ba7686776811767b87675b766fc766,
        0x9a76635765ce76564764f87648976419763a676332762bb76243761ca7614e76,
        0x0d27605475fd475f5475ed275e5075dcc75d4775cc275c3c75bb575b2e75aa67,
        0x5a1e759957590c75882757f97576e756e47565a755d075545754bb75430753a6,
        0x7531b75291752077517d750f37506974fe074f5774ece74e4674dbe74d3674ca,
        0xf74c2774ba174b1b74a9574a0f7498a7490674882747fe7477b746f874676745,
        0xf574574744f374473743f374374742f674278741fa7417d74101740857400a73,
        0xf8f73f1573e9b73e2273daa73d3273cba73c4373bcd73b5773ae273a6d739f97,
        0x398673912738a07382e737bd7374c736db7366c735fc7358d7351f734b173444,
        0x733d87336c73300732957322a731c073156730ed730857301d72fb572f4e72ee,
        0x772e8172e1c72db672d5272ced72c8a72c2672bc472b6172aff72a9e72a3d729,
        0xdc7297c7291d728bd7285f72800727a272745726e87268b7262f725d37257872,
        0x51d724c3724697240f723b67235d72304722ac72254721fd721a67214f720f97,
        0x20a47204e71ff971fa471f5071efc71ea971e5571e0371db071d5e71d0c71cbb,
        0x71c6a71c1971bc871b7871b2971ad971a8a71a3b719ed7199f7195171904718b,
        0x77186a7181d717d1717857173a716ef716a4716597160f715c57157b71532714,
        0xe9714a0714577140f713c77137f71338712f1712aa712637121d711d77119171,
        0x14c71107710c27107d7103970ff470fb170f6d70f2a70ee670ea470e6170e1f7,
        0x0ddd70d9b70d5970d1870cd770c9670c5570c1570bd470b9570b5570b1570ad6,
        0x70a9770a5870a1a709dc7099d7096070922708e5708a77086a7082e707f1707b,
        0x5707797073d70701706c67068a7064f70614705da7059f705657052b704f1704,
        0xb77047e704457040c703d37039a7036270329702f1702b9702827024a7021370,
        0x1dc701a57016e7013770101700cb700957005f700296fff46ffbe6ff896ff546,
        0xff1f6feeb6feb66fe826fe4e6fe1a6fde66fdb36fd7f6fd4c6fd196fce66fcb3,
        0x6fc806fc4e6fc1c6fbea6fbb86fb866fb546fb236faf16fac06fa8f6fa5e6fa2,
        0xd6f9fd6f9cc6f99c6f96c6f93c6f90c6f8dd6f8ad6f87e6f84e6f81f6f7f06f7,
        0xc26f7936f7646f7366f7086f6da6f6ac6f67e6f6506f6236f5f66f5c86f59b6f,
        0x56e6f5416f5156f4e86f4bc6f48f6f4636f4376f40b6f3e06f3b46f3886f35d6,
        0xf3326f3076f2dc6f2b16f2866f25b6f2316f2076f1dc6f1b26f1886f15e6f135,
        0x6f10b6f0e26f0b86f08f6f0666f03d6f0146efeb6efc26ef9a6ef716ef496ef2,
        0x16eef96eed16eea96ee816ee5a6ee326ee0b6ede46edbc6ed956ed6e6ed486ed,
        0x216ecfa6ecd46ecad6ec876ec616ec3b6ec156ebef6ebc96eba46eb7e6eb596e,
        0xb336eb0e6eae96eac46ea9f6ea7a6ea566ea316ea0d6e9e86e9c46e9a06e97c6,
        0xe9586e9346e9106e8ec6e8c96e8a56e8826e85e6e83b6e8186e7f56e7d26e7af,
        0x6e78d6e76a6e7486e7256e7036e6e16e6bf6e69c6e67b6e6596e6376e6156e5f,
        0x46e5d26e5b16e58f6e56e6e54d6e52c6e50b6e4ea6e4ca6e4a96e4886e4686e4,
        0x476e4276e4076e3e76e3c76e3a76e3876e3676e3476e3286e3086e2e96e2c96e,
        0x2aa6e28b6e26c6e24d6e22e6e20f6e1f06e1d16e1b36e1946e1766e1576e1396,
        0xe11b6e0fd6e0df6e0c16e0a36e0856e0686e04a6e02c6e00f6dff16dfd46dfb7,
        0x6df9a6df7d6df606df436df266df096deed6ded06deb36de976de7b6de5e6de4,
        0x26de266de0a6ddee6ddd26ddb66dd9a6dd7f6dd636dd476dd2c6dd116dcf56dc,
        0xda6dcbf6dca46dc896dc6e6dc536dc386dc1d6dc036dbe86dbce6dbb36db996d,
        0xb7e6db646db4a6db306db166dafc6dae26dac86daaf6da956da7b6da626da486,
        0xda2f6da166d9fc6d9e36d9ca6d9b16d9986d97f6d9666d94d6d9356d91c6d904,
        0x6d8eb6d8d36d8ba6d8a26d88a6d8726d8596d8416d8296d8116d7fa6d7e26d7c,
        0xa6d7b36d79b6d7836d76c6d7556d73d6d7266d70f6d6f86d6e16d6ca6d6b36d6,
        0x9c6d6856d66e6d6586d6416d62a6d6146d5fe6d5e76d5d16d5bb6d5a46d58e6d,
        0x5786d5626d54c6d5376d5216d50b6d4f56d4e06d4ca6d4b56d49f6d48a6d4756,
        0xd45f6d44a6d4356d4206d40b6d3f66d3e16d3cc6d3b76d3a36d38e6d37a6d365,
        0x6d3516d33c6d3286d3136d2ff6d2eb6d2d76d2c36d2af6d29b6d2876d2736d25,
        0xf6d24c6d2386d2256d2116d1fe6d1ea6d1d76d1c36d1b06d19d6d18a6d1776d1,
        0x646d1516d13e6d12b6d1186d1066d0f36d0e06d0ce6d0bb6d0a96d0966d0846d,
        0x0726d0606d04d6d03b6d0296d0176d0056cff36cfe26cfd06cfbe6cfac6cf9b6,
        0xcf896cf786cf666cf556cf446cf326cf216cf106ceff6ceee6cedd6cecc6cebb,
        0x6ceaa6ce996ce886ce786ce676ce576ce466ce366ce256ce156ce056cdf46cde,
        0x46cdd46cdc46cdb46cda46cd946cd846cd746cd646cd556cd456cd356cd266cd,
        0x166cd076ccf86cce86ccd96ccca6ccba6ccab6cc9c6cc8d6cc7e6cc6f6cc606c,
        0xc526cc436cc346cc256cc176cc086cbfa6cbeb6cbdd6cbcf6cbc06cbb26cba46,
        0xcb966cb886cb7a6cb6c6cb5e6cb506cb426cb346cb266cb196cb0b6cafd6caf0,
        0x6cae26cad56cac86caba6caad6caa06ca936ca866ca796ca6c6ca5f6ca526ca4,
        0x56ca386ca2b6ca1e6ca126ca056c9f96c9ec6c9e06c9d36c9c76c9bb6c9ae6c9,
        0xa26c9966c98a6c97e6c9726c9666c95a6c94e6c9426c9376c92b6c91f6c9146c,
        0x9086c8fd6c8f16c8e66c8db6c8cf6c8c46c8b96c8ae6c8a36c8986c88d6c8826,
        0xc8776c86c6c8616c8566c84c6c8416c8376c82c6c8226c8176c80d6c8026c7f8,
        0x6c7ee6c7e46c7da6c7cf6c7c56c7bb6c7b26c7a86c79e6c7946c78a6c7816c77,
        0x76c76d6c7646c75a6c7516c7486c73e6c7356c72c6c7236c7196c7106c7076c6,
        0xfe6c6f56c6ed6c6e46c6db6c6d26c6ca6c6c16c6b86c6b06c6a76c69f6c6976c,
        0x68e6c6866c67e6c6766c66e6c6666c65e6c6566c64e6c6466c63e6c6366c62f6,
        0xc6276c61f6c6186c6106c6096c6016c5fa6c5f36c5eb6c5e46c5dd6c5d66c5cf,
        0x6c5c86c5c16c5ba6c5b36c5ac6c5a66c59f6c5986c5926c58b6c5856c57e6c57,
        0x86c5726c56b6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5306c5,
        0x2a6c5246c51f6c5196c5146c50e6c5096c5036c4fe6c4f96c4f46c4ef6c4e96c,
        0x4e46c4df6c4db6c4d66c4d16c4cc6c4c76c4c36c4be6c4ba6c4b56c4b16c4ac6,
        0xc4a86c4a46c49f6c49b6c4976c4936c48f6c48b6c4876c4836c4806c47c6c478,
        0x6c4746c4716c46d6c46a6c4666c4636c4606c45d6c4596c4566c4536c4506c44,
        0xd6c44a6c4476c4456c4426c43f6c43c6c43a6c4376c4356c4326c4306c42e6c4,
        0x2b6c4296c4276c4256c4236c4216c41f6c41d6c41b6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40c6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 187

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
        checkHeight grid (reachTick 145 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 187 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 187 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 187 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 187 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 187 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 187 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P187
