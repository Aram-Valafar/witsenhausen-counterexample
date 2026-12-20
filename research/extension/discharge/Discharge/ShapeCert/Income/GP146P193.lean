import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fc783ef783d9783bb78394783657832e782ef782a97825a78205781a,
        0x878145780da7806a77ff377f7777ef677e6f77de377d5377cbe77c2677b8977a,
        0xe977a46779a0778f77784b7779d776ed7763b77588774d37741c77364772ac77,
        0x1f2771387707d76fc276f0676e4a76d8e76cd276c1676b5a76a9e769e3769287,
        0x686d767b3766fa7664176588764d17641a76363762ae761f9761467609375fe1,
        0x75f2f75e7f75dd075d2275c7475bc875b1d75a72759c97592175879757d37572,
        0xd75689755e675544754a27540275363752c5752277518b750f07505674fbd74f,
        0x2574e8d74df774d6274ccd74c3a74ba874b1674a86749f674968748da7484d74,
        0x7c174736746ac746237459a745137448c7440674381742fd7427a741f8741767,
        0x40f57407573ff673f7773efa73e7d73e0073d8573d0a73c9173c1773b9f73b27,
        0x73ab073a3a739c47394f738db73867737f57378273711736a073630735c07355,
        0x1734e373475734087339b73330732c47325a731f0731867311d730b57304d72f,
        0xe672f7f72f1972eb372e4e72dea72d8672d2272cc072c5d72bfb72b9a72b3972,
        0xad972a7972a19729bb7295c728fe728a172844727e77278b72730726d57267a7,
        0x2620725c67256c72513724bb724637240b723b47235d72307722b17225b72206,
        0x721b17215d72109720b5720627200f71fbd71f6b71f1971ec871e7771e2671dd,
        0x671d8671d3771ce771c9971c4a71bfc71bae71b6171b1471ac771a7b71a2f719,
        0xe3719977194c71902718b77186d71823717da7179071747716ff716b77166f71,
        0x627715df71598715517150b714c57147f71439713f4713af7136a71325712e17,
        0x129d7125971216711d3711907114d7110b710c871086710457100370fc270f81,
        0x70f4170f0070ec070e8070e4170e0170dc270d8370d4570d0670cc870c8a70c4,
        0xc70c0f70bd170b9470b5770b1b70ade70aa270a6670a2b709ef709b470979709,
        0x3e70903708c97088e708547081b707e1707a77076e70735706fc706c47068b70,
        0x6537061b705e3705ac705747053d70506704cf70498704627042c703f6703c07,
        0x038a703547031f702ea702b5702807024b70217701e2701ae7017a7014770113,
        0x700e0700ac7007970046700136ffe16ffae6ff7c6ff4a6ff186fee66feb56fe8,
        0x36fe526fe216fdf06fdbf6fd8e6fd5e6fd2d6fcfd6fccd6fc9d6fc6e6fc3e6fc,
        0x0f6fbdf6fbb06fb816fb526fb246faf56fac76fa986fa6a6fa3c6fa0f6f9e16f,
        0x9b36f9866f9596f92c6f8ff6f8d26f8a56f8786f84c6f8206f7f46f7c86f79c6,
        0xf7706f7446f7196f6ed6f6c26f6976f66c6f6416f6176f5ec6f5c26f5976f56d,
        0x6f5436f5196f4ef6f4c66f49c6f4736f4496f4206f3f76f3ce6f3a56f37d6f35,
        0x46f32b6f3036f2db6f2b36f28b6f2636f23b6f2136f1ec6f1c46f19d6f1766f1,
        0x4f6f1286f1016f0da6f0b46f08d6f0676f0406f01a6eff46efce6efa86ef836e,
        0xf5d6ef376ef126eeed6eec76eea26ee7d6ee586ee346ee0f6edea6edc66eda26,
        0xed7d6ed596ed356ed116eced6ecca6eca66ec826ec5f6ec3b6ec186ebf56ebd2,
        0x6ebaf6eb8c6eb696eb476eb246eb026eadf6eabd6ea9b6ea796ea576ea356ea1,
        0x36e9f16e9d06e9ae6e98d6e96b6e94a6e9296e9086e8e76e8c66e8a56e8846e8,
        0x646e8436e8236e8036e7e26e7c26e7a26e7826e7626e7426e7236e7036e6e36e,
        0x6c46e6a56e6856e6666e6476e6286e6096e5ea6e5cb6e5ad6e58e6e56f6e5516,
        0xe5336e5146e4f66e4d86e4ba6e49c6e47e6e4606e4436e4256e4086e3ea6e3cd,
        0x6e3af6e3926e3756e3586e33b6e31e6e3016e2e56e2c86e2ab6e28f6e2726e25,
        0x66e23a6e21d6e2016e1e56e1c96e1ad6e1926e1766e15a6e13f6e1236e1086e0,
        0xec6e0d16e0b66e09b6e0806e0656e04a6e02f6e0146dff96dfdf6dfc46dfaa6d,
        0xf8f6df756df5b6df406df266df0c6def26ded86debe6dea56de8b6de716de586,
        0xde3e6de256de0c6ddf26ddd96ddc06dda76dd8e6dd756dd5c6dd436dd2a6dd12,
        0x6dcf96dce16dcc86dcb06dc986dc7f6dc676dc4f6dc376dc1f6dc076dbef6dbd,
        0x76dbc06dba86db906db796db616db4a6db336db1b6db046daed6dad66dabf6da,
        0xa86da916da7a6da646da4d6da366da206da096d9f36d9dc6d9c66d9b06d99a6d,
        0x9846d96e6d9586d9426d92c6d9166d9006d8eb6d8d56d8bf6d8aa6d8946d87f6,
        0xd86a6d8556d83f6d82a6d8156d8006d7eb6d7d66d7c26d7ad6d7986d7836d76f,
        0x6d75a6d7466d7316d71d6d7096d6f56d6e06d6cc6d6b86d6a46d6906d67c6d66,
        0x96d6556d6416d62e6d61a6d6066d5f36d5e06d5cc6d5b96d5a66d5936d57f6d5,
        0x6c6d5596d5466d5346d5216d50e6d4fb6d4e96d4d66d4c36d4b16d49f6d48c6d,
        0x47a6d4686d4556d4436d4316d41f6d40d6d3fb6d3e96d3d86d3c66d3b46d3a26,
        0xd3916d37f6d36e6d35c6d34b6d33a6d3286d3176d3066d2f56d2e46d2d36d2c2,
        0x6d2b16d2a06d2906d27f6d26e6d25e6d24d6d23d6d22c6d21c6d20b6d1fb6d1e,
        0xb6d1db6d1cb6d1ba6d1aa6d19a6d18b6d17b6d16b6d15b6d14b6d13c6d12c6d1,
        0x1d6d10d6d0fe6d0ee6d0df6d0d06d0c16d0b16d0a26d0936d0846d0756d0666d,
        0x0586d0496d03a6d02b6d01d6d00e6d0006cff16cfe36cfd46cfc66cfb86cfaa6,
        0xcf9b6cf8d6cf7f6cf716cf636cf556cf476cf3a6cf2c6cf1e6cf116cf036cef5,
        0x6cee86ceda6cecd6cec06ceb26cea56ce986ce8b6ce7e6ce716ce646ce576ce4,
        0xa6ce3d6ce306ce246ce176ce0a6cdfe6cdf16cde56cdd86cdcc6cdc06cdb36cd,
        0xa76cd9b6cd8f6cd836cd776cd6b6cd5f6cd536cd476cd3b6cd306cd246cd186c,
        0xd0d6cd016ccf66ccea6ccdf6ccd46ccc96ccbd6ccb26cca76cc9c6cc916cc866,
        0xcc7b6cc706cc656cc5b6cc506cc456cc3b6cc306cc266cc1b6cc116cc076cbfc,
        0x6cbf26cbe86cbde6cbd46cbc96cbbf6cbb66cbac6cba26cb986cb8e6cb856cb7,
        0xb6cb716cb686cb5e6cb556cb4b6cb426cb396cb306cb266cb1d6cb146cb0b6cb,
        0x026caf96caf06cae76cadf6cad66cacd6cac56cabc6cab36caab6caa36ca9a6c,
        0xa926ca8a6ca816ca796ca716ca696ca616ca596ca516ca496ca416ca396ca326,
        0xca2a6ca226ca1b6ca136ca0c6ca046c9fd6c9f66c9ef6c9e76c9e06c9d96c9d2,
        0x6c9cb6c9c46c9bd6c9b66c9af6c9a96c9a26c99b6c9956c98e6c9886c9816c97,
        0xb6c9746c96e6c9686c9626c95c6c9556c94f6c9496c9446c93e6c9386c9326c9,
        0x2c6c9276c9216c91b6c9166c9106c90b6c9066c9006c8fb6c8f66c8f16c8ec6c,
        0x8e76c8e26c8dd6c8d86c8d36c8ce6c8ca6c8c56c8c06c8bc6c8b76c8b36c8ae6,
        0xc8aa6c8a66c8a16c89d6c8996c8956c8916c88d6c8896c8856c8816c87e6c87a,
        0x6c8766c8736c86f6c86b6c8686c8656c8616c85e6c85b6c8586c8556c8516c84,
        0xe6c84c6c8496c8466c8436c8406c83e6c83b6c8386c8366c8336c8316c82f6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fe783f5783e4783ca783a77837d7834a7830f782cc782817822f781d67817,
        0x67810f780a27802e77fb577f3677eb277e2977d9b77d0877c7277bd777b3977a,
        0x97779f37794b778a0777f47774577694775e17752d77477773c0773087724f77,
        0x195770da7701f76f6376ea876dec76d3076c7376bb876afc76a4076985768ca7,
        0x6810767567669d765e47652c76475763be76308762537619f760ec7603975f88,
        0x75ed775e2775d7875ccb75c1e75b7275ac775a1d75974758cc7582675780756d,
        0xb7563775594754f375452753b27531375276751d97513d750a37500974f7074e,
        0xd974e4274dac74d1774c8374bf174b5f74ace74a3e749af74920748937480774,
        0x77b746f174667745de74556744cf74449743c47433f742bb74239741b6741357,
        0x40b57403573fb673f3873ebb73e3e73dc373d4873ccd73c5473bdb73b6373aeb,
        0x73a75739ff7398a73915738a17382e737bb73749736d873668735f8735887351,
        0xa734ac7343e733d273365732fa7328f73224731bb73151730e9730817301972f,
        0xb272f4c72ee672e8172e1c72db872d5472cf172c8e72c2c72bca72b6972b0972,
        0xaa972a49729ea7298b7292d728cf7287272815727b97275d72702726a77264d7,
        0x25f37259972540724e77248f72437723e07238972332722dc7228672231721dc,
        0x7218772133720df7208c7203971fe671f9471f4271ef071e9f71e4e71dfe71da,
        0xe71d5e71d0f71cc071c7171c2371bd571b8871b3a71aed71aa171a5571a09719,
        0xbd7197271927718dc7189271848717fe717b57176c71723716db716927164b71,
        0x603715bc715757152e714e8714a27145c71416713d17138c7134771303712bf7,
        0x127b71237711f4711b17116e7112c710e9710a7710667102470fe370fa270f61,
        0x70f2170ee070ea070e6170e2170de270da370d6470d2570ce770ca970c6b70c2,
        0xd70bf070bb370b7670b3970afd70ac070a8470a4870a0d709d1709967095b709,
        0x20708e6708ab7087170837707fe707c47078b7075270719706e0706a87066f70,
        0x637705ff705c8705907055970522704eb704b47047d7044770411703db703a57,
        0x036f7033a70304702cf7029a7026670231701fd701c870194701607012d700f9,
        0x700c670093700607002d6fffa6ffc86ff956ff636ff316feff6fecd6fe9c6fe6,
        0xb6fe396fe086fdd76fda76fd766fd466fd156fce56fcb56fc856fc566fc266fb,
        0xf76fbc86fb996fb6a6fb3b6fb0c6fade6fab06fa816fa536fa256f9f86f9ca6f,
        0x99d6f96f6f9426f9156f8e86f8bb6f88f6f8626f8366f80a6f7de6f7b26f7866,
        0xf75a6f72f6f7036f6d86f6ad6f6826f6576f62c6f6016f5d76f5ac6f5826f558,
        0x6f52e6f5046f4da6f4b16f4876f45e6f4356f40c6f3e36f3ba6f3916f3686f34,
        0x06f3176f2ef6f2c76f29f6f2776f24f6f2276f2006f1d86f1b16f18a6f1626f1,
        0x3b6f1146f0ee6f0c76f0a06f07a6f0546f02d6f0076efe16efbb6ef956ef706e,
        0xf4a6ef256eeff6eeda6eeb56ee906ee6b6ee466ee216edfd6edd86edb46ed8f6,
        0xed6b6ed476ed236ecff6ecdb6ecb86ec946ec716ec4d6ec2a6ec076ebe36ebc0,
        0x6eb9e6eb7b6eb586eb356eb136eaf06eace6eaac6ea8a6ea686ea466ea246ea0,
        0x26e9e06e9bf6e99d6e97c6e95b6e9396e9186e8f76e8d66e8b66e8956e8746e8,
        0x546e8336e8136e7f26e7d26e7b26e7926e7726e7526e7326e7136e6f36e6d46e,
        0x6b46e6956e6766e6576e6376e6186e5fa6e5db6e5bc6e59d6e57f6e5606e5426,
        0xe5246e5056e4e76e4c96e4ab6e48d6e46f6e4526e4346e4166e3f96e3db6e3be,
        0x6e3a16e3846e3676e3496e32d6e3106e2f36e2d66e2ba6e29d6e2816e2646e24,
        0x86e22c6e20f6e1f36e1d76e1bb6e1a06e1846e1686e14c6e1316e1156e0fa6e0,
        0xdf6e0c36e0a86e08d6e0726e0576e03c6e0216e0076dfec6dfd16dfb76df9c6d,
        0xf826df686df4d6df336df196deff6dee56decb6deb26de986de7e6de656de4b6,
        0xde326de186ddff6dde66ddcc6ddb36dd9a6dd816dd686dd506dd376dd1e6dd06,
        0x6dced6dcd46dcbc6dca46dc8b6dc736dc5b6dc436dc2b6dc136dbfb6dbe36dbc,
        0xb6dbb46db9c6db856db6d6db566db3e6db276db106daf96dae26dacb6dab46da,
        0x9d6da866da6f6da586da426da2b6da156d9fe6d9e86d9d16d9bb6d9a56d98f6d,
        0x9796d9636d94d6d9376d9216d90b6d8f56d8e06d8ca6d8b56d89f6d88a6d8746,
        0xd85f6d84a6d8356d8206d80b6d7f66d7e16d7cc6d7b76d7a26d78e6d7796d765,
        0x6d7506d73c6d7276d7136d6ff6d6eb6d6d66d6c26d6ae6d69a6d6866d6736d65,
        0xf6d64b6d6376d6246d6106d5fd6d5e96d5d66d5c36d5af6d59c6d5896d5766d5,
        0x636d5506d53d6d52a6d5176d5056d4f26d4df6d4cd6d4ba6d4a86d4956d4836d,
        0x4716d45e6d44c6d43a6d4286d4166d4046d3f26d3e06d3cf6d3bd6d3ab6d39a6,
        0xd3886d3776d3656d3546d3426d3316d3206d30f6d2fe6d2ec6d2db6d2ca6d2ba,
        0x6d2a96d2986d2876d2766d2666d2556d2456d2346d2246d2136d2036d1f36d1e,
        0x36d1d36d1c26d1b26d1a26d1936d1836d1736d1636d1536d1446d1346d1246d1,
        0x156d1066d0f66d0e76d0d76d0c86d0b96d0aa6d09b6d08c6d07d6d06e6d05f6d,
        0x0506d0416d0336d0246d0156d0076cff86cfea6cfdc6cfcd6cfbf6cfb16cfa26,
        0xcf946cf866cf786cf6a6cf5c6cf4e6cf416cf336cf256cf176cf0a6cefc6ceef,
        0x6cee16ced46cec66ceb96ceac6ce9f6ce916ce846ce776ce6a6ce5d6ce506ce4,
        0x36ce376ce2a6ce1d6ce116ce046cdf76cdeb6cdde6cdd26cdc66cdb96cdad6cd,
        0xa16cd956cd896cd7d6cd716cd656cd596cd4d6cd416cd366cd2a6cd1e6cd136c,
        0xd076ccfc6ccf06cce56ccd96ccce6ccc36ccb86ccad6cca26cc976cc8c6cc816,
        0xcc766cc6b6cc606cc556cc4b6cc406cc356cc2b6cc206cc166cc0c6cc016cbf7,
        0x6cbed6cbe36cbd96cbcf6cbc46cbbb6cbb16cba76cb9d6cb936cb896cb806cb7,
        0x66cb6d6cb636cb5a6cb506cb476cb3d6cb346cb2b6cb226cb196cb106cb076ca,
        0xfe6caf56caec6cae36cada6cad26cac96cac06cab86caaf6caa76ca9e6ca966c,
        0xa8e6ca856ca7d6ca756ca6d6ca656ca5d6ca556ca4d6ca456ca3d6ca366ca2e6,
        0xca266ca1f6ca176ca106ca086ca016c9f96c9f26c9eb6c9e46c9dd6c9d56c9ce,
        0x6c9c76c9c16c9ba6c9b36c9ac6c9a56c99f6c9986c9916c98b6c9846c97e6c97,
        0x86c9716c96b6c9656c95f6c9596c9526c94c6c9466c9416c93b6c9356c92f6c9,
        0x296c9246c91e6c9196c9136c90e6c9086c9036c8fe6c8f96c8f36c8ee6c8e96c,
        0x8e46c8df6c8da6c8d56c8d16c8cc6c8c76c8c36c8be6c8b96c8b56c8b06c8ac6,
        0xc8a86c8a36c89f6c89b6c8976c8936c88f6c88b6c8876c8836c87f6c87c6c878,
        0x6c8746c8716c86d6c86a6c8666c8636c8606c85c6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 193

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
        checkHeight grid (reachTick 146 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 193 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 193 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 193 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 193 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 193 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 193 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P193
