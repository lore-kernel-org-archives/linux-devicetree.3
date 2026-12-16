Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420235;
	b=lm5PblGoB7k/L/5Xzn71Pfa7Sd0FbbJoqPpnvROBytdsuhcyvZUlbVeTuG4xN+0lApw5
	 4bb3/07DcTOhMFGAEPhDfeSmFnxPIxyK4Q0cBxfmk7dfSBDT2hAtKLC546FKDhrnl1EXU
	 JTvl60X6J2oI/5a3W5kIOBQA3DPkuhN1qSra9Qyf8sTc9mQwNVsfio4MQSKysIDttVhEI
	 KlHbZpAAYVuenxKL8qK0YeEYMJh3sj/3KJtpDC0nTpm4vQMrkpHIbAXEALF2VxN4/L7+A
	 YJdOapX7eX2LikDdLn0F0UbhHsqsAYNO9I/l6YiBLEQ5jYEehmFf8A4TMaXG/TYSQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dc9lRoh/+fmF5mK0c9S3lwH4bi5E9SweP0NlzXvh5cI=;
	b=VKUZb/61QUklAKwL3TOHnVZ53DfB89Y1HBI6LrBi98ZM0kDbYoLhaShXGqKWFX730lJ+
	 IQi+9mm40isIcaUh4KIqmQmVjewFL8V+Z2gIE03aM870CoHEZ5LYWbrpoJZTspAyZ9rk6
	 2mASk57hx0Sg0cAOpqtsfM4SI8V+qzbMKwiPADhaBK6zLKs/YEc5DV1A2J2uNsUaxjRHe
	 0dhrCMWszxdzxGZ3aqcBHox97tyvHwX+yhJmU34SzhwMOGg8pL74babdAKzGhXEryu+W2
	 +bdF9yxJQT0AFodRDhQ7yrHg8G4iNSEjYW5dAQnlzipKsxTj4U2x8RrPwL3huNNpGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQi8Bx80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E949B606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQi8Bx80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833511F01568;
	Wed, 16 Dec 2026 11:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420234;
	bh=Dc9lRoh/+fmF5mK0c9S3lwH4bi5E9SweP0NlzXvh5cI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lQi8Bx80+7En7eYmBwxR1GSwbpMfnpCEfeZbsoLUFXVD7TKy/kZkHG4rG8wwiT90S
	 5xnq23GxWnV0LoSRcYGoB3tq39Cws3BavwSgJJk7LdjNGq2/RYufZtM/TOAYGdJPKW
	 U0JfBXuiSudCCx6Kr4eVSCTJ/gxsdjoaalPEzmVoBYgue4scmx0n20R/822N8u1zzM
	 1BP5LrhYdX0vNSz9o81aGnocvgwnqp9d0++LE/xiiINEOrsInAQC72aGp9dnAEEshw
	 qYpdQ9GJ/zCRPOq7eNd9mBn+IYVM9ARrTXqrFqS9uyAyt/LJXNcLA9mt1406+GaIxS
	 Kr4UOI+lbx1mA==
Message-ID: <sashiko-outbox-272888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: msm8937: add interconnect nodes
 and wire consumers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-msm8937-interconnect-v3-1-ad2442f59496@proton.me>
References: <20261216-msm8937-interconnect-v3-1-ad2442f59496@proton.me>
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
Date: Wed, 16 Dec 2026 11:23:54 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] arm64: dts: qcom: msm8937: missing CPU clocks drop BIMC DDR
  clock to 0 kHz
- [High] arm64: dts: qcom: msm8937: snoc_mm drops bus_2_clk during
  simple-framebuffer
- [High] arm64: dts: qcom: msm8937: sdhc_1/2 interconnects inert without
  OPP tables
- [Medium] arm64: dts: qcom: msm8937: NoC reg sizes equal inclusive
  max_register
- [Medium] arm64: dts: qcom: msm8937: GPU suspend 27 MHz pins 2.23 GB/s
  BIMC vote
- [Medium] arm64: dts: qcom: msm8937: blsp1_uart2 interconnects inert
  without OPP table
- [Medium] arm64: dts: qcom: msm8937 GPU opp-19200000 drops interconnect
  votes to zero
--

commit 8c07cc13f2941bf494e9c7ee1a0a42caf252b72d
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: add interconnect nodes and wire consumers

This commit adds the BIMC, PCNOC, SNOC, and snoc_mm interconnect provider
nodes to msm8937.dtsi, wires interconnect paths for the CPUs, MDSS, GPU,
SDHC1/2, and BLSP1/2 peripherals, and populates opp-peak-kBps entries in
the CPU and GPU OPP tables.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..8a4c060bd3a29 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi

[ ... ]

