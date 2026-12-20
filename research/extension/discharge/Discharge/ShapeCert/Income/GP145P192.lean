import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffc77fef77fda77fbc77f9677f6977f3377ef677eb077e6477e1077db,
        0x577d5477cec77c7e77c0a77b9077b1177a8d77a0377976778e47784e777b4777,
        0x1777677775d37752d77483773d87732b7727b771ca771187706376fae76ef876,
        0xe4076d8876ccf76c1676b5c76aa2769e87692e76873767b9766ff766457658c7,
        0x64d37641a76362762aa761f37613c7608675fd175f1d75e6975db775d0575c54,
        0x75ba375af475a4575998758eb7583f75795756eb756427559a754f47544e753a,
        0x97530575262751c07511f7507f74fe174f4374ea674e0a74d6f74cd574c3c74b,
        0xa474b0d74a77749e27494e748ba74828747977470674677745e87455b744ce74,
        0x442743b77432d742a37421b741947410d740877400273f7e73efa73e7873df67,
        0x3d7573cf573c7673bf773b7973afc73a8073a047398a73910738967381e737a6,
        0x7372f736b873642735cd73559734e573472734007338e7331d732ac7323c731c,
        0xd7315f730f1730837301772fab72f3f72ed472e6a72e0072d9772d2e72cc672c,
        0x5f72bf872b9272b2c72ac672a62729fe7299a72937728d47287272810727af72,
        0x74f726ee7268f72630725d17257372515724b87245b723ff723a372347722ec7,
        0x229272238721de721857212c720d47207c7202571fcd71f7771f2071ecb71e75,
        0x71e2071dcb71d7771d2371cd071c7d71c2a71bd871b8671b3471ae371a9271a4,
        0x2719f1719a27195271903718b47186671818717ca7177d71730716e371697716,
        0x4b715ff715b4715697151e714d37148971440713f6713ad713647131b712d371,
        0x28b71243711fc711b57116e71128710e17109c710567101170fcb70f8770f427,
        0x0efe70eba70e7670e3370def70dac70d6a70d2770ce570ca370c6270c2070bdf,
        0x70b9e70b5e70b1d70add70a9d70a5d70a1e709df709a07096170923708e4708a,
        0x6708697082b707ee707b17077470737706fb706be70682706477060b705d0705,
        0x957055a7051f704e5704aa7047070436703fd703c37038a7035170318702df70,
        0x2a77026f70237701ff701c77018f7015870121700ea700b37007d70047700106,
        0xffda6ffa56ff6f6ff396ff046fecf6fe9a6fe666fe316fdfd6fdc86fd946fd61,
        0x6fd2d6fcf96fcc66fc936fc606fc2d6fbfa6fbc86fb966fb636fb316faff6fac,
        0xe6fa9c6fa6b6fa3a6fa096f9d86f9a76f9766f9466f9166f8e66f8b66f8866f8,
        0x566f8276f7f76f7c86f7996f76a6f73b6f70d6f6de6f6b06f6826f6546f6266f,
        0x5f86f5ca6f59d6f5706f5426f5156f4e86f4bc6f48f6f4636f4366f40a6f3de6,
        0xf3b26f3866f35a6f32f6f3036f2d86f2ad6f2826f2576f22c6f2016f1d76f1ad,
        0x6f1826f1586f12e6f1046f0da6f0b16f0876f05e6f0356f00b6efe26efb96ef9,
        0x16ef686ef3f6ef176eeef6eec66ee9e6ee766ee4f6ee276edff6edd86edb06ed,
        0x896ed626ed3b6ed146eced6ecc66eca06ec796ec536ec2d6ec066ebe06ebba6e,
        0xb956eb6f6eb496eb246eafe6ead96eab46ea8f6ea6a6ea456ea206e9fc6e9d76,
        0xe9b36e98e6e96a6e9466e9226e8fe6e8da6e8b66e8936e86f6e84c6e8286e805,
        0x6e7e26e7bf6e79c6e7796e7566e7346e7116e6ef6e6cc6e6aa6e6886e6666e64,
        0x46e6226e6006e5de6e5bd6e59b6e57a6e5586e5376e5166e4f56e4d46e4b36e4,
        0x926e4726e4516e4316e4106e3f06e3d06e3af6e38f6e36f6e34f6e3306e3106e,
        0x2f06e2d16e2b16e2926e2736e2536e2346e2156e1f66e1d76e1b96e19a6e17b6,
        0xe15d6e13e6e1206e1026e0e46e0c56e0a76e08a6e06c6e04e6e0306e0136dff5,
        0x6dfd86dfba6df9d6df806df626df456df286df0c6deef6ded26deb56de996de7,
        0xc6de606de436de276de0b6ddef6ddd36ddb76dd9b6dd7f6dd636dd486dd2c6dd,
        0x116dcf56dcda6dcbe6dca36dc886dc6d6dc526dc376dc1c6dc016dbe76dbcc6d,
        0xbb26db976db7d6db626db486db2e6db146dafa6dae06dac66daac6da926da786,
        0xda5f6da456da2c6da126d9f96d9e06d9c76d9ad6d9946d97b6d9626d94a6d931,
        0x6d9186d8ff6d8e76d8ce6d8b66d89d6d8856d86d6d8556d83d6d8246d80c6d7f,
        0x56d7dd6d7c56d7ad6d7966d77e6d7666d74f6d7386d7206d7096d6f26d6db6d6,
        0xc46d6ad6d6966d67f6d6686d6516d63b6d6246d60d6d5f76d5e06d5ca6d5b46d,
        0x59e6d5876d5716d55b6d5456d52f6d5196d5046d4ee6d4d86d4c36d4ad6d4986,
        0xd4826d46d6d4576d4426d42d6d4186d4036d3ee6d3d96d3c46d3af6d39a6d386,
        0x6d3716d35d6d3486d3346d31f6d30b6d2f76d2e26d2ce6d2ba6d2a66d2926d27,
        0xe6d26a6d2566d2436d22f6d21b6d2086d1f46d1e16d1cd6d1ba6d1a76d1946d1,
        0x806d16d6d15a6d1476d1346d1216d10f6d0fc6d0e96d0d66d0c46d0b16d09f6d,
        0x08c6d07a6d0686d0566d0436d0316d01f6d00d6cffb6cfe96cfd76cfc66cfb46,
        0xcfa26cf906cf7f6cf6d6cf5c6cf4a6cf396cf286cf176cf056cef46cee36ced2,
        0x6cec16ceb06ce9f6ce8f6ce7e6ce6d6ce5c6ce4c6ce3b6ce2b6ce1a6ce0a6cdf,
        0xa6cde96cdd96cdc96cdb96cda96cd996cd896cd796cd696cd596cd4a6cd3a6cd,
        0x2a6cd1b6cd0b6ccfc6ccec6ccdd6ccce6ccbf6ccaf6cca06cc916cc826cc736c,
        0xc646cc556cc466cc386cc296cc1a6cc0c6cbfd6cbef6cbe06cbd26cbc36cbb56,
        0xcba76cb996cb8a6cb7c6cb6e6cb606cb526cb446cb376cb296cb1b6cb0d6cb00,
        0x6caf26cae56cad76caca6cabc6caaf6caa26ca956ca886ca7a6ca6d6ca606ca5,
        0x36ca466ca3a6ca2d6ca206ca136ca076c9fa6c9ee6c9e16c9d56c9c86c9bc6c9,
        0xb06c9a36c9976c98b6c97f6c9736c9676c95b6c94f6c9436c9386c92c6c9206c,
        0x9146c9096c8fd6c8f26c8e66c8db6c8d06c8c46c8b96c8ae6c8a36c8986c88d6,
        0xc8826c8776c86c6c8616c8576c84c6c8416c8376c82c6c8216c8176c80d6c802,
        0x6c7f86c7ee6c7e36c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7946c78a6c78,
        0x06c7776c76d6c7636c75a6c7506c7476c73e6c7346c72b6c7226c7196c7106c7,
        0x076c6fe6c6f56c6ec6c6e36c6da6c6d16c6c96c6c06c6b86c6af6c6a76c69e6c,
        0x6966c68d6c6856c67d6c6756c66d6c6646c65c6c6546c64d6c6456c63d6c6356,
        0xc62d6c6266c61e6c6176c60f6c6086c6006c5f96c5f16c5ea6c5e36c5dc6c5d5,
        0x6c5ce6c5c76c5c06c5b96c5b26c5ab6c5a46c59e6c5976c5906c58a6c5836c57,
        0xd6c5776c5706c56a6c5646c55e6c5586c5516c54b6c5456c5406c53a6c5346c5,
        0x2e6c5286c5236c51d6c5186c5126c50d6c5076c5026c4fd6c4f76c4f26c4ed6c,
        0x4e86c4e36c4de6c4d96c4d46c4cf6c4cb6c4c66c4c16c4bd6c4b86c4b46c4af6,
        0xc4ab6c4a76c4a26c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47e6c47b,
        0x6c4776c4736c4706c46c6c4696c4656c4626c45f6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4436c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffe77ff577fe477fcb77fa977f8077f4e77f1477ed377e8a77e3a77de377d8,
        0x577d2077cb577c4477bcd77b5077acf77a48779bc7792d778997780177765776,
        0xc6776247757f774d87742d77381772d37722277170770bd7700876f5276e9b76,
        0xde476d2b76c7276bb976aff76a457698a768d0768167675c766a2765e87652f7,
        0x6476763bd763057624e76197760e17602b75f7775ec375e1075d5d75cac75bfb,
        0x75b4b75a9c759ee7594175895757ea7573f75696755ee75547754a0753fb7535,
        0x7752b3752117516f750cf7503074f9174ef474e5774dbc74d2274c8874bf074b,
        0x5874ac274a2c749977490474871747df7474e746be7462f745a1745147448874,
        0x3fc74372742e87425f741d774150740ca7404473fc073f3c73eb973e3773db57,
        0x3d3573cb573c3673bb873b3b73abe73a42739c77394c738d37385a737e17376a,
        0x736f37367d73608735937351f734ab73439733c673355732e473274732057319,
        0x673128730ba7304d72fe072f7572f0972e9f72e3572dcb72d6372cfa72c9272c,
        0x2b72bc572b5f72af972a9472a2f729cc7296872905728a372841727e07277f72,
        0x71e726bf7265f72600725a272544724e6724897242d723d1723757231a722bf7,
        0x22657220b721b27215972100720a87205071ff971fa271f4c71ef571ea071e4b,
        0x71df671da171d4d71cf971ca671c5371c0171baf71b5d71b0b71aba71a6a71a1,
        0x9719c97197a7192b718dc7188d7183f717f1717a37175671709716bd71671716,
        0x25715d97158e71543714f9714ae714647141b713d17138871340712f7712af71,
        0x26771220711d8711927114b71105710be710797103370fee70fa970f6470f207,
        0x0edc70e9870e5470e1170dce70d8b70d4870d0670cc470c8270c4170c0070bbf,
        0x70b7e70b3d70afd70abd70a7d70a3e709fe709bf709807094270903708c57088,
        0x77084a7080c707cf707927075570719706dc706a07066570629705ed705b2705,
        0x777053c70502704c77048d7045370419703e0703a67036d70334702fc702c370,
        0x28b702527021b701e3701ab701747013d70106700cf70098700627002b6fff56,
        0xffbf6ff8a6ff546ff1f6feea6feb56fe806fe4b6fe176fde26fdae6fd7a6fd47,
        0x6fd136fce06fcac6fc796fc466fc146fbe16fbaf6fb7c6fb4a6fb186fae76fab,
        0x56fa846fa526fa216f9f06f9bf6f98f6f95e6f92e6f8fe6f8ce6f89e6f86e6f8,
        0x3e6f80f6f7e06f7b16f7826f7536f7246f6f56f6c76f6996f66b6f63d6f60f6f,
        0x5e16f5b46f5866f5596f52c6f4ff6f4d26f4a56f4796f44c6f4206f3f46f3c86,
        0xf39c6f3706f3456f3196f2ee6f2c26f2976f26c6f2426f2176f1ec6f1c26f197,
        0x6f16d6f1436f1196f0ef6f0c66f09c6f0736f0496f0206eff76efce6efa56ef7,
        0xc6ef546ef2b6ef036eedb6eeb26ee8a6ee626ee3b6ee136edeb6edc46ed9d6ed,
        0x756ed4e6ed276ed006ecda6ecb36ec8d6ec666ec406ec1a6ebf36ebcd6eba86e,
        0xb826eb5c6eb376eb116eaec6eac76eaa16ea7c6ea576ea336ea0e6e9e96e9c56,
        0xe9a06e97c6e9586e9346e9106e8ec6e8c86e8a46e8816e85d6e83a6e8176e7f3,
        0x6e7d06e7ad6e78a6e7686e7456e7226e7006e6dd6e6bb6e6996e6776e6556e63,
        0x36e6116e5ef6e5cd6e5ac6e58a6e5696e5486e5276e5056e4e46e4c46e4a36e4,
        0x826e4616e4416e4206e4006e3e06e3bf6e39f6e37f6e35f6e3406e3206e3006e,
        0x2e06e2c16e2a26e2826e2636e2446e2256e2066e1e76e1c86e1a96e18b6e16c6,
        0xe14e6e12f6e1116e0f36e0d56e0b66e0986e07b6e05d6e03f6e0216e0046dfe6,
        0x6dfc96dfab6df8e6df716df546df376df1a6defd6dee06dec46dea76de8a6de6,
        0xe6de526de356de196ddfd6dde16ddc56dda96dd8d6dd716dd556dd3a6dd1e6dd,
        0x036dce76dccc6dcb16dc966dc7b6dc606dc456dc2a6dc0f6dbf46dbd96dbbf6d,
        0xba46db8a6db6f6db556db3b6db216db076daed6dad36dab96da9f6da856da6c6,
        0xda526da396da1f6da066d9ec6d9d36d9ba6d9a16d9886d96f6d9566d93d6d924,
        0x6d90c6d8f36d8da6d8c26d8aa6d8916d8796d8616d8496d8306d8186d8006d7e,
        0x96d7d16d7b96d7a16d78a6d7726d75b6d7436d72c6d7156d6fd6d6e66d6cf6d6,
        0xb86d6a16d68a6d6736d65d6d6466d62f6d6196d6026d5ec6d5d56d5bf6d5a96d,
        0x5926d57c6d5666d5506d53a6d5246d50f6d4f96d4e36d4cd6d4b86d4a26d48d6,
        0xd4776d4626d44d6d4386d4226d40d6d3f86d3e36d3ce6d3ba6d3a56d3906d37b,
        0x6d3676d3526d33e6d3296d3156d3016d2ec6d2d86d2c46d2b06d29c6d2886d27,
        0x46d2606d24d6d2396d2256d2126d1fe6d1eb6d1d76d1c46d1b06d19d6d18a6d1,
        0x776d1646d1516d13e6d12b6d1186d1056d0f26d0e06d0cd6d0bb6d0a86d0966d,
        0x0836d0716d05f6d04c6d03a6d0286d0166d0046cff26cfe06cfce6cfbd6cfab6,
        0xcf996cf886cf766cf656cf536cf426cf306cf1f6cf0e6cefd6ceec6cedb6ceca,
        0x6ceb96cea86ce976ce866ce756ce656ce546ce446ce336ce236ce126ce026cdf,
        0x26cde16cdd16cdc16cdb16cda16cd916cd816cd716cd616cd526cd426cd326cd,
        0x236cd136cd046ccf46cce56ccd56ccc66ccb76cca86cc996cc8a6cc7b6cc6c6c,
        0xc5d6cc4e6cc3f6cc306cc226cc136cc046cbf66cbe76cbd96cbcb6cbbc6cbae6,
        0xcba06cb926cb836cb756cb676cb596cb4b6cb3e6cb306cb226cb146cb076caf9,
        0x6caec6cade6cad16cac36cab66caa96ca9b6ca8e6ca816ca746ca676ca5a6ca4,
        0xd6ca406ca336ca266ca1a6ca0d6ca006c9f46c9e76c9db6c9ce6c9c26c9b66c9,
        0xa96c99d6c9916c9856c9796c96d6c9616c9556c9496c93d6c9326c9266c91a6c,
        0x90f6c9036c8f86c8ec6c8e16c8d56c8ca6c8bf6c8b46c8a96c89d6c8926c8876,
        0xc87c6c8726c8676c85c6c8516c8476c83c6c8316c8276c81c6c8126c8076c7fd,
        0x6c7f36c7e96c7de6c7d46c7ca6c7c06c7b66c7ac6c7a26c7996c78f6c7856c77,
        0xb6c7726c7686c75f6c7556c74c6c7426c7396c7306c7276c71d6c7146c70b6c7,
        0x026c6f96c6f06c6e76c6df6c6d66c6cd6c6c46c6bc6c6b36c6ab6c6a26c69a6c,
        0x6926c6896c6816c6796c6716c6696c6606c6586c6516c6496c6416c6396c6316,
        0xc62a6c6226c61a6c6136c60b6c6046c5fc6c5f56c5ee6c5e76c5df6c5d86c5d1,
        0x6c5ca6c5c36c5bc6c5b56c5af6c5a86c5a16c59a6c5946c58d6c5876c5806c57,
        0xa6c5736c56d6c5676c5616c55b6c5546c54e6c5486c5436c53d6c5376c5316c5,
        0x2b6c5266c5206c51a6c5156c50f6c50a6c5056c4ff6c4fa6c4f56c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4cd6c4c86c4c46c4bf6c4ba6c4b66c4b26c4ad6,
        0xc4a96c4a46c4a06c49c6c4986c4946c4906c48c6c4886c4846c4806c47c6c479,
        0x6c4756c4716c46e6c46a6c4676c4646c4606c45d6c45a6c4576c4546c4506c44,
        0xd6c44b6c4486c4456c4426c43f6c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 192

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
        checkHeight grid (reachTick 145 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 192 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 192 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 192 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 192 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 192 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 192 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P192
