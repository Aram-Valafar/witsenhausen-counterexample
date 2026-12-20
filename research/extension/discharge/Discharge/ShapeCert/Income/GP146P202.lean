import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f37a7cb7a7897a72e7a6bb7a6327a5917a4dd7a4157a33b7a2507a15,
        0x97a05479f4279e2679d0279bd679aa57996e79831796f3795b27946e79329791,
        0xe4790a078f5b78e1778cd478b9378a5478918787dd786a57856f7843c7830c78,
        0x1de780b577f8d77e6977d4877c2a77b0f779f7778e2777d1776c2775b7774ae7,
        0x73a9772a6771a7770aa76fb176eba76dc576cd476be576af976a107692876844,
        0x7676276683765a6764cb763f37631c7624976177760a875fda75f0f75e4675d7,
        0xf75cba75bf775b3575a76759b9758fd758437578b756d5756207556d754bc754,
        0x0c7535e752b2752077515d750b57500f74f6a74ec774e2574d8474ce474c4674,
        0xba974b0e74a74749db74943748ad7481874784746f17465f745ce7453f744b17,
        0x4423743977430c74282741f974171740ea7406373fde73f5a73ed773e5573dd3,
        0x73d5373cd373c5573bd773b5a73ade73a63739e87396f738f67387e738077379,
        0x07371a736a673631735be7354b734d973468733f87338873319732aa7323c731,
        0xcf73163730f77308c7302172fb772f4e72ee672e7e72e1672daf72d4972ce372,
        0xc7e72c1a72bb672b5272af072a8d72a2c729ca7296a7290a728aa7284b727ec7,
        0x278e72730726d3726777261b725bf7256472509724af72455723fc723a37234a,
        0x722f37229b72244721ed7219772141720ec720977204271fee71f9a71f4771ef,
        0x471ea271e5071dfe71dac71d5b71d0b71cbb71c6b71c1b71bcc71b7d71b2f71a,
        0xe171a9371a46719f9719ac7196071914718c97187d71832717e87179d7175371,
        0x70a716c1716787162f715e67159e715577150f714c8714817143b713f4713ae7,
        0x136971323712de712997125571211711cd711897114671102710bf7107d7103b,
        0x70ff870fb770f7570f3470ef370eb270e7270e3170df170db170d7270d3370cf,
        0x470cb570c7670c3870bfa70bbc70b7f70b4170b0470ac770a8a70a4e70a12709,
        0xd67099a7095e70923708e8708ad7087270838707fe707c47078a707507071770,
        0x6de706a57066c70633705fb705c37058b705537051b704e4704ad704767043f7,
        0x0408703d27039c7036670330702fa702c57028f7025a70225701f1701bc70188,
        0x701537011f700eb700b870084700517001e6ffeb6ffb86ff856ff536ff206fee,
        0xe6febc6fe8a6fe596fe276fdf66fdc56fd946fd636fd326fd026fcd16fca16fc,
        0x716fc416fc116fbe26fbb26fb836fb546fb256faf66fac76fa996fa6a6fa3c6f,
        0xa0e6f9e06f9b26f9846f9576f9296f8fc6f8cf6f8a26f8756f8496f81c6f7f06,
        0xf7c36f7976f76b6f73f6f7146f6e86f6bd6f6916f6666f63b6f6106f5e56f5bb,
        0x6f5906f5666f53b6f5116f4e76f4bd6f4946f46a6f4406f4176f3ee6f3c56f39,
        0xc6f3736f34a6f3216f2f96f2d06f2a86f2806f2586f2306f2086f1e06f1b96f1,
        0x916f16a6f1436f11c6f0f56f0ce6f0a76f0806f05a6f0336f00d6efe76efc06e,
        0xf9a6ef756ef4f6ef296ef046eede6eeb96ee946ee6e6ee496ee246ee006eddb6,
        0xedb66ed926ed6d6ed496ed256ed016ecdd6ecb96ec956ec726ec4e6ec2b6ec07,
        0x6ebe46ebc16eb9e6eb7b6eb586eb356eb126eaf06eacd6eaab6ea896ea666ea4,
        0x46ea226ea006e9df6e9bd6e99b6e97a6e9586e9376e9166e8f56e8d46e8b36e8,
        0x926e8716e8506e8306e80f6e7ef6e7ce6e7ae6e78e6e76e6e74e6e72e6e70e6e,
        0x6ef6e6cf6e6af6e6906e6716e6516e6326e6136e5f46e5d56e5b66e5986e5796,
        0xe55a6e53c6e51d6e4ff6e4e16e4c36e4a46e4866e4696e44b6e42d6e40f6e3f2,
        0x6e3d46e3b76e3996e37c6e35f6e3426e3256e3086e2eb6e2ce6e2b16e2956e27,
        0x86e25c6e23f6e2236e2076e1eb6e1cf6e1b36e1976e17b6e15f6e1436e1286e1,
        0x0c6e0f16e0d56e0ba6e09f6e0846e0686e04d6e0326e0186dffd6dfe26dfc76d,
        0xfad6df926df786df5d6df436df296df0f6def56dedb6dec16dea76de8d6de736,
        0xde5a6de406de276de0d6ddf46dddb6ddc16dda86dd8f6dd766dd5d6dd446dd2b,
        0x6dd136dcfa6dce16dcc96dcb06dc986dc806dc676dc4f6dc376dc1f6dc076dbe,
        0xf6dbd76dbbf6dba86db906db786db616db496db326db1b6db036daec6dad56da,
        0xbe6daa76da906da796da626da4c6da356da1e6da086d9f16d9db6d9c56d9ae6d,
        0x9986d9826d96c6d9566d9406d92a6d9146d8fe6d8e86d8d36d8bd6d8a86d8926,
        0xd87d6d8676d8526d83d6d8286d8126d7fd6d7e86d7d36d7bf6d7aa6d7956d780,
        0x6d76c6d7576d7436d72e6d71a6d7056d6f16d6dd6d6c96d6b56d6a16d68d6d67,
        0x96d6656d6516d63d6d62a6d6166d6036d5ef6d5dc6d5c86d5b56d5a26d58e6d5,
        0x7b6d5686d5556d5426d52f6d51c6d50a6d4f76d4e46d4d16d4bf6d4ac6d49a6d,
        0x4876d4756d4636d4516d43e6d42c6d41a6d4086d3f66d3e46d3d26d3c16d3af6,
        0xd39d6d38c6d37a6d3696d3576d3466d3346d3236d3126d3016d2f06d2df6d2cd,
        0x6d2bd6d2ac6d29b6d28a6d2796d2696d2586d2476d2376d2266d2166d2066d1f,
        0x56d1e56d1d56d1c56d1b56d1a56d1956d1856d1756d1656d1556d1466d1366d1,
        0x266d1176d1076d0f86d0e86d0d96d0ca6d0bb6d0ab6d09c6d08d6d07e6d06f6d,
        0x0606d0516d0436d0346d0256d0166d0086cff96cfeb6cfdc6cfce6cfc06cfb16,
        0xcfa36cf956cf876cf796cf6b6cf5d6cf4f6cf416cf336cf256cf186cf0a6cefc,
        0x6ceef6cee16ced46cec76ceb96ceac6ce9f6ce916ce846ce776ce6a6ce5d6ce5,
        0x06ce436ce376ce2a6ce1d6ce106ce046cdf76cdeb6cdde6cdd26cdc56cdb96cd,
        0xad6cda16cd946cd886cd7c6cd706cd646cd586cd4c6cd416cd356cd296cd1d6c,
        0xd126cd066ccfb6ccef6cce46ccd96cccd6ccc26ccb76ccac6cca16cc966cc8b6,
        0xcc806cc756cc6a6cc5f6cc546cc4a6cc3f6cc346cc2a6cc1f6cc156cc0a6cc00,
        0x6cbf66cbec6cbe16cbd76cbcd6cbc36cbb96cbaf6cba56cb9c6cb926cb886cb7,
        0xe6cb756cb6b6cb626cb586cb4f6cb456cb3c6cb336cb296cb206cb176cb0e6cb,
        0x056cafc6caf36caea6cae16cad96cad06cac76cabf6cab66caae6caa56ca9d6c,
        0xa946ca8c6ca846ca7c6ca736ca6b6ca636ca5b6ca536ca4b6ca436ca3c6ca346,
        0xca2c6ca256ca1d6ca156ca0e6ca066c9ff6c9f86c9f06c9e96c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9aa6c9a36c99d6c9966c9906c9896c9836c97,
        0xc6c9766c9706c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2d6c9286c9226c91d6c9176c9116c90c6c9076c9016c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bc6c8b86c8b36c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8956c8916c88d6c8896c8866c8826c87e6c87a,
        0x6c8776c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f97a7df7a7aa7a75c7a6f57a6767a5e17a5367a4787a3a77a2c57a1d47a0d,
        0x579fca79eb379d9379c6b79b3c79a08798ce79790796517950f793ca79285791,
        0x4078ffc78eb878d7478c3278af2789b4788797873f78608784d4783a37827478,
        0x1487802077efa77dd777cb877b9b77a827796c77859777497763c775327742b7,
        0x732777226771287702d76f3476e3f76d4c76c5c76b6e76a847699b768b6767d2,
        0x766f276614765387645e76387762b2761df7610f7604075f7475eaa75de275d1,
        0xc75c5875b9675ad575a177595a758a0757e77572f7567a755c67551475464753,
        0xb5753087525c751b2751097506274fbc74f1874e7574dd474d3474c9574bf874,
        0xb5b74ac174a277498f748f874862747cd7473a746a87461674586744f77446a7,
        0x43dd74351742c77423d741b47412d740a67402173f9c73f1873e9673e1473d93,
        0x73d1373c9473c1673b9873b1c73aa073a25739ab73932738ba73842737cb7375,
        0x5736e07366b735f87358573512734a173430733c073350732e17327373206731,
        0x997312d730c17305772fec72f8372f1a72eb172e4a72de372d7c72d1672cb172,
        0xc4c72be872b8472b2172abe72a5c729fb7299a72939728da7287a7281b727bd7,
        0x275f72702726a572649725ed7259172536724dc7248272428723cf723777231e,
        0x722c77226f72218721c27216c72116720c17206d7201871fc471f7171f1e71ec,
        0xb71e7971e2771dd571d8471d3371ce371c9371c4371bf471ba571b5671b0871a,
        0xba71a6d71a1f719d3719867193a718ee718a3718587180d717c3717787172f71,
        0x6e57169c716537160b715c27157a71533714ec714a57145e71417713d17138b7,
        0x134671301712bc7127771233711ef711ab7116771124710e17109e7105c71019,
        0x70fd870f9670f5470f1370ed270e9270e5170e1170dd170d9270d5270d1370cd,
        0x470c9670c5770c1970bdb70b9d70b6070b2370ae670aa970a6c70a30709f4709,
        0xb87097c7094170906708cb70890708557081b707e1707a77076d70734706fa70,
        0x6c1706887065070617705df705a77056f7053770500704c8704917045a704247,
        0x03ed703b7703817034b70315702df702aa70275702407020b701d6701a27016d,
        0x7013970105700d17009e7006a70037700046ffd16ff9e6ff6c6ff396ff076fed,
        0x56fea36fe716fe406fe0e6fddd6fdac6fd7b6fd4a6fd1a6fce96fcb96fc896fc,
        0x596fc296fbf96fbca6fb9a6fb6b6fb3c6fb0d6fade6fab06fa816fa536fa256f,
        0x9f76f9c96f99b6f96e6f9406f9136f8e66f8b96f88c6f85f6f8326f8066f7da6,
        0xf7ad6f7816f7556f72a6f6fe6f6d26f6a76f67c6f6516f6266f5fb6f5d06f5a5,
        0x6f57b6f5516f5266f4fc6f4d26f4a86f47f6f4556f42c6f4026f3d96f3b06f38,
        0x76f35e6f3366f30d6f2e56f2bc6f2946f26c6f2446f21c6f1f46f1cc6f1a56f1,
        0x7e6f1566f12f6f1086f0e16f0ba6f0936f06d6f0466f0206effa6efd46efad6e,
        0xf886ef626ef3c6ef166eef16eecb6eea66ee816ee5c6ee376ee126eded6edc96,
        0xeda46ed806ed5b6ed376ed136ecef6eccb6eca76ec836ec606ec3c6ec196ebf6,
        0x6ebd26ebaf6eb8c6eb696eb466eb246eb016eadf6eabc6ea9a6ea786ea556ea3,
        0x36ea116e9f06e9ce6e9ac6e98b6e9696e9486e9266e9056e8e46e8c36e8a26e8,
        0x816e8616e8406e81f6e7ff6e7df6e7be6e79e6e77e6e75e6e73e6e71e6e6fe6e,
        0x6df6e6bf6e6a06e6806e6616e6426e6236e6046e5e56e5c66e5a76e5886e56a6,
        0xe54b6e52d6e50e6e4f06e4d26e4b46e4956e4786e45a6e43c6e41e6e4006e3e3,
        0x6e3c56e3a86e38b6e36e6e3506e3336e3166e2f96e2dd6e2c06e2a36e2876e26,
        0xa6e24e6e2316e2156e1f96e1dd6e1c16e1a56e1896e16d6e1516e1366e11a6e0,
        0xfe6e0e36e0c86e0ac6e0916e0766e05b6e0406e0256e00a6dfef6dfd56dfba6d,
        0xfa06df856df6b6df506df366df1c6df026dee86dece6deb46de9a6de806de676,
        0xde4d6de336de1a6de016dde76ddce6ddb56dd9c6dd836dd6a6dd516dd386dd1f,
        0x6dd066dcee6dcd56dcbd6dca46dc8c6dc746dc5b6dc436dc2b6dc136dbfb6dbe,
        0x36dbcb6dbb46db9c6db846db6d6db556db3e6db266db0f6daf86dae16daca6da,
        0xb36da9c6da856da6e6da576da406da2a6da136d9fd6d9e66d9d06d9b96d9a36d,
        0x98d6d9776d9616d94b6d9356d91f6d9096d8f36d8de6d8c86d8b26d89d6d8876,
        0xd8726d85d6d8476d8326d81d6d8086d7f36d7de6d7c96d7b46d79f6d78b6d776,
        0x6d7616d74d6d7386d7246d7106d6fb6d6e76d6d36d6bf6d6ab6d6976d6836d66,
        0xf6d65b6d6476d6346d6206d60c6d5f96d5e56d5d26d5bf6d5ab6d5986d5856d5,
        0x726d55f6d54c6d5396d5266d5136d5006d4ed6d4db6d4c86d4b66d4a36d4916d,
        0x47e6d46c6d45a6d4476d4356d4236d4116d3ff6d3ed6d3db6d3ca6d3b86d3a66,
        0xd3946d3836d3716d3606d34e6d33d6d32c6d31a6d3096d2f86d2e76d2d66d2c5,
        0x6d2b46d2a36d2926d2826d2716d2606d2506d23f6d22f6d21e6d20e6d1fd6d1e,
        0xd6d1dd6d1cd6d1bd6d1ad6d19d6d18d6d17d6d16d6d15d6d14d6d13e6d12e6d1,
        0x1e6d10f6d0ff6d0f06d0e16d0d16d0c26d0b36d0a46d0956d0866d0776d0686d,
        0x0596d04a6d03b6d02c6d01e6d00f6d0016cff26cfe46cfd56cfc76cfb96cfaa6,
        0xcf9c6cf8e6cf806cf726cf646cf566cf486cf3a6cf2c6cf1f6cf116cf036cef6,
        0x6cee86cedb6cecd6cec06ceb36cea56ce986ce8b6ce7e6ce716ce646ce576ce4,
        0xa6ce3d6ce306ce236ce176ce0a6cdfd6cdf16cde46cdd86cdcc6cdbf6cdb36cd,
        0xa76cd9a6cd8e6cd826cd766cd6a6cd5e6cd526cd476cd3b6cd2f6cd236cd186c,
        0xd0c6cd016ccf56ccea6ccde6ccd36ccc86ccbc6ccb16cca66cc9b6cc906cc856,
        0xcc7a6cc6f6cc646cc5a6cc4f6cc446cc3a6cc2f6cc256cc1a6cc106cc056cbfb,
        0x6cbf16cbe76cbdc6cbd26cbc86cbbe6cbb46cbaa6cba06cb976cb8d6cb836cb7,
        0x96cb706cb666cb5d6cb536cb4a6cb416cb376cb2e6cb256cb1c6cb136cb0a6cb,
        0x016caf86caef6cae66cadd6cad46cacc6cac36caba6cab26caa96caa16ca986c,
        0xa906ca886ca806ca776ca6f6ca676ca5f6ca576ca4f6ca476ca406ca386ca306,
        0xca286ca216ca196ca126ca0a6ca036c9fb6c9f46c9ed6c9e66c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b46c9ae6c9a76c9a06c99a6c9936c98c6c9866c97f6c97,
        0x96c9736c96c6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9306c9,
        0x2b6c9256c91f6c91a6c9146c90f6c9096c9046c8ff6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8986c8936c88f6c88b6c8886c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8476c8456c8426c83f6c83d6c83a6c8376c8356c8326c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 202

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
        checkHeight grid (reachTick 146 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 202 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 202 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 202 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 202 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 202 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 202 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P202