> @@ -38,6 +40,8 @@ cpu0: cpu@0 {
>  			device_type =3D "cpu";
>  			enable-method =3D "psci";
>  			operating-points-v2 =3D <&cpu_opp_table_c0>;
> +			interconnects =3D <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
> +					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
>  			next-level-cache =3D <&l2_0>;
>  			#cooling-cells =3D <2>;

[Severity: High]
As reported by Konrad Dybcio on v1 [1], will CPU DDR bandwidth voting
actually activate here when cpu0 through cpu7 have no clocks property?

Neither msm8937.dtsi nor msm8937-xiaomi-land.dts defines clocks on the
CPU nodes, so cpufreq_init() in drivers/cpufreq/cpufreq-dt.c fails
clk_get(cpu_dev, NULL) with -ENOENT and never applies the opp-peak-kBps
votes in cpu_opp_table_c0 and cpu_opp_table_c1.  Because register_cpu()
does not set cpu->dev.fwnode, fw_devlink does not hold off bimc
sync_state, and msm8937_bimc and msm8937_snoc leave keep_alive false.

Once icc_sync_state() clears the INT_MAX boot handoff votes on
msm8937-xiaomi-land.dts, bimc_clk and bus_1_clk drop to 0 kHz whenever
I2C is idle, throttling DDR bandwidth to the RPM floor under CPU load.
Separately, always-enabled scm calls devm_of_icc_get() in
drivers/firmware/qcom/qcom_scm.c and still has no interconnects property.

[ ... ]

> @@ -659,6 +687,12 @@ rng@e3000 {
>  			clock-names =3D "core";
>  		};
> =20
> +		bimc: interconnect@400000 {
> +			compatible =3D "qcom,msm8937-bimc";
> +			reg =3D <0x00400000 0x5a000>;
> +			#interconnect-cells =3D <2>;
> +		};

[Severity: Medium]
Can reading /sys/kernel/debug/regmap/400000.interconnect/registers fault
with a kernel oops on 4 KiB-page kernels?

msm8937_bimc_regmap_config in drivers/interconnect/qcom/msm8937.c sets an
inclusive max_register of 0x5A000, matching the exact 0x5a000 byte reg
size here, and qnoc_probe() does not clamp max_register against
resource_size(res) - reg_stride.  Since 0x5a000 is page-aligned,
regmap_read_debugfs() issues a 32-bit read at offset 0x5a000 into the
unmapped vmalloc guard page.

The same off-by-four mismatch affects pcnoc (0x13080) and snoc (0x16080),
reading 4 bytes past their declared DT reg windows.  Setting max_register
to size - 4 in msm8937.c (or clamping it in qnoc_probe()) would prevent
the out-of-bounds MMIO reads.

[ ... ]

> @@ -700,6 +734,23 @@ restart@4ab000 {
>  			reg =3D <0x004ab000 0x4>;
>  		};
> =20
> +		pcnoc: interconnect@500000 {
> +			compatible =3D "qcom,msm8937-pcnoc";
> +			reg =3D <0x00500000 0x13080>;
> +			#interconnect-cells =3D <2>;
> +		};
> +
> +		snoc: interconnect@580000 {
> +			compatible =3D "qcom,msm8937-snoc";
> +			reg =3D <0x00580000 0x16080>;
> +			#interconnect-cells =3D <2>;
> +
> +			snoc_mm: interconnect-snoc {
> +				compatible =3D "qcom,msm8937-snoc-mm";
> +				#interconnect-cells =3D <2>;
> +			};
> +		};

[Severity: High]
Does enabling snoc_mm by default break simple-framebuffer display scanout
on msm8937-xiaomi-land.dts once icc_sync_state() runs?

That board leaves mdss disabled and uses chosen/framebuffer0
(simple-framebuffer) for bootloader-configured MDP scanout over snoc_mm
without holding an interconnect vote.  Because msm8937_snoc_mm drives
bus_2_clk with keep_alive false and .sync_state =3D icc_sync_state,
icc_sync_state() clears the boot handoff votes and qcom_icc_set() commits
0 kHz for bus_2_clk while MDP is still fetching the framebuffer, causing
display underflow, blanking, or a bus hang.

[ ... ]

> @@ -1292,6 +1349,10 @@ gpu: gpu@1c00000 {
>  				      "alwayson";
>  			operating-points-v2 =3D <&gpu_opp_table>;
>  			power-domains =3D <&gcc OXILI_GX_GDSC>;
> +			interconnects =3D <&bimc MAS_OXILI RPM_ALWAYS_TAG
> +					 &bimc SLV_EBI RPM_ALWAYS_TAG>,
> +					<&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
> +					 &pcnoc SLV_GPU_CFG RPM_ACTIVE_TAG>;
> =20
>  			iommus =3D <&adreno_smmu 0>;
> =20
> @@ -1305,36 +1366,42 @@ gpu_opp_table: opp-table {
> =20
>  				opp-19200000 {
>  					opp-hz =3D /bits/ 64 <19200000>;
> +					opp-peak-kBps =3D <0 0>;
>  					opp-supported-hw =3D <0xff>;
>  					required-opps =3D <&rpmpd_opp_min_svs>;
>  				};

[Severity: Medium]
Does opp-peak-kBps =3D <0 0> on opp-19200000 drop both GPU interconnect
votes to zero while the GPU is still active?

opp-19200000 is a normal enabled OPP (not marked opp-suspend), and A5xx
has no gpu_set_freq callback, so msm_devfreq_target() calls
dev_pm_opp_set_rate() directly when devfreq scales down to 19.2 MHz.
Because neither msm8937_bimc nor msm8937_snoc sets keep_alive, zeroing
both paths lets SNOC active rate and BIMC sleep rate drop to 0 kHz while
the GPU is powered on and a5xx_gpu_busy() polls GPU MMIO registers over
MAS_APPS_PROC -> SLV_GPU_CFG every 50 ms.

> =20
>  				opp-216000000 {
>  					opp-hz =3D /bits/ 64 <216000000>;
> +					opp-peak-kBps =3D <2227200 100000>;
>  					opp-supported-hw =3D <0xff>;
>  					required-opps =3D <&rpmpd_opp_svs>;
>  				};

[Severity: Medium]
On GPU suspend, does disable_clk() skip opp-19200000 and pin the
2.23 GB/s BIMC vote from opp-216000000?

a5xx_pm_suspend() -> msm_gpu_pm_suspend() -> disable_clk() calls
dev_pm_opp_set_rate(&gpu->pdev->dev, 27000000).  In
drivers/clk/qcom/gcc-msm8917.c, ftbl_gfx3d_clk_src_msm8937 rounds 27 MHz
up to 50 MHz, so _find_freq_ceil() skips opp-19200000 (<0 0>) and selects
opp-216000000 (<2227200 100000>).  Because MAS_OXILI -> SLV_EBI uses
RPM_ALWAYS_TAG, this pins BIMC to 278.4 MHz in both active and sleep sets
and PCNOC to 100000 kBps while the GPU is suspended.

[ ... ]

> @@ -1458,6 +1525,12 @@ sdhc_1: mmc@7824900 {
>  			pinctrl-names =3D "default",
>  					"sleep";
>  			power-domains =3D <&rpmpd RPMPD_VDDCX>;
> +			interconnects =3D <&pcnoc MAS_SDCC_1 RPM_ALWAYS_TAG
> +					 &bimc SLV_EBI RPM_ALWAYS_TAG>,
> +					<&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
> +					 &pcnoc SLV_SDCC_1 RPM_ACTIVE_TAG>;
> +			interconnect-names =3D "sdhc-ddr",
> +					     "cpu-sdhc";
>  			mmc-hs200-1_8v;
>  			mmc-hs400-1_8v;

[Severity: High]
Are the interconnects on sdhc_1 and sdhc_2 ever acquired or voted on
without operating-points-v2 tables?

sdhci_msm_probe() delegates interconnect handling to
dev_pm_opp_of_find_icc_paths() and dev_pm_opp_set_rate().  When
operating-points-v2 is absent, _bandwidth_supported() in drivers/opp/of.c
returns 0 and skips acquiring the paths, and dev_pm_opp_set_rate() never
calls _set_opp_bw().

After icc_sync_state() clears boot floor votes on
msm8937-xiaomi-land.dts, pcnoc drops to its 19.2 MHz keep_alive floor
(capping 8-byte mas_sdcc_1 at 153.6 MB/s versus 400 MB/s eMMC HS400)
while SNOC and BIMC receive zero vote during storage DMA.

[ ... ]

> @@ -1521,6 +1600,8 @@ blsp1_uart2: serial@78b0000 {
>  			pinctrl-1 =3D <&blsp1_uart2_sleep>;
>  			pinctrl-names =3D "default",
>  					"sleep";
> +			interconnects =3D <&pcnoc MAS_BLSP_1 RPM_ALWAYS_TAG
> +					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
>  			status =3D "disabled";
>  		};

[Severity: Medium]
Does blsp1_uart2 also need an operating-points-v2 table for its
interconnects property to take effect?

msm_serial_probe() in drivers/tty/serial/msm_serial.c manages
interconnects only via devm_pm_opp_of_add_table() and
dev_pm_opp_set_rate().  Without operating-points-v2, -ENODEV is ignored
and _bandwidth_supported() returns 0, leaving UART BAM DMA transfers
unvoted across PCNOC, SNOC, and BIMC after icc_sync_state() clears boot
floor votes.

[1] https://lore.kernel.org/r/83bbb216-8ce4-42d7-a700-e334f2931c8e@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-msm8937-in=
terconnect-v3-1-ad2442f59496@proton.me?part=3D1
