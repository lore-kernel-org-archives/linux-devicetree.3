Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478477;
	b=5pbB3Mc/Hd1cPBHNn1oTxvXrOcvgr1OXBOMz3Ll27PQeTqAKi/ta5Ma/j9zHNhOLo5Cv
	 sTZjpUVggza1I82h26msHC5Cj4F7Nxg7odvwqbfepjSYkrDDerHWFaoCrFV/tnT/pwY18
	 /ITn5TNw7BhcHL86tQKEE16qE+yPCIIVSpy8Sq+dRIVpBdWwPn/EOUY6x+qUxUlz1jEhF
	 ZVF0EY4h4Vql6MWJGWfrTwIYDaxB8AVB57+xutkyT18yBbm6p3ThAzhKii1saSXJLkoMu
	 VpR8ZNdrr6HbyNpK33Oaf18Vk05jM182ao4sTa7MUFgPPbv/ux5HNNDy8+ihDYs5ehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EpBC+ZFL7Y6JWSyXQee/M8R4U4Et4zo3vL0sKiWn+Nc=;
	b=iVAhIvSt1brLrRNopXKBfK4f42dM4tBcGlrRkjEE8Wk/x7v5HCN8H4X4dw5twyztSALN
	 U2Wf5r0YCwRc9SrP4d0CQCAVOGXDrRV3hLI9uPdurWlC57rmxfx1wfU/t7gG/cDLEeYgI
	 hXdDjlVZhYlXducBcYSGR5+ClCA8plqwPcmob5RLquMTLP8+4poKu5ytZJdJWKpYzpIVf
	 ATKUUQhJHBQqnne0FlEZMZhaaX4tphXG/Vh1099L7B+PM7aR6W41iQdQc7ckSYIYrk54V
	 6MVEEXgE9kUp4t6xpww/EcvUTP8PCVbu1KdfPzZNwurdqHRnNXk78QNMU4g4CDW3WVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjEv0C8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D93606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjEv0C8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BA9E1F00936;
	Thu, 17 Dec 2026 03:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478477;
	bh=EpBC+ZFL7Y6JWSyXQee/M8R4U4Et4zo3vL0sKiWn+Nc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PjEv0C8OGMv1oubiuZ3wY3F4EkIQdn41d5/sbnhu6kECv1MEpBu/SDifioZ3Pk2vs
	 noep0yFEII5iu6Eo0N4VUOZUypfkQX83DI20R6j+qYaan0cJCojhL+WDPPKParficF
	 alDoLiOOno9CUrdaRaJV/D21GOty1ltliRBFE0FbkTRbvz8tCrr2Xt/7D5XD/ZTSI7
	 IJ+EsQRBcHanmN4hineWoHcvIV0WVPoJr2lY2W3hczVVuO5DTDlQR9Qzy6cjIDapXk
	 luvsceis6Q0Y9ZCxA+F3uvFd4c0Fj0pdmpdVeqNmQtYpfHoK9DkHdYLtMgjqTyhk66
	 pYsi7On0QMnsg==
Message-ID: <sashiko-outbox-274412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: msm8998: wire up interconnect
 paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 03:34:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: msm8998: DMA BLSP QUP nodes lack
  interconnects
- [High] arm64: dts: qcom: msm8998: Venus lacks bw tables, votes 1000
  kBps
- [High] arm64: dts: qcom: msm8998: missing CPU-to-DDR voter drops
  bimc_clk
- [Medium] arm64: dts: qcom: msm8998: A540 suspend pins BIMC at 412 MHz
--

commit ae1240bf22c285b49380a62d6054f14419cf0561
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8998: wire up interconnect paths

This commit wires up interconnect paths for PCIe, UFS, GPU, USB, SDHC2,
MDSS, and Venus in msm8998.dtsi, and adds OPP bandwidth votes for the GPU
and SDHC2.

> diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/=
qcom/msm8998.dtsi
> index 3824ebcc5fbf2..aa8bf9eafad3e 100644
> --- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi

[ ... ]

