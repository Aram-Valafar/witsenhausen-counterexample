import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3df7c37f7c2e07c2077c0f87bfbe7be557bccd7bb267b9667b7927b5b,
        0x27b3c77b1d47afdc7ade57abed7a9f87a8067a6187a4317a2517a07679ea279c,
        0xd679b11799547979f795f07944a792ac7911578f8578dfd78c7a78b007898c78,
        0x81e786b778556783fb782a6781577800d77ec977d8a77c5077b1b779eb778c07,
        0x77997767777559774407732a772197710b7700176efb76df976cfa76bff76b07,
        0x76a127692076832767467665e7657876495763b5762d8761fd761257605075f7,
        0xc75eab75ddd75d1175c4775b8075aba759f77593575876757b9756fe75644755,
        0x8d754d77542375371752c07521275165750b97500f74f6774ec174e1b74d7874,
        0xcd674c3574b9674af874a5b749c0749267488d747f674760746cb74638745a57,
        0x451474484743f574367742db7424f741c57413b740b37402c73fa573f2073e9c,
        0x73e1873d9673d1473c9473c1473b9673b1873a9b73a1f739a473929738b07383,
        0x7737bf73748736d27365c735e873574735017348e7341c733ab7333b732cc732,
        0x5d731ef7318173114730a87303d72fd272f6872efe72e9572e2d72dc572d5e72,
        0xcf772c9272c2c72bc872b6372b0072a9d72a3a729d87297772916728b6728567,
        0x27f7727987273a726dc7267f72622725c67256b7250f724b57245a72400723a7,
        0x7234e722f67229e72246721ef7219872142720ec720977204271fee71f9971f4,
        0x671ef271ea071e4d71dfb71da971d5871d0771cb671c6671c1671bc771b7871b,
        0x2971adb71a8d71a3f719f2719a5719597190c718c1718757182a717df7179471,
        0x74a71700716b77166e71625715dc715947154c71504714bd714767142f713e87,
        0x13a27135c71317712d27128d7124871204711bf7117c71138710f5710b27106f,
        0x7102c70fea70fa870f6770f2570ee470ea370e6270e2270de270da270d6270d2,
        0x370ce470ca570c6670c2870bea70bac70b6e70b3170af370ab670a7a70a3d70a,
        0x01709c5709897094d70912708d67089b7086170826707ec707b2707787073e70,
        0x705706cb706927065970621705e8705b0705787054070509704d17049a704637,
        0x042c703f5703bf70389703527031d702e7702b17027c7024770212701dd701a8,
        0x70174701407010c700d8700a4700707003d7000a6ffd76ffa46ff716ff3f6ff0,
        0xc6feda6fea86fe766fe446fe136fde26fdb06fd7f6fd4e6fd1e6fced6fcbd6fc,
        0x8d6fc5c6fc2c6fbfd6fbcd6fb9e6fb6e6fb3f6fb106fae16fab36fa846fa566f,
        0xa276f9f96f9cb6f99d6f9706f9426f9156f8e76f8ba6f88d6f8616f8346f8076,
        0xf7db6f7af6f7826f7566f72b6f6ff6f6d36f6a86f67c6f6516f6266f5fb6f5d0,
        0x6f5a66f57b6f5516f5276f4fc6f4d26f4a86f47f6f4556f42c6f4026f3d96f3b,
        0x06f3876f35e6f3356f30c6f2e46f2bb6f2936f26b6f2436f21b6f1f36f1cb6f1,
        0xa46f17c6f1556f12e6f1076f0e06f0b96f0926f06b6f0456f01e6eff86efd26e,
        0xfac6ef866ef606ef3a6ef146eeef6eec96eea46ee7f6ee5a6ee356ee106edeb6,
        0xedc66eda26ed7d6ed596ed356ed106ecec6ecc86eca56ec816ec5d6ec3a6ec16,
        0x6ebf36ebcf6ebac6eb896eb666eb436eb216eafe6eadb6eab96ea976ea746ea5,
        0x26ea306ea0e6e9ec6e9ca6e9a96e9876e9666e9446e9236e9026e8e16e8c06e8,
        0x9f6e87e6e85d6e83c6e81c6e7fb6e7db6e7ba6e79a6e77a6e75a6e73a6e71a6e,
        0x6fa6e6db6e6bb6e69c6e67c6e65d6e63e6e61f6e5ff6e5e06e5c26e5a36e5846,
        0xe5656e5476e5286e50a6e4ec6e4cd6e4af6e4916e4736e4556e4376e41a6e3fc,
        0x6e3de6e3c16e3a46e3866e3696e34c6e32f6e3126e2f56e2d86e2bb6e29f6e28,
        0x26e2656e2496e22d6e2106e1f46e1d86e1bc6e1a06e1846e1686e14c6e1316e1,
        0x156e0fa6e0de6e0c36e0a76e08c6e0716e0566e03b6e0206e0056dfea6dfd06d,
        0xfb56df9b6df806df666df4b6df316df176defd6dee36dec96deaf6de956de7b6,
        0xde616de486de2e6de156ddfb6dde26ddc96ddb06dd966dd7d6dd646dd4b6dd33,
        0x6dd1a6dd016dce86dcd06dcb76dc9f6dc876dc6e6dc566dc3e6dc266dc0e6dbf,
        0x66dbde6dbc66dbae6db976db7f6db676db506db386db216db0a6daf26dadb6da,
        0xc46daad6da966da7f6da686da526da3b6da246da0e6d9f76d9e16d9ca6d9b46d,
        0x99e6d9876d9716d95b6d9456d92f6d9196d9046d8ee6d8d86d8c26d8ad6d8976,
        0xd8826d86c6d8576d8426d82d6d8186d8026d7ed6d7d86d7c46d7af6d79a6d785,
        0x6d7716d75c6d7476d7336d71e6d70a6d6f66d6e26d6cd6d6b96d6a56d6916d67,
        0xd6d6696d6566d6426d62e6d61a6d6076d5f36d5e06d5cc6d5b96d5a66d5936d5,
        0x7f6d56c6d5596d5466d5336d5206d50d6d4fb6d4e86d4d56d4c36d4b06d49e6d,
        0x48b6d4796d4676d4546d4426d4306d41e6d40c6d3fa6d3e86d3d66d3c46d3b26,
        0xd3a16d38f6d37e6d36c6d35b6d3496d3386d3266d3156d3046d2f36d2e26d2d1,
        0x6d2c06d2af6d29e6d28d6d27c6d26c6d25b6d24a6d23a6d2296d2196d2096d1f,
        0x86d1e86d1d86d1c86d1b76d1a76d1976d1876d1786d1686d1586d1486d1396d1,
        0x296d1196d10a6d0fa6d0eb6d0dc6d0cc6d0bd6d0ae6d09f6d0906d0816d0726d,
        0x0636d0546d0456d0366d0276d0196d00a6cffc6cfed6cfdf6cfd06cfc26cfb46,
        0xcfa56cf976cf896cf7b6cf6d6cf5f6cf516cf436cf356cf276cf1a6cf0c6cefe,
        0x6cef16cee36ced66cec86cebb6ceae6cea16ce936ce866ce796ce6c6ce5f6ce5,
        0x26ce456ce386ce2b6ce1f6ce126ce056cdf96cdec6cde06cdd36cdc76cdbb6cd,
        0xae6cda26cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd366cd2b6cd1f6c,
        0xd136cd086ccfc6ccf16cce56ccda6cccf6ccc36ccb86ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc606cc556cc4b6cc406cc366cc2b6cc206cc166cc0c6cc01,
        0x6cbf76cbed6cbe26cbd86cbce6cbc46cbba6cbb06cba66cb9d6cb936cb896cb7,
        0xf6cb766cb6c6cb626cb596cb506cb466cb3d6cb346cb2a6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cad96cad16cac86cabf6cab76caae6caa66ca9d6c,
        0xa956ca8d6ca846ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca346,
        0xca2d6ca256ca1d6ca166ca0e6ca076ca006c9f86c9f16c9ea6c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9ab6c9a46c99d6c9976c9906c9896c9836c97,
        0xd6c9766c9706c96a6c9636c95d6c9576c9516c94b6c9456c93f6c9396c9346c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bd6c8b86c8b46c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c8706c86c6c8696c8656c8626c85f6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3f07c3af7c32f7c2727c17e7c0597bf087bd8e7bbf67ba427b8787b69e7b4b,
        0x97b2ca7b0d47aedc7ace57aaee7a8fb7a70c7a5217a33d7a16079f8979db879b,
        0xf079a3079877796c57951b79378791de7904a78ebe78d3978bbb78a44788d378,
        0x76978605784a77834f781fd780b077f6977e2877ceb77bb477a82779547782b7,
        0x7707775e7774cb773b4772a0771917708576f7d76e7976d7976c7c76b8276a8b,
        0x76998768a8767bb766d1765ea7650676425763467626a76191760ba75fe575f1,
        0x375e4475d7775cac75be375b1c75a5875996758d5758177575b756a0755e8755,
        0x317547d753ca7531875269751bb7510f7506474fbb74f1474e6e74dc974d2674,
        0xc8574be574b4674aa974a0d74973748d974841747ab7471574681745ee7455c7,
        0x44cc7443c743ae74321742957420a74180740f77406f73fe873f6273ede73e5a,
        0x73dd773d5573cd473c5473bd573b5773ad973a5d739e173966738ec73873737f,
        0xb737847370d7369773622735ae7353a734c773455733e4733737330373294732,
        0x25731b87314a730de730727300772f9c72f3372ec972e6172df972d9172d2b72,
        0xcc472c5f72bfa72b9572b3172ace72a6b72a09729a872947728e672886728267,
        0x27c7727697270b726ae72651725f4725987253d724e2724877242d723d47237b,
        0x72322722ca722727221b721c47216d72117720c27206c7201871fc371f6f71f1,
        0xc71ec971e7671e2471dd271d8071d2f71cdf71c8e71c3e71bef71b9f71b5071b,
        0x0271ab471a6671a19719cc7197f71932718e67189b7184f71804717ba7176f71,
        0x725716db716927164971600715b87157071528714e071499714527140c713c57,
        0x137f7133a712f4712af7126a71226711e17119d7115a71116710d3710907104e,
        0x7100b70fc970f8770f4670f0470ec370e8370e4270e0270dc270d8270d4370d0,
        0x370cc470c8570c4770c0970bcb70b8d70b4f70b1270ad570a9870a5b70a1f709,
        0xe3709a77096b7092f708f4708b97087e7084370809707cf707957075b7072170,
        0x6e8706af706767063d70605705cc705947055c70524704ed704b57047e704477,
        0x0411703da703a47036d7033770302702cc70297702617022c701f7701c37018e,
        0x7015a70126700f2700be7008a70057700236fff06ffbd6ff8a6ff586ff256fef,
        0x36fec16fe8f6fe5d6fe2c6fdfa6fdc96fd986fd676fd366fd056fcd56fca56fc,
        0x746fc446fc156fbe56fbb56fb866fb576fb286faf96faca6fa9b6fa6d6fa3e6f,
        0xa106f9e26f9b46f9866f9596f92b6f8fe6f8d16f8a46f8776f84a6f81e6f7f16,
        0xf7c56f7996f76c6f7416f7156f6e96f6be6f6926f6676f63c6f6116f5e66f5bb,
        0x6f5916f5666f53c6f5116f4e76f4bd6f4946f46a6f4406f4176f3ee6f3c46f39,
        0xb6f3726f3496f3216f2f86f2d06f2a76f27f6f2576f22f6f2076f1df6f1b86f1,
        0x906f1696f1416f11a6f0f36f0cc6f0a56f07f6f0586f0326f00b6efe56efbf6e,
        0xf996ef736ef4d6ef276ef026eedc6eeb76ee916ee6c6ee476ee226edfd6edd96,
        0xedb46ed8f6ed6b6ed476ed226ecfe6ecda6ecb66ec936ec6f6ec4b6ec286ec04,
        0x6ebe16ebbe6eb9b6eb786eb556eb326eb0f6eaed6eaca6eaa86ea866ea636ea4,
        0x16ea1f6e9fd6e9db6e9ba6e9986e9766e9556e9346e9126e8f16e8d06e8af6e8,
        0x8e6e86d6e84d6e82c6e80b6e7eb6e7cb6e7aa6e78a6e76a6e74a6e72a6e70a6e,
        0x6eb6e6cb6e6ab6e68c6e66d6e64d6e62e6e60f6e5f06e5d16e5b26e5936e5756,
        0xe5566e5386e5196e4fb6e4dc6e4be6e4a06e4826e4646e4466e4296e40b6e3ed,
        0x6e3d06e3b26e3956e3786e35a6e33d6e3206e3036e2e66e2ca6e2ad6e2906e27,
        0x46e2576e23b6e21e6e2026e1e66e1ca6e1ae6e1926e1766e15a6e13f6e1236e1,
        0x076e0ec6e0d06e0b56e09a6e07f6e0636e0486e02d6e0136dff86dfdd6dfc26d,
        0xfa86df8d6df736df586df3e6df246df0a6def06ded66debc6dea26de886de6e6,
        0xde556de3b6de226de086ddef6ddd56ddbc6dda36dd8a6dd716dd586dd3f6dd26,
        0x6dd0d6dcf56dcdc6dcc46dcab6dc936dc7a6dc626dc4a6dc326dc1a6dc026dbe,
        0xa6dbd26dbba6dba26db8b6db736db5c6db446db2d6db156dafe6dae76dad06da,
        0xb96daa26da8b6da746da5d6da466da306da196da026d9ec6d9d56d9bf6d9a96d,
        0x9936d97c6d9666d9506d93a6d9246d90e6d8f96d8e36d8cd6d8b86d8a26d88d6,
        0xd8776d8626d84d6d8376d8226d80d6d7f86d7e36d7ce6d7b96d7a46d7906d77b,
        0x6d7666d7526d73d6d7296d7146d7006d6ec6d6d76d6c36d6af6d69b6d6876d67,
        0x36d65f6d64c6d6386d6246d6116d5fd6d5ea6d5d66d5c36d5af6d59c6d5896d5,
        0x766d5636d5506d53d6d52a6d5176d5046d4f16d4df6d4cc6d4b96d4a76d4946d,
        0x4826d4706d45d6d44b6d4396d4276d4156d4036d3f16d3df6d3cd6d3bb6d3aa6,
        0xd3986d3866d3756d3636d3526d3406d32f6d31e6d30d6d2fb6d2ea6d2d96d2c8,
        0x6d2b76d2a66d2966d2856d2746d2636d2536d2426d2326d2216d2116d2006d1f,
        0x06d1e06d1d06d1c06d1af6d19f6d18f6d1806d1706d1606d1506d1406d1316d1,
        0x216d1126d1026d0f36d0e36d0d46d0c56d0b56d0a66d0976d0886d0796d06a6d,
        0x05b6d04c6d03e6d02f6d0206d0126d0036cff46cfe66cfd76cfc96cfbb6cfac6,
        0xcf9e6cf906cf826cf746cf666cf586cf4a6cf3c6cf2e6cf216cf136cf056cef8,
        0x6ceea6cedd6cecf6cec26ceb46cea76ce9a6ce8d6ce806ce736ce656ce596ce4,
        0xc6ce3f6ce326ce256ce186ce0c6cdff6cdf36cde66cdda6cdcd6cdc16cdb46cd,
        0xa86cd9c6cd906cd846cd786cd6c6cd606cd546cd486cd3c6cd306cd256cd196c,
        0xd0d6cd026ccf66cceb6cce06ccd46ccc96ccbe6ccb36cca76cc9c6cc916cc866,
        0xcc7b6cc706cc666cc5b6cc506cc456cc3b6cc306cc266cc1b6cc116cc066cbfc,
        0x6cbf26cbe86cbdd6cbd36cbc96cbbf6cbb56cbab6cba16cb986cb8e6cb846cb7,
        0xa6cb716cb676cb5e6cb546cb4b6cb416cb386cb2f6cb266cb1d6cb136cb0a6cb,
        0x016caf86caef6cae76cade6cad56cacc6cac46cabb6cab36caaa6caa26ca996c,
        0xa916ca896ca806ca786ca706ca686ca606ca586ca506ca486ca406ca386ca316,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9676c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9156c90f6c90a6c9046c8ff6c8fa6c8f56c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 209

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
        checkHeight grid (reachTick 146 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 209 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 209 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 209 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 209 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 209 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 209 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P209
