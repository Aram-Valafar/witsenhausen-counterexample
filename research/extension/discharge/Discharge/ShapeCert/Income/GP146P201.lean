import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f47a3d17a3977a3477a2e17a2677a1d87a1387a08579fc279eef79e1,
        0x079d2479c2c79b2a79a207990d797f5796d6795b27948a79360792337910378f,
        0xd278ea178d6f78c3e78b0c789dc788ad78780786537852a78401782db781b778,
        0x09577f7777e5a77d4077c2877b1477a02778f3777e6776dd775d5774d1773cf7,
        0x72d1771d4770db76fe476ef076dfe76d0f76c2376b3976a517696c76889767a9,
        0x766cb765f0765167643f7636a76297761c7760f87602b75f6175e9975dd275d0,
        0xe75c4b75b8a75acb75a0e759537589a757e27572c75677755c57551475464753,
        0xb67530a7525f751b67510e7506774fc274f1f74e7d74ddc74d3c74c9e74c0174,
        0xb6674acb74a327499b749047486f747db74747746b6746257459574507744797,
        0x43ed74361742d77424e741c57413e740b87403273fae73f2b73ea873e2673da6,
        0x73d2673ca773c2973bac73b2f73ab473a39739bf73946738ce73857737e07376,
        0xa736f5736817360d7359a73528734b673445733d573366732f7732897321c731,
        0xaf73143730d87306d7300372f9972f3072ec872e6072df972d9372d2d72cc772,
        0xc6372bfe72b9b72b3872ad572a7372a12729b172950728f07289172832727d47,
        0x277672719726bc7265f72604725a87254d724f3724997243f723e67238d72335,
        0x722de722867222f721d9721837212d720d8720837202f71fdb71f8771f3471ee,
        0x271e8f71e3d71dec71d9a71d4a71cf971ca971c5971c0a71bbb71b6d71b1e71a,
        0xd071a8371a36719e97199c7195071905718b97186e71823717d97178e7174571,
        0x6fb716b27166971620715d8715907154971501714ba714737142d713e7713a17,
        0x135b71316712d17128c7124871204711c07117c71139710f6710b3710717102f,
        0x70fed70fab70f6970f2870ee770ea770e6670e2670de670da670d6770d2870ce,
        0x970caa70c6c70c2d70bef70bb270b7470b3770afa70abd70a8070a4470a08709,
        0xcc70990709557091a708de708a4708697082f707f4707bb70781707477070e70,
        0x6d57069c706637062b705f2705ba705827054a70513704dc704a47046e704377,
        0x0400703ca703947035e70328702f2702bd70288702527021e701e9701b470180,
        0x7014c70118700e4700b07007d7004a700166ffe36ffb16ff7e6ff4c6ff196fee,
        0x76feb56fe846fe526fe206fdef6fdbe6fd8d6fd5c6fd2c6fcfb6fccb6fc9b6fc,
        0x6b6fc3b6fc0b6fbdb6fbac6fb7d6fb4e6fb1f6faf06fac16fa936fa646fa366f,
        0xa086f9da6f9ac6f97f6f9516f9246f8f76f8ca6f89d6f8706f8436f8176f7ea6,
        0xf7be6f7926f7666f73a6f70e6f6e36f6b76f68c6f6616f6366f60b6f5e06f5b6,
        0x6f58b6f5616f5376f50c6f4e26f4b96f48f6f4656f43c6f4126f3e96f3c06f39,
        0x76f36e6f3456f31d6f2f46f2cc6f2a46f27b6f2536f22b6f2046f1dc6f1b46f1,
        0x8d6f1666f13e6f1176f0f06f0c96f0a36f07c6f0566f02f6f0096efe36efbc6e,
        0xf976ef716ef4b6ef256ef006eeda6eeb56ee906ee6b6ee466ee216edfc6edd76,
        0xedb36ed8e6ed6a6ed466ed216ecfd6ecd96ecb66ec926ec6e6ec4b6ec276ec04,
        0x6ebe16ebbd6eb9a6eb776eb546eb326eb0f6eaed6eaca6eaa86ea856ea636ea4,
        0x16ea1f6e9fd6e9dc6e9ba6e9986e9776e9556e9346e9136e8f26e8d16e8b06e8,
        0x8f6e86e6e84d6e82d6e80c6e7ec6e7cc6e7ab6e78b6e76b6e74b6e72b6e70c6e,
        0x6ec6e6cc6e6ad6e68d6e66e6e64f6e6306e6106e5f16e5d36e5b46e5956e5766,
        0xe5586e5396e51b6e4fc6e4de6e4c06e4a26e4846e4666e4486e42b6e40d6e3ef,
        0x6e3d26e3b46e3976e37a6e35d6e3406e3236e3066e2e96e2cc6e2af6e2936e27,
        0x66e25a6e23d6e2216e2056e1e96e1cc6e1b06e1956e1796e15d6e1416e1266e1,
        0x0a6e0ef6e0d36e0b86e09d6e0826e0666e04b6e0306e0166dffb6dfe06dfc56d,
        0xfab6df906df766df5c6df416df276df0d6def36ded96debf6dea56de8b6de726,
        0xde586de3e6de256de0b6ddf26ddd96ddc06dda66dd8d6dd746dd5b6dd436dd2a,
        0x6dd116dcf86dce06dcc76dcaf6dc966dc7e6dc666dc4e6dc366dc1d6dc066dbe,
        0xe6dbd66dbbe6dba66db8f6db776db5f6db486db316db196db026daeb6dad46da,
        0xbd6daa66da8f6da786da616da4a6da346da1d6da066d9f06d9da6d9c36d9ad6d,
        0x9976d9816d96a6d9546d93e6d9286d9136d8fd6d8e76d8d16d8bc6d8a66d8916,
        0xd87b6d8666d8516d83c6d8266d8116d7fc6d7e76d7d26d7bd6d7a96d7946d77f,
        0x6d76b6d7566d7416d72d6d7196d7046d6f06d6dc6d6c86d6b46d6a06d68c6d67,
        0x86d6646d6506d63c6d6296d6156d6026d5ee6d5db6d5c76d5b46d5a16d58d6d5,
        0x7a6d5676d5546d5416d52e6d51b6d5096d4f66d4e36d4d16d4be6d4ab6d4996d,
        0x4876d4746d4626d4506d43e6d42b6d4196d4076d3f56d3e36d3d26d3c06d3ae6,
        0xd39c6d38b6d3796d3686d3566d3456d3346d3226d3116d3006d2ef6d2de6d2cd,
        0x6d2bc6d2ab6d29a6d2896d2796d2686d2576d2476d2366d2266d2156d2056d1f,
        0x56d1e46d1d46d1c46d1b46d1a46d1946d1846d1746d1646d1556d1456d1356d1,
        0x266d1166d1076d0f76d0e86d0d86d0c96d0ba6d0ab6d09c6d08d6d07e6d06f6d,
        0x0606d0516d0426d0336d0256d0166d0076cff96cfea6cfdc6cfce6cfbf6cfb16,
        0xcfa36cf946cf866cf786cf6a6cf5c6cf4e6cf416cf336cf256cf176cf0a6cefc,
        0x6ceee6cee16ced36cec66ceb96ceab6ce9e6ce916ce846ce776ce6a6ce5d6ce5,
        0x06ce436ce366ce296ce1d6ce106ce036cdf76cdea6cdde6cdd16cdc56cdb96cd,
        0xac6cda06cd946cd886cd7c6cd706cd646cd586cd4c6cd406cd356cd296cd1d6c,
        0xd126cd066ccfa6ccef6cce46ccd86cccd6ccc26ccb76ccab6cca06cc956cc8a6,
        0xcc7f6cc746cc6a6cc5f6cc546cc496cc3f6cc346cc2a6cc1f6cc156cc0a6cc00,
        0x6cbf66cbeb6cbe16cbd76cbcd6cbc36cbb96cbaf6cba56cb9b6cb926cb886cb7,
        0xe6cb746cb6b6cb616cb586cb4e6cb456cb3c6cb326cb296cb206cb176cb0e6cb,
        0x056cafc6caf36caea6cae16cad86cad06cac76cabe6cab66caad6caa56ca9d6c,
        0xa946ca8c6ca846ca7b6ca736ca6b6ca636ca5b6ca536ca4b6ca436ca3b6ca346,
        0xca2c6ca246ca1d6ca156ca0e6ca066c9ff6c9f86c9f06c9e96c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9aa6c9a36c99d6c9966c9906c9896c9836c97,
        0xc6c9766c96f6c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2d6c9286c9226c91c6c9176c9116c90c6c9076c9016c8fc6c8f76c8f26c8ed6c,
        0x8e76c8e26c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bc6c8b86c8b36c8af6,
        0xc8aa6c8a66c8a26c89e6c89a6c8956c8916c88d6c8896c8866c8826c87e6c87a,
        0x6c8776c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3fa7a3e37a3b47a36f7a3147a2a47a21f7a1877a0de7a02379f5879e7f79d9,
        0x979ca779baa79aa4799957988079764796427951d793f4792c8791997906978f,
        0x3878e0778cd578ba478a737894378815786e8785bd784947836c782487812578,
        0x00577ee777dcc77cb377b9d77a8a779797786b7776077658775527744f7734f7,
        0x7252771577705f76f6976e7676d8676c9876bad76ac4769de768fa7681976739,
        0x7665d76582764aa763d4763007622e7615f7609175fc675efc75e3575d6f75ca,
        0xc75bea75b2a75a6c759b0758f67583d75786756d17561e7556c754bb7540d753,
        0x60752b47520a75161750ba7501474f7074ecd74e2c74d8c74ced74c4f74bb374,
        0xb1874a7f749e67494f748b97482474791746fe7466d745dd7454e744c0744337,
        0x43a77431c742927420974182740fb7407573ff073f6c73ee973e6773de673d66,
        0x73ce673c6873bea73b6d73af173a76739fc739837390a738927381b737a57372,
        0xf736bb73647735d373561734ef7347e7340d7339d7332e732c073252731e5731,
        0x797310d730a27303872fce72f6572efc72e9472e2d72dc672d6072cfa72c9572,
        0xc3072bcc72b6972b0672aa472a42729e17298072920728c17286272803727a57,
        0x2747726ea7268e72631725d67257b72520724c67246c72413723ba7236172309,
        0x722b27225b72204721ae7215872103720ae720597200571fb171f5e71f0b71eb,
        0x871e6671e1471dc371d7271d2171cd171c8171c3271be371b9471b4571af771a,
        0xaa71a5c71a0f719c3719767192a718df7189371848717fe717b3717697172071,
        0x6d67168d71645715fc715b47156c71525714de71497714507140a713c47137e7,
        0x1339712f4712af7126a71226711e27119e7115b71118710d571092710507100d,
        0x70fcc70f8a70f4970f0870ec770e8670e4670e0670dc670d8770d4770d0870cc,
        0x970c8b70c4c70c0e70bd070b9370b5570b1870adb70a9f70a6270a26709ea709,
        0xae7097270937708fc708c1708867084c70812707d77079e707647072a706f170,
        0x6b87067f706477060e705d67059e705667052f704f7704c070489704527041b7,
        0x03e5703af70379703437030d702d7702a27026d7023870203701cf7019a70166,
        0x70132700fe700ca7009770063700306fffd6ffca6ff976ff656ff326ff006fec,
        0xe6fe9c6fe6b6fe396fe086fdd76fda66fd756fd446fd136fce36fcb36fc836fc,
        0x536fc236fbf36fbc46fb946fb656fb366fb076fad86faaa6fa7b6fa4d6fa1f6f,
        0x9f16f9c36f9956f9686f93a6f90d6f8e06f8b36f8866f8596f82d6f8006f7d46,
        0xf7a86f77c6f7506f7246f6f96f6cd6f6a26f6776f64b6f6216f5f66f5cb6f5a0,
        0x6f5766f54c6f5216f4f76f4cd6f4a46f47a6f4506f4276f3fe6f3d56f3ab6f38,
        0x36f35a6f3316f3086f2e06f2b86f28f6f2676f23f6f2186f1f06f1c86f1a16f1,
        0x796f1526f12b6f1046f0dd6f0b66f08f6f0696f0426f01c6eff66efd06efa96e,
        0xf846ef5e6ef386ef126eeed6eec86eea26ee7d6ee586ee336ee0e6edea6edc56,
        0xeda06ed7c6ed586ed336ed0f6eceb6ecc76eca46ec806ec5c6ec396ec156ebf2,
        0x6ebcf6ebac6eb896eb666eb436eb206eafe6eadb6eab96ea976ea746ea526ea3,
        0x06ea0e6e9ec6e9cb6e9a96e9876e9666e9456e9236e9026e8e16e8c06e89f6e8,
        0x7e6e85e6e83d6e81c6e7fc6e7dc6e7bb6e79b6e77b6e75b6e73b6e71b6e6fc6e,
        0x6dc6e6bc6e69d6e67e6e65e6e63f6e6206e6016e5e26e5c36e5a46e5866e5676,
        0xe5486e52a6e50c6e4ed6e4cf6e4b16e4936e4756e4576e4396e41c6e3fe6e3e1,
        0x6e3c36e3a66e3886e36b6e34e6e3316e3146e2f76e2da6e2be6e2a16e2846e26,
        0x86e24b6e22f6e2136e1f76e1db6e1be6e1a36e1876e16b6e14f6e1336e1186e0,
        0xfc6e0e16e0c66e0aa6e08f6e0746e0596e03e6e0236e0086dfed6dfd36dfb86d,
        0xf9e6df836df696df4e6df346df1a6df006dee66decc6deb26de986de7e6de656,
        0xde4b6de326de186ddff6dde56ddcc6ddb36dd9a6dd816dd686dd4f6dd366dd1d,
        0x6dd056dcec6dcd46dcbb6dca36dc8a6dc726dc5a6dc426dc2a6dc116dbfa6dbe,
        0x26dbca6dbb26db9a6db836db6b6db546db3c6db256db0e6daf66dadf6dac86da,
        0xb16da9a6da836da6c6da566da3f6da286da126d9fb6d9e56d9ce6d9b86d9a26d,
        0x98c6d9756d95f6d9496d9336d91e6d9086d8f26d8dc6d8c76d8b16d89c6d8866,
        0xd8716d85b6d8466d8316d81c6d8076d7f26d7dd6d7c86d7b36d79e6d78a6d775,
        0x6d7606d74c6d7376d7236d70e6d6fa6d6e66d6d26d6be6d6aa6d6966d6826d66,
        0xe6d65a6d6466d6336d61f6d60b6d5f86d5e46d5d16d5be6d5aa6d5976d5846d5,
        0x716d55e6d54b6d5386d5256d5126d4ff6d4ed6d4da6d4c76d4b56d4a26d4906d,
        0x47d6d46b6d4596d4476d4346d4226d4106d3fe6d3ec6d3db6d3c96d3b76d3a56,
        0xd3946d3826d3716d35f6d34e6d33c6d32b6d31a6d3096d2f76d2e66d2d56d2c4,
        0x6d2b36d2a26d2926d2816d2706d2606d24f6d23e6d22e6d21d6d20d6d1fd6d1e,
        0xd6d1dc6d1cc6d1bc6d1ac6d19c6d18c6d17c6d16c6d15c6d14d6d13d6d12d6d1,
        0x1e6d10e6d0ff6d0ef6d0e06d0d16d0c26d0b26d0a36d0946d0856d0766d0676d,
        0x0586d0496d03b6d02c6d01d6d00f6d0006cff26cfe36cfd56cfc66cfb86cfaa6,
        0xcf9c6cf8d6cf7f6cf716cf636cf556cf476cf3a6cf2c6cf1e6cf106cf036cef5,
        0x6cee86ceda6cecd6cebf6ceb26cea56ce986ce8a6ce7d6ce706ce636ce566ce4,
        0x96ce3d6ce306ce236ce166ce0a6cdfd6cdf06cde46cdd86cdcb6cdbf6cdb36cd,
        0xa66cd9a6cd8e6cd826cd766cd6a6cd5e6cd526cd466cd3a6cd2f6cd236cd176c,
        0xd0c6cd006ccf56cce96ccde6ccd36ccc76ccbc6ccb16cca66cc9b6cc906cc856,
        0xcc7a6cc6f6cc646cc596cc4f6cc446cc396cc2f6cc246cc1a6cc0f6cc056cbfb,
        0x6cbf06cbe66cbdc6cbd26cbc86cbbe6cbb46cbaa6cba06cb966cb8d6cb836cb7,
        0x96cb706cb666cb5d6cb536cb4a6cb406cb376cb2e6cb256cb1b6cb126cb096cb,
        0x006caf76caef6cae66cadd6cad46cacb6cac36caba6cab26caa96caa16ca986c,
        0xa906ca886ca7f6ca776ca6f6ca676ca5f6ca576ca4f6ca476ca3f6ca386ca306,
        0xca286ca216ca196ca116ca0a6ca036c9fb6c9f46c9ed6c9e56c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b46c9ae6c9a76c9a06c9996c9936c98c6c9866c97f6c97,
        0x96c9736c96c6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9306c9,
        0x2b6c9256c91f6c91a6c9146c90f6c9096c9046c8ff6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8976c8936c88f6c88b6c8886c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8476c8456c8426c83f6c83d6c83a6c8376c8356c8326c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 201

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
        checkHeight grid (reachTick 146 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 201 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 201 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 201 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 201 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 201 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 201 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P201