> @@ -1014,6 +1015,12 @@ pcie0: pcie@1c00000 {
>  			ranges =3D <0x01000000 0x0 0x00000000 0x1b200000 0x0 0x100000>,
>  				 <0x02000000 0x0 0x1b300000 0x1b300000 0x0 0xd00000>;
> =20
> +			interconnects =3D <&a1noc MASTER_PCIE_0 RPM_ALWAYS_TAG
> +					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
> +					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
> +					 &snoc SLAVE_PCIE_0 RPM_ACTIVE_TAG>;
> +			interconnect-names =3D "pcie-mem", "cpu-pcie";

[Severity: High]
Does wiring peripheral consumers to bimc without a CPU-to-DDR voter drop
bimc_clk to its minimum rate during CPU-bound workloads?

msm8998_bimc leaves keep_alive false, and nothing in msm8998.dtsi votes on
gnoc MASTER_APSS_PROC to bimc SLAVE_EBI, even though icc-bwmon.c already
supports qcom,msm8998-bwmon.

Once icc_sync_state() clears the boot votes and the wired peripherals are
idle or runtime-suspended, qcom_icc_set() commits 0 kHz to bimc_clk,
throttling CPU memory-bound workloads to RPM's minimum DDR clock.

[ ... ]

> @@ -1622,6 +1635,10 @@ adreno_gpu: gpu@5000000 {
>  				"rbcpr",
>  				"core";
> =20
> +			interconnects =3D <&bimc MASTER_OXILI RPM_ALWAYS_TAG
> +					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
> +			interconnect-names =3D "gfx-mem";

[ ... ]

>  				opp-257000000 {
>  					opp-hz =3D /bits/ 64 <257000000>;
>  					opp-level =3D <RPM_SMD_LEVEL_MIN_SVS>;
> +					opp-peak-kBps =3D <3296000>;
>  					opp-supported-hw =3D <0xff>;
>  				};

[Severity: Medium]
Does adding opp-peak-kBps with RPM_ALWAYS_TAG on adreno_gpu permanently pin
bimc_clk at 412 MHz after the GPU resumes once?

On Adreno A540 suspend, adreno_runtime_suspend() -> a5xx_pm_suspend() ->
msm_gpu_pm_suspend() -> disable_clk() calls dev_pm_opp_set_rate() with
27000000 Hz instead of 0 or dev_pm_opp_set_opp(dev, NULL).

Because the target frequency is non-zero, dev_pm_opp_set_rate() skips
_disable_opp_table() and selects opp-257000000 via _find_freq_ceil(),
keeping its 3296000 kBps peak vote in both RPM active and sleep sets
through GPU runtime suspend and system suspend.

[ ... ]

> @@ -2355,12 +2385,57 @@ sdhc2: mmc@c0a4900 {
>  				     <GIC_SPI 221 IRQ_TYPE_LEVEL_HIGH>;
>  			interrupt-names =3D "hc_irq", "pwr_irq";
> =20
> +			interconnects =3D <&a2noc MASTER_SDCC_2 RPM_ALWAYS_TAG
> +					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
> +			interconnect-names =3D "sdhc-ddr";

[ ... ]

>  		};
> =20
>  		blsp1_dma: dma-controller@c144000 {

[Severity: High]
Can omitting interconnects on the BLSP1 and BLSP2 QUP I2C and SPI nodes
stall BAM DMA transfers once icc_sync_state() runs?

msm8998_a1noc and msm8998_a2noc both leave keep_alive false, so
qcom_icc_set() commits 0 kHz to aggre1_clk and aggre2_clk whenever wired
consumers are disabled or idle (for example on msm8998-oneplus-common.dtsi,
where blsp1_i2c5 and blsp1_i2c6 are enabled while sdhc2 stays disabled).

Both qup_i2c_probe() and spi_qup_probe() already look up an unnamed
interconnects path via devm_of_icc_get(dev, NULL) to vote bandwidth during
BAM DMA transfers.  Wiring a2noc MASTER_BLSP_1 and a1noc MASTER_BLSP_2 on
the BLSP QUP nodes would keep the aggregation NoC clocks up during DMA.

[ ... ]

> @@ -3263,6 +3348,11 @@ venus: video-codec@cc00000 {
>  				 <&mmcc VIDEO_MAXI_CLK>;
>  			clock-names =3D "core", "iface", "bus", "mbus";
> =20
> +			interconnects =3D <&mnoc MASTER_VENUS RPM_ALWAYS_TAG
> +					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
> +					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
> +					 &mnoc_ahb SLAVE_VENUS_CFG RPM_ACTIVE_TAG>;
> +			interconnect-names =3D "video-mem", "cpu-cfg";

[Severity: High]
Does wiring video-mem on venus starve MNOC and BIMC bandwidth during active
video decode and encode workloads?

Making core->video_path non-NULL activates load_scale_bw() in
drivers/media/platform/qcom/venus/pm_helpers.c, but msm8998_res in
drivers/media/platform/qcom/venus/core.c leaves bw_tbl_enc and bw_tbl_dec
unset.

With bw_tbl NULL, mbs_to_bw() returns 0/0 and load_scale_bw() falls back to
voting 1000 kBps average and 0 peak for every active stream, dropping
mmaxi_0_clk and bimc_clk and causing frame drops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-msm8998-ic=
c-v2-0-b1179274bd6c@oss.qualcomm.com?part=3D6
