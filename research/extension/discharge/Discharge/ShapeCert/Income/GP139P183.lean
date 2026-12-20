import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfd75bf675be975bd675bbf75ba375b8275b5c75b3175b0175acc75a9,
        0x375a5675a14759cd7598375934758e27588c75831757d4757737570f756a7756,
        0x3d755d075560754ed75477753ff75385753097528b7520b75188751057507f74,
        0xff874f7074ee674e5b74dcf74d4374cb574c2674b9674b0674a75749e3749517,
        0x48be7482b747987470474671745dd74549744b5744207438c742f874264741d0,
        0x7413d740a97401673f8373ef073e5e73dcc73d3a73ca873c1773b8773af773a6,
        0x7739d773949738ba7382d7379f7371273686735fa7356f734e57345b733d1733,
        0x48732c073238731b17312a730a47301f72f9a72f1672e9372e0f72d8d72d0b72,
        0xc8a72c0a72b8a72b0b72a8c72a0e7299072913728977281b727a072726726ac7,
        0x2633725ba72542724cb72454723de72368722f37227e7220a7219772124720b2,
        0x7204071fcf71f5e71eee71e7f71e1071da171d3371cc671c5971bed71b8171b1,
        0x671aab71a41719d87196e719067189e71836717cf71768717027169d71637715,
        0xd37156e7150b714a771445713e2713807131f712be7125e711fe7119e7113f71,
        0x0e0710827102470fc670f6970f0d70eb170e5570dfa70d9f70d4470cea70c907,
        0x0c3770bde70b8670b2e70ad670a7f70a28709d17097b70925708d07087b70826,
        0x707d17077d7072a706d77068470631705df7058d7053c704ea7049a70449703f,
        0x9703a97035a7030b702bc7026d7021f701d17018470136700ea7009d70051700,
        0x056ffb96ff6e6ff236fed86fe8d6fe436fdf96fdb06fd666fd1d6fcd56fc8c6f,
        0xc446fbfc6fbb56fb6d6fb266fae06fa996fa536fa0d6f9c76f9826f93d6f8f86,
        0xf8b36f86f6f82b6f7e76f7a36f7606f71d6f6da6f6976f6556f6136f5d16f58f,
        0x6f54e6f50d6f4cc6f48b6f44b6f40b6f3cb6f38b6f34b6f30c6f2cd6f28e6f25,
        0x06f2116f1d36f1956f1576f11a6f0dd6f09f6f0636f0266efe96efad6ef716ef,
        0x356eefa6eebe6ee836ee486ee0d6edd36ed986ed5e6ed246ecea6ecb16ec776e,
        0xc3e6ec056ebcc6eb946eb5b6eb236eaeb6eab36ea7b6ea446ea0d6e9d56e99f6,
        0xe9686e9316e8fb6e8c46e88e6e8586e8236e7ed6e7b86e7836e74e6e7196e6e4,
        0x6e6b06e67b6e6476e6136e5df6e5ac6e5786e5456e5116e4de6e4ac6e4796e44,
        0x66e4146e3e26e3b06e37e6e34c6e31a6e2e96e2b86e2866e2566e2256e1f46e1,
        0xc36e1936e1636e1336e1036e0d36e0a36e0746e0446e0156dfe66dfb76df886d,
        0xf5a6df2b6defd6decf6dea16de736de456de176ddea6ddbc6dd8f6dd626dd356,
        0xdd086dcdb6dcaf6dc826dc566dc2a6dbfe6dbd26dba66db7a6db4f6db236daf8,
        0x6dacd6daa26da776da4c6da216d9f76d9cc6d9a26d9786d94e6d9246d8fa6d8d,
        0x06d8a76d87d6d8546d82b6d8026d7d96d7b06d7876d75e6d7366d70d6d6e56d6,
        0xbd6d6956d66d6d6456d61d6d5f66d5ce6d5a76d5806d5586d5316d50b6d4e46d,
        0x4bd6d4966d4706d4496d4236d3fd6d3d76d3b16d38b6d3656d3406d31a6d2f56,
        0xd2cf6d2aa6d2856d2606d23b6d2166d1f16d1cd6d1a86d1846d1606d13b6d117,
        0x6d0f36d0cf6d0ac6d0886d0646d0416d01d6cffa6cfd76cfb46cf916cf6e6cf4,
        0xb6cf286cf056cee36cec06ce9e6ce7c6ce596ce376ce156cdf36cdd26cdb06cd,
        0x8e6cd6d6cd4b6cd2a6cd096cce76ccc66cca56cc846cc646cc436cc226cc026c,
        0xbe16cbc16cba16cb806cb606cb406cb206cb006cae16cac16caa16ca826ca626,
        0xca436ca246ca056c9e66c9c76c9a86c9896c96a6c94b6c92d6c90e6c8f06c8d2,
        0x6c8b36c8956c8776c8596c83b6c81d6c7ff6c7e26c7c46c7a76c7896c76c6c74,
        0xe6c7316c7146c6f76c6da6c6bd6c6a06c6836c6676c64a6c62e6c6116c5f56c5,
        0xd96c5bc6c5a06c5846c5686c54c6c5306c5156c4f96c4dd6c4c26c4a66c48b6c,
        0x4706c4546c4396c41e6c4036c3e86c3cd6c3b36c3986c37d6c3636c3486c32e6,
        0xc3136c2f96c2df6c2c56c2ab6c2916c2776c25d6c2436c2296c2106c1f66c1dc,
        0x6c1c36c1aa6c1906c1776c15e6c1456c12c6c1136c0fa6c0e16c0c86c0b06c09,
        0x76c07e6c0666c04e6c0356c01d6c0056bfed6bfd46bfbc6bfa46bf8d6bf756bf,
        0x5d6bf456bf2e6bf166beff6bee76bed06beb96bea16be8a6be736be5c6be456b,
        0xe2e6be176be016bdea6bdd36bdbd6bda66bd906bd796bd636bd4d6bd366bd206,
        0xbd0a6bcf46bcde6bcc86bcb36bc9d6bc876bc716bc5c6bc466bc316bc1b6bc06,
        0x6bbf16bbdc6bbc76bbb16bb9c6bb876bb736bb5e6bb496bb346bb206bb0b6baf,
        0x66bae26bace6bab96baa56ba916ba7c6ba686ba546ba406ba2c6ba186ba056b9,
        0xf16b9dd6b9ca6b9b66b9a26b98f6b97c6b9686b9556b9426b92f6b91b6b9086b,
        0x8f56b8e26b8d06b8bd6b8aa6b8976b8856b8726b85f6b84d6b83b6b8286b8166,
        0xb8046b7f16b7df6b7cd6b7bb6b7a96b7976b7856b7746b7626b7506b73f6b72d,
        0x6b71c6b70a6b6f96b6e76b6d66b6c56b6b46b6a36b6916b6806b6706b65f6b64,
        0xe6b63d6b62c6b61c6b60b6b5fa6b5ea6b5d96b5c96b5b96b5a86b5986b5886b5,
        0x786b5686b5586b5486b5386b5286b5186b5096b4f96b4e96b4da6b4ca6b4bb6b,
        0x4ab6b49c6b48d6b47d6b46e6b45f6b4506b4416b4326b4236b4146b4056b3f76,
        0xb3e86b3d96b3cb6b3bc6b3ad6b39f6b3916b3826b3746b3666b3586b34a6b33b,
        0x6b32d6b31f6b3126b3046b2f66b2e86b2da6b2cd6b2bf6b2b26b2a46b2976b28,
        0x96b27c6b26f6b2626b2546b2476b23a6b22d6b2206b2136b2066b1fa6b1ed6b1,
        0xe06b1d46b1c76b1ba6b1ae6b1a26b1956b1896b17d6b1706b1646b1586b14c6b,
        0x1406b1346b1286b11c6b1106b1056b0f96b0ed6b0e26b0d66b0cb6b0bf6b0b46,
        0xb0a96b09d6b0926b0876b07c6b0716b0666b05b6b0506b0456b03a6b02f6b025,
        0x6b01a6b00f6b0056affa6aff06afe66afdb6afd16afc76afbd6afb26afa86af9,
        0xe6af946af8a6af816af776af6d6af636af5a6af506af466af3d6af336af2a6af,
        0x216af176af0e6af056aefc6aef36aeea6aee16aed86aecf6aec66aebd6aeb56a,
        0xeac6aea36ae9b6ae926ae8a6ae826ae796ae716ae696ae606ae586ae506ae486,
        0xae406ae386ae306ae296ae216ae196ae116ae0a6ae026adfb6adf36adec6ade5,
        0x6addd6add66adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad916ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2d6ad276ad216ad1b6ad166ad106ad0b6ad056ad006acfa6acf56a,
        0xcf06aceb6ace66ace06acdb6acd66acd26accd6acc86acc36acbe6acba6acb56,
        0xacb16acac6aca86aca36ac9f6ac9b6ac976ac936ac8e6ac8a6ac866ac836ac7f,
        0x6ac7b6ac776ac736ac706ac6c6ac696ac656ac626ac5e6ac5b6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3d6ac3b6ac386ac366ac336ac316ac,
        0x2e6ac2c6ac2a6ac276ac256ac236ac216ac1f6ac1d6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bff75bf975bef75bdf75bcb75bb175b9275b6f75b4675b1975ae675ab075a7,
        0x475a34759f0759a87595b7590b758b77585e75803757a475741756db75672756,
        0x067559775526754b27543b753c275347752ca7524b751c975146750c27503c74,
        0xfb474f2b74ea174e1574d8974cfb74c6d74bdd74b4d74abd74a2b7499a749077,
        0x4874747e17474e746ba7462674592744fe7446a743d674342742ae7421a74186,
        0x740f37405f73fcc73f3973ea773e1473d8273cf173c6073bcf73b3e73aae73a1,
        0xf739907390173873737e673759736cc73640735b57352a7349f734167338c733,
        0x047327c731f47316d730e77306172fdc72f5872ed472e5172dce72d4c72ccb72,
        0xc4a72bca72b4a72acb72a4d729cf72952728d572859727de72763726e97266f7,
        0x25f67257e725067248f72418723a27232d722b872244721d07215d720eb72079,
        0x7200771f9671f2671eb671e4771dd871d6a71cfd71c8f71c2371bb771b4c71ae,
        0x171a7671a0c719a37193a718d27186a718027179c71735716cf7166a71605715,
        0xa07153c714d97147671413713b171350712ee7128e7122d711ce7116e7110f71,
        0x0b17105370ff570f9870f3b70edf70e8370e2770dcc70d7170d1770cbd70c647,
        0x0c0b70bb270b5a70b0270aaa70a53709fc709a670950708fa708a570850707fc,
        0x707a77075470700706ad7065a70608705b67056470513704c27047170421703d,
        0x17038170332702e37029470246701f8701aa7015d70110700c3700777002b6ff,
        0xdf6ff936ff486fefd6feb36fe686fe1e6fdd46fd8b6fd426fcf96fcb06fc686f,
        0xc206fbd86fb916fb4a6fb036fabc6fa766fa306f9ea6f9a46f95f6f91a6f8d56,
        0xf8916f84d6f8096f7c56f7816f73e6f6fb6f6b96f6766f6346f5f26f5b06f56f,
        0x6f52d6f4ec6f4ab6f46b6f42b6f3eb6f3ab6f36b6f32c6f2ec6f2ae6f26f6f23,
        0x06f1f26f1b46f1766f1386f0fb6f0be6f0816f0446f0086efcb6ef8f6ef536ef,
        0x186eedc6eea16ee666ee2b6edf06edb66ed7b6ed416ed076ecce6ec946ec5b6e,
        0xc226ebe96ebb06eb786eb3f6eb076eacf6ea976ea606ea286e9f16e9ba6e9836,
        0xe94c6e9166e8e06e8a96e8736e83e6e8086e7d36e79d6e7686e7336e6fe6e6ca,
        0x6e6956e6616e62d6e5f96e5c56e5926e55e6e52b6e4f86e4c56e4926e4606e42,
        0xd6e3fb6e3c96e3976e3656e3336e3026e2d06e29f6e26e6e23d6e20c6e1dc6e1,
        0xab6e17b6e14b6e11b6e0eb6e0bb6e08c6e05c6e02d6dffe6dfcf6dfa06df716d,
        0xf436df146dee66deb86de8a6de5c6de2e6de006ddd36dda66dd786dd4b6dd1e6,
        0xdcf26dcc56dc986dc6c6dc406dc146dbe86dbbc6db906db646db396db0d6dae2,
        0x6dab76da8c6da616da376da0c6d9e16d9b76d98d6d9636d9396d90f6d8e56d8b,
        0xb6d8926d8696d83f6d8166d7ed6d7c46d79b6d7736d74a6d7226d6f96d6d16d6,
        0xa96d6816d6596d6316d60a6d5e26d5bb6d5936d56c6d5456d51e6d4f76d4d06d,
        0x4aa6d4836d45d6d4366d4106d3ea6d3c46d39e6d3786d3526d32d6d3076d2e26,
        0xd2bd6d2986d2726d24d6d2296d2046d1df6d1bb6d1966d1726d14d6d1296d105,
        0x6d0e16d0bd6d09a6d0766d0526d02f6d00c6cfe86cfc56cfa26cf7f6cf5c6cf3,
        0x96cf176cef46ced16ceaf6ce8d6ce6b6ce486ce266ce046cde36cdc16cd9f6cd,
        0x7d6cd5c6cd3b6cd196ccf86ccd76ccb66cc956cc746cc536cc336cc126cbf16c,
        0xbd16cbb16cb906cb706cb506cb306cb106caf16cad16cab16ca926ca726ca536,
        0xca336ca146c9f56c9d66c9b76c9986c9796c95b6c93c6c91e6c8ff6c8e16c8c2,
        0x6c8a46c8866c8686c84a6c82c6c80e6c7f16c7d36c7b56c7986c77a6c75d6c74,
        0x06c7236c7056c6e86c6cc6c6af6c6926c6756c6596c63c6c61f6c6036c5e76c5,
        0xca6c5ae6c5926c5766c55a6c53e6c5236c5076c4eb6c4d06c4b46c4996c47d6c,
        0x4626c4476c42c6c4116c3f66c3db6c3c06c3a56c38b6c3706c3556c33b6c3206,
        0xc3066c2ec6c2d26c2b86c29e6c2846c26a6c2506c2366c21c6c2036c1e96c1d0,
        0x6c1b66c19d6c1846c16a6c1516c1386c11f6c1066c0ed6c0d56c0bc6c0a36c08,
        0xb6c0726c05a6c0416c0296c0116bff96bfe06bfc86bfb06bf986bf816bf696bf,
        0x516bf396bf226bf0a6bef36bedc6bec46bead6be966be7f6be686be516be3a6b,
        0xe236be0c6bdf56bdde6bdc86bdb16bd9b6bd846bd6e6bd586bd426bd2b6bd156,
        0xbcff6bce96bcd36bcbd6bca86bc926bc7c6bc676bc516bc3c6bc266bc116bbfb,
        0x6bbe66bbd16bbbc6bba76bb926bb7d6bb686bb536bb3f6bb2a6bb156bb016bae,
        0xc6bad86bac36baaf6ba9b6ba876ba726ba5e6ba4a6ba366ba226ba0f6b9fb6b9,
        0xe76b9d36b9c06b9ac6b9996b9856b9726b95f6b94b6b9386b9256b9126b8ff6b,
        0x8ec6b8d96b8c66b8b36b8a16b88e6b87b6b8696b8566b8446b8316b81f6b80d6,
        0xb7fb6b7e86b7d66b7c46b7b26b7a06b78e6b77d6b76b6b7596b7476b7366b724,
        0x6b7136b7016b6f06b6df6b6cd6b6bc6b6ab6b69a6b6896b6786b6676b6566b64,
        0x56b6356b6246b6136b6036b5f26b5e26b5d16b5c16b5b16b5a06b5906b5806b5,
        0x706b5606b5506b5406b5306b5206b5106b5016b4f16b4e16b4d26b4c26b4b36b,
        0x4a46b4946b4856b4766b4676b4576b4486b4396b42a6b41c6b40d6b3fe6b3ef6,
        0xb3e06b3d26b3c36b3b56b3a66b3986b3896b37b6b36d6b35f6b3516b3426b334,
        0x6b3266b3186b30b6b2fd6b2ef6b2e16b2d46b2c66b2b86b2ab6b29d6b2906b28,
        0x36b2756b2686b25b6b24e6b2416b2346b2276b21a6b20d6b2006b1f36b1e76b1,
        0xda6b1cd6b1c16b1b46b1a86b19b6b18f6b1836b1766b16a6b15e6b1526b1466b,
        0x13a6b12e6b1226b1166b10b6b0ff6b0f36b0e86b0dc6b0d16b0c56b0ba6b0ae6,
        0xb0a36b0986b08d6b0816b0766b06b6b0606b0556b04a6b0406b0356b02a6b01f,
        0x6b0156b00a6b0006aff56afeb6afe06afd66afcc6afc26afb76afad6afa36af9,
        0x96af8f6af856af7c6af726af686af5e6af556af4b6af426af386af2f6af256af,
        0x1c6af136af0a6af006aef76aeee6aee56aedc6aed36aecb6aec26aeb96aeb06a,
        0xea86ae9f6ae976ae8e6ae866ae7d6ae756ae6d6ae656ae5c6ae546ae4c6ae446,
        0xae3c6ae346ae2c6ae256ae1d6ae156ae0e6ae066adff6adf76adf06ade86ade1,
        0x6adda6add26adcb6adc46adbd6adb66adaf6ada86ada16ad9b6ad946ad8d6ad8,
        0x76ad806ad7a6ad736ad6d6ad666ad606ad5a6ad546ad4d6ad476ad416ad3b6ad,
        0x356ad306ad2a6ad246ad1e6ad196ad136ad0d6ad086ad036acfd6acf86acf36a,
        0xced6ace86ace36acde6acd96acd46accf6acca6acc66acc16acbc6acb86acb36,
        0xacae6acaa6aca66aca16ac9d6ac996ac956ac916ac8c6ac886ac856ac816ac7d,
        0x6ac796ac756ac726ac6e6ac6a6ac676ac646ac606ac5d6ac5a6ac566ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac416ac3f6ac3c6ac396ac376ac346ac326ac2f6ac,
        0x2d6ac2b6ac296ac266ac246ac226ac206ac1e6ac1c6ac1b6ac196ac176ac166a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac066ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 183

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
        checkHeight grid (reachTick 139 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 139 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 139 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 183 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 183 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 183 :=
    (Slice.join 142783
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 183 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 183 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 183 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P183
