import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dba07da877d8c97d6817d3ce7d0da7cda67ca5d7c7067c3ac7c0597bd1,
        0x97b9ea7b6cd7b3c57b0d77adfe7ab3d7a8917a5f87a3767a10879eac79c6079a,
        0x27797ff795e4793da791dc78fed78e0a78c3478a69788ab786f57854a783a978,
        0x2117808377efc77d7e77c0777a9977932777d17767777524773d7772907714e7,
        0x701376edd76dac76c8076b5976a377691976800766eb765db764ce763c5762c0,
        0x761bf760c275fc875ed175dde75cee75c0175b1775a307594d7586b7578d756b,
        0x2755d9755027542f7535d7528e751c2750f77502f74f6974ea674de474d2474c,
        0x6774bab74af174a3a74984748cf7481d7476d746be7461174565744bb7441374,
        0x36c742c77422374181740e07404073fa273f0673e6a73dd073d3873ca073c0a7,
        0x3b7573ae173a4f739be7392e7389f7381173784736f87366e735e47355c734d4,
        0x7344e733c973344732c17323e731bc7313c730bc7303d72fbf72f4272ec672e4,
        0xb72dd072d5672cde72c6672bee72b7872b0272a8d72a19729a672933728c1728,
        0x50727df72770727017269272624725b77254b724df724747240a723a07233772,
        0x2ce72266721ff7219872132720cd720687200371f9f71f3c71ed971e7771e167,
        0x1db471d5471cf471c9471c3571bd771b7971b1b71abe71a6271a06719aa7194f,
        0x718f57189b71841717e87178f71737716df7168771630715da715847152e714d,
        0x97148471430713db7138871335712e27128f7123d711ec7119a71149710f9710,
        0xa9710597100a70fbb70f6c70f1e70ed070e8270e3570de870d9b70d4f70d0370,
        0xcb870c6c70c2270bd770b8d70b4370af970ab070a6770a1e709d67098e709467,
        0x08ff708b8708717082a707e47079e7075970713706ce706897064570601705bd,
        0x7057970536704f2704b07046d7042b703e9703a77036570324702e3702a27026,
        0x270221701e1701a27016270123700e4700a570066700286ffea6ffac6ff6f6ff,
        0x316fef46feb76fe7a6fe3e6fe026fdc66fd8a6fd4e6fd136fcd86fc9d6fc626f,
        0xc286fbed6fbb36fb796fb406fb066facd6fa946fa5b6fa236f9ea6f9b26f97a6,
        0xf9426f90a6f8d36f89c6f8656f82e6f7f76f7c16f78a6f7546f71e6f6e96f6b3,
        0x6f67e6f6496f6146f5df6f5aa6f5766f5416f50d6f4d96f4a66f4726f43e6f40,
        0xb6f3d86f3a56f3736f3406f30e6f2db6f2a96f2776f2466f2146f1e36f1b16f1,
        0x806f14f6f11f6f0ee6f0bd6f08d6f05d6f02d6effd6efcd6ef9e6ef6f6ef3f6e,
        0xf106eee16eeb36ee846ee556ee276edf96edcb6ed9d6ed6f6ed416ed146ece76,
        0xecb96ec8c6ec5f6ec336ec066ebda6ebad6eb816eb556eb296eafd6ead16eaa6,
        0x6ea7a6ea4f6ea246e9f96e9ce6e9a36e9796e94e6e9246e8fa6e8cf6e8a56e87,
        0xc6e8526e8286e7ff6e7d56e7ac6e7836e75a6e7316e7086e6e06e6b76e68f6e6,
        0x666e63e6e6166e5ee6e5c66e59f6e5776e5506e5286e5016e4da6e4b36e48c6e,
        0x4656e43f6e4186e3f26e3cb6e3a56e37f6e3596e3336e30d6e2e86e2c26e29d6,
        0xe2776e2526e22d6e2086e1e36e1be6e1996e1756e1506e12c6e1086e0e36e0bf,
        0x6e09b6e0786e0546e0306e00c6dfe96dfc66dfa26df7f6df5c6df396df166def,
        0x36ded16deae6de8c6de696de476de256de036dde16ddbf6dd9d6dd7b6dd5a6dd,
        0x386dd176dcf56dcd46dcb36dc926dc716dc506dc2f6dc0e6dbee6dbcd6dbad6d,
        0xb8c6db6c6db4c6db2c6db0c6daec6dacc6daad6da8d6da6d6da4e6da2f6da0f6,
        0xd9f06d9d16d9b26d9936d9746d9556d9376d9186d8fa6d8db6d8bd6d89e6d880,
        0x6d8626d8446d8266d8086d7eb6d7cd6d7af6d7926d7746d7576d73a6d71c6d6f,
        0xf6d6e26d6c56d6a86d68c6d66f6d6526d6366d6196d5fd6d5e06d5c46d5a86d5,
        0x8c6d5706d5546d5386d51c6d5016d4e56d4c96d4ae6d4926d4776d45c6d4416d,
        0x4266d40a6d3f06d3d56d3ba6d39f6d3846d36a6d34f6d3356d31a6d3006d2e66,
        0xd2cc6d2b26d2986d27e6d2646d24a6d2306d2176d1fd6d1e46d1ca6d1b16d197,
        0x6d17e6d1656d14c6d1336d11a6d1016d0e86d0cf6d0b76d09e6d0866d06d6d05,
        0x56d03c6d0246d00c6cff46cfdc6cfc46cfac6cf946cf7c6cf646cf4d6cf356cf,
        0x1e6cf066ceef6ced76cec06cea96ce926ce7b6ce646ce4d6ce366ce1f6ce086c,
        0xdf26cddb6cdc56cdae6cd986cd816cd6b6cd556cd3f6cd296cd126ccfd6cce76,
        0xccd16ccbb6cca56cc906cc7a6cc646cc4f6cc3a6cc246cc0f6cbfa6cbe56cbcf,
        0x6cbba6cba56cb906cb7c6cb676cb526cb3d6cb296cb146cb006caeb6cad76cac,
        0x36caae6ca9a6ca866ca726ca5e6ca4a6ca366ca226ca0f6c9fb6c9e76c9d46c9,
        0xc06c9ad6c9996c9866c9736c95f6c94c6c9396c9266c9136c9006c8ed6c8da6c,
        0x8c76c8b56c8a26c88f6c87d6c86a6c8586c8466c8336c8216c80f6c7fd6c7eb6,
        0xc7d96c7c76c7b56c7a36c7916c77f6c76e6c75c6c74a6c7396c7276c7166c705,
        0x6c6f36c6e26c6d16c6c06c6af6c69e6c68d6c67c6c66b6c65a6c64a6c6396c62,
        0x86c6186c6076c5f76c5e66c5d66c5c66c5b56c5a56c5956c5856c5756c5656c5,
        0x556c5456c5356c5266c5166c5066c4f76c4e76c4d86c4c86c4b96c4aa6c49a6c,
        0x48b6c47c6c46d6c45e6c44f6c4406c4316c4226c4136c4056c3f66c3e76c3d96,
        0xc3ca6c3bc6c3ad6c39f6c3916c3826c3746c3666c3586c34a6c33c6c32e6c320,
        0x6c3126c3056c2f76c2e96c2dc6c2ce6c2c16c2b36c2a66c2986c28b6c27e6c27,
        0x16c2636c2566c2496c23c6c22f6c2236c2166c2096c1fc6c1f06c1e36c1d66c1,
        0xca6c1bd6c1b16c1a56c1986c18c6c1806c1746c1686c15c6c1506c1446c1386c,
        0x12c6c1206c1146c1096c0fd6c0f16c0e66c0da6c0cf6c0c46c0b86c0ad6c0a26,
        0xc0976c08c6c0806c0756c06a6c0606c0556c04a6c03f6c0346c02a6c01f6c015,
        0x6c00a6c0006bff56bfeb6bfe16bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7d6bf736bf696bf606bf566bf4d6bf436bf3a6bf306bf276bf1e6bf,
        0x156bf0b6bf026bef96bef06bee76bede6bed66becd6bec46bebb6beb36beaa6b,
        0xea26be996be916be886be806be786be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdec6bde46bddd,
        0x6bdd66bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9e6bd986bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5e6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1d6bd176bd116bd0c6bd076bd016bcfc6bcf76bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcca6bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bcaa6bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc816bc7d,
        0x6bc796bc756bc726bc6e6bc6b6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dbd07db127d9a57d7a07d5207d24b7cf357cbf67c8a67c54d7c1f77beae7bb7,
        0x77b8517b5407b2457af627ac967a9df7a73e7a4b17a23979fd479d8179b3f799,
        0x0e796ed794db792d7790e178ef878d1c78b4c78987787cd7861d78477782db78,
        0x14877fbd77e3b77cc077b4e779e37787f77722775cc7747c77332771ee770af7,
        0x6f7676e4376d1576beb76ac7769a77688b76774766627655376449763427623f,
        0x761407604475f4c75e5775d6575c7775b8b75aa3759be758db757fc7571f7564,
        0x57556d75498753c5752f5752277515c7509374fcc74f0774e4474d8474cc574c,
        0x0874b4e74a95749de7492974876747c47471574667745ba7451074466743bf74,
        0x31974274741d1741307409073ff173f5473eb873e1d73d8473cec73c5573bbf7,
        0x3b2b73a9873a0673975738e673857737ca7373e736b373629735a07351873491,
        0x7340b73386733027327f731fd7317c730fc7307c72ffe72f8072f0472e8872e0,
        0xd72d9372d1a72ca172c2a72bb372b3d72ac772a53729df7296c728fa72888728,
        0x18727a772738726c97265b725ee7258172515724aa7243f723d57236b7230272,
        0x29a72233721cc72165720ff7209a7203571fd171f6e71f0b71ea871e4671de57,
        0x1d8471d2471cc471c6571c0671ba871b4a71aed71a9071a34719d87197d71922,
        0x718c87186e71814717bb717637170b716b37165c71605715af7155971503714a,
        0xe7145a71405713b27135e7130b712b87126671214711c37117271121710d1710,
        0x817103170fe270f9370f4570ef770ea970e5b70e0e70dc270d7570d2970cdd70,
        0xc9270c4770bfc70bb270b6870b1e70ad570a8b70a43709fa709b27096a709227,
        0x08db708947084e70807707c17077b70736706f1706ac7066770623705df7059b,
        0x7055770514704d17048e7044c7040a703c8703867034570303702c3702827024,
        0x170201701c1701827014270103700c47008670047700096ffcb6ff8d6ff506ff,
        0x136fed66fe996fe5c6fe206fde46fda86fd6c6fd316fcf56fcba6fc7f6fc456f,
        0xc0a6fbd06fb966fb5d6fb236faea6fab16fa786fa3f6fa066f9ce6f9966f95e6,
        0xf9266f8ef6f8b76f8806f8496f8126f7dc6f7a66f76f6f7396f7036f6ce6f698,
        0x6f6636f62e6f5f96f5c46f5906f55b6f5276f4f36f4bf6f48c6f4586f4256f3f,
        0x26f3bf6f38c6f3596f3276f2f46f2c26f2906f25e6f22d6f1fb6f1ca6f1996f1,
        0x686f1376f1066f0d66f0a56f0756f0456f0156efe56efb66ef866ef576ef286e,
        0xef96eeca6ee9b6ee6d6ee3e6ee106ede26edb46ed866ed586ed2b6ecfd6ecd06,
        0xeca36ec766ec496ec1c6ebf06ebc36eb976eb6b6eb3f6eb136eae76eabc6ea90,
        0x6ea656ea3a6ea0e6e9e46e9b96e98e6e9636e9396e90f6e8e46e8ba6e8906e86,
        0x76e83d6e8136e7ea6e7c16e7976e76e6e7456e71d6e6f46e6cb6e6a36e67b6e6,
        0x526e62a6e6026e5da6e5b36e58b6e5636e53c6e5156e4ee6e4c66e4a06e4796e,
        0x4526e42b6e4056e3de6e3b86e3926e36c6e3466e3206e2fa6e2d56e2af6e28a6,
        0xe2656e23f6e21a6e1f56e1d16e1ac6e1876e1636e13e6e11a6e0f66e0d16e0ad,
        0x6e0896e0666e0426e01e6dffb6dfd76dfb46df916df6e6df4b6df286df056dee,
        0x26debf6de9d6de7a6de586de366de146ddf26ddd06ddae6dd8c6dd6a6dd496dd,
        0x276dd066dce56dcc36dca26dc816dc606dc3f6dc1f6dbfe6dbdd6dbbd6db9d6d,
        0xb7c6db5c6db3c6db1c6dafc6dadc6dabc6da9d6da7d6da5e6da3e6da1f6da006,
        0xd9e06d9c16d9a26d9846d9656d9466d9276d9096d8ea6d8cc6d8ae6d88f6d871,
        0x6d8536d8356d8176d7f96d7dc6d7be6d7a06d7836d7666d7486d72b6d70e6d6f,
        0x16d6d46d6b76d69a6d67d6d6616d6446d6276d60b6d5ef6d5d26d5b66d59a6d5,
        0x7e6d5626d5466d52a6d50e6d4f36d4d76d4bc6d4a06d4856d4696d44e6d4336d,
        0x4186d3fd6d3e26d3c76d3ac6d3926d3776d35d6d3426d3286d30d6d2f36d2d96,
        0xd2bf6d2a56d28b6d2716d2576d23d6d2236d20a6d1f06d1d76d1bd6d1a46d18b,
        0x6d1726d1586d13f6d1266d10d6d0f56d0dc6d0c36d0ab6d0926d0796d0616d04,
        0x96d0306d0186d0006cfe86cfd06cfb86cfa06cf886cf706cf596cf416cf296cf,
        0x126cefb6cee36cecc6ceb56ce9d6ce866ce6f6ce586ce416ce2b6ce146cdfd6c,
        0xde66cdd06cdb96cda36cd8c6cd766cd606cd4a6cd346cd1e6cd076ccf26ccdc6,
        0xccc66ccb06cc9a6cc856cc6f6cc5a6cc446cc2f6cc1a6cc046cbef6cbda6cbc5,
        0x6cbb06cb9b6cb866cb716cb5c6cb486cb336cb1f6cb0a6caf66cae16cacd6cab,
        0x96caa46ca906ca7c6ca686ca546ca406ca2c6ca186ca056c9f16c9dd6c9ca6c9,
        0xb66c9a36c98f6c97c6c9696c9566c9436c92f6c91c6c9096c8f66c8e46c8d16c,
        0x8be6c8ab6c8996c8866c8746c8616c84f6c83c6c82a6c8186c8066c7f46c7e26,
        0xc7d06c7be6c7ac6c79a6c7886c7766c7656c7536c7426c7306c71f6c70d6c6fc,
        0x6c6eb6c6da6c6c86c6b76c6a66c6956c6846c6736c6636c6526c6416c6316c62,
        0x06c60f6c5ff6c5ee6c5de6c5ce6c5bd6c5ad6c59d6c58d6c57d6c56d6c55d6c5,
        0x4d6c53d6c52e6c51e6c50e6c4fe6c4ef6c4df6c4d06c4c16c4b16c4a26c4936c,
        0x4846c4746c4656c4566c4476c4386c42a6c41b6c40c6c3fd6c3ef6c3e06c3d16,
        0xc3c36c3b56c3a66c3986c38a6c37b6c36d6c35f6c3516c3436c3356c3276c319,
        0x6c30b6c2fe6c2f06c2e26c2d56c2c76c2ba6c2ac6c29f6c2926c2846c2776c26,
        0xa6c25d6c2506c2436c2366c2296c21c6c20f6c2036c1f66c1e96c1dd6c1d06c1,
        0xc46c1b76c1ab6c19e6c1926c1866c17a6c16e6c1626c1566c14a6c13e6c1326c,
        0x1266c11a6c10e6c1036c0f76c0ec6c0e06c0d56c0c96c0be6c0b36c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0456c03a6c02f6c0246c01a6c00f,
        0x6c0056bffb6bff06bfe66bfdc6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf826bf786bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2c6bf226bf196bf,
        0x106bf076befe6bef56beec6bee36beda6bed16bec86bec06beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be746be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2c6be246be1c6be156be0d6be056bdfe6bdf76bdef6bde86bde16bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8e6bd876bd8,
        0x16bd7a6bd746bd6d6bd676bd616bd5b6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x316bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce56bcdf6bcdb6bcd66bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9b6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc396bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 215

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
        checkHeight grid (reachTick 143 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 215 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 215 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P215
