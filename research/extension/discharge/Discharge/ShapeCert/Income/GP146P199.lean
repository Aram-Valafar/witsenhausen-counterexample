import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf779bdc79bae79b7079b2079ac079a4f799d079942798a6797fd7974,
        0x979689795bf794eb7940f7932a792407914f7905878f5c78e5e78d5b78c5478b,
        0x4c78a4178935788287871a7860c784fd783ef782e1781d5780c877fbd77eb377,
        0xdaa77ca377b9d77a997799777897777987769b775a1774a8773b2772bd771cb7,
        0x70db76fec76f0176e1776d2f76c4a76b6676a85769a5768c8767ed767147663d,
        0x7656876495763c4762f5762287615d7609375fcc75f0675e4275d8075cc075c0,
        0x275b4575a8a759d07591875862757ae756fb7564975599754eb7543e75393752,
        0xe9752417519a750f47505074fad74f0b74e6b74dcc74d2e74c9274bf774b5d74,
        0xac474a2c74996749017486d747da74748746b8746287459a7450c74480743f47,
        0x436a742e174258741d17414b740c57404173fbd73f3a73eb973e3873db873d38,
        0x73cba73c3d73bc073b4573aca73a50739d67395e738e67386f737f9737837370,
        0xf7369b73627735b573543734d273462733f27338373314732a77323a731cd731,
        0x62730f67308c7302272fb972f5072ee872e8172e1a72db372d4e72ce972c8472,
        0xc2072bbd72b5a72af772a9572a34729d37297372913728b472855727f7727997,
        0x273c726e07268372628725cc7257172517724bd724647240b723b27235a72302,
        0x722ab72254721fe721a872152720fd720a8720547200071fad71f5a71f0771eb,
        0x571e6371e1171dc071d6f71d1f71ccf71c7f71c3071be171b9271b4471af671a,
        0xa971a5b71a0f719c2719767192a718df7189471849717fe717b47176a7172171,
        0x6d77168f71646715fe715b67156e71527714e071499714527140c713c6713817,
        0x133c712f7712b27126d71229711e5711a27115e7111b710d8710967105471012,
        0x70fd070f8e70f4d70f0c70ecb70e8b70e4b70e0b70dcb70d8c70d4c70d0d70cc,
        0xf70c9070c5270c1470bd670b9870b5b70b1e70ae170aa470a6870a2c709f0709,
        0xb4709797093d70902708c77088d7085270818707de707a47076b70731706f870,
        0x6bf706867064e70615705dd705a57056d70536704fe704c77049070459704237,
        0x03ec703b6703807034a70315702df702aa70275702407020b701d6701a27016e,
        0x7013a70106700d27009f7006b70038700056ffd26ffa06ff6d6ff3b6ff096fed,
        0x76fea56fe736fe426fe106fddf6fdae6fd7d6fd4c6fd1c6fceb6fcbb6fc8b6fc,
        0x5b6fc2b6fbfc6fbcc6fb9d6fb6e6fb3f6fb106fae16fab36fa846fa566fa286f,
        0x9fa6f9cc6f99e6f9716f9436f9166f8e96f8bc6f88f6f8626f8366f8096f7dd6,
        0xf7b16f7856f7596f72d6f7026f6d66f6ab6f6806f6556f62a6f5ff6f5d46f5aa,
        0x6f57f6f5556f52b6f5016f4d76f4ad6f4836f45a6f4306f4076f3de6f3b56f38,
        0xc6f3636f33a6f3126f2e96f2c16f2996f2716f2496f2216f1f96f1d26f1aa6f1,
        0x836f15b6f1346f10d6f0e66f0bf6f0996f0726f04c6f0256efff6efd96efb36e,
        0xf8d6ef676ef416ef1c6eef66eed16eeac6ee876ee616ee3d6ee186edf36edce6,
        0xedaa6ed856ed616ed3d6ed196ecf56ecd16ecad6ec896ec666ec426ec1f6ebfb,
        0x6ebd86ebb56eb926eb6f6eb4c6eb2a6eb076eae56eac26eaa06ea7e6ea5c6ea3,
        0x96ea186e9f66e9d46e9b26e9916e96f6e94e6e92d6e90b6e8ea6e8c96e8a86e8,
        0x886e8676e8466e8266e8056e7e56e7c56e7a46e7846e7646e7446e7256e7056e,
        0x6e56e6c66e6a66e6876e6676e6486e6296e60a6e5eb6e5cc6e5ad6e58f6e5706,
        0xe5526e5336e5156e4f66e4d86e4ba6e49c6e47e6e4606e4426e4256e4076e3ea,
        0x6e3cc6e3af6e3916e3746e3576e33a6e31d6e3006e2e36e2c76e2aa6e28d6e27,
        0x16e2546e2386e21c6e1ff6e1e36e1c76e1ab6e18f6e1746e1586e13c6e1216e1,
        0x056e0ea6e0ce6e0b36e0986e07d6e0626e0476e02c6e0116dff66dfdb6dfc16d,
        0xfa66df8c6df716df576df3d6df236df096deee6ded46debb6dea16de876de6d6,
        0xde546de3a6de216de076ddee6ddd56ddbc6dda26dd896dd706dd576dd3f6dd26,
        0x6dd0d6dcf46dcdc6dcc36dcab6dc936dc7a6dc626dc4a6dc326dc1a6dc026dbe,
        0xa6dbd26dbba6dba36db8b6db736db5c6db446db2d6db166daff6dae76dad06da,
        0xb96daa26da8b6da746da5e6da476da306da1a6da036d9ed6d9d66d9c06d9aa6d,
        0x9946d97d6d9676d9516d93b6d9256d9106d8fa6d8e46d8ce6d8b96d8a36d88e6,
        0xd8786d8636d84e6d8396d8246d80e6d7f96d7e46d7cf6d7bb6d7a66d7916d77c,
        0x6d7686d7536d73f6d72a6d7166d7026d6ed6d6d96d6c56d6b16d69d6d6896d67,
        0x56d6616d64e6d63a6d6266d6136d5ff6d5ec6d5d86d5c56d5b26d59e6d58b6d5,
        0x786d5656d5526d53f6d52c6d5196d5066d4f46d4e16d4ce6d4bc6d4a96d4976d,
        0x4846d4726d4606d44e6d43b6d4296d4176d4056d3f36d3e26d3d06d3be6d3ac6,
        0xd39b6d3896d3776d3666d3546d3436d3326d3206d30f6d2fe6d2ed6d2dc6d2cb,
        0x6d2ba6d2a96d2986d2886d2776d2666d2566d2456d2346d2246d2146d2036d1f,
        0x36d1e36d1d36d1c26d1b26d1a26d1926d1836d1736d1636d1536d1436d1346d1,
        0x246d1156d1056d0f66d0e66d0d76d0c86d0b96d0a96d09a6d08b6d07c6d06d6d,
        0x05e6d0506d0416d0326d0236d0156d0066cff86cfe96cfdb6cfcc6cfbe6cfb06,
        0xcfa16cf936cf856cf776cf696cf5b6cf4d6cf3f6cf326cf246cf166cf086cefb,
        0x6ceed6cee06ced26cec56ceb86ceaa6ce9d6ce906ce836ce766ce696ce5c6ce4,
        0xf6ce426ce356ce286ce1c6ce0f6ce026cdf66cde96cddd6cdd06cdc46cdb86cd,
        0xac6cd9f6cd936cd876cd7b6cd6f6cd636cd576cd4b6cd3f6cd346cd286cd1c6c,
        0xd116cd056ccfa6ccee6cce36ccd86cccc6ccc16ccb66ccab6cca06cc956cc8a6,
        0xcc7f6cc746cc696cc5e6cc536cc496cc3e6cc336cc296cc1e6cc146cc0a6cbff,
        0x6cbf56cbeb6cbe16cbd66cbcc6cbc26cbb86cbae6cba56cb9b6cb916cb876cb7,
        0xe6cb746cb6a6cb616cb576cb4e6cb456cb3b6cb326cb296cb206cb166cb0d6cb,
        0x046cafb6caf36caea6cae16cad86cacf6cac76cabe6cab66caad6caa56ca9c6c,
        0xa946ca8b6ca836ca7b6ca736ca6b6ca636ca5b6ca536ca4b6ca436ca3b6ca336,
        0xca2c6ca246ca1c6ca156ca0d6ca066c9ff6c9f76c9f06c9e96c9e26c9da6c9d3,
        0x6c9cc6c9c56c9be6c9b76c9b16c9aa6c9a36c99c6c9966c98f6c9896c9826c97,
        0xc6c9766c96f6c9696c9636c95d6c9566c9506c94a6c9446c93f6c9396c9336c9,
        0x2d6c9286c9226c91c6c9176c9116c90c6c9066c9016c8fc6c8f76c8f26c8ec6c,
        0x8e76c8e26c8dd6c8d86c8d46c8cf6c8ca6c8c56c8c16c8bc6c8b86c8b36c8af6,
        0xc8aa6c8a66c8a26c89e6c8996c8956c8916c88d6c8896c8856c8826c87e6c87a,
        0x6c8766c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8406c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfb79be979bc579b8f79b4879af079a8779a0f79989798f479851797a2796e,
        0x879623795547947c7939c792b4791c6790d278fd978edc78ddb78cd678bcf78a,
        0xc5789ba788ae787a0786927858378475783677825a7814d7804177f3777e2d77,
        0xd2577c1f77b1a77a177791677816777197761d775247742c7733777243771527,
        0x706376f7676e8b76da276cbc76bd776af576a14769367685a76780766a8765d2,
        0x764fe7642c7635c7628e761c2760f77602f75f6875ea475de175d2075c6075ba,
        0x375ae775a2c75974758bd7580775754756a2755f17554275494753e87533e752,
        0x94751ed75146750a174ffe74f5b74ebb74e1b74d7d74ce074c4474ba974b1074,
        0xa78749e17494b748b774823747917470074670745e174553744c67443a743af7,
        0x43257429c742147418e741087408373fff73f7b73ef973e7873df773d7873cf9,
        0x73c7b73bfe73b8273b0773a8c73a137399a73922738aa73834737be73749736d,
        0x473661735ee7357c7350a7349a7342a733ba7334b732dd732707320373197731,
        0x2c730c17305772fed72f8472f1c72eb472e4d72de672d8072d1b72cb672c5272,
        0xbee72b8b72b2872ac672a6572a04729a372943728e47288572826727c87276b7,
        0x270e726b172655725fa7259f72544724ea7249072437723de723867232e722d7,
        0x7227f72229721d37217d72128720d37207e7202a71fd671f8371f3071ede71e8,
        0xc71e3a71de871d9771d4771cf771ca771c5771c0871bb971b6b71b1d71acf71a,
        0x8271a35719e87199c7195071904718b97186e71823717d97178f71745716fc71,
        0x6b37166a71622715da715927154a71503714bc714767142f713e9713a47135e7,
        0x1319712d47128f7124b71207711c3711807113d710fa710b7710757103370ff1,
        0x70faf70f6e70f2d70eec70eab70e6b70e2b70deb70dab70d6c70d2d70cee70ca,
        0xf70c7170c3370bf570bb770b7a70b3d70b0070ac370a8670a4a70a0e709d2709,
        0x967095b70920708e5708aa7086f70835707fb707c1707877074e70715706dc70,
        0x6a37066a70631705f9705c170589705527051a704e3704ac704757043e704087,
        0x03d17039b703657032f702fa702c47028f7025a70225701f1701bc7018870154,
        0x70120700ec700b870085700527001f6ffec6ffb96ff866ff546ff226fef06feb,
        0xe6fe8c6fe5a6fe296fdf86fdc66fd966fd656fd346fd046fcd36fca36fc736fc,
        0x436fc146fbe46fbb56fb856fb566fb276faf96faca6fa9b6fa6d6fa3f6fa116f,
        0x9e36f9b56f9886f95a6f92d6f9006f8d26f8a66f8796f84c6f8206f7f36f7c76,
        0xf79b6f76f6f7436f7186f6ec6f6c16f6956f66a6f63f6f6146f5e96f5bf6f594,
        0x6f56a6f5406f5166f4ec6f4c26f4986f46e6f4456f41c6f3f26f3c96f3a06f37,
        0x76f34f6f3266f2fe6f2d56f2ad6f2856f25d6f2356f20d6f1e56f1be6f1966f1,
        0x6f6f1486f1216f0fa6f0d36f0ac6f0856f05f6f0386f0126efec6efc66efa06e,
        0xf7a6ef546ef2f6ef096eee46eebe6ee996ee746ee4f6ee2a6ee056ede16edbc6,
        0xed986ed736ed4f6ed2b6ed076ece36ecbf6ec9b6ec776ec546ec306ec0d6ebea,
        0x6ebc76eba46eb816eb5e6eb3b6eb186eaf66ead36eab16ea8f6ea6d6ea4a6ea2,
        0x96ea076e9e56e9c36e9a26e9806e95f6e93d6e91c6e8fb6e8da6e8b96e8986e8,
        0x776e8576e8366e8156e7f56e7d56e7b56e7946e7746e7546e7346e7156e6f56e,
        0x6d56e6b66e6966e6776e6586e6396e61a6e5fb6e5dc6e5bd6e59e6e57f6e5616,
        0xe5426e5246e5066e4e76e4c96e4ab6e48d6e46f6e4516e4346e4166e3f86e3db,
        0x6e3bd6e3a06e3836e3666e3486e32b6e30f6e2f26e2d56e2b86e29c6e27f6e26,
        0x36e2466e22a6e20e6e1f16e1d56e1b96e19d6e1826e1666e14a6e12e6e1136e0,
        0xf76e0dc6e0c16e0a56e08a6e06f6e0546e0396e01e6e0036dfe96dfce6dfb46d,
        0xf996df7f6df646df4a6df306df166defb6dee16dec86deae6de946de7a6de616,
        0xde476de2d6de146ddfb6dde16ddc86ddaf6dd966dd7d6dd646dd4b6dd326dd19,
        0x6dd016dce86dcd06dcb76dc9f6dc866dc6e6dc566dc3e6dc266dc0e6dbf66dbd,
        0xe6dbc66dbae6db976db7f6db686db506db396db216db0a6daf36dadc6dac56da,
        0xae6da976da806da696da526da3c6da256da0e6d9f86d9e26d9cb6d9b56d99f6d,
        0x9886d9726d95c6d9466d9306d91a6d9056d8ef6d8d96d8c46d8ae6d8996d8836,
        0xd86e6d8596d8436d82e6d8196d8046d7ef6d7da6d7c56d7b06d79b6d7876d772,
        0x6d75e6d7496d7356d7206d70c6d6f86d6e36d6cf6d6bb6d6a76d6936d67f6d66,
        0xb6d6586d6446d6306d61c6d6096d5f56d5e26d5cf6d5bb6d5a86d5956d5826d5,
        0x6e6d55b6d5486d5356d5236d5106d4fd6d4ea6d4d86d4c56d4b36d4a06d48e6d,
        0x47b6d4696d4576d4456d4326d4206d40e6d3fc6d3ea6d3d96d3c76d3b56d3a36,
        0xd3926d3806d36f6d35d6d34c6d33a6d3296d3186d3076d2f66d2e46d2d36d2c2,
        0x6d2b26d2a16d2906d27f6d26e6d25e6d24d6d23d6d22c6d21c6d20b6d1fb6d1e,
        0xb6d1db6d1cb6d1ba6d1aa6d19a6d18a6d17b6d16b6d15b6d14b6d13c6d12c6d1,
        0x1c6d10d6d0fd6d0ee6d0df6d0cf6d0c06d0b16d0a26d0936d0846d0756d0666d,
        0x0576d0486d0396d02b6d01c6d00d6cfff6cff06cfe26cfd36cfc56cfb76cfa96,
        0xcf9a6cf8c6cf7e6cf706cf626cf546cf466cf386cf2b6cf1d6cf0f6cf026cef4,
        0x6cee76ced96cecc6cebe6ceb16cea46ce976ce896ce7c6ce6f6ce626ce556ce4,
        0x86ce3c6ce2f6ce226ce156ce096cdfc6cdf06cde36cdd76cdca6cdbe6cdb26cd,
        0xa56cd996cd8d6cd816cd756cd696cd5d6cd516cd456cd3a6cd2e6cd226cd176c,
        0xd0b6ccff6ccf46cce96ccdd6ccd26ccc76ccbb6ccb06cca56cc9a6cc8f6cc846,
        0xcc796cc6e6cc636cc596cc4e6cc436cc396cc2e6cc246cc196cc0f6cc046cbfa,
        0x6cbf06cbe66cbdc6cbd16cbc76cbbd6cbb36cbaa6cba06cb966cb8c6cb826cb7,
        0x96cb6f6cb666cb5c6cb536cb496cb406cb376cb2d6cb246cb1b6cb126cb096cb,
        0x006caf76caee6cae56cadc6cad46cacb6cac26caba6cab16caa96caa06ca986c,
        0xa906ca876ca7f6ca776ca6f6ca676ca5f6ca576ca4f6ca476ca3f6ca376ca306,
        0xca286ca206ca196ca116ca0a6ca026c9fb6c9f46c9ec6c9e56c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b46c9ad6c9a76c9a06c9996c9936c98c6c9866c97f6c97,
        0x96c9726c96c6c9666c9606c95a6c9536c94d6c9476c9426c93c6c9366c9306c9,
        0x2a6c9256c91f6c91a6c9146c90f6c9096c9046c8ff6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cc6c8c86c8c36c8be6c8ba6c8b56c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8976c8936c88f6c88b6c8876c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8476c8456c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 199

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
        checkHeight grid (reachTick 146 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 199 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 199 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 199 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 199 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 199 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 199 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P199
