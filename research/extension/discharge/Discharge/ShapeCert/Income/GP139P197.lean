import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f2793c97938479325792ad7921e79176790ba78fe978f0678e1278d1,
        0x078c0178ae4789bd7888e7875678619784d67838e78243780f777fa877e5777d,
        0x0677bb677a6677917777c97767d77533773ec772a7771657702476ee776dad76,
        0xc7676b4276a11768e4767b9766937656f7644e7633076216760ff75feb75eda7,
        0x5dcd75cc275bbb75ab6759b4758b6757ba756c1755ca754d7753e6752f87520d,
        0x751247503d74f5974e7874d9974cbc74be274b0a74a34749607488f747bf746f,
        0x2746277455d74496743d17430d7424c7418c740ce7401373f5873ea073de973d,
        0x3473c8073bce73b1e73a6f739c2739167386c737c37371c73676735d27352f73,
        0x48d733ed7334e732b07321373178730de7304672fae72f1872e8272dee72d5b7,
        0x2cca72c3972ba972b1b72a8d72a0172975728eb72861727d972751726cb72645,
        0x725c17253d724ba72438723b772337722b87223a721bc7213f720c37204871fc,
        0xe71f5471edc71e6471dec71d7671d0071c8b71c1771ba371b3171abf71a4d719,
        0xdc7196c718fd7188e71820717b371746716da7166e71603715997152f714c671,
        0x45e713f67138f71328712c27125c711f7711927112e710cb710687100670fa47,
        0x0f4370ee270e8270e2270dc370d6470d0670ca870c4a70bee70b9170b3570ada,
        0x70a7f70a24709ca7097170917708bf708667080e707b77076070709706b37065,
        0xd70608705b37055e7050a704b67046370410703bd7036b70319702c770276702,
        0x25701d57018570135700e670097700486fffa6ffac6ff5f6ff116fec46fe786f,
        0xe2c6fde06fd946fd496fcfe6fcb36fc696fc1f6fbd56fb8c6fb436fafa6fab16,
        0xfa696fa216f9da6f9936f94c6f9056f8bf6f8786f8336f7ed6f7a86f7636f71e,
        0x6f6d96f6956f6516f60e6f5ca6f5876f5446f5026f4bf6f47d6f43c6f3fa6f3b,
        0x96f3786f3376f2f66f2b66f2766f2366f1f66f1b76f1786f1396f0fa6f0bc6f0,
        0x7e6f0406f0026efc46ef876ef4a6ef0d6eed16ee946ee586ee1c6ede06eda56e,
        0xd696ed2e6ecf36ecb96ec7e6ec446ec0a6ebd06eb966eb5d6eb246eaeb6eab26,
        0xea796ea416ea096e9d06e9996e9616e9296e8f26e8bb6e8846e84d6e8176e7e0,
        0x6e7aa6e7746e73e6e7096e6d36e69e6e6696e6346e5ff6e5cb6e5966e5626e52,
        0xe6e4fa6e4c66e4936e45f6e42c6e3f96e3c66e3946e3616e32f6e2fc6e2ca6e2,
        0x996e2676e2356e2046e1d36e1a16e1706e1406e10f6e0df6e0ae6e07e6e04e6e,
        0x01e6dfee6dfbf6df8f6df606df316df026ded36dea46de766de486de196ddeb6,
        0xddbd6dd8f6dd626dd346dd076dcd96dcac6dc7f6dc526dc266dbf96dbcd6dba0,
        0x6db746db486db1c6daf06dac56da996da6e6da436da176d9ec6d9c16d9976d96,
        0xc6d9426d9176d8ed6d8c36d8996d86f6d8456d81c6d7f26d7c96d79f6d7766d7,
        0x4d6d7246d6fc6d6d36d6aa6d6826d65a6d6316d6096d5e16d5ba6d5926d56a6d,
        0x5436d51b6d4f46d4cd6d4a66d47f6d4586d4316d40b6d3e46d3be6d3986d3716,
        0xd34b6d3256d3006d2da6d2b46d28f6d2696d2446d21f6d1fa6d1d56d1b06d18b,
        0x6d1666d1426d11d6d0f96d0d56d0b16d08d6d0696d0456d0216cffd6cfda6cfb,
        0x66cf936cf706cf4c6cf296cf066cee46cec16ce9e6ce7c6ce596ce376ce146cd,
        0xf26cdd06cdae6cd8c6cd6a6cd496cd276cd056cce46ccc36cca16cc806cc5f6c,
        0xc3e6cc1d6cbfc6cbdc6cbbb6cb9b6cb7a6cb5a6cb396cb196caf96cad96cab96,
        0xca996ca7a6ca5a6ca3a6ca1b6c9fc6c9dc6c9bd6c99e6c97f6c9606c9416c922,
        0x6c9036c8e56c8c66c8a86c8896c86b6c84d6c82f6c8116c7f36c7d56c7b76c79,
        0x96c77c6c75e6c7416c7236c7066c6e96c6cb6c6ae6c6916c6746c6586c63b6c6,
        0x1e6c6026c5e56c5c96c5ac6c5906c5746c5586c53b6c5206c5046c4e86c4cc6c,
        0x4b06c4956c4796c45e6c4426c4276c40c6c3f16c3d66c3bb6c3a06c3856c36a6,
        0xc34f6c3356c31a6c3006c2e56c2cb6c2b16c2966c27c6c2626c2486c22e6c214,
        0x6c1fb6c1e16c1c76c1ae6c1946c17b6c1616c1486c12f6c1166c0fd6c0e46c0c,
        0xb6c0b26c0996c0806c0686c04f6c0376c01e6c0066bfee6bfd56bfbd6bfa56bf,
        0x8d6bf756bf5d6bf456bf2e6bf166befe6bee76becf6beb86bea06be896be726b,
        0xe5b6be446be2c6be156bdff6bde86bdd16bdba6bda46bd8d6bd766bd606bd4a6,
        0xbd336bd1d6bd076bcf16bcdb6bcc56bcaf6bc996bc836bc6d6bc586bc426bc2c,
        0x6bc176bc016bbec6bbd76bbc16bbac6bb976bb826bb6d6bb586bb436bb2e6bb1,
        0xa6bb056baf06badc6bac76bab36ba9e6ba8a6ba766ba626ba4d6ba396ba256ba,
        0x116b9fd6b9ea6b9d66b9c26b9ae6b99b6b9876b9746b9606b94d6b93a6b9266b,
        0x9136b9006b8ed6b8da6b8c76b8b46b8a16b88e6b87c6b8696b8566b8446b8316,
        0xb81f6b80d6b7fa6b7e86b7d66b7c46b7b26b79f6b78e6b77c6b76a6b7586b746,
        0x6b7356b7236b7116b7006b6ee6b6dd6b6cc6b6ba6b6a96b6986b6876b6766b66,
        0x56b6546b6436b6326b6216b6116b6006b5ef6b5df6b5ce6b5be6b5ad6b59d6b5,
        0x8d6b57d6b56c6b55c6b54c6b53c6b52c6b51c6b50d6b4fd6b4ed6b4dd6b4ce6b,
        0x4be6b4af6b49f6b4906b4816b4716b4626b4536b4446b4356b4266b4176b4086,
        0xb3f96b3ea6b3db6b3cd6b3be6b3af6b3a16b3936b3846b3766b3676b3596b34b,
        0x6b33d6b32f6b3216b3136b3056b2f76b2e96b2db6b2ce6b2c06b2b26b2a56b29,
        0x76b28a6b27c6b26f6b2626b2556b2476b23a6b22d6b2206b2136b2066b1f96b1,
        0xed6b1e06b1d36b1c76b1ba6b1ad6b1a16b1956b1886b17c6b1706b1636b1576b,
        0x14b6b13f6b1336b1276b11b6b10f6b1036b0f86b0ec6b0e06b0d56b0c96b0be6,
        0xb0b26b0a76b09c6b0906b0856b07a6b06f6b0646b0596b04e6b0436b0386b02d,
        0x6b0236b0186b00d6b0036aff86afee6afe36afd96afcf6afc46afba6afb06afa,
        0x66af9c6af926af886af7e6af746af6a6af616af576af4d6af446af3a6af316af,
        0x276af1e6af146af0b6af026aef96aef06aee76aede6aed56aecc6aec36aeba6a,
        0xeb16aea96aea06ae986ae8f6ae876ae7e6ae766ae6e6ae656ae5d6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae256ae1d6ae166ae0e6ae066adff6adf76adf06ade8,
        0x6ade16adda6add36adcb6adc46adbd6adb66adaf6ada86ada16ad9a6ad946ad8,
        0xd6ad866ad806ad796ad736ad6c6ad666ad606ad596ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad236ad1e6ad186ad126ad0d6ad076ad026acfc6acf76a,
        0xcf26aced6ace76ace26acdd6acd86acd36acce6acc96acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca06ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac216ac206ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f9793dd793a679355792e979265791c9791177905178f7778e8b78d9078c8,
        0x778b7178a4f78924787f1786b67857678430782e77819b7804e77efe77dad77c,
        0x5d77b0d779bd7786f77722775d77748e7734877204770c376f8476e4976d1076,
        0xbdb76aa9769797684d76725765ff764dd763be762a27618a7607475f6275e527,
        0x5d4675c3d75b3775a3475934758377573c75645755507545e7536f7528275198,
        0x750b074fcb74ee874e0874d2a74c4e74b7574a9e749c9748f774826747587468,
        0xc745c1744f9744337436f742ac741ec7412d7407073fb573efc73e4473d8e73c,
        0xda73c2773b7673ac673a187396c738c17381773770736c97362473580734de73,
        0x43d7339d732ff73261731c67312b7309272ff972f6272ecd72e3872da472d127,
        0x2c8172bf172b6272ad472a47729bb72930728a67281d727957270e7268872603,
        0x7257f724fb72479723f872377722f772279721fb7217d72101720867200b71f9,
        0x171f1871e9f71e2871db171d3b71cc671c5171bdd71b6a71af771a8671a15719,
        0xa471934718c571857717e97177c71710716a471639715ce71564714fb7149271,
        0x42a713c27135b712f57128f71229711c571160710fd7109a7103770fd570f737,
        0x0f1270eb270e5270df270d9370d3570cd770c7970c1c70bbf70b6370b0770aac,
        0x70a51709f77099d70944708eb708927083a707e37078b70734706de706887063,
        0x2705dd7058870534704e07048c70439703e67039470342702f07029f7024e701,
        0xfd701ad7015d7010e700be70070700216ffd36ff856ff386feeb6fe9e6fe526f,
        0xe066fdba6fd6e6fd236fcd86fc8e6fc446fbfa6fbb06fb676fb1e6fad66fa8d6,
        0xfa456f9fe6f9b66f96f6f9286f8e26f89b6f8556f8106f7ca6f7856f7406f6fc,
        0x6f6b76f6736f62f6f5ec6f5a96f5666f5236f4e16f49e6f45c6f41b6f3d96f39,
        0x86f3576f3166f2d66f2966f2566f2166f1d76f1976f1586f11a6f0db6f09d6f0,
        0x5f6f0216efe36efa66ef696ef2c6eeef6eeb26ee766ee3a6edfe6edc36ed876e,
        0xd4c6ed116ecd66ec9c6ec616ec276ebed6ebb36eb7a6eb406eb076eace6ea966,
        0xea5d6ea256e9ec6e9b46e97d6e9456e90e6e8d66e89f6e8696e8326e7fc6e7c5,
        0x6e78f6e7596e7246e6ee6e6b96e6836e64e6e61a6e5e56e5b06e57c6e5486e51,
        0x46e4e06e4ad6e4796e4466e4136e3e06e3ad6e37a6e3486e3166e2e36e2b16e2,
        0x806e24e6e21c6e1eb6e1ba6e1896e1586e1276e0f76e0c66e0966e0666e0366e,
        0x0066dfd76dfa76df786df496df196deeb6debc6de8d6de5f6de306de026ddd46,
        0xdda66dd786dd4b6dd1d6dcf06dcc36dc966dc696dc3c6dc0f6dbe36dbb66db8a,
        0x6db5e6db326db066dadb6daaf6da836da586da2d6da026d9d76d9ac6d9816d95,
        0x76d92c6d9026d8d86d8ae6d8846d85a6d8306d8076d7dd6d7b46d78b6d7626d7,
        0x396d7106d6e76d6bf6d6966d66e6d6466d61d6d5f56d5cd6d5a66d57e6d5566d,
        0x52f6d5086d4e06d4b96d4926d46c6d4456d41e6d3f86d3d16d3ab6d3856d35e6,
        0xd3386d3136d2ed6d2c76d2a26d27c6d2576d2316d20c6d1e76d1c26d19d6d179,
        0x6d1546d1306d10b6d0e76d0c36d09f6d07b6d0576d0336d00f6cfec6cfc86cfa,
        0x56cf816cf5e6cf3b6cf186cef56ced26ceaf6ce8d6ce6a6ce486ce266ce036cd,
        0xe16cdbf6cd9d6cd7b6cd596cd386cd166ccf56ccd36ccb26cc916cc706cc4f6c,
        0xc2e6cc0d6cbec6cbcb6cbab6cb8a6cb6a6cb4a6cb296cb096cae96cac96caa96,
        0xca896ca6a6ca4a6ca2b6ca0b6c9ec6c9cd6c9ad6c98e6c96f6c9506c9326c913,
        0x6c8f46c8d66c8b76c8996c87a6c85c6c83e6c8206c8026c7e46c7c66c7a86c78,
        0xa6c76d6c74f6c7326c7156c6f76c6da6c6bd6c6a06c6836c6666c6496c62d6c6,
        0x106c5f36c5d76c5ba6c59e6c5826c5666c54a6c52d6c5126c4f66c4da6c4be6c,
        0x4a36c4876c46b6c4506c4356c4196c3fe6c3e36c3c86c3ad6c3926c3776c35d6,
        0xc3426c3276c30d6c2f26c2d86c2be6c2a36c2896c26f6c2556c23b6c2216c207,
        0x6c1ee6c1d46c1bb6c1a16c1886c16e6c1556c13c6c1226c1096c0f06c0d76c0b,
        0xe6c0a66c08d6c0746c05c6c0436c02b6c0126bffa6bfe16bfc96bfb16bf996bf,
        0x816bf696bf516bf396bf226bf0a6bef26bedb6bec36beac6be956be7d6be666b,
        0xe4f6be386be216be0a6bdf36bddc6bdc66bdaf6bd986bd826bd6b6bd556bd3e6,
        0xbd286bd126bcfc6bce66bcd06bcba6bca46bc8e6bc786bc626bc4d6bc376bc22,
        0x6bc0c6bbf76bbe16bbcc6bbb76bba26bb8d6bb786bb636bb4e6bb396bb246bb0,
        0xf6bafb6bae66bad16babd6baa96ba946ba806ba6c6ba576ba436ba2f6ba1b6ba,
        0x076b9f36b9e06b9cc6b9b86b9a56b9916b97d6b96a6b9576b9436b9306b91d6b,
        0x90a6b8f66b8e36b8d06b8bd6b8ab6b8986b8856b8726b8606b84d6b83b6b8286,
        0xb8166b8036b7f16b7df6b7cd6b7bb6b7a96b7976b7856b7736b7616b74f6b73d,
        0x6b72c6b71a6b7096b6f76b6e66b6d46b6c36b6b26b6a06b68f6b67e6b66d6b65,
        0xc6b64b6b63a6b62a6b6196b6086b5f86b5e76b5d66b5c66b5b66b5a56b5956b5,
        0x856b5746b5646b5546b5446b5346b5246b5146b5056b4f56b4e56b4d66b4c66b,
        0x4b66b4a76b4986b4886b4796b46a6b45a6b44b6b43c6b42d6b41e6b40f6b4006,
        0xb3f26b3e36b3d46b3c56b3b76b3a86b39a6b38b6b37d6b36f6b3606b3526b344,
        0x6b3366b3286b31a6b30c6b2fe6b2f06b2e26b2d46b2c76b2b96b2ac6b29e6b29,
        0x16b2836b2766b2686b25b6b24e6b2416b2346b2276b21a6b20d6b2006b1f36b1,
        0xe66b1da6b1cd6b1c06b1b46b1a76b19b6b18e6b1826b1766b1696b15d6b1516b,
        0x1456b1396b12d6b1216b1156b1096b0fe6b0f26b0e66b0db6b0cf6b0c46b0b86,
        0xb0ad6b0a16b0966b08b6b0806b0746b0696b05e6b0536b0486b03e6b0336b028,
        0x6b01d6b0136b0086affd6aff36afe86afde6afd46afc96afbf6afb56afab6afa,
        0x16af976af8d6af836af796af6f6af656af5c6af526af486af3f6af356af2c6af,
        0x226af196af106af076aefd6aef46aeeb6aee26aed96aed06aec76aebf6aeb66a,
        0xead6aea46ae9c6ae936ae8b6ae826ae7a6ae726ae696ae616ae596ae516ae496,
        0xae416ae396ae316ae296ae216ae196ae126ae0a6ae036adfb6adf46adec6ade5,
        0x6addd6add66adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad906ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5c6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad206ad1b6ad156ad106ad0a6ad056acff6acfa6acf46a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb46,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 197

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
        checkHeight grid (reachTick 139 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 197 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 197 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 197 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 197 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 197 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 197 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P197
