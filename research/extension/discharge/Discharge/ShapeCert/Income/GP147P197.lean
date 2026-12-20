import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793fa793e6793c67939a793617931c792cb7927079209791987911c7909,
        0x87900a78f7378ed478e2e78d8178cce78c1478b5578a91789c9788fc7882b787,
        0x5778681785a7784cc783ee7830f7822e7814d7806a77f8877ea477dc077cdd77,
        0xbf977b1677a33779517786f7778e776ae775cf774f177414773387725e771847,
        0x70ac76fd576f0076e2b76d5976c8776bb876ae976a1d7695176888767bf766f8,
        0x766337656f764ad763ec7632d7626f761b3760f87603f75f8775ed075e1b75d6,
        0x875cb575c0575b5575aa7759fb75950758a6757fd75756756b07560b75568754,
        0xc57542475385752e675249751ad751127507874fdf74f4874eb274e1c74d8874,
        0xcf574c6374bd274b4274ab474a26749997490d74882747f87476f746e8746607,
        0x45da74555744d17444e743cb7434a742c974249741ca7414c740ce7405273fd6,
        0x73f5b73ee173e6873def73d7773d0073c8a73c1473ba073b2b73ab873a45739d,
        0x373962738f27388273812737a473736736c87365c735f0735847351a734af734,
        0x46733dd733757330d732a67323f731d9731747310f730aa7304772fe372f8172,
        0xf1e72ebd72e5c72dfb72d9b72d3b72cdc72c7e72c2072bc272b6572b0872aac7,
        0x2a51729f57299b72940728e67288d72834727dc727847272c726d57267e72628,
        0x725d27257c72527724d37247e7242b723d77238472331722df7228d7223c721e,
        0xb7219a72149720f9720aa7205a7200b71fbd71f6f71f2171ed371e8671e3971d,
        0xed71da171d5571d0971cbe71c7371c2971bdf71b9571b4b71b0271ab971a7171,
        0xa28719e071999719517190a718c37187d71837717f1717ab7176671721716dc7,
        0x16987165371610715cc715887154571503714c07147e7143c713fa713b871377,
        0x71336712f5712b57127571235711f5711b57117671137710f8710ba7107b7103,
        0xd7100070fc270f8570f4770f0b70ece70e9170e5570e1970ddd70da270d6770d,
        0x2b70cf170cb670c7b70c4170c0770bcd70b9470b5a70b2170ae870aaf70a7670,
        0xa3e70a06709ce709967095e70927708f0708b9708827084b70815707df707a87,
        0x07737073d70707706d27069d7066870633705fe705ca70596705627052e704fa,
        0x704c770493704607042d703fa703c7703957036270330702fe702cc7029b7026,
        0x97023870206701d5701a5701747014370113700e3700b27008270053700236ff,
        0xf46ffc46ff956ff666ff376ff086feda6feab6fe7d6fe4f6fe216fdf36fdc56f,
        0xd986fd6a6fd3d6fd106fce36fcb66fc896fc5d6fc306fc046fbd86fbac6fb806,
        0xfb546fb286fafd6fad16faa66fa7b6fa506fa256f9fb6f9d06f9a56f97b6f951,
        0x6f9276f8fd6f8d36f8a96f8806f8566f82d6f8046f7db6f7b26f7896f7606f73,
        0x86f70f6f6e76f6bf6f6976f66f6f6476f61f6f5f76f5d06f5a86f5816f55a6f5,
        0x336f50c6f4e56f4be6f4986f4716f44b6f4256f3fe6f3d86f3b26f38d6f3676f,
        0x3416f31c6f2f66f2d16f2ac6f2876f2626f23d6f2186f1f46f1cf6f1ab6f1866,
        0xf1626f13e6f11a6f0f66f0d26f0ae6f08b6f0676f0446f0216effd6efda6efb7,
        0x6ef946ef716ef4f6ef2c6ef0a6eee76eec56eea36ee806ee5e6ee3c6ee1b6edf,
        0x96edd76edb66ed946ed736ed516ed306ed0f6ecee6eccd6ecac6ec8c6ec6b6ec,
        0x4a6ec2a6ec096ebe96ebc96eba96eb896eb696eb496eb296eb0a6eaea6eacb6e,
        0xaab6ea8c6ea6d6ea4d6ea2e6ea0f6e9f16e9d26e9b36e9946e9766e9576e9396,
        0xe91b6e8fc6e8de6e8c06e8a26e8846e8676e8496e82b6e80e6e7f06e7d36e7b5,
        0x6e7986e77b6e75e6e7416e7246e7076e6ea6e6ce6e6b16e6956e6786e65c6e63,
        0xf6e6236e6076e5eb6e5cf6e5b36e5976e57c6e5606e5446e5296e50d6e4f26e4,
        0xd76e4bb6e4a06e4856e46a6e44f6e4346e41a6e3ff6e3e46e3ca6e3af6e3956e,
        0x37a6e3606e3466e32c6e3126e2f86e2de6e2c46e2aa6e2906e2776e25d6e2446,
        0xe22a6e2116e1f86e1de6e1c56e1ac6e1936e17a6e1616e1496e1306e1176e0ff,
        0x6e0e66e0ce6e0b56e09d6e0856e06d6e0546e03c6e0246e00c6dff56dfdd6dfc,
        0x56dfad6df966df7e6df676df4f6df386df216df0a6def36dedb6dec46deae6de,
        0x976de806de696de526de3c6de256de0f6ddf86dde26ddcc6ddb56dd9f6dd896d,
        0xd736dd5d6dd476dd316dd1c6dd066dcf06dcdb6dcc56dcb06dc9a6dc856dc6f6,
        0xdc5a6dc456dc306dc1b6dc066dbf16dbdc6dbc76dbb26db9e6db896db756db60,
        0x6db4c6db376db236db0f6dafa6dae66dad26dabe6daaa6da966da826da6e6da5,
        0xb6da476da336da206da0c6d9f96d9e56d9d26d9bf6d9ac6d9986d9856d9726d9,
        0x5f6d94c6d9396d9276d9146d9016d8ee6d8dc6d8c96d8b76d8a46d8926d8806d,
        0x86e6d85b6d8496d8376d8256d8136d8016d7ef6d7dd6d7cc6d7ba6d7a86d7976,
        0xd7856d7746d7626d7516d7406d72e6d71d6d70c6d6fb6d6ea6d6d96d6c86d6b7,
        0x6d6a66d6966d6856d6746d6646d6536d6436d6326d6226d6116d6016d5f16d5e,
        0x16d5d16d5c16d5b16d5a16d5916d5816d5716d5616d5526d5426d5326d5236d5,
        0x136d5046d4f56d4e56d4d66d4c76d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x44f6d4406d4326d4236d4146d4066d3f76d3e96d3db6d3cc6d3be6d3b06d3a26,
        0xd3946d3856d3776d3696d35c6d34e6d3406d3326d3246d3176d3096d2fc6d2ee,
        0x6d2e16d2d36d2c66d2b96d2ab6d29e6d2916d2846d2776d26a6d25d6d2506d24,
        0x36d2376d22a6d21d6d2116d2046d1f76d1eb6d1df6d1d26d1c66d1ba6d1ad6d1,
        0xa16d1956d1896d17d6d1716d1656d1596d14d6d1426d1366d12a6d11f6d1136d,
        0x1086d0fc6d0f16d0e56d0da6d0cf6d0c46d0b86d0ad6d0a26d0976d08c6d0816,
        0xd0766d06c6d0616d0566d04b6d0416d0366d02c6d0216d0176d00d6d0026cff8,
        0x6cfee6cfe46cfda6cfcf6cfc56cfbc6cfb26cfa86cf9e6cf946cf8a6cf816cf7,
        0x76cf6e6cf646cf5b6cf516cf486cf3f6cf356cf2c6cf236cf1a6cf116cf086ce,
        0xff6cef66ceed6cee46cedc6ced36ceca6cec26ceb96ceb16cea86cea06ce976c,
        0xe8f6ce876ce7f6ce766ce6e6ce666ce5e6ce566ce4e6ce476ce3f6ce376ce2f6,
        0xce286ce206ce196ce116ce0a6ce026cdfb6cdf46cdec6cde56cdde6cdd76cdd0,
        0x6cdc96cdc26cdbb6cdb46cdae6cda76cda06cd9a6cd936cd8c6cd866cd806cd7,
        0x96cd736cd6d6cd666cd606cd5a6cd546cd4e6cd486cd426cd3c6cd376cd316cd,
        0x2b6cd256cd206cd1a6cd156cd0f6cd0a6cd056ccff6ccfa6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd26cccd6ccc96ccc46ccbf6ccbb6ccb66ccb26ccae6,
        0xcca96cca56cca16cc9c6cc986cc946cc906cc8c6cc886cc856cc816cc7d6cc79,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fd793f0793d6793b07937d7933e792f47929e7923c791d07915a790da7905,
        0x178fbe78f2378e8178dd778d2778c7178bb478af278a2c7896278893787c1786,
        0xeb78613785397845c7837e7829e781bd780db77ff877f1577e3177d4e77c6a77,
        0xb8777aa4779c1778df777fe7771e7763e7755f77482773a5772ca771f0771177,
        0x704076f6a76e9576dc176cef76c1f76b5076a82769b6768ec768237675b76695,
        0x765d17650e7644c7638c762cd76210761557609b75fe275f2b75e7575dc175d0,
        0xe75c5d75bad75afe75a51759a5758fa75851757a9757027565d755b975516754,
        0x75753d47533575297751fa7515f750c57502b74f9374efd74e6774dd274d3e74,
        0xcac74c1a74b8a74afb74a6c749df74953748c77483d747b47472b746a47461d7,
        0x4598745137448f7440c7438a7430974289742097418b7410d740907401473f99,
        0x73f1e73ea473e2b73db373d3c73cc573c4f73bda73b6573af273a7f73a0c7399,
        0xb7392a738b97384a737db7376d736ff7369273626735ba7354f734e47347a734,
        0x11733a973341732d9732727320c731a673141730dc730787301572fb272f4f72,
        0xeed72e8c72e2b72dcb72d6b72d0c72cad72c4f72bf172b9372b3772ada72a7e7,
        0x2a23729c87296d72913728ba7286172808727b07275872700726a972653725fd,
        0x725a772552724fd724a87245472401723ad7235b72308722b67226472213721c,
        0x27217172121720d1720827203371fe471f9671f4871efa71ead71e6071e1371d,
        0xc771d7b71d2f71ce471c9971c4e71c0471bba71b7071b2771ade71a9571a4c71,
        0xa04719bc719757192e718e7718a07185a71814717ce7178971743716fe716ba7,
        0x167571631715ee715aa7156771524714e17149f7145d7141b713d97139871357,
        0x71316712d5712957125571215711d5711967115671118710d97109b7105c7101,
        0xe70fe170fa370f6670f2970eec70eb070e7370e3770dfb70dc070d8470d4970d,
        0x0e70cd370c9970c5e70c2470bea70bb070b7770b3d70b0470acb70a9370a5a70,
        0xa22709ea709b27097a709437090b708d47089d7086770830707fa707c37078d7,
        0x075870722706ed706b7706827064d70619705e4705b07057c7054870514704e0,
        0x704ad7047a7044670413703e1703ae7037c7034970317702e5702b3702827025,
        0x07021f701ee701bd7018c7015b7012b700fb700ca7009a7006b7003b7000b6ff,
        0xdc6ffad6ff7d6ff4e6ff206fef16fec26fe946fe666fe386fe0a6fddc6fdae6f,
        0xd816fd546fd266fcf96fccc6fca06fc736fc466fc1a6fbee6fbc26fb966fb6a6,
        0xfb3e6fb126fae76fabc6fa916fa666fa3b6fa106f9e56f9bb6f9906f9666f93c,
        0x6f9126f8e86f8be6f8956f86b6f8426f8186f7ef6f7c66f79d6f7756f74c6f72,
        0x36f6fb6f6d36f6ab6f6836f65b6f6336f60b6f5e46f5bc6f5956f56e6f5466f5,
        0x1f6f4f86f4d26f4ab6f4856f45e6f4386f4126f3eb6f3c56f3a06f37a6f3546f,
        0x32f6f3096f2e46f2bf6f2996f2746f24f6f22b6f2066f1e16f1bd6f1986f1746,
        0xf1506f12c6f1086f0e46f0c06f09d6f0796f0566f0326f00f6efec6efc96efa6,
        0x6ef836ef606ef3d6ef1b6eef86eed66eeb46ee916ee6f6ee4d6ee2b6ee0a6ede,
        0x86edc66eda56ed836ed626ed416ed206ecff6ecde6ecbd6ec9c6ec7b6ec5b6ec,
        0x3a6ec1a6ebf96ebd96ebb96eb996eb796eb596eb396eb196eafa6eada6eabb6e,
        0xa9b6ea7c6ea5d6ea3e6ea1f6ea006e9e16e9c26e9a46e9856e9676e9486e92a6,
        0xe90b6e8ed6e8cf6e8b16e8936e8756e8586e83a6e81c6e7ff6e7e16e7c46e7a7,
        0x6e78a6e76c6e74f6e7326e7166e6f96e6dc6e6bf6e6a36e6866e66a6e64e6e63,
        0x16e6156e5f96e5dd6e5c16e5a56e5896e56e6e5526e5366e51b6e5006e4e46e4,
        0xc96e4ae6e4936e4786e45d6e4426e4276e40c6e3f16e3d76e3bc6e3a26e3886e,
        0x36d6e3536e3396e31f6e3056e2eb6e2d16e2b76e29d6e2846e26a6e2506e2376,
        0xe21e6e2046e1eb6e1d26e1b96e1a06e1876e16e6e1556e13c6e1246e10b6e0f2,
        0x6e0da6e0c16e0a96e0916e0796e0606e0486e0306e0186e0016dfe96dfd16dfb,
        0x96dfa26df8a6df736df5b6df446df2d6df156defe6dee76ded06deb96dea26de,
        0x8b6de746de5e6de476de316de1a6de046dded6ddd76ddc16ddaa6dd946dd7e6d,
        0xd686dd526dd3c6dd266dd116dcfb6dce56dcd06dcba6dca56dc8f6dc7a6dc656,
        0xdc506dc3a6dc256dc106dbfb6dbe66dbd26dbbd6dba86db936db7f6db6a6db56,
        0x6db416db2d6db196db046daf06dadc6dac86dab46daa06da8c6da786da656da5,
        0x16da3d6da2a6da166da036d9ef6d9dc6d9c86d9b56d9a26d98f6d97c6d9696d9,
        0x566d9436d9306d91d6d90a6d8f86d8e56d8d36d8c06d8ae6d89b6d8896d8776d,
        0x8646d8526d8406d82e6d81c6d80a6d7f86d7e66d7d56d7c36d7b16d7a06d78e6,
        0xd77d6d76b6d75a6d7486d7376d7266d7156d7046d6f36d6e16d6d16d6c06d6af,
        0x6d69e6d68d6d67d6d66c6d65b6d64b6d63a6d62a6d61a6d6096d5f96d5e96d5d,
        0x96d5c96d5b96d5a96d5996d5896d5796d5696d55a6d54a6d53a6d52b6d51b6d5,
        0x0c6d4fc6d4ed6d4de6d4ce6d4bf6d4b06d4a16d4926d4836d4746d4656d4566d,
        0x4486d4396d42a6d41c6d40d6d3ff6d3f06d3e26d3d36d3c56d3b76d3a96d39b6,
        0xd38c6d37e6d3706d3636d3556d3476d3396d32b6d31e6d3106d3026d2f56d2e7,
        0x6d2da6d2cd6d2bf6d2b26d2a56d2986d28b6d27e6d2706d2646d2576d24a6d23,
        0xd6d2306d2246d2176d20a6d1fe6d1f16d1e56d1d86d1cc6d1c06d1b36d1a76d1,
        0x9b6d18f6d1836d1776d16b6d15f6d1536d1476d13c6d1306d1246d1196d10d6d,
        0x1026d0f66d0eb6d0e06d0d46d0c96d0be6d0b36d0a86d09d6d0926d0876d07c6,
        0xd0716d0666d05b6d0516d0466d03c6d0316d0276d01c6d0126d0076cffd6cff3,
        0x6cfe96cfdf6cfd56cfca6cfc06cfb76cfad6cfa36cf996cf8f6cf866cf7c6cf7,
        0x26cf696cf5f6cf566cf4d6cf436cf3a6cf316cf286cf1e6cf156cf0c6cf036ce,
        0xfa6cef26cee96cee06ced76cecf6cec66cebd6ceb56ceac6cea46ce9c6ce936c,
        0xe8b6ce836ce7b6ce726ce6a6ce626ce5a6ce526ce4b6ce436ce3b6ce336ce2c6,
        0xce246ce1c6ce156ce0d6ce066cdff6cdf76cdf06cde96cde26cddb6cdd46cdcc,
        0x6cdc66cdbf6cdb86cdb16cdaa6cda46cd9d6cd966cd906cd896cd836cd7c6cd7,
        0x66cd706cd696cd636cd5d6cd576cd516cd4b6cd456cd3f6cd396cd346cd2e6cd,
        0x286cd236cd1d6cd186cd126cd0d6cd076cd026ccfd6ccf86ccf26cced6cce86c,
        0xce36ccde6ccd96ccd56ccd06cccb6ccc66ccc26ccbd6ccb96ccb46ccb06ccab6,
        0xcca76cca36cc9f6cc9a6cc966cc926cc8e6cc8a6cc866cc836cc7f6cc7b6cc77,
        0x6cc746cc706cc6d6cc696cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc396cc376cc346cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 197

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
        checkHeight grid (reachTick 147 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 197 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 197 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 197 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 197 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 197 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 197 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P197
