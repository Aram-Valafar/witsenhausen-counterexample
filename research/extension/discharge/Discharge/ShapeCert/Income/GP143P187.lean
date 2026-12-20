import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfd76bf576be676bd376bb976b9b76b7676b4d76b1e76aea76ab176a7,
        0x376a31769e97699d7694c768f77689e76841767e07677c76714766a876639765,
        0xc776552764da7645f763e276362762e07625c761d67614e760c47603875fab75,
        0xf1d75e8d75dfc75d6a75cd775c4375bae75b1875a82759eb75953758bc758237,
        0x578b756f275659755c0755267548d753f47535b752c27522975190750f87505f,
        0x74fc774f3074e9874e0174d6b74cd574c3f74baa74b1574a81749ed7495a748c,
        0x774835747a47471374682745f374564744d574447743ba7432d742a174216741,
        0x8b741017407873fef73f6773ee073e5973dd373d4e73cc973c4573bc173b3f73,
        0xabd73a3b739ba7393a738bb7383c737be73741736c473648735cc73551734d77,
        0x345d733e47336c732f47327d73207731917311c730a77303372fc072f4d72edb,
        0x72e6972df872d8872d1872ca872c3a72bcb72b5e72af172a8472a18729ad7294,
        0x2728d87286e728057279c72734726cc72665725fe7259872533724cd72469724,
        0x05723a17233e722db7227972217721b672155720f5720957203671fd771f7871,
        0xf1a71ebd71e6071e0371da771d4b71cef71c9471c3a71be071b8671b2d71ad47,
        0x1a7b71a23719cc719747191d718c7718717181b717c6717717171c716c871674,
        0x71621715ce7157b71528714d67148571434713e37139271342712f2712a27125,
        0x371204711b67116771119710cc7107f7103270fe570f9970f4d70f0170eb670e,
        0x6b70e2070dd670d8c70d4270cf870caf70c6670c1d70bd570b8d70b4570afe70,
        0xab770a7070a29709e37099d7095770911708cc7088770842707fe707ba707767,
        0x0732706ef706ac7066970626705e4705a2705607051e704dd7049b7045b7041a,
        0x703d970399703597031a702da7029b7025c7021d701df701a07016270124700e,
        0x7700a97006c7002f6fff26ffb66ff796ff3d6ff016fec66fe8a6fe4f6fe146fd,
        0xd96fd9e6fd646fd2a6fcef6fcb66fc7c6fc436fc096fbd06fb976fb5f6fb266f,
        0xaee6fab66fa7e6fa466fa0f6f9d86f9a06f9696f9336f8fc6f8c66f88f6f8596,
        0xf8246f7ee6f7b86f7836f74e6f7196f6e46f6af6f67b6f6476f6136f5df6f5ab,
        0x6f5776f5446f5116f4dd6f4ab6f4786f4456f4136f3e06f3ae6f37c6f34a6f31,
        0x96f2e76f2b66f2856f2546f2236f1f26f1c26f1916f1616f1316f1016f0d16f0,
        0xa16f0726f0426f0136efe46efb56ef866ef586ef296eefb6eecd6ee9f6ee716e,
        0xe436ee156ede86edba6ed8d6ed606ed336ed066ecda6ecad6ec816ec546ec286,
        0xebfc6ebd06eba46eb796eb4d6eb226eaf76eacb6eaa06ea766ea4b6ea206e9f6,
        0x6e9cb6e9a16e9776e94d6e9236e8f96e8d06e8a66e87d6e8546e82b6e8026e7d,
        0x96e7b06e7876e75f6e7366e70e6e6e66e6be6e6966e66e6e6466e61f6e5f76e5,
        0xd06e5a86e5816e55a6e5336e50c6e4e66e4bf6e4996e4726e44c6e4266e4006e,
        0x3da6e3b46e38e6e3686e3436e31d6e2f86e2d36e2ae6e2896e2646e23f6e21a6,
        0xe1f66e1d16e1ad6e1896e1646e1406e11c6e0f86e0d56e0b16e08d6e06a6e046,
        0x6e0236e0006dfdd6dfba6df976df746df516df2f6df0c6deea6dec86dea56de8,
        0x36de616de3f6de1d6ddfc6ddda6ddb86dd976dd756dd546dd336dd126dcf16dc,
        0xd06dcaf6dc8e6dc6e6dc4d6dc2c6dc0c6dbec6dbcb6dbab6db8b6db6b6db4b6d,
        0xb2c6db0c6daec6dacd6daad6da8e6da6f6da4f6da306da116d9f26d9d46d9b56,
        0xd9966d9776d9596d93b6d91c6d8fe6d8e06d8c26d8a46d8866d8686d84a6d82c,
        0x6d80f6d7f16d7d46d7b66d7996d77c6d75e6d7416d7246d7086d6eb6d6ce6d6b,
        0x16d6956d6786d65c6d63f6d6236d6076d5eb6d5cf6d5b36d5976d57b6d55f6d5,
        0x436d5286d50c6d4f16d4d56d4ba6d49f6d4846d4696d44e6d4336d4186d3fd6d,
        0x3e26d3c86d3ad6d3926d3786d35e6d3436d3296d30f6d2f56d2db6d2c16d2a76,
        0xd28d6d2746d25a6d2406d2276d20d6d1f46d1db6d1c16d1a86d18f6d1766d15d,
        0x6d1446d12b6d1136d0fa6d0e16d0c96d0b06d0986d07f6d0676d04f6d0376d01,
        0xf6d0076cfef6cfd76cfbf6cfa76cf906cf786cf606cf496cf326cf1a6cf036ce,
        0xec6ced46cebd6cea66ce8f6ce786ce626ce4b6ce346ce1d6ce076cdf06cdda6c,
        0xdc36cdad6cd976cd816cd6a6cd546cd3e6cd286cd136ccfd6cce76ccd16ccbc6,
        0xcca66cc906cc7b6cc666cc506cc3b6cc266cc116cbfb6cbe66cbd16cbbd6cba8,
        0x6cb936cb7e6cb696cb556cb406cb2c6cb176cb036caef6cada6cac66cab26ca9,
        0xe6ca8a6ca766ca626ca4e6ca3a6ca276ca136c9ff6c9ec6c9d86c9c56c9b26c9,
        0x9e6c98b6c9786c9656c9526c93f6c92c6c9196c9066c8f36c8e06c8ce6c8bb6c,
        0x8a86c8966c8836c8716c85f6c84c6c83a6c8286c8166c8046c7f26c7e06c7ce6,
        0xc7bc6c7aa6c7996c7876c7756c7646c7526c7416c7306c71e6c70d6c6fc6c6eb,
        0x6c6d96c6c86c6b76c6a66c6966c6856c6746c6636c6526c6426c6316c6216c61,
        0x06c6006c5f06c5df6c5cf6c5bf6c5af6c59f6c58f6c57f6c56f6c55f6c54f6c5,
        0x3f6c5306c5206c5106c5016c4f16c4e26c4d36c4c36c4b46c4a56c4966c4866c,
        0x4776c4686c4596c44b6c43c6c42d6c41e6c40f6c4016c3f26c3e46c3d56c3c76,
        0xc3b86c3aa6c39c6c38e6c37f6c3716c3636c3556c3476c3396c32c6c31e6c310,
        0x6c3026c2f56c2e76c2da6c2cc6c2bf6c2b16c2a46c2976c2896c27c6c26f6c26,
        0x26c2556c2486c23b6c22e6c2226c2156c2086c1fb6c1ef6c1e26c1d66c1c96c1,
        0xbd6c1b16c1a46c1986c18c6c1806c1746c1686c15c6c1506c1446c1386c12c6c,
        0x1206c1156c1096c0fd6c0f26c0e66c0db6c0d06c0c46c0b96c0ae6c0a36c0986,
        0xc08d6c0816c0776c06c6c0616c0566c04b6c0406c0366c02b6c0216c0166c00c,
        0x6c0016bff76bfed6bfe26bfd86bfce6bfc46bfba6bfb06bfa66bf9c6bf926bf8,
        0x86bf7f6bf756bf6b6bf626bf586bf4f6bf456bf3c6bf336bf296bf206bf176bf,
        0x0e6bf056befc6bef36beea6bee16bed86becf6bec76bebe6beb56bead6bea46b,
        0xe9c6be936be8b6be836be7b6be726be6a6be626be5a6be526be4a6be426be3a6,
        0xbe336be2b6be236be1b6be146be0c6be056bdfd6bdf66bdef6bde76bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8e6bd876bd8,
        0x16bd7a6bd746bd6d6bd676bd616bd5b6bd556bd4f6bd496bd436bd3d6bd376bd,
        0x316bd2b6bd256bd206bd1a6bd156bd0f6bd0a6bd046bcff6bcfa6bcf56bcef6b,
        0xcea6bce56bce06bcdb6bcd66bcd16bccd6bcc86bcc36bcbf6bcba6bcb56bcb16,
        0xbcad6bca86bca46bca06bc9b6bc976bc936bc8f6bc8b6bc876bc836bc7f6bc7c,
        0x6bc786bc746bc716bc6d6bc6a6bc666bc636bc606bc5c6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc416bc3f6bc3c6bc396bc376bc346bc326bc2f6bc,
        0x2d6bc2b6bc296bc276bc246bc226bc206bc1f6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bff76bf976bee76bdd76bc676baa76b8976b6276b3676b0476ace76a9276a5,
        0x276a0d769c37697476922768cb7687076811767ae76747766de7667076600765,
        0x8c765157649c76420763a1763217629e7621976192761097607e75ff275f6475,
        0xed575e4475db375d2075c8c75bf875b6375acd75a367599f759077586f757d77,
        0x573e756a57560c75573754da75440753a77530e75275751dc75144750ab75013,
        0x74f7b74ee474e4d74db674d1f74c8a74bf474b5f74acb74a37749a3749107487,
        0xe747ec7475b746ca7463a745ab7451c7448e7440074373742e77425b741d0741,
        0x46740bc7403373fab73f2373e9c73e1673d9073d0b73c8773c0373b8073afd73,
        0xa7c739fb7397a738fa7387b737fd7377f73702736867360a7358f735147349a7,
        0x3421733a873330732b973242731cc73156730e17306d72ff972f8672f1472ea2,
        0x72e3072dc072d4f72ce072c7172c0272b9472b2772aba72a4e729e2729777290,
        0xd728a372839727d072768727007269872632725cb72565725007249b72437723,
        0xd37236f7230c722aa72248721e77218672125720c5720657200671fa871f4971,
        0xeeb71e8e71e3171dd571d7971d1d71cc271c6771c0d71bb371b5971b0071aa87,
        0x1a4f719f7719a071949718f27189c71846717f07179b71746716f27169e7164a,
        0x715f7715a471552714ff714ae7145c7140b713ba7136a7131a712ca7127b7122,
        0xc711dd7118e71140710f3710a5710587100b70fbf70f7370f2770edb70e9070e,
        0x4570dfb70db170d6770d1d70cd470c8b70c4270bf970bb170b6970b2270ada70,
        0xa9370a4c70a06709c07097a70934708ef708aa7086570820707dc70798707547,
        0x0710706cd7068a7064770605705c3705817053f704fd704bc7047b7043a703fa,
        0x703b97037970339702fa702ba7027b7023c701fe701bf701817014370105700c,
        0x87008b7004d700116ffd46ff976ff5b6ff1f6fee36fea86fe6c6fe316fdf66fd,
        0xbc6fd816fd476fd0c6fcd36fc996fc5f6fc266fbed6fbb46fb7b6fb426fb0a6f,
        0xad26fa9a6fa626fa2b6f9f36f9bc6f9856f94e6f9176f8e16f8ab6f8746f83e6,
        0xf8096f7d36f79e6f7686f7336f6fe6f6ca6f6956f6616f62d6f5f96f5c56f591,
        0x6f55e6f52a6f4f76f4c46f4916f45e6f42c6f3f96f3c76f3956f3636f3326f30,
        0x06f2cf6f29d6f26c6f23b6f20a6f1da6f1a96f1796f1496f1196f0e96f0b96f0,
        0x8a6f05a6f02b6effc6efcd6ef9e6ef6f6ef406ef126eee46eeb66ee886ee5a6e,
        0xe2c6edfe6edd16eda46ed776ed496ed1d6ecf06ecc36ec976ec6a6ec3e6ec126,
        0xebe66ebba6eb8f6eb636eb386eb0c6eae16eab66ea8b6ea606ea366ea0b6e9e1,
        0x6e9b66e98c6e9626e9386e90e6e8e56e8bb6e8926e8686e83f6e8166e7ed6e7c,
        0x46e79c6e7736e74a6e7226e6fa6e6d26e6aa6e6826e65a6e6326e60b6e5e36e5,
        0xbc6e5956e56e6e5476e5206e4f96e4d26e4ac6e4856e45f6e4396e4136e3ed6e,
        0x3c76e3a16e37b6e3566e3306e30b6e2e56e2c06e29b6e2766e2516e22d6e2086,
        0xe1e46e1bf6e19b6e1766e1526e12e6e10a6e0e76e0c36e09f6e07c6e0586e035,
        0x6e0126dfee6dfcb6dfa86df866df636df406df1e6defb6ded96deb66de946de7,
        0x26de506de2e6de0c6ddeb6ddc96dda86dd866dd656dd446dd226dd016dce06dc,
        0xbf6dc9f6dc7e6dc5d6dc3d6dc1c6dbfc6dbdc6dbbb6db9b6db7b6db5b6db3c6d,
        0xb1c6dafc6dadd6dabd6da9e6da7e6da5f6da406da216da026d9e36d9c46d9a56,
        0xd9876d9686d94a6d92b6d90d6d8ef6d8d16d8b36d8956d8776d8596d83b6d81d,
        0x6d8006d7e26d7c56d7a86d78a6d76d6d7506d7336d7166d6f96d6dc6d6c06d6a,
        0x36d6866d66a6d64d6d6316d6156d5f96d5dd6d5c16d5a56d5896d56d6d5516d5,
        0x366d51a6d4fe6d4e36d4c86d4ac6d4916d4766d45b6d4406d4256d40a6d3f06d,
        0x3d56d3ba6d3a06d3856d36b6d3506d3366d31c6d3026d2e86d2ce6d2b46d29a6,
        0xd2806d2676d24d6d2346d21a6d2016d1e76d1ce6d1b56d19c6d1836d16a6d151,
        0x6d1386d11f6d1066d0ee6d0d56d0bd6d0a46d08c6d0736d05b6d0436d02b6d01,
        0x36cffb6cfe36cfcb6cfb36cf9b6cf846cf6c6cf556cf3d6cf266cf0e6cef76ce,
        0xe06cec96ceb26ce9b6ce846ce6d6ce566ce3f6ce296ce126cdfc6cde56cdcf6c,
        0xdb86cda26cd8c6cd766cd5f6cd496cd336cd1d6cd086ccf26ccdc6ccc66ccb16,
        0xcc9b6cc866cc706cc5b6cc466cc306cc1b6cc066cbf16cbdc6cbc76cbb26cb9d,
        0x6cb886cb746cb5f6cb4b6cb366cb226cb0d6caf96cae56cad06cabc6caa86ca9,
        0x46ca806ca6c6ca586ca446ca316ca1d6ca096c9f66c9e26c9cf6c9bb6c9a86c9,
        0x956c9816c96e6c95b6c9486c9356c9226c90f6c8fc6c8ea6c8d76c8c46c8b26c,
        0x89f6c88d6c87a6c8686c8566c8436c8316c81f6c80d6c7fb6c7e96c7d76c7c56,
        0xc7b36c7a26c7906c77e6c76d6c75b6c74a6c7386c7276c7166c7046c6f36c6e2,
        0x6c6d16c6c06c6af6c69e6c68d6c67c6c66c6c65b6c64a6c63a6c6296c6196c60,
        0x86c5f86c5e76c5d76c5c76c5b76c5a76c5976c5876c5776c5676c5576c5476c5,
        0x376c5286c5186c5096c4f96c4ea6c4da6c4cb6c4bc6c4ac6c49d6c48e6c47f6c,
        0x4706c4616c4526c4436c4346c4266c4176c4086c3fa6c3eb6c3dc6c3ce6c3c06,
        0xc3b16c3a36c3956c3876c3786c36a6c35c6c34e6c3406c3326c3256c3176c309,
        0x6c2fc6c2ee6c2e06c2d36c2c56c2b86c2ab6c29d6c2906c2836c2766c2696c25,
        0xc6c24f6c2426c2356c2286c21b6c20e6c2026c1f56c1e86c1dc6c1cf6c1c36c1,
        0xb76c1aa6c19e6c1926c1866c17a6c16e6c1626c1566c14a6c13e6c1326c1266c,
        0x11b6c10f6c1036c0f86c0ec6c0e16c0d56c0ca6c0bf6c0b36c0a86c09d6c0926,
        0xc0876c07c6c0716c0666c05b6c0516c0466c03b6c0316c0266c01b6c0116c007,
        0x6bffc6bff26bfe86bfdd6bfd36bfc96bfbf6bfb56bfab6bfa16bf976bf8d6bf8,
        0x46bf7a6bf706bf676bf5d6bf546bf4a6bf416bf376bf2e6bf256bf1c6bf126bf,
        0x096bf006bef76beee6bee56bedd6bed46becb6bec26beba6beb16bea96bea06b,
        0xe986be8f6be876be7f6be766be6e6be666be5e6be566be4e6be466be3e6be366,
        0xbe2f6be276be1f6be186be106be096be016bdfa6bdf26bdeb6bde46bddd6bdd6,
        0x6bdce6bdc76bdc06bdb96bdb36bdac6bda56bd9e6bd986bd916bd8a6bd846bd7,
        0xd6bd776bd716bd6a6bd646bd5e6bd586bd526bd4c6bd466bd406bd3a6bd346bd,
        0x2e6bd286bd236bd1d6bd176bd126bd0c6bd076bd026bcfc6bcf76bcf26bced6b,
        0xce86bce36bcde6bcd96bcd46bccf6bcca6bcc66bcc16bcbc6bcb86bcb36bcaf6,
        0xbcaa6bca66bca26bc9d6bc996bc956bc916bc8d6bc896bc856bc816bc7e6bc7a,
        0x6bc766bc736bc6f6bc6b6bc686bc656bc616bc5e6bc5b6bc576bc546bc516bc4,
        0xe6bc4b6bc486bc456bc436bc406bc3d6bc3b6bc386bc366bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc256bc236bc216bc1f6bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc136bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc056,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 187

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
        checkHeight grid (reachTick 143 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 187 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 187 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 187 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 187 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 187 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 187 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P187
