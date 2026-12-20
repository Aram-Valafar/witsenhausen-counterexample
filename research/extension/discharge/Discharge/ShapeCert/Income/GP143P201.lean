import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f07a3c27a3757a30a7a2827a1e37a1277a05579f6e79e7379d6679c4,
        0xb79b21799ec798ab7976379613794be7936579207790a778f4778de578c8278b,
        0x20789c07886178704785a878450782fa781a87805877f0d77dc377c7e77b3c77,
        0x9fe778c47778d776597752a773fe772d6771b17709076f7276e5876d4276c2e7,
        0x6b1e76a127690876802766ff765ff7650276408763117621e7612c7603e75f52,
        0x75e6975d8375c9f75bbe75adf75a0375929758517577c756a9755d97550a7543,
        0xe75373752ab751e5751217505f74f9e74ee074e2374d6974cb074bf874b4374a,
        0x8f749dd7492d7487e747d1747257467b745d27452b74485743e17433e7429d74,
        0x1fd7415e740c17402573f8a73ef073e5873dc173d2b73c9673c0373b7073adf7,
        0x3a4f739c073932738a67381a7378f737057367d735f57356e734e973464733e0,
        0x7335d732db7325a731da7315b730dc7305f72fe272f6672eeb72e7172df872d7,
        0xf72d0772c9072c1a72ba572b3072abc72a49729d672964728f37288372813727,
        0xa472736726c87265b725ee7258372518724ad72443723da7237172309722a272,
        0x23b721d57216f7210a720a57204171fde71f7b71f1971eb771e5671df571d957,
        0x1d3571cd671c7771c1971bbb71b5e71b0171aa571a49719ee7199371939718df,
        0x718857182c717d47177c71724716cd7167671620715ca715747151f714ca7147,
        0x671422713ce7137b71329712d67128471233711e17119171140710f0710a0710,
        0x517100270fb470f6570f1770eca70e7d70e3070de370d9770d4b70d0070cb470,
        0xc6970c1f70bd570b8b70b4170af870aaf70a6670a1e709d67098e70947709007,
        0x08b9708727082c707e6707a07075b70716706d17068d7064870604705c17057d,
        0x7053a704f7704b47047270430703ee703ac7036b7032a702e9702a9702687022,
        0x8701e8701a9701697012a700ec700ad7006f700306fff26ffb56ff776ff3a6fe,
        0xfd6fec06fe846fe476fe0b6fdcf6fd946fd586fd1d6fce26fca76fc6d6fc326f,
        0xbf86fbbe6fb856fb4b6fb126fad96faa06fa676fa2e6f9f66f9be6f9866f94e6,
        0xf9176f8e06f8a86f8716f83b6f8046f7ce6f7976f7616f72c6f6f66f6c16f68b,
        0x6f6566f6216f5ed6f5b86f5846f54f6f51b6f4e76f4b46f4806f44d6f41a6f3e,
        0x76f3b46f3816f34f6f31c6f2ea6f2b86f2866f2556f2236f1f26f1c16f1906f1,
        0x5f6f12e6f0fd6f0cd6f09d6f06d6f03d6f00d6efdd6efae6ef7e6ef4f6ef206e,
        0xef16eec36ee946ee666ee376ee096eddb6edad6ed806ed526ed246ecf76ecca6,
        0xec9d6ec706ec436ec176ebea6ebbe6eb926eb666eb3a6eb0e6eae26eab76ea8b,
        0x6ea606ea356ea0a6e9df6e9b46e98a6e95f6e9356e90b6e8e16e8b76e88d6e86,
        0x36e8396e8106e7e76e7bd6e7946e76b6e7426e71a6e6f16e6c96e6a06e6786e6,
        0x506e6286e6006e5d86e5b06e5896e5616e53a6e5136e4ec6e4c56e49e6e4776e,
        0x4506e42a6e4036e3dd6e3b76e3916e36b6e3456e31f6e2f96e2d46e2ae6e2896,
        0xe2646e23f6e21a6e1f56e1d06e1ab6e1876e1626e13e6e11a6e0f56e0d16e0ad,
        0x6e0896e0666e0426e01e6dffb6dfd86dfb46df916df6e6df4b6df286df056dee,
        0x36dec06de9e6de7b6de596de376de156ddf36ddd16ddaf6dd8d6dd6b6dd4a6dd,
        0x286dd076dce66dcc56dca46dc836dc626dc416dc206dc006dbdf6dbbf6db9e6d,
        0xb7e6db5e6db3e6db1e6dafe6dade6dabe6da9f6da7f6da606da406da216da026,
        0xd9e36d9c46d9a56d9866d9676d9486d92a6d90b6d8ed6d8ce6d8b06d8926d874,
        0x6d8566d8386d81a6d7fc6d7de6d7c16d7a36d7866d7686d74b6d72e6d7116d6f,
        0x46d6d76d6ba6d69d6d6806d6646d6476d62a6d60e6d5f26d5d56d5b96d59d6d5,
        0x816d5656d5496d52d6d5126d4f66d4da6d4bf6d4a36d4886d46d6d4526d4376d,
        0x41b6d4006d3e66d3cb6d3b06d3956d37b6d3606d3466d32b6d3116d2f76d2dd6,
        0xd2c26d2a86d28e6d2756d25b6d2416d2276d20e6d1f46d1db6d1c16d1a86d18f,
        0x6d1766d15c6d1436d12a6d1116d0f96d0e06d0c76d0af6d0966d07d6d0656d04,
        0xd6d0346d01c6d0046cfec6cfd46cfbc6cfa46cf8c6cf756cf5d6cf456cf2e6cf,
        0x166ceff6cee76ced06ceb96cea26ce8b6ce746ce5d6ce466ce2f6ce186ce016c,
        0xdeb6cdd46cdbe6cda76cd916cd7b6cd646cd4e6cd386cd226cd0c6ccf66cce06,
        0xccca6ccb56cc9f6cc896cc746cc5e6cc496cc336cc1e6cc096cbf46cbdf6cbc9,
        0x6cbb46cba06cb8b6cb766cb616cb4c6cb386cb236cb0f6cafa6cae66cad16cab,
        0xd6caa96ca956ca816ca6d6ca596ca456ca316ca1d6ca096c9f66c9e26c9cf6c9,
        0xbb6c9a86c9946c9816c96e6c95a6c9476c9346c9216c90e6c8fb6c8e86c8d66c,
        0x8c36c8b06c89e6c88b6c8786c8666c8546c8416c82f6c81d6c80b6c7f86c7e66,
        0xc7d46c7c26c7b16c79f6c78d6c77b6c76a6c7586c7466c7356c7236c7126c701,
        0x6c6f06c6de6c6cd6c6bc6c6ab6c69a6c6896c6786c6676c6576c6466c6356c62,
        0x56c6146c6046c5f36c5e36c5d26c5c26c5b26c5a26c5926c5826c5726c5626c5,
        0x526c5426c5326c5226c5136c5036c4f46c4e46c4d56c4c56c4b66c4a76c4976c,
        0x4886c4796c46a6c45b6c44c6c43d6c42e6c41f6c4116c4026c3f36c3e56c3d66,
        0xc3c86c3b96c3ab6c39c6c38e6c3806c3726c3646c3566c3486c33a6c32c6c31e,
        0x6c3106c3026c2f56c2e76c2d96c2cc6c2be6c2b16c2a36c2966c2896c27c6c26,
        0xe6c2616c2546c2476c23a6c22d6c2206c2146c2076c1fa6c1ee6c1e16c1d46c1,
        0xc86c1bb6c1af6c1a36c1966c18a6c17e6c1726c1666c15a6c14e6c1426c1366c,
        0x12a6c11e6c1136c1076c0fb6c0f06c0e46c0d96c0cd6c0c26c0b76c0ab6c0a06,
        0xc0956c08a6c07f6c0746c0696c05e6c0536c0486c03e6c0336c0286c01e6c013,
        0x6c0096bffe6bff46bfea6bfdf6bfd56bfcb6bfc16bfb76bfad6bfa36bf996bf8,
        0xf6bf856bf7b6bf726bf686bf5f6bf556bf4b6bf426bf396bf2f6bf266bf1d6bf,
        0x146bf0a6bf016bef86beef6bee66bedd6bed56becc6bec36beba6beb26bea96b,
        0xea16be986be906be876be7f6be776be6f6be666be5e6be566be4e6be466be3e6,
        0xbe376be2f6be276be1f6be186be106be096be016bdfa6bdf26bdeb6bde46bddc,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdab6bda56bd9e6bd976bd906bd8a6bd8,
        0x36bd7d6bd766bd706bd6a6bd636bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f87a3d97a39b7a33f7a2c67a2327a1847a0bd79fe179ef079deb79cd779bb,
        0x579a857994a79805796b97956779410792b47915578ff578e9478d3178bcf78a,
        0x6e7890f787b078654784fa783a37824f780fe77fb177e6677d1f77bdc77a9c77,
        0x95f77827776f2775c07749377369772427711f7700076ee476dcc76cb776ba57,
        0x6a977698c76884767807667e76580764847638c76297761a4760b475fc775edd,
        0x75df575d1075c2e75b4e75a7075995758bd757e6757127564075571754a3753d,
        0x87530f7524775182750bf74ffe74f3f74e8174dc574d0c74c5474b9d74ae974a,
        0x3674985748d5748277477a746cf746267457e744d8744337438f742ed7424c74,
        0x1ad7410f7407273fd773f3d73ea473e0c73d7673ce073c4c73bb973b2873a977,
        0x3a0773979738ec7385f737d47374a736c173639735b17352b734a6734227339e,
        0x7331c7329a7321a7319a7311b7309d7302072fa472f2972eae72e3472dbb72d4,
        0x372ccc72c5572bdf72b6a72af672a8272a0f7299d7292c728bb7284b727db727,
        0x6d726ff7269172624725b87254d724e2724787240e723a57233d722d57226e72,
        0x208721a27213c720d8720737201071fac71f4a71ee871e8671e2571dc571d657,
        0x1d0571ca671c4871bea71b8c71b2f71ad371a7771a1b719c0719667190c718b2,
        0x7185971800717a871750716f8716a17164b715f47159f71549714f4714a07144,
        0xc713f8713a571352712ff712ad7125b7120a711b97116871118710c871079710,
        0x2a70fdb70f8c70f3e70ef070ea370e5670e0970dbd70d7170d2570cda70c8f70,
        0xc4470bfa70bb070b6670b1d70ad370a8b70a42709fa709b27096a70923708dc7,
        0x08957084f70809707c37077e70738706f3706af7066a70626705e27059f7055b,
        0x70518704d670493704517040f703cd7038c7034b7030a702c970288702487020,
        0x8701c9701897014a7010b700cc7008e7004f700116ffd46ff966ff596ff1c6fe,
        0xdf6fea26fe666fe296fded6fdb26fd766fd3b6fd006fcc56fc8a6fc506fc156f,
        0xbdb6fba16fb686fb2e6faf56fabc6fa836fa4b6fa126f9da6f9a26f96a6f9336,
        0xf8fb6f8c46f88d6f8566f81f6f7e96f7b36f77c6f7476f7116f6db6f6a66f671,
        0x6f63c6f6076f5d26f59e6f5696f5356f5016f4ce6f49a6f4676f4336f4006f3c,
        0xd6f39b6f3686f3366f3036f2d16f29f6f26e6f23c6f20a6f1d96f1a86f1776f1,
        0x466f1166f0e56f0b56f0856f0556f0256eff56efc66ef966ef676ef386ef096e,
        0xeda6eeab6ee7d6ee4e6ee206edf26edc46ed966ed696ed3b6ed0e6ece16ecb46,
        0xec876ec5a6ec2d6ec016ebd46eba86eb7c6eb506eb246eaf86eacd6eaa16ea76,
        0x6ea4b6ea206e9f56e9ca6e99f6e9756e94a6e9206e8f66e8cc6e8a26e8786e84,
        0xe6e8256e7fb6e7d26e7a96e7806e7576e72e6e7056e6dd6e6b46e68c6e6646e6,
        0x3c6e6146e5ec6e5c46e59d6e5756e54e6e5266e4ff6e4d86e4b16e48a6e4646e,
        0x43d6e4176e3f06e3ca6e3a46e37e6e3586e3326e30c6e2e76e2c16e29c6e2776,
        0xe2516e22c6e2076e1e26e1be6e1996e1746e1506e12c6e1076e0e36e0bf6e09b,
        0x6e0786e0546e0306e00d6dfe96dfc66dfa36df806df5c6df3a6df176def46ded,
        0x16deaf6de8c6de6a6de486de266de046dde26ddc06dd9e6dd7c6dd5b6dd396dd,
        0x186dcf66dcd56dcb46dc936dc726dc516dc316dc106dbef6dbcf6dbae6db8e6d,
        0xb6e6db4e6db2e6db0e6daee6dace6daae6da8f6da6f6da506da316da116d9f26,
        0xd9d36d9b46d9956d9766d9586d9396d91a6d8fc6d8dd6d8bf6d8a16d8836d865,
        0x6d8476d8296d80b6d7ed6d7d06d7b26d7946d7776d75a6d73c6d71f6d7026d6e,
        0x56d6c86d6ab6d68f6d6726d6556d6396d61c6d6006d5e46d5c76d5ab6d58f6d5,
        0x736d5576d53b6d5206d5046d4e86d4cd6d4b16d4966d47a6d45f6d4446d4296d,
        0x40e6d3f36d3d86d3bd6d3a36d3886d36d6d3536d3386d31e6d3046d2ea6d2cf6,
        0xd2b56d29b6d2816d2686d24e6d2346d21a6d2016d1e76d1ce6d1b56d19b6d182,
        0x6d1696d1506d1376d11e6d1056d0ec6d0d46d0bb6d0a26d08a6d0716d0596d04,
        0x16d0286d0106cff86cfe06cfc86cfb06cf986cf806cf696cf516cf396cf226cf,
        0x0a6cef36cedc6cec56cead6ce966ce7f6ce686ce516ce3a6ce246ce0d6cdf66c,
        0xde06cdc96cdb36cd9c6cd866cd6f6cd596cd436cd2d6cd176cd016cceb6ccd56,
        0xccbf6ccaa6cc946cc7f6cc696cc546cc3e6cc296cc136cbfe6cbe96cbd46cbbf,
        0x6cbaa6cb956cb806cb6b6cb576cb426cb2d6cb196cb046caf06cadc6cac76cab,
        0x36ca9f6ca8b6ca776ca636ca4f6ca3b6ca276ca136ca006c9ec6c9d86c9c56c9,
        0xb16c99e6c98b6c9776c9646c9516c93e6c92b6c9186c9056c8f26c8df6c8cc6c,
        0x8b96c8a76c8946c8826c86f6c85d6c84a6c8386c8266c8146c8016c7ef6c7dd6,
        0xc7cb6c7b96c7a86c7966c7846c7726c7616c74f6c73e6c72c6c71b6c7096c6f8,
        0x6c6e76c6d66c6c56c6b46c6a36c6926c6816c6706c65f6c64e6c63e6c62d6c61,
        0xc6c60c6c5fb6c5eb6c5db6c5ca6c5ba6c5aa6c59a6c58a6c57a6c56a6c55a6c5,
        0x4a6c53a6c52a6c51b6c50b6c4fb6c4ec6c4dc6c4cd6c4be6c4ae6c49f6c4906c,
        0x4816c4716c4626c4536c4446c4366c4276c4186c4096c3fb6c3ec6c3dd6c3cf6,
        0xc3c06c3b26c3a46c3956c3876c3796c36b6c35d6c34f6c3416c3336c3256c317,
        0x6c3096c2fb6c2ee6c2e06c2d36c2c56c2b86c2aa6c29d6c28f6c2826c2756c26,
        0x86c25b6c24e6c2416c2346c2276c21a6c20d6c2016c1f46c1e76c1db6c1ce6c1,
        0xc26c1b56c1a96c19d6c1906c1846c1786c16c6c1606c1546c1486c13c6c1306c,
        0x1246c1186c10d6c1016c0f66c0ea6c0df6c0d36c0c86c0bc6c0b16c0a66c09b6,
        0xc0906c0846c0796c06e6c0646c0596c04e6c0436c0386c02e6c0236c0196c00e,
        0x6c0046bff96bfef6bfe56bfda6bfd06bfc66bfbc6bfb26bfa86bf9e6bf946bf8,
        0xa6bf806bf776bf6d6bf636bf5a6bf506bf476bf3d6bf346bf2b6bf216bf186bf,
        0x0f6bf066befd6bef46beeb6bee26bed96bed06bec76bebf6beb66bead6bea56b,
        0xe9c6be946be8c6be836be7b6be736be6b6be626be5a6be526be4a6be426be3b6,
        0xbe336be2b6be236be1c6be146be0c6be056bdfd6bdf66bdef6bde76bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda16bd9a6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd676bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2a6bd256bd1f6bd196bd146bd0e6bd096bd046bcfe6bcf96bcf46bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccc6bcc76bcc26bcbe6bcb96bcb46bcb06,
        0xbcac6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 201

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
        checkHeight grid (reachTick 143 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 201 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 201 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 201 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 201 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 201 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 201 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P201
