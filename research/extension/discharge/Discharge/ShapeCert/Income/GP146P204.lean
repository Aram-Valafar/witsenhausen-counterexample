import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afef7afbc7af687aef37ae5f7adb17ace57ac037ab097a9fb7a8d97a7a,
        0xa7a66d7a5237a3ce7a2737a11179faa79e3f79cd179b62799f37988379713795,
        0xa57943a792cf791687900378ea278d4578beb78a9478942787f2786a87856178,
        0x41e782df781a47806d77f3a77e0c77ce177bb977a96779777785a777427762d7,
        0x751c7740e77304771fd770f976ff976efc76e0176d0a76c1676b2576a377694b,
        0x768627677c76699765b8764da763fe763257624e76179760a775fd775f0975e3,
        0xe75d7475cad75be875b2575a64759a4758e77582b75772756ba7560475550754,
        0x9d753ec7533d7528f751e3751397509074fe974f4374e9e74dfb74d5a74cba74,
        0xc1b74b7d74ae174a47749ad749157487e747e874754746c07462e7459d7450d7,
        0x447e743f174364742d97424e741c57413d740b57402f73faa73f2573ea273e1f,
        0x73d9e73d1d73c9d73c1f73ba173b2473aa773a2c739b173938738bf73847737d,
        0x073759736e37366e735fa7358773514734a273431733c073350732e173273732,
        0x05731987312b730c07305572fea72f8072f1772eae72e4672ddf72d7872d1272,
        0xcac72c4772be372b7f72b1c72ab972a57729f57299472933728d372874728147,
        0x27b672758726fa7269d72641725e5725897252e724d47247972420723c67236e,
        0x72315722be722667220f721b9721627210d720b7720637200e71fba71f6671f1,
        0x371ec071e6e71e1c71dca71d7971d2871cd871c8871c3871be871b9971b4b71a,
        0xfd71aaf71a6171a14719c77197a7192e718e2718977184c71801717b67176c71,
        0x722716d97169071647715fe715b67156e71526714df71498714517140b713c47,
        0x137f71339712f4712af7126a71226711e27119e7115a71117710d4710917104e,
        0x7100c70fca70f8970f4770f0670ec570e8470e4470e0470dc470d8470d4570d0,
        0x670cc770c8870c4a70c0b70bcd70b9070b5270b1570ad870a9b70a5f70a22709,
        0xe6709aa7096f70933708f8708bd70882708487080d707d3707997075f7072670,
        0x6ed706b37067b7064270609705d1705997056170529704f2704bb704847044d7,
        0x0416703df703a9703737033d70307702d27029c7026770232701fd701c970194,
        0x701607012c700f8700c4700907005d7002a6fff66ffc46ff916ff5e6ff2c6fef,
        0xa6fec86fe966fe646fe326fe016fdd06fd9f6fd6e6fd3d6fd0c6fcdc6fcac6fc,
        0x7b6fc4b6fc1c6fbec6fbbc6fb8d6fb5e6fb2f6fb006fad16faa26fa746fa466f,
        0xa186f9ea6f9bc6f98e6f9606f9336f9066f8d86f8ab6f87f6f8526f8256f7f96,
        0xf7cc6f7a06f7746f7486f71c6f6f16f6c56f69a6f66f6f6446f6196f5ee6f5c3,
        0x6f5986f56e6f5446f5196f4ef6f4c56f49c6f4726f4486f41f6f3f66f3cc6f3a,
        0x36f37a6f3526f3296f3006f2d86f2af6f2876f25f6f2376f20f6f1e76f1c06f1,
        0x986f1716f14a6f1236f0fb6f0d56f0ae6f0876f0606f03a6f0146efed6efc76e,
        0xfa16ef7b6ef556ef306ef0a6eee56eebf6ee9a6ee756ee506ee2b6ee066ede16,
        0xedbc6ed986ed736ed4f6ed2b6ed076ece36ecbf6ec9b6ec776ec546ec306ec0d,
        0x6ebea6ebc66eba36eb806eb5d6eb3b6eb186eaf56ead36eab06ea8e6ea6c6ea4,
        0xa6ea286ea066e9e46e9c26e9a06e97f6e95d6e93c6e91b6e8fa6e8d96e8b86e8,
        0x976e8766e8556e8346e8146e7f36e7d36e7b36e7936e7736e7536e7336e7136e,
        0x6f36e6d36e6b46e6946e6756e6566e6376e6176e5f86e5d96e5bb6e59c6e57d6,
        0xe55e6e5406e5226e5036e4e56e4c76e4a96e48b6e46d6e44f6e4316e4136e3f6,
        0x6e3d86e3bb6e39d6e3806e3636e3466e3296e30c6e2ef6e2d26e2b56e2996e27,
        0xc6e25f6e2436e2276e20a6e1ee6e1d26e1b66e19a6e17e6e1626e1476e12b6e1,
        0x106e0f46e0d96e0bd6e0a26e0876e06c6e0516e0366e01b6e0006dfe56dfcb6d,
        0xfb06df956df7b6df616df466df2c6df126def86dede6dec46deaa6de906de766,
        0xde5d6de436de2a6de106ddf76dddd6ddc46ddab6dd926dd796dd606dd476dd2e,
        0x6dd156dcfd6dce46dccc6dcb36dc9b6dc826dc6a6dc526dc3a6dc226dc0a6dbf,
        0x26dbda6dbc26dbaa6db936db7b6db636db4c6db346db1d6db066daef6dad76da,
        0xc06daa96da926da7c6da656da4e6da376da216da0a6d9f46d9dd6d9c76d9b06d,
        0x99a6d9846d96e6d9586d9426d92c6d9166d9006d8ea6d8d56d8bf6d8aa6d8946,
        0xd87f6d8696d8546d83f6d8296d8146d7ff6d7ea6d7d56d7c06d7ac6d7976d782,
        0x6d76e6d7596d7446d7306d71c6d7076d6f36d6df6d6cb6d6b66d6a26d68e6d67,
        0xa6d6676d6536d63f6d62b6d6186d6046d5f16d5dd6d5ca6d5b66d5a36d5906d5,
        0x7d6d56a6d5576d5446d5316d51e6d50b6d4f86d4e66d4d36d4c06d4ae6d49b6d,
        0x4896d4776d4646d4526d4406d42e6d41c6d40a6d3f86d3e66d3d46d3c26d3b06,
        0xd39f6d38d6d37b6d36a6d3586d3476d3366d3246d3136d3026d2f16d2e06d2cf,
        0x6d2be6d2ad6d29c6d28b6d27a6d26a6d2596d2496d2386d2286d2176d2076d1f,
        0x66d1e66d1d66d1c66d1b66d1a66d1966d1866d1766d1666d1566d1476d1376d1,
        0x276d1186d1086d0f96d0e96d0da6d0cb6d0bc6d0ac6d09d6d08e6d07f6d0706d,
        0x0616d0526d0446d0356d0266d0176d0096cffa6cfec6cfdd6cfcf6cfc16cfb26,
        0xcfa46cf966cf886cf7a6cf6c6cf5e6cf506cf426cf346cf266cf186cf0b6cefd,
        0x6cef06cee26ced56cec76ceba6cead6ce9f6ce926ce856ce786ce6b6ce5e6ce5,
        0x16ce446ce376ce2a6ce1e6ce116ce046cdf86cdeb6cddf6cdd26cdc66cdba6cd,
        0xad6cda16cd956cd896cd7d6cd716cd656cd596cd4d6cd416cd356cd2a6cd1e6c,
        0xd126cd076ccfb6ccf06cce46ccd96ccce6ccc36ccb76ccac6cca16cc966cc8b6,
        0xcc806cc756cc6a6cc606cc556cc4a6cc3f6cc356cc2a6cc206cc156cc0b6cc01,
        0x6cbf66cbec6cbe26cbd86cbce6cbc46cbba6cbb06cba66cb9c6cb926cb886cb7,
        0xf6cb756cb6b6cb626cb586cb4f6cb466cb3c6cb336cb2a6cb216cb176cb0e6cb,
        0x056cafc6caf36caeb6cae26cad96cad06cac86cabf6cab66caae6caa56ca9d6c,
        0xa956ca8c6ca846ca7c6ca746ca6b6ca636ca5b6ca536ca4c6ca446ca3c6ca346,
        0xca2c6ca256ca1d6ca166ca0e6ca076c9ff6c9f86c9f16c9e96c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9aa6c9a46c99d6c9966c9906c9896c9836c97,
        0xc6c9766c9706c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9016c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bc6c8b86c8b36c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8916c88d6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff77afd57af927af2d7aea97ae087ad4b7ac737ab857aa817a9697a8407a70,
        0xa7a5c67a4777a31f7a1c07a05c79ef379d8679c1779aa879939797c97965a794,
        0xed793827921a790b478f5178df278c9678b3e789e9788987874b78603784be78,
        0x37d782407810777fd277ea277d7577c4c77b2677a05778e7777cd776b7775a47,
        0x749477388772807717a7707876f7976e7e76d8576c8f76b9d76aad769c0768d6,
        0x767ef7670a76628765487646b76391762b9761e3761107603f75f7075ea375dd,
        0x975d1075c4a75b8675ac475a037594575889757ce757157565f755a9754f6754,
        0x4475394752e6752397518e750e47503c74f9574ef074e4c74daa74d0974c6a74,
        0xbcc74b2f74a94749f974961748c9748337479e7470a74677745e574555744c67,
        0x4437743aa7431e742937420974181740f97407273fec73f6773ee373e6073dde,
        0x73d5d73cdd73c5e73bdf73b6273ae573a69739ef73974738fb738837380b7379,
        0x47371e736a973634735c07354d734db73469733f87338873319732aa7323c731,
        0xce73162730f57308a7301f72fb572f4b72ee372e7a72e1372dab72d4572cdf72,
        0xc7a72c1572bb172b4d72aea72a8872a26729c47296372903728a372844727e57,
        0x278772729726cc7266f72613725b77255c72501724a67244c723f37239a72341,
        0x722e9722927223a721e47218d72137720e27208d7203871fe471f9071f3d71ee,
        0xa71e9771e4571df371da271d5171d0071cb071c6071c1071bc171b7271b2471a,
        0xd571a8871a3a719ed719a17195471908718bd7187171826717dc717917174771,
        0x6fe716b47166b71622715da715927154a71502714bb714747142e713e8713a27,
        0x135c71316712d17128c7124871204711c07117c71138710f5710b2710707102d,
        0x70feb70fa970f6870f2670ee570ea570e6470e2470de470da470d6470d2570ce,
        0x670ca770c6970c2a70bec70baf70b7170b3470af670aba70a7d70a4070a04709,
        0xc87098c7095170915708da7089f708657082a707f0707b67077c707437070970,
        0x6d0706977065e70626705ed705b57057d705457050e704d67049f70468704317,
        0x03fb703c47038e7035870322702ec702b7702827024c70218701e3701ae7017a,
        0x7014670112700de700aa7007770043700106ffdd6ffaa6ff786ff456ff136fee,
        0x16feaf6fe7d6fe4b6fe1a6fde86fdb76fd866fd556fd256fcf46fcc46fc936fc,
        0x636fc346fc046fbd46fba56fb756fb466fb176fae86faba6fa8b6fa5d6fa2f6f,
        0xa016f9d36f9a56f9776f94a6f91c6f8ef6f8c26f8956f8686f83b6f80f6f7e36,
        0xf7b66f78a6f75e6f7326f7076f6db6f6b06f6846f6596f62e6f6036f5d86f5ae,
        0x6f5836f5596f52f6f5046f4da6f4b06f4876f45d6f4346f40a6f3e16f3b86f38,
        0xf6f3666f33d6f3156f2ec6f2c46f29b6f2736f24b6f2236f1fb6f1d46f1ac6f1,
        0x856f15d6f1366f10f6f0e86f0c16f09a6f0746f04d6f0276f0006efda6efb46e,
        0xf8e6ef686ef426ef1d6eef76eed26eeac6ee876ee626ee3d6ee186edf36edcf6,
        0xedaa6ed866ed616ed3d6ed196ecf56ecd16ecad6ec896ec666ec426ec1f6ebfb,
        0x6ebd86ebb56eb926eb6f6eb4c6eb296eb076eae46eac26ea9f6ea7d6ea5b6ea3,
        0x96ea176e9f56e9d36e9b16e9906e96e6e94d6e92b6e90a6e8e96e8c86e8a76e8,
        0x866e8656e8456e8246e8046e7e36e7c36e7a36e7836e7636e7436e7236e7036e,
        0x6e36e6c46e6a46e6856e6656e6466e6276e6086e5e96e5ca6e5ab6e58c6e56e6,
        0xe54f6e5316e5126e4f46e4d66e4b86e49a6e47c6e45e6e4406e4226e4046e3e7,
        0x6e3c96e3ac6e38f6e3716e3546e3376e31a6e2fd6e2e06e2c46e2a76e28a6e26,
        0xe6e2516e2356e2196e1fc6e1e06e1c46e1a86e18c6e1706e1556e1396e11d6e1,
        0x026e0e66e0cb6e0b06e0946e0796e05e6e0436e0286e00d6dff36dfd86dfbd6d,
        0xfa36df886df6e6df536df396df1f6df056deeb6ded16deb76de9d6de836de6a6,
        0xde506de366de1d6de036ddea6ddd16ddb86dd9e6dd856dd6c6dd536dd3b6dd22,
        0x6dd096dcf06dcd86dcbf6dca76dc8e6dc766dc5e6dc466dc2e6dc166dbfe6dbe,
        0x66dbce6dbb66db9e6db876db6f6db586db406db296db126dafa6dae36dacc6da,
        0xb56da9e6da876da706da596da436da2c6da156d9ff6d9e86d9d26d9bc6d9a56d,
        0x98f6d9796d9636d94d6d9376d9216d90b6d8f56d8e06d8ca6d8b46d89f6d8896,
        0xd8746d85f6d8496d8346d81f6d80a6d7f56d7e06d7cb6d7b66d7a16d78d6d778,
        0x6d7636d74f6d73a6d7266d7116d6fd6d6e96d6d56d6c06d6ac6d6986d6846d67,
        0x16d65d6d6496d6356d6226d60e6d5fa6d5e76d5d46d5c06d5ad6d59a6d5866d5,
        0x736d5606d54d6d53a6d5276d5146d5026d4ef6d4dc6d4ca6d4b76d4a56d4926d,
        0x4806d46d6d45b6d4496d4376d4256d4136d4016d3ef6d3dd6d3cb6d3b96d3a76,
        0xd3966d3846d3736d3616d3506d33e6d32d6d31c6d30b6d2f96d2e86d2d76d2c6,
        0x6d2b56d2a46d2946d2836d2726d2616d2516d2406d2306d21f6d20f6d1ff6d1e,
        0xe6d1de6d1ce6d1be6d1ae6d19e6d18e6d17e6d16e6d15e6d14e6d13f6d12f6d1,
        0x206d1106d1006d0f16d0e26d0d26d0c36d0b46d0a56d0966d0876d0786d0696d,
        0x05a6d04b6d03c6d02d6d01f6d0106d0016cff36cfe46cfd66cfc86cfb96cfab6,
        0xcf9d6cf8f6cf816cf736cf656cf576cf496cf3b6cf2d6cf1f6cf126cf046cef6,
        0x6cee96cedb6cece6cec16ceb36cea66ce996ce8c6ce7e6ce716ce646ce576ce4,
        0xa6ce3e6ce316ce246ce176ce0b6cdfe6cdf26cde56cdd96cdcc6cdc06cdb36cd,
        0xa76cd9b6cd8f6cd836cd776cd6b6cd5f6cd536cd476cd3b6cd306cd246cd186c,
        0xd0d6cd016ccf66ccea6ccdf6ccd36ccc86ccbd6ccb26cca76cc9c6cc916cc866,
        0xcc7b6cc706cc656cc5a6cc4f6cc456cc3a6cc306cc256cc1b6cc106cc066cbfb,
        0x6cbf16cbe76cbdd6cbd36cbc96cbbf6cbb56cbab6cba16cb976cb8d6cb846cb7,
        0xa6cb706cb676cb5d6cb546cb4a6cb416cb386cb2e6cb256cb1c6cb136cb0a6cb,
        0x016caf86caef6cae66cadd6cad56cacc6cac36cabb6cab26caaa6caa16ca996c,
        0xa906ca886ca806ca786ca706ca676ca5f6ca576ca4f6ca486ca406ca386ca306,
        0xca296ca216ca196ca126ca0a6ca036c9fc6c9f46c9ed6c9e66c9df6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b56c9ae6c9a76c9a06c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9306c9,
        0x2b6c9256c91f6c91a6c9146c90f6c9096c9046c8ff6c8fa6c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8986c8946c88f6c88c6c8886c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8326c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 204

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
        checkHeight grid (reachTick 146 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 204 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 204 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 204 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 204 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 204 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 204 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P204
