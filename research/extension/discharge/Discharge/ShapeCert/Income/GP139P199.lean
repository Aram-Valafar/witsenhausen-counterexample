import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bee79bb979b6279ae979a507999b798c8797dd796da795c2794977935,
        0xd79214790bf78f5f78df878c8a78b17789a178826786ab78530783b578239780,
        0xc077f4977dd477c6177af2779857781d776b977558773fb772a27714d76ffd76,
        0xeb076d6876c2376ae3769a7768707673b7660b764df763b77629376172760557,
        0x5f3c75e2675d1475c0575afa759f2758ed757eb756ed755f2754f97540475311,
        0x75221751347504a74f6374e7e74d9b74cbc74bde74b0374a2b7495574881747a,
        0xf746df74612745477447e743b7742f27422f7416d740ae73ff173f3573e7b73d,
        0xc373d0d73c5873ba573af473a4473996738e97383e73795736ed73646735a173,
        0x4fd7345b733ba7331b7327c731df73144730a97301072f7872ee172e4c72db77,
        0x2d2472c9272c0172b7172ae272a54729c87293c728b1728287279f7271772691,
        0x7260b725867250272480723fd7237c722fc7227d721fe7218172104720887200,
        0xd71f9271f1971ea071e2871db171d3a71cc571c5071bdb71b6871af571a8371a,
        0x12719a171931718c271853717e5717777170b7169f71633715c87155e714f471,
        0x48b71423713bb71354712ed7128771222711bd71158710f4710917102e70fcc7,
        0x0f6a70f0970ea870e4870de970d8970d2b70ccd70c6f70c1270bb570b5970afd,
        0x70aa170a47709ec7099270939708e0708877082f707d77078070729706d27067,
        0xc70626705d17057c70528704d4704807042d703da7038770335702e370292702,
        0x41701f0701a07015070100700b170062700146ffc66ff786ff2a6fedd6fe906f,
        0xe446fdf86fdac6fd616fd156fccb6fc806fc366fbec6fba26fb596fb106fac86,
        0xfa7f6fa376f9ef6f9a86f9616f91a6f8d36f88d6f8476f8016f7bc6f7776f732,
        0x6f6ed6f6a96f6656f6216f5dd6f59a6f5576f5146f4d26f4906f44e6f40c6f3c,
        0xb6f3896f3486f3086f2c76f2876f2476f2076f1c86f1896f14a6f10b6f0cc6f0,
        0x8e6f0506f0126efd46ef976ef5a6ef1d6eee06eea46ee676ee2b6edef6edb46e,
        0xd786ed3d6ed026ecc76ec8d6ec526ec186ebde6eba46eb6b6eb326eaf86eabf6,
        0xea876ea4e6ea166e9de6e9a66e96e6e9366e8ff6e8c86e8916e85a6e8236e7ed,
        0x6e7b76e7816e74b6e7156e6df6e6aa6e6756e6406e60b6e5d66e5a26e56e6e53,
        0x96e5056e4d26e49e6e46b6e4376e4046e3d16e39e6e36c6e3396e3076e2d56e2,
        0xa36e2716e2406e20e6e1dd6e1ac6e17b6e14a6e1196e0e86e0b86e0886e0586e,
        0x0286dff86dfc86df996df6a6df3a6df0b6dedc6deae6de7f6de516de226ddf46,
        0xddc66dd986dd6a6dd3d6dd0f6dce26dcb56dc886dc5b6dc2e6dc016dbd56dba9,
        0x6db7c6db506db246daf86dacd6daa16da766da4a6da1f6d9f46d9c96d99e6d97,
        0x46d9496d91f6d8f56d8ca6d8a06d8766d84d6d8236d7f96d7d06d7a76d77d6d7,
        0x546d72b6d7036d6da6d6b16d6896d6606d6386d6106d5e86d5c06d5986d5716d,
        0x5496d5226d4fb6d4d36d4ac6d4856d45e6d4386d4116d3eb6d3c46d39e6d3786,
        0xd3526d32c6d3066d2e06d2ba6d2956d26f6d24a6d2256d2006d1db6d1b66d191,
        0x6d16c6d1476d1236d0ff6d0da6d0b66d0926d06e6d04a6d0266d0036cfdf6cfb,
        0xc6cf986cf756cf526cf2f6cf0c6cee96cec66cea36ce816ce5e6ce3c6ce196cd,
        0xf76cdd56cdb36cd916cd6f6cd4d6cd2c6cd0a6cce96ccc76cca66cc856cc646c,
        0xc436cc226cc016cbe06cbbf6cb9f6cb7e6cb5e6cb3e6cb1e6cafd6cadd6cabd6,
        0xca9e6ca7e6ca5e6ca3f6ca1f6ca006c9e06c9c16c9a26c9836c9646c9456c926,
        0x6c9076c8e96c8ca6c8ac6c88d6c86f6c8516c8336c8146c7f66c7d96c7bb6c79,
        0xd6c77f6c7626c7446c7276c7096c6ec6c6cf6c6b26c6956c6786c65b6c63e6c6,
        0x226c6056c5e86c5cc6c5b06c5936c5776c55b6c53f6c5236c5076c4eb6c4cf6c,
        0x4b36c4986c47c6c4616c4456c42a6c40f6c3f46c3d96c3be6c3a36c3886c36d6,
        0xc3526c3386c31d6c3026c2e86c2ce6c2b36c2996c27f6c2656c24b6c2316c217,
        0x6c1fd6c1e46c1ca6c1b06c1976c17d6c1646c14b6c1326c1186c0ff6c0e66c0c,
        0xd6c0b56c09c6c0836c06a6c0526c0396c0216c0086bff06bfd86bfc06bfa76bf,
        0x8f6bf776bf5f6bf486bf306bf186bf006bee96bed16beba6bea36be8b6be746b,
        0xe5d6be466be2f6be186be016bdea6bdd36bdbc6bda66bd8f6bd796bd626bd4c6,
        0xbd356bd1f6bd096bcf36bcdd6bcc76bcb16bc9b6bc856bc6f6bc596bc446bc2e,
        0x6bc196bc036bbee6bbd86bbc36bbae6bb996bb846bb6f6bb5a6bb456bb306bb1,
        0xb6bb076baf26badd6bac96bab46baa06ba8c6ba776ba636ba4f6ba3b6ba276ba,
        0x136b9ff6b9eb6b9d76b9c46b9b06b99c6b9896b9756b9626b94e6b93b6b9286b,
        0x9156b9016b8ee6b8db6b8c86b8b56b8a36b8906b87d6b86a6b8586b8456b8336,
        0xb8206b80e6b7fc6b7e96b7d76b7c56b7b36b7a16b78f6b77d6b76b6b7596b747,
        0x6b7366b7246b7136b7016b6f06b6de6b6cd6b6bb6b6aa6b6996b6886b6776b66,
        0x66b6556b6446b6336b6226b6126b6016b5f06b5e06b5cf6b5bf6b5ae6b59e6b5,
        0x8e6b57e6b56d6b55d6b54d6b53d6b52d6b51d6b50e6b4fe6b4ee6b4de6b4cf6b,
        0x4bf6b4b06b4a06b4916b4816b4726b4636b4546b4456b4366b4266b4186b4096,
        0xb3fa6b3eb6b3dc6b3ce6b3bf6b3b06b3a26b3936b3856b3776b3686b35a6b34c,
        0x6b33e6b32f6b3216b3136b3066b2f86b2ea6b2dc6b2ce6b2c16b2b36b2a56b29,
        0x86b28b6b27d6b2706b2626b2556b2486b23b6b22e6b2216b2146b2076b1fa6b1,
        0xed6b1e16b1d46b1c76b1bb6b1ae6b1a26b1956b1896b17c6b1706b1646b1586b,
        0x14c6b13f6b1336b1286b11c6b1106b1046b0f86b0ed6b0e16b0d56b0ca6b0be6,
        0xb0b36b0a76b09c6b0916b0866b07a6b06f6b0646b0596b04e6b0436b0396b02e,
        0x6b0236b0186b00e6b0036aff96afee6afe46afd96afcf6afc56afba6afb06afa,
        0x66af9c6af926af886af7e6af746af6b6af616af576af4e6af446af3a6af316af,
        0x276af1e6af156af0c6af026aef96aef06aee76aede6aed56aecc6aec36aeba6a,
        0xeb26aea96aea06ae986ae8f6ae876ae7e6ae766ae6e6ae656ae5d6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae256ae1e6ae166ae0e6ae076adff6adf76adf06ade9,
        0x6ade16adda6add36adcb6adc46adbd6adb66adaf6ada86ada16ad9b6ad946ad8,
        0xd6ad876ad806ad796ad736ad6c6ad666ad606ad596ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad236ad1e6ad186ad126ad0d6ad076ad026acfd6acf76a,
        0xcf26aced6ace76ace26acdd6acd86acd36acce6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca06ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf779bd479b8d79b2579a9c799f579931798527975b7964d7952b793f8792b,
        0x7791687900d78ea978d3f78bcf78a5a788e178767785ec78471782f57817b780,
        0x0277e8c77d1877ba877a3a778cf7776977606774a87734d771f6770a376f5576,
        0xe0a76cc476b8276a447690a767d4766a2765747644a7632476201760e375fc77,
        0x5eb075d9c75c8c75b7f75a757596e7586b7576b7566e755747547e7538a75298,
        0x751aa750bf74fd674eef74e0c74d2b74c4c74b7074a96749bf748ea748177474,
        0x774678745ac744e27441a7435474290741cd7410d7404f73f9273ed873e1f73d,
        0x6773cb273bfe73b4c73a9c739ed7393f73894737e97374173699735f37354f73,
        0x4ac7340a7336a732cb7322d73191730f67305c72fc472f2c72e9672e0172d6d7,
        0x2cdb72c4972bb872b2972a9b72a0e72981728f67286c727e37275b726d47264e,
        0x725c872544724c17243e723bd7233c722bc7223d721bf72142720c67204a71fc,
        0xf71f5571edc71e6471dec71d7571cff71c8a71c1571ba271b2e71abc71a4a719,
        0xd971969718f97188a7181c717ae71741716d571669715fe7159371529714c071,
        0x457713ef7138771321712ba71254711ef7118a71126710c37106070ffd70f9b7,
        0x0f3a70ed970e7870e1870db970d5a70cfc70c9e70c4070be370b8770b2b70acf,
        0x70a7470a19709bf709657090c708b37085b70803707ab70754706fd706a77065,
        0x1705fc705a670552704fe704aa7045670403703b07035e7030c702ba70269702,
        0x18701c87017870128700d97008a7003b6ffed6ff9f6ff516ff046feb76fe6a6f,
        0xe1e6fdd26fd866fd3b6fcf06fca56fc5b6fc116fbc76fb7e6fb356faec6faa36,
        0xfa5b6fa136f9cc6f9846f93d6f8f76f8b06f86a6f8246f7df6f7996f7546f70f,
        0x6f6cb6f6876f6436f5ff6f5bc6f5796f5366f4f36f4b16f46f6f42d6f3eb6f3a,
        0xa6f3696f3286f2e76f2a76f2676f2276f1e76f1a86f1696f12a6f0eb6f0ad6f0,
        0x6f6f0316eff36efb66ef786ef3b6eefe6eec26ee856ee496ee0d6edd16ed966e,
        0xd5b6ed206ece56ecaa6ec6f6ec356ebfb6ebc16eb886eb4e6eb156eadc6eaa36,
        0xea6a6ea326e9fa6e9c26e98a6e9526e91b6e8e36e8ac6e8756e83f6e8086e7d2,
        0x6e79c6e7666e7306e6fa6e6c56e68f6e65a6e6256e5f16e5bc6e5886e5536e51,
        0xf6e4ec6e4b86e4846e4516e41e6e3eb6e3b86e3856e3536e3206e2ee6e2bc6e2,
        0x8a6e2586e2276e1f56e1c46e1936e1626e1316e1016e0d06e0a06e0706e0406e,
        0x0106dfe06dfb16df816df526df236def46dec56de966de686de396de0b6dddd6,
        0xddaf6dd816dd546dd266dcf96dccb6dc9e6dc716dc446dc186dbeb6dbbf6db92,
        0x6db666db3a6db0e6dae36dab76da8b6da606da356da0a6d9df6d9b46d9896d95,
        0xe6d9346d90a6d8df6d8b56d88b6d8616d8386d80e6d7e56d7bb6d7926d7696d7,
        0x406d7176d6ee6d6c66d69d6d6756d64c6d6246d5fc6d5d46d5ac6d5856d55d6d,
        0x5366d50e6d4e76d4c06d4996d4726d44b6d4246d3fe6d3d76d3b16d38b6d3656,
        0xd33f6d3196d2f36d2cd6d2a76d2826d25d6d2376d2126d1ed6d1c86d1a36d17e,
        0x6d15a6d1356d1116d0ec6d0c86d0a46d0806d05c6d0386d0146cff16cfcd6cfa,
        0xa6cf876cf636cf406cf1d6cefa6ced76ceb56ce926ce6f6ce4d6ce2a6ce086cd,
        0xe66cdc46cda26cd806cd5e6cd3d6cd1b6ccf96ccd86ccb76cc956cc746cc536c,
        0xc326cc116cbf06cbd06cbaf6cb8f6cb6e6cb4e6cb2e6cb0d6caed6cacd6caae6,
        0xca8e6ca6e6ca4e6ca2f6ca0f6c9f06c9d16c9b16c9926c9736c9546c9356c917,
        0x6c8f86c8d96c8bb6c89c6c87e6c8606c8426c8236c8056c7e76c7ca6c7ac6c78,
        0xe6c7716c7536c7356c7186c6fb6c6de6c6c06c6a36c6866c66a6c64d6c6306c6,
        0x136c5f76c5da6c5be6c5a16c5856c5696c54d6c5316c5156c4f96c4dd6c4c16c,
        0x4a66c48a6c46f6c4536c4386c41c6c4016c3e66c3cb6c3b06c3956c37a6c3606,
        0xc3456c32a6c3106c2f56c2db6c2c06c2a66c28c6c2726c2586c23e6c2246c20a,
        0x6c1f06c1d76c1bd6c1a46c18a6c1716c1576c13e6c1256c10c6c0f36c0da6c0c,
        0x16c0a86c08f6c0776c05e6c0456c02d6c0156bffc6bfe46bfcc6bfb36bf9b6bf,
        0x836bf6b6bf546bf3c6bf246bf0c6bef56bedd6bec66beae6be976be806be686b,
        0xe516be3a6be236be0c6bdf56bdde6bdc86bdb16bd9a6bd846bd6d6bd576bd406,
        0xbd2a6bd146bcfe6bce86bcd26bcbc6bca66bc906bc7a6bc646bc4f6bc396bc23,
        0x6bc0e6bbf96bbe36bbce6bbb96bba36bb8e6bb796bb646bb4f6bb3b6bb266bb1,
        0x16bafc6bae86bad36babf6baaa6ba966ba816ba6d6ba596ba456ba316ba1d6ba,
        0x096b9f56b9e16b9cd6b9ba6b9a66b9926b97f6b96b6b9586b9456b9316b91e6b,
        0x90b6b8f86b8e56b8d26b8bf6b8ac6b8996b8866b8746b8616b84e6b83c6b8296,
        0xb8176b8056b7f26b7e06b7ce6b7bc6b7aa6b7986b7866b7746b7626b7506b73f,
        0x6b72d6b71b6b70a6b6f86b6e76b6d56b6c46b6b36b6a26b6906b67f6b66e6b65,
        0xd6b64c6b63c6b62b6b61a6b6096b5f96b5e86b5d86b5c76b5b76b5a66b5966b5,
        0x866b5756b5656b5556b5456b5356b5256b5156b5066b4f66b4e66b4d76b4c76b,
        0x4b76b4a86b4986b4896b47a6b46b6b45b6b44c6b43d6b42e6b41f6b4106b4016,
        0xb3f26b3e46b3d56b3c66b3b86b3a96b39b6b38c6b37e6b36f6b3616b3536b345,
        0x6b3376b3286b31a6b30c6b2ff6b2f16b2e36b2d56b2c76b2ba6b2ac6b29f6b29,
        0x16b2846b2766b2696b25c6b24f6b2426b2346b2276b21a6b20d6b2016b1f46b1,
        0xe76b1da6b1cd6b1c16b1b46b1a86b19b6b18f6b1836b1766b16a6b15e6b1526b,
        0x1466b1396b12d6b1226b1166b10a6b0fe6b0f26b0e76b0db6b0cf6b0c46b0b96,
        0xb0ad6b0a26b0966b08b6b0806b0756b06a6b05f6b0546b0496b03e6b0336b028,
        0x6b01e6b0136b0086affe6aff36afe96afde6afd46afca6afc06afb56afab6afa,
        0x16af976af8d6af836af796af6f6af666af5c6af526af496af3f6af366af2c6af,
        0x236af196af106af076aefe6aef56aeec6aee26aeda6aed16aec86aebf6aeb66a,
        0xead6aea56ae9c6ae946ae8b6ae836ae7a6ae726ae6a6ae616ae596ae516ae496,
        0xae416ae396ae316ae296ae216ae1a6ae126ae0a6ae036adfb6adf46adec6ade5,
        0x6adde6add66adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad916ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb46,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 199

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
        checkHeight grid (reachTick 139 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 199 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 199 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 199 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 199 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 199 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 199 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P199
