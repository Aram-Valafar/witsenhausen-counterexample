import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbd17cb477ca667c9367c7bf7c6137c42e7c2277c0007bdc37bb767b92,
        0x37b6cb7b4717b2197afc87ad7e7ab3d7a9047a6d57a4b17a2997a08b79e8779c,
        0x8f79aa2798bf796e779518793537919878fe778e3e78ca078b0778979787f278,
        0x672784fb7838a78220780bc77f6077e0a77cb977b6f77a2b778eb777b27767d7,
        0x754d77423772fd771dc770bf76fa676e9276d8276c7576b6d76a68769677686a,
        0x76770766797658676496763a9762bf761d8760f47601375f3475e5875d7f75ca,
        0x875bd475b0375a33759667589c757d37570d7564975587754c7754097534d752,
        0x93751db751257507174fbe74f0d74e5e74db074d0574c5a74bb274b0b74a6574,
        0x9c17491f7487e747de74740746a3746077456d744d47443d743a6743117427d7,
        0x41eb74159740c97403a73fac73f1f73e9373e0873d7f73cf673c6f73be873b63,
        0x73ade73a5b739d873956738d673856737d773759736dc73660735e47356a734f,
        0x073477733ff73388733117329c73227731b37313f730cd7305b72fea72f7972f,
        0x0972e9a72e2c72dbe72d5172ce572c7972c0e72ba472b3a72ad172a6972a0172,
        0x99a72933728cd72867728037279e7273b726d77267572613725b172550724f07,
        0x249072430723d27237372315722b87225b721ff721a372148720ed7209272038,
        0x71fdf71f8671f2d71ed571e7d71e2671dcf71d7971d2371ccd71c7871c2471bc,
        0xf71b7b71b2871ad571a8271a30719de7198d7193c718eb7189b7184b717fb717,
        0xac7175d7170f716c07167371625715d87158b7153f714f3714a77145c7141171,
        0x3c67137c71332712e87129f712567120d711c57117d71135710ed710a67105f7,
        0x101970fd270f8c70f4770f0170ebc70e7770e3370dee70daa70d6770d2370ce0,
        0x70c9d70c5a70c1870bd670b9470b5370b1170ad070a8f70a4f70a0f709ce7098,
        0xf7094f70910708d1708927085370815707d7707997075c7071e706e1706a4706,
        0x687062b705ef705b3705777053b70500704c57048a7044f70415703db703a170,
        0x3677032d702f4702bb702827024970210701d8701a07016870130700f8700c17,
        0x008a700537001c6ffe56ffaf6ff796ff436ff0d6fed76fea26fe6c6fe376fe02,
        0x6fdcd6fd996fd646fd306fcfc6fcc86fc956fc616fc2e6fbfb6fbc86fb956fb6,
        0x26fb306fafd6facb6fa996fa676fa366fa046f9d36f9a26f9716f9406f90f6f8,
        0xde6f8ae6f87e6f84e6f81e6f7ee6f7bf6f78f6f7606f7316f7026f6d36f6a46f,
        0x6766f6476f6196f5eb6f5bd6f58f6f5616f5346f5066f4d96f4ac6f47f6f4526,
        0xf4266f3f96f3cd6f3a06f3746f3486f31c6f2f16f2c56f29a6f26e6f2436f218,
        0x6f1ed6f1c26f1986f16d6f1436f1186f0ee6f0c46f09a6f0716f0476f01d6eff,
        0x46efcb6efa26ef796ef506ef276eefe6eed66eead6ee856ee5d6ee356ee0d6ed,
        0xe56edbd6ed966ed6e6ed476ed206ecf96ecd26ecab6ec846ec5d6ec376ec106e,
        0xbea6ebc46eb9e6eb786eb526eb2c6eb066eae16eabb6ea966ea716ea4c6ea266,
        0xea026e9dd6e9b86e9936e96f6e94b6e9266e9026e8de6e8ba6e8966e8726e84f,
        0x6e82b6e8086e7e46e7c16e79e6e77b6e7586e7356e7126e6f06e6cd6e6ab6e68,
        0x86e6666e6446e6226e6006e5de6e5bc6e59a6e5796e5576e5366e5146e4f36e4,
        0xd26e4b16e4906e46f6e44e6e42e6e40d6e3ec6e3cc6e3ac6e38b6e36b6e34b6e,
        0x32b6e30b6e2ec6e2cc6e2ac6e28d6e26d6e24e6e22f6e2106e1f06e1d16e1b36,
        0xe1946e1756e1566e1386e1196e0fb6e0dc6e0be6e0a06e0826e0646e0466e028,
        0x6e00a6dfed6dfcf6dfb26df946df776df5a6df3c6df1f6df026dee56dec96dea,
        0xc6de8f6de726de566de396de1d6de016dde56ddc86ddac6dd906dd746dd596dd,
        0x3d6dd216dd056dcea6dcce6dcb36dc986dc7c6dc616dc466dc2b6dc106dbf56d,
        0xbdb6dbc06dba56db8b6db706db566db3b6db216db076daed6dad36dab96da9f6,
        0xda856da6b6da516da386da1e6da056d9eb6d9d26d9b96d99f6d9866d96d6d954,
        0x6d93b6d9226d90a6d8f16d8d86d8c06d8a76d88f6d8766d85e6d8466d82e6d81,
        0x56d7fd6d7e56d7ce6d7b66d79e6d7866d76f6d7576d73f6d7286d7116d6f96d6,
        0xe26d6cb6d6b46d69d6d6866d66f6d6586d6416d62a6d6146d5fd6d5e76d5d06d,
        0x5ba6d5a36d58d6d5776d5616d54b6d5356d51f6d5096d4f36d4dd6d4c76d4b26,
        0xd49c6d4876d4716d45c6d4466d4316d41c6d4076d3f26d3dd6d3c86d3b36d39e,
        0x6d3896d3746d3606d34b6d3376d3226d30e6d2f96d2e56d2d16d2bd6d2a86d29,
        0x46d2806d26c6d2596d2456d2316d21d6d20a6d1f66d1e26d1cf6d1bc6d1a86d1,
        0x956d1826d16e6d15b6d1486d1356d1226d10f6d0fd6d0ea6d0d76d0c46d0b26d,
        0x09f6d08d6d07a6d0686d0566d0436d0316d01f6d00d6cffb6cfe96cfd76cfc56,
        0xcfb36cfa26cf906cf7e6cf6d6cf5b6cf4a6cf386cf276cf166cf046cef36cee2,
        0x6ced16cec06ceaf6ce9e6ce8d6ce7c6ce6c6ce5b6ce4a6ce3a6ce296ce196ce0,
        0x86cdf86cde86cdd76cdc76cdb76cda76cd976cd876cd776cd676cd576cd476cd,
        0x386cd286cd186cd096ccf96ccea6ccda6cccb6ccbc6ccad6cc9d6cc8e6cc7f6c,
        0xc706cc616cc526cc436cc356cc266cc176cc086cbfa6cbeb6cbdd6cbce6cbc06,
        0xcbb26cba36cb956cb876cb796cb6b6cb5d6cb4f6cb416cb336cb256cb176cb0a,
        0x6cafc6caee6cae16cad36cac66cab96caab6ca9e6ca916ca836ca766ca696ca5,
        0xc6ca4f6ca426ca356ca296ca1c6ca0f6ca026c9f66c9e96c9dd6c9d06c9c46c9,
        0xb76c9ab6c99f6c9936c9876c97a6c96e6c9626c9566c94b6c93f6c9336c9276c,
        0x91b6c9106c9046c8f96c8ed6c8e26c8d66c8cb6c8c06c8b56c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85c6c8526c8476c83c6c8326c8276c81d6c8126c808,
        0x6c7fd6c7f36c7e96c7df6c7d46c7ca6c7c06c7b66c7ac6c7a26c7986c78f6c78,
        0x56c77b6c7726c7686c75e6c7556c74b6c7426c7396c72f6c7266c71d6c7146c7,
        0x0b6c7026c6f96c6f06c6e76c6de6c6d56c6cd6c6c46c6bb6c6b36c6aa6c6a26c,
        0x6996c6916c6886c6806c6786c6706c6686c6606c6586c6506c6486c6406c6386,
        0xc6306c6296c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5936c58c6c5856c57,
        0xf6c5796c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51f6c5196c5146c50e6c5096c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d16c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4926c48e6c48a6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbe97cb8c7cad67c9cc7c8787c6e67c51c7c3267c10f7bedd7bc977ba477b7f,
        0x27b5987b3407b0eb7ae9e7ac587aa1c7a7e87a5be7a3a17a18e79f8579d8779b,
        0x95799ad797d0795fc7943279273790bd78f1078d6d78bd178a3e788b37873078,
        0x5b478440782d37816c7800d77eb377d6077c1377acb7798a7784d77716775e47,
        0x74b77738f7726b7714c7703176f1b76e0976cfa76bf076aea769e7768e8767ec,
        0x766f4765ff7650d7641f763337624b761657608275fa375ec675deb75d1375c3,
        0xe75b6b75a9a759cc759007583775770756ab755e87552775468753ab752f0752,
        0x3775180750ca7501774f6574eb574e0774d5a74caf74c0674b5e74ab874a1374,
        0x96f748ce7482d7478e746f174655745ba7452074488743f17435b742c7742347,
        0x41a2741117408173ff373f6573ed973e4e73dc373d3a73cb273c2b73ba573b20,
        0x73a9c73a1973997739167389573816737987371a7369d73622735a77352d734b,
        0x37343b733c37334c732d673261731ed7317973106730947302272fb172f4172e,
        0xd272e6372df572d8872d1b72caf72c4472bd972b6f72b0672a9d72a35729cd72,
        0x966729007289a72835727d07276c72709726a672644725e27258172520724c07,
        0x246072401723a272344722e77228a7222d721d1721757211a720bf720657200b,
        0x71fb271f5971f0171ea971e5271dfb71da471d4e71cf871ca371c4e71bf971ba,
        0x571b5271afe71aac71a5971a07719b57196471913718c37187371823717d3717,
        0x8471736716e7716997164c715ff715b27156571519714cd7148271436713ec71,
        0x3a1713577130d712c47127a71231711e9711a17115971111710ca710837103c7,
        0x0ff570faf70f6970f2470ede70e9970e5570e1070dcc70d8870d4570d0170cbe,
        0x70c7c70c3970bf770bb570b7370b3270af170ab070a6f70a2f709ee709af7096,
        0xf7092f708f0708b17087370834707f6707b87077a7073d70700706c370686706,
        0x497060d705d170595705597051e704e3704a87046d70432703f8703be7038470,
        0x34a70310702d77029e702657022c701f4701bc701847014c70114700dd700a57,
        0x006e70037700016ffca6ff946ff5e6ff286fef26febc6fe876fe526fe1d6fde8,
        0x6fdb36fd7f6fd4a6fd166fce26fcae6fc7b6fc476fc146fbe16fbae6fb7b6fb4,
        0x96fb166fae46fab26fa806fa4e6fa1d6f9eb6f9ba6f9896f9586f9276f8f76f8,
        0xc66f8966f8666f8366f8066f7d66f7a76f7776f7486f7196f6ea6f6bb6f68d6f,
        0x65e6f6306f6026f5d46f5a66f5786f54b6f51d6f4f06f4c36f4966f4696f43c6,
        0xf40f6f3e36f3b66f38a6f35e6f3326f3076f2db6f2af6f2846f2596f22e6f203,
        0x6f1d86f1ad6f1826f1586f12e6f1036f0d96f0af6f0856f05c6f0326f0096efd,
        0xf6efb66ef8d6ef646ef3b6ef136eeea6eec26ee996ee716ee496ee216edf96ed,
        0xd16edaa6ed826ed5b6ed336ed0c6ece56ecbe6ec976ec716ec4a6ec236ebfd6e,
        0xbd76ebb16eb8b6eb656eb3f6eb196eaf36eace6eaa96ea836ea5e6ea396ea146,
        0xe9ef6e9ca6e9a66e9816e95d6e9386e9146e8f06e8cc6e8a86e8846e8616e83d,
        0x6e8196e7f66e7d36e7af6e78c6e7696e7466e7246e7016e6de6e6bc6e6996e67,
        0x76e6556e6336e6116e5ef6e5cd6e5ab6e5896e5686e5466e5256e5046e4e26e4,
        0xc16e4a06e47f6e45f6e43e6e41d6e3fd6e3dc6e3bc6e39c6e37b6e35b6e33b6e,
        0x31b6e2fc6e2dc6e2bc6e29d6e27d6e25e6e23e6e21f6e2006e1e16e1c26e1a36,
        0xe1846e1666e1476e1286e10a6e0ec6e0cd6e0af6e0916e0736e0556e0376e019,
        0x6dffc6dfde6dfc06dfa36df866df686df4b6df2e6df116def46ded76deba6de9,
        0xd6de816de646de486de2b6de0f6ddf36ddd66ddba6dd9e6dd826dd666dd4b6dd,
        0x2f6dd136dcf86dcdc6dcc16dca56dc8a6dc6f6dc546dc396dc1e6dc036dbe86d,
        0xbcd6dbb36db986db7d6db636db496db2e6db146dafa6dae06dac66daac6da926,
        0xda786da5e6da456da2b6da116d9f86d9df6d9c56d9ac6d9936d97a6d9616d948,
        0x6d92f6d9166d8fd6d8e56d8cc6d8b36d89b6d8826d86a6d8526d83a6d8216d80,
        0x96d7f16d7d96d7c26d7aa6d7926d77a6d7636d74b6d7346d71c6d7056d6ee6d6,
        0xd66d6bf6d6a86d6916d67a6d6636d64d6d6366d61f6d6086d5f26d5db6d5c56d,
        0x5af6d5986d5826d56c6d5566d5406d52a6d5146d4fe6d4e86d4d26d4bd6d4a76,
        0xd4916d47c6d4666d4516d43c6d4276d4116d3fc6d3e76d3d26d3bd6d3a86d394,
        0x6d37f6d36a6d3556d3416d32c6d3186d3036d2ef6d2db6d2c76d2b36d29e6d28,
        0xa6d2766d2626d24f6d23b6d2276d2136d2006d1ec6d1d96d1c56d1b26d19f6d1,
        0x8b6d1786d1656d1526d13f6d12c6d1196d1066d0f36d0e06d0ce6d0bb6d0a96d,
        0x0966d0846d0716d05f6d04d6d03a6d0286d0166d0046cff26cfe06cfce6cfbc6,
        0xcfaa6cf996cf876cf756cf646cf526cf416cf306cf1e6cf0d6cefc6ceeb6ced9,
        0x6cec86ceb76cea66ce966ce856ce746ce636ce536ce426ce316ce216ce106ce0,
        0x06cdf06cddf6cdcf6cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd5f6cd4f6cd3f6cd,
        0x306cd206cd116cd016ccf26cce26ccd36ccc36ccb46cca56cc966cc876cc786c,
        0xc696cc5a6cc4b6cc3c6cc2d6cc1e6cc106cc016cbf36cbe46cbd66cbc76cbb96,
        0xcbaa6cb9c6cb8e6cb806cb726cb646cb566cb486cb3a6cb2c6cb1e6cb116cb03,
        0x6caf56cae86cada6cacd6cabf6cab26caa56ca976ca8a6ca7d6ca706ca636ca5,
        0x66ca496ca3c6ca2f6ca226ca156ca096c9fc6c9f06c9e36c9d66c9ca6c9be6c9,
        0xb16c9a56c9996c98d6c9806c9746c9686c95c6c9506c9456c9396c92d6c9216c,
        0x9166c90a6c8fe6c8f36c8e76c8dc6c8d16c8c56c8ba6c8af6c8a46c8996c88e6,
        0xc8836c8786c86d6c8626c8576c84c6c8426c8376c82c6c8226c8176c80d6c803,
        0x6c7f86c7ee6c7e46c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7946c78a6c78,
        0x06c7766c76d6c7636c75a6c7506c7476c73d6c7346c72b6c7226c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6da6c6d16c6c86c6c06c6b76c6ae6c6a66c69d6c,
        0x6956c68d6c6846c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6166c60e6c6066c5ff6c5f86c5f06c5e96c5e26c5db6c5d4,
        0x6c5cd6c5c66c5bf6c5b86c5b16c5aa6c5a36c59d6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5636c55c6c5566c5506c54a6c5446c53e6c5386c5336c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4956c4906c48c6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 211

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
        checkHeight grid (reachTick 145 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 211 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 211 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 211 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 211 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 211 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 211 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 211 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P211
