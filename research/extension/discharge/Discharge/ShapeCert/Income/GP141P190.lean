import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fb777ec777d4777b2777867775277714776cd7767e77626775c57755,
        0xe774ee77478773fa77376772ec7725c771c67712b7708b76fe776f3f76e9276d,
        0xe276d2f76c7876bbf76b0376a4576986768c4768017673c76676765af764e876,
        0x41f763567628d761c3760fa7603075f6675e9d75dd475d0b75c4275b7b75ab37,
        0x59ed75927758627579d756d9756177555575494753d475315752577519b750df,
        0x7502474f6b74eb274dfb74d4474c8f74bdb74b2874a77749c67491774869747b,
        0xc7471074665745bb745137446b743c5743207427c741d9741377409673ff673f,
        0x5873eba73e1e73d8373ce873c4f73bb773b1f73a89739f473960738cd7383a73,
        0x7a9737197368a735fb7356e734e173456733cb73341732b873230731a9731237,
        0x309d7301872f9572f1272e9072e0e72d8e72d0e72c8f72c1172b9472b1772a9c,
        0x72a21729a67292d728b47283c727c47274e726d872662725ee7257a725077249,
        0x472422723b172340722d072261721f27218472117720aa7203e71fd271f6771e,
        0xfc71e9371e2971dc171d5871cf171c8a71c2371bbd71b5871af371a8e71a2b71,
        0x9c77196471902718a07183f717de7177e7171e716bf7166071602715a4715467,
        0x14e97148d71431713d57137a7131f712c57126b71212711b97116071108710b1,
        0x710597100270fac70f5670f0070eab70e5670e0270dad70d5a70d0670cb370c6,
        0x170c0f70bbd70b6b70b1a70ac970a7970a29709d97098a7093b708ec7089e708,
        0x5070802707b5707687071c706cf7068370638705ec705a1705577050c704c270,
        0x4787042f703e67039d703547030c702c47027c70235701ee701a7701607011a7,
        0x00d47008f70049700046ffbf6ff7b6ff366fef26feae6fe6b6fe286fde56fda2,
        0x6fd5f6fd1d6fcdb6fc996fc586fc176fbd66fb956fb546fb146fad46fa946fa5,
        0x56fa166f9d76f9986f9596f91b6f8dd6f89f6f8616f8246f7e66f7a96f76d6f7,
        0x306f6f46f6b86f67c6f6406f6046f5c96f58e6f5536f5196f4de6f4a46f46a6f,
        0x4306f3f66f3bd6f3846f34b6f3126f2d96f2a16f2696f2316f1f96f1c16f18a6,
        0xf1526f11b6f0e46f0ae6f0776f0416f00a6efd56ef9f6ef696ef346eefe6eec9,
        0x6ee946ee606ee2b6edf76edc26ed8e6ed5a6ed276ecf36ecc06ec8d6ec5a6ec2,
        0x76ebf46ebc16eb8f6eb5d6eb2b6eaf96eac76ea956ea646ea336ea026e9d16e9,
        0xa06e96f6e93f6e90e6e8de6e8ae6e87e6e84f6e81f6e7ef6e7c06e7916e7626e,
        0x7336e7046e6d66e6a76e6796e64b6e61d6e5ef6e5c26e5946e5666e5396e50c6,
        0xe4df6e4b26e4856e4596e42c6e4006e3d46e3a86e37c6e3506e3246e2f96e2cd,
        0x6e2a26e2776e24c6e2216e1f66e1cb6e1a16e1776e14c6e1226e0f86e0ce6e0a,
        0x46e07b6e0516e0286dfff6dfd56dfac6df836df5b6df326df096dee16deb86de,
        0x906de686de406de186ddf16ddc96dda16dd7a6dd536dd2b6dd046dcdd6dcb76d,
        0xc906dc696dc436dc1c6dbf66dbd06dbaa6db846db5e6db386db126daed6dac76,
        0xdaa26da7d6da586da336da0e6d9e96d9c46d9a06d97b6d9576d9326d90e6d8ea,
        0x6d8c66d8a26d87e6d85b6d8376d8146d7f06d7cd6d7aa6d7876d7646d7416d71,
        0xe6d6fb6d6d96d6b66d6946d6716d64f6d62d6d60b6d5e96d5c76d5a56d5846d5,
        0x626d5416d51f6d4fe6d4dd6d4bc6d49b6d47a6d4596d4386d4176d3f76d3d66d,
        0x3b66d3966d3756d3556d3356d3156d2f56d2d66d2b66d2966d2776d2576d2386,
        0xd2196d1f96d1da6d1bb6d19c6d17e6d15f6d1406d1226d1036d0e56d0c66d0a8,
        0x6d08a6d06c6d04e6d0306d0126cff46cfd66cfb96cf9b6cf7e6cf616cf436cf2,
        0x66cf096ceec6cecf6ceb26ce956ce786ce5c6ce3f6ce236ce066cdea6cdce6cd,
        0xb16cd956cd796cd5d6cd416cd266cd0a6ccee6ccd36ccb76cc9c6cc806cc656c,
        0xc4a6cc2f6cc146cbf96cbde6cbc36cba86cb8d6cb736cb586cb3e6cb236cb096,
        0xcaef6cad56cabb6caa06ca866ca6d6ca536ca396ca1f6ca066c9ec6c9d36c9b9,
        0x6c9a06c9876c96d6c9546c93b6c9226c9096c8f06c8d86c8bf6c8a66c88e6c87,
        0x56c85d6c8446c82c6c8146c7fc6c7e46c7cc6c7b46c79c6c7846c76c6c7546c7,
        0x3d6c7256c70e6c6f66c6df6c6c86c6b06c6996c6826c66b6c6546c63d6c6266c,
        0x60f6c5f96c5e26c5cb6c5b56c59e6c5886c5726c55b6c5456c52f6c5196c5036,
        0xc4ed6c4d76c4c16c4ab6c4966c4806c46a6c4556c4406c42a6c4156c4006c3ea,
        0x6c3d56c3c06c3ab6c3966c3816c36c6c3586c3436c32e6c31a6c3056c2f06c2d,
        0xc6c2c86c2b36c29f6c28b6c2776c2636c24f6c23b6c2276c2136c1ff6c1ec6c1,
        0xd86c1c46c1b16c19d6c18a6c1776c1636c1506c13d6c12a6c1176c1046c0f16c,
        0x0de6c0cb6c0b86c0a66c0936c0806c06e6c05b6c0496c0376c0246c0126c0006,
        0xbfee6bfdc6bfca6bfb86bfa66bf946bf826bf706bf5f6bf4d6bf3c6bf2a6bf19,
        0x6bf076bef66bee46bed36bec26beb16bea06be8f6be7e6be6d6be5c6be4b6be3,
        0xb6be2a6be196be096bdf86bde86bdd76bdc76bdb76bda76bd966bd866bd766bd,
        0x666bd566bd466bd366bd276bd176bd076bcf86bce86bcd86bcc96bcba6bcaa6b,
        0xc9b6bc8c6bc7c6bc6d6bc5e6bc4f6bc406bc316bc226bc146bc056bbf66bbe76,
        0xbbd96bbca6bbbc6bbad6bb9f6bb916bb826bb746bb666bb586bb4a6bb3c6bb2e,
        0x6bb206bb126bb046baf66bae96badb6bacd6bac06bab26baa56ba976ba8a6ba7,
        0xd6ba706ba626ba556ba486ba3b6ba2e6ba216ba146ba086b9fb6b9ee6b9e16b9,
        0xd56b9c86b9bc6b9af6b9a36b9976b98a6b97e6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9126b9076b8fb6b8ef6b8e46b8d86b8cd6b8c16b8b66b8ab6,
        0xb89f6b8946b8896b87e6b8736b8686b85d6b8526b8476b83d6b8326b8276b81d,
        0x6b8126b8076b7fd6b7f36b7e86b7de6b7d46b7c96b7bf6b7b56b7ab6b7a16b79,
        0x76b78d6b7836b77a6b7706b7666b75d6b7536b7496b7406b7376b72d6b7246b7,
        0x1b6b7116b7086b6ff6b6f66b6ed6b6e46b6db6b6d26b6c96b6c16b6b86b6af6b,
        0x6a76b69e6b6966b68d6b6856b67c6b6746b66c6b6646b65c6b6546b64c6b6446,
        0xb63c6b6346b62c6b6246b61d6b6156b60d6b6066b5fe6b5f76b5ef6b5e86b5e1,
        0x6b5da6b5d26b5cb6b5c46b5bd6b5b66b5af6b5a86b5a26b59b6b5946b58d6b58,
        0x76b5806b57a6b5736b56d6b5676b5606b55a6b5546b54e6b5486b5426b53c6b5,
        0x366b5306b52a6b5246b51f6b5196b5146b50e6b5096b5036b4fe6b4f86b4f36b,
        0x4ee6b4e96b4e46b4df6b4da6b4d56b4d06b4cb6b4c66b4c26b4bd6b4b86b4b46,
        0xb4af6b4ab6b4a66b4a26b49e6b49a6b4956b4916b48d6b4896b4856b4826b47e,
        0x6b47a6b4766b4736b46f6b46b6b4686b4646b4616b45e6b45a6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fe777f4777e0777c37779c7776c77733776f0776a577651775f5775917752,
        0x6774b377439773b877330772a37721177178770db7703976f9376ee876e3a76d,
        0x8876cd376c1b76b6176aa4769e576924768627679e766d9766127654b7648376,
        0x3ba762f1762287615e7609475fcb75f0175e3875d6f75ca675bde75b1675a4f7,
        0x5989758c3757ff7573b75677755b5754f47543375374752b6751f87513c75081,
        0x74fc774f0e74e5674d9f74ce974c3574b8174acf74a1e7496e748bf748127476,
        0x5746ba7461074566744be7441874372742cd7422a74187740e67404673fa773f,
        0x0973e6c73dd073d3573c9b73c0273b6b73ad473a3e739aa7391673883737f273,
        0x761736d173642735b4735277349b7341073386732fc73274731ec73165730e07,
        0x305b72fd672f5372ed172e4f72dce72d4e72ccf72c5072bd272b5672ad972a5e,
        0x729e372969728f0728787280072789727137269d72628725b472540724cd7245,
        0xb723e97237872308722997222a721bb7214d720e0720747200871f9c71f3271e,
        0xc771e5e71df571d8c71d2471cbd71c5671bf071b8a71b2571ac171a5c719f971,
        0x99671933718d1718707180f717ae7174e716ee7168f71631715d371575715187,
        0x14bb7145f71403713a87134d712f2712987123f711e57118d71134710dc71085,
        0x7102e70fd770f8170f2b70ed570e8070e2c70dd770d8370d3070cdd70c8a70c3,
        0x870be670b9470b4370af270aa170a5170a01709b27096270914708c570877708,
        0x29707dc7078f70742706f5706a97065d70612705c77057c70531704e77049d70,
        0x4537040a703c17037870330702e8702a07025970211701ca701847013d700f77,
        0x00b17006c700276ffe16ff9d6ff586ff146fed06fe8d6fe496fe066fdc36fd81,
        0x6fd3e6fcfc6fcba6fc796fc376fbf66fbb56fb756fb346faf46fab46fa756fa3,
        0x56f9f66f9b76f9786f93a6f8fc6f8be6f8806f8426f8056f7c86f78b6f74e6f7,
        0x126f6d66f69a6f65e6f6226f5e76f5ac6f5716f5366f4fb6f4c16f4876f44d6f,
        0x4136f3da6f3a06f3676f32e6f2f66f2bd6f2856f24d6f2156f1dd6f1a56f16e6,
        0xf1376f1006f0c96f0926f05c6f0266efef6efba6ef846ef4e6ef196eee46eeaf,
        0x6ee7a6ee456ee116eddc6eda86ed746ed416ed0d6ecd96eca66ec736ec406ec0,
        0xd6ebdb6eba86eb766eb446eb126eae06eaae6ea7d6ea4b6ea1a6e9e96e9b86e9,
        0x886e9576e9276e8f66e8c66e8966e8666e8376e8076e7d86e7a96e77a6e74b6e,
        0x71c6e6ed6e6bf6e6906e6626e6346e6066e5d86e5ab6e57d6e5506e5236e4f66,
        0xe4c96e49c6e46f6e4436e4166e3ea6e3be6e3926e3666e33a6e30e6e2e36e2b8,
        0x6e28c6e2616e2366e20b6e1e16e1b66e18c6e1616e1376e10d6e0e36e0b96e09,
        0x06e0666e03c6e0136dfea6dfc16df986df6f6df466df1e6def56decd6dea46de,
        0x7c6de546de2c6de046dddd6ddb56dd8e6dd666dd3f6dd186dcf16dcca6dca36d,
        0xc7c6dc566dc2f6dc096dbe36dbbd6db976db716db4b6db256db006dada6dab56,
        0xda8f6da6a6da456da206d9fb6d9d76d9b26d98d6d9696d9456d9206d8fc6d8d8,
        0x6d8b46d8906d86d6d8496d8256d8026d7df6d7bb6d7986d7756d7526d72f6d70,
        0xd6d6ea6d6c76d6a56d6836d6606d63e6d61c6d5fa6d5d86d5b66d5956d5736d5,
        0x516d5306d50f6d4ed6d4cc6d4ab6d48a6d4696d4486d4286d4076d3e76d3c66d,
        0x3a66d3856d3656d3456d3256d3056d2e56d2c66d2a66d2866d2676d2486d2286,
        0xd2096d1ea6d1cb6d1ac6d18d6d16e6d14f6d1316d1126d0f46d0d56d0b76d099,
        0x6d07b6d05d6d03f6d0216d0036cfe56cfc86cfaa6cf8d6cf6f6cf526cf356cf1,
        0x76cefa6cedd6cec06cea46ce876ce6a6ce4d6ce316ce146cdf86cddc6cdc06cd,
        0xa36cd876cd6b6cd4f6cd346cd186ccfc6cce06ccc56cca96cc8e6cc736cc576c,
        0xc3c6cc216cc066cbeb6cbd06cbb66cb9b6cb806cb666cb4b6cb316cb166cafc6,
        0xcae26cac86caad6ca936ca7a6ca606ca466ca2c6ca126c9f96c9df6c9c66c9ad,
        0x6c9936c97a6c9616c9486c92f6c9166c8fd6c8e46c8cb6c8b36c89a6c8826c86,
        0x96c8516c8386c8206c8086c7f06c7d86c7c06c7a86c7906c7786c7606c7496c7,
        0x316c7196c7026c6eb6c6d36c6bc6c6a56c68e6c6766c65f6c6486c6326c61b6c,
        0x6046c5ed6c5d76c5c06c5aa6c5936c57d6c5676c5506c53a6c5246c50e6c4f86,
        0xc4e26c4cc6c4b66c4a16c48b6c4756c4606c44a6c4356c41f6c40a6c3f56c3e0,
        0x6c3cb6c3b66c3a16c38c6c3776c3626c34d6c3386c3246c30f6c2fb6c2e66c2d,
        0x26c2be6c2a96c2956c2816c26d6c2596c2456c2316c21d6c2096c1f66c1e26c1,
        0xce6c1bb6c1a76c1946c1806c16d6c15a6c1476c1336c1206c10d6c0fa6c0e76c,
        0x0d56c0c26c0af6c09c6c08a6c0776c0656c0526c0406c02d6c01b6c0096bff76,
        0xbfe56bfd36bfc16bfaf6bf9d6bf8b6bf796bf686bf566bf446bf336bf216bf10,
        0x6befe6beed6bedc6becb6beba6bea86be976be866be756be656be546be436be3,
        0x26be226be116be016bdf06bde06bdcf6bdbf6bdaf6bd9e6bd8e6bd7e6bd6e6bd,
        0x5e6bd4e6bd3e6bd2f6bd1f6bd0f6bcff6bcf06bce06bcd16bcc16bcb26bca36b,
        0xc936bc846bc756bc666bc576bc486bc396bc2a6bc1b6bc0c6bbfd6bbef6bbe06,
        0xbbd16bbc36bbb46bba66bb986bb896bb7b6bb6d6bb5f6bb516bb436bb356bb27,
        0x6bb196bb0b6bafd6baef6bae26bad46bac66bab96baab6ba9e6ba916ba836ba7,
        0x66ba696ba5c6ba4f6ba426ba356ba286ba1b6ba0e6ba016b9f46b9e86b9db6b9,
        0xcf6b9c26b9b66b9a96b99d6b9906b9846b9786b96c6b9606b9546b9486b93c6b,
        0x9306b9246b9186b90c6b9016b8f56b8ea6b8de6b8d36b8c76b8bc6b8b06b8a56,
        0xb89a6b88f6b8846b8796b86e6b8636b8586b84d6b8426b8376b82d6b8226b817,
        0x6b80d6b8026b7f86b7ed6b7e36b7d96b7cf6b7c46b7ba6b7b06b7a66b79c6b79,
        0x26b7886b77f6b7756b76b6b7616b7586b74e6b7456b73b6b7326b7286b71f6b7,
        0x166b70d6b7046b6fa6b6f16b6e86b6e06b6d76b6ce6b6c56b6bc6b6b46b6ab6b,
        0x6a26b69a6b6916b6896b6816b6786b6706b6686b6606b6586b6506b6486b6406,
        0xb6386b6306b6286b6206b6196b6116b6096b6026b5fa6b5f36b5ec6b5e46b5dd,
        0x6b5d66b5cf6b5c86b5c16b5ba6b5b36b5ac6b5a56b59e6b5976b5916b58a6b58,
        0x46b57d6b5776b5706b56a6b5636b55d6b5576b5516b54b6b5456b53f6b5396b5,
        0x336b52d6b5276b5226b51c6b5166b5116b50b6b5066b5006b4fb6b4f66b4f16b,
        0x4eb6b4e66b4e16b4dc6b4d76b4d26b4ce6b4c96b4c46b4bf6b4bb6b4b66b4b26,
        0xb4ad6b4a96b4a46b4a06b49c6b4986b4936b48f6b48b6b4876b4836b4806b47c,
        0x6b4786b4746b4716b46d6b46a6b4666b4636b45f6b45c6b4596b4566b4536b44,
        0xf6b44c6b4496b4476b4446b4416b43e6b43c6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 190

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
        checkHeight grid (reachTick 141 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 190 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 190 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 190 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 190 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 190 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 190 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P190
