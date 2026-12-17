Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478156;
	b=uDpJxRw+IYi7Q+x5/cbacvEl/srMLmawSCweu6VKJk14KCuvnkNd05345zCjnnglcetG
	 O8liz6yIYlyaxb4HRHZ5d2lbrGRxPeE8LwbyktcqNvSorxxSHKCsswehP/854/9OEXDlf
	 HSOtnwdQJDUrLwHN/bW4D9L74yfOKuip9uwkcBLtbNTjIDKt5UBVhNsxLz363IgNaN6aB
	 L4GS9AQiU+8Z/rMKsix1UZDD/Xw+1+ZI7qXvWgbwsd24rZXcEAFiGZ2Y6hpceUhyx5tcJ
	 XTdzzM4QGayz4VWdDWE1kANSWhW5oavbZisGdxdrbEcCzkA6/irVWzK0MeJ1Bsu2aLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iYeTLic/wTBaTob4ru4H4qNyjVgT9DY+6JO8BrXHgiE=;
	b=PBZ0cDOHgHuN+YsjdefY814pASEpe5fry4EDt+VO2ebqqSCC/0SPv5naVeIxx28LrDst
	 U5x0i9bnk/jYuD7c+Pab18hsfQv1jq8oIYiW+GpkcS1FMR3Qwlk5jgOe+AedsPaETYnkn
	 NpSlpn46Wsv0v5JFqqgkHmOgdrHCEB+BLjlOidRi/7CEEk+yG/lX477f8FE2c3kJbxBRo
	 eLmHxULwAQX2klbptam0m5FAKKnYswCEayxy6SB4EWi07gyxu4BOU94oAIxXVlnkeBh6y
	 RlDhmC/C13t93rcn3BkdaqCayRVhhWcTefVGa76ef2DXBdoEXei594/mF702K+5wx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLQ5kTTO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD754606A339
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLQ5kTTO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630141F01564;
	Thu, 17 Dec 2026 03:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478156;
	bh=iYeTLic/wTBaTob4ru4H4qNyjVgT9DY+6JO8BrXHgiE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CLQ5kTTOI2sev2m2HL/6PPBSWQRiOrZP8Sp/TXlXiv7ffUU/xOLYowv83vnlEki7J
	 7rU/H9YyCq9pFcT6CFZZziUSFJD40Q1JAUCq2RiU5toiiv7HmCojQhFud7yBvE+8h7
	 IqUEE7Y9wOMmfEjcmF6NGjIc1SM6uovTw7KeT15sJsO7Do5oo59wDjHoxVrh6f2LsA
	 U0WVf20w79+Tk0SZiqtNP/otYMJexM+dt/o19EUfMOMY/LEEnhqjYzfp+Cfy9lI1ak
	 PDT+YOEgRWTouy+jfYYrGSJyUHzkuogJzuUiB1jTMHItl090DfwzIS05Fn9DoYEhnr
	 ncbGnConW7NgQ==
Message-ID: <sashiko-outbox-274408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 03:29:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] interconnect: qcom: msm8998 max_register exceeds mapped MMIO
  windows
- [Low] interconnect: qcom: msm8998 descriptors and node arrays miss
  const
- [Low] interconnect: qcom: msm8998 has 10 unused SDM660 enum entries
- [Low] interconnect: qcom: msm8998 mas_crypto sets bogus buswidth of
  650 bytes
--

commit e80ca48dd586ea7b12ce93dc3acd041027b40bbf
Author: Konrad Dybcio <konradybcio@kernel.org>

interconnect: qcom: add MSM8998 interconnect provider

This commit adds the Qualcomm MSM8998 SMD RPM interconnect provider driver
with its NoC descriptors, node definitions, QoS settings, and Kconfig/Makef=
ile
entries.

> diff --git a/drivers/interconnect/qcom/msm8998.c b/drivers/interconnect/q=
com/msm8998.c
> new file mode 100644
> index 0000000000000..bdbd6409e38d6
> --- /dev/null
> +++ b/drivers/interconnect/qcom/msm8998.c
> @@ -0,0 +1,1984 @@

[ ... ]

> +enum {
> +	MSM8998_MASTER_IPA,
> +	MSM8998_MASTER_CNOC_A2NOC,
> +	MSM8998_MASTER_SDCC_2,
> +	MSM8998_MASTER_SDCC_4,
> +	MSM8998_MASTER_BLSP_1,
> +	MSM8998_MASTER_BLSP_2,
> +	MSM8998_MASTER_UFS,
> +	MSM8998_MASTER_USB_HS,

[ ... ]

> +	MSM8998_SLAVE_CDSP,

[Severity: Low]
Can the 10 unused enumerators in this file-local enum be dropped?
MSM8998_MASTER_USB_HS, MSM8998_MASTER_PIMEM, MSM8998_MASTER_BIMC_SNOC,
MSM8998_MASTER_GNOC_SNOC, MSM8998_SLAVE_A2NOC_SMMU_CFG, MSM8998_SLAVE_USB_H=
S,
MSM8998_SLAVE_GNOC_SNOC, MSM8998_SLAVE_MNOC_MPU_CFG,
MSM8998_SLAVE_CSI_PHY_CFG, and MSM8998_SLAVE_CDSP are never referenced and
appear to be leftovers from sdm660.c.

[ ... ]

> +static struct qcom_icc_node mas_crypto =3D {
> +	.name =3D "master_crypto_c0",
> +	.id =3D MSM8998_MASTER_CRYPTO_C0,
> +	.buswidth =3D 650,
> +	.mas_rpm_id =3D 23,
> +	.slv_rpm_id =3D -1,
> +	.links =3D master_crypto_c0_links,
> +	.num_links =3D ARRAY_SIZE(master_crypto_c0_links),
> +};

[Severity: Low]
Should mas_crypto use .buswidth =3D 8 instead of 650?  struct qcom_icc_node
defines buswidth in bytes and qcom_icc_calc_rate() divides aggregated
bandwidth by it, while adjacent A2NoC nodes (slv_crvirt_a2noc and
mas_crvirt_a2noc) and the other SMD RPM drivers use 8 bytes for mas_rpm_id
23.  This is masked today because slv_crvirt_a2noc shares the msm8998_a2noc
provider and dominates qcom_icc_bus_aggregate(), but it would under-clock by
roughly 81x if mas_crypto ever gets its own clock or provider.

[ ... ]

> +static struct qcom_icc_node *msm8998_a1noc_nodes[] =3D {
> +	[MASTER_PCIE_0] =3D &mas_pcie_0,
> +	[MASTER_USB3] =3D &mas_usb3,
> +	[MASTER_UFS] =3D &mas_ufs,
> +	[MASTER_BLSP_2] =3D &mas_blsp_2,
> +	[SLAVE_A1NOC_SNOC] =3D &slv_a1noc_snoc,
> +};

[ ... ]

> +static struct qcom_icc_desc msm8998_a1noc =3D {
> +	.type =3D QCOM_ICC_NOC,
> +	.nodes =3D msm8998_a1noc_nodes,
> +	.num_nodes =3D ARRAY_SIZE(msm8998_a1noc_nodes),
> +	.regmap_cfg =3D &msm8998_a1noc_regmap_config,
> +	.bus_clk_desc =3D &aggre1_clk,
> +	.intf_clocks =3D a1noc_intf_clocks,
> +	.num_intf_clocks =3D ARRAY_SIZE(a1noc_intf_clocks),
> +	.qos_offset =3D 0x9000,
> +};

[Severity: Low]
Can the eight node pointer arrays and eight qcom_icc_desc definitions be
const?  struct qcom_icc_desc expects struct qcom_icc_node * const *nodes and
qnoc_probe() takes const struct qcom_icc_desc *, so omitting const places
these read-only tables in writable .data instead of .rodata, unlike the oth=
er
drivers in drivers/interconnect/qcom/.

[ ... ]

> +static const struct regmap_config msm8998_bimc_regmap_config =3D {
> +	.reg_bits	=3D 32,
> +	.reg_stride	=3D 4,
> +	.val_bits	=3D 32,
> +	.max_register	=3D 0x80000,
> +	.fast_io	=3D true,
> +};

[Severity: Medium]
Can max_register here and in the other six regmap_config tables cause
out-of-bounds MMIO reads past the mapped window?

regmap treats max_register as an inclusive byte offset, so reading
/sys/kernel/debug/regmap/<dev>/registers calls regmap_read_debugfs() up to
and including max_register and issues readl(ctx->regs + i) past the end of
the devm_ioremap_resource() mapping, hitting the unmapped guard page and
causing a kernel data abort.

For BIMC, the DT binding maps 0x77d00 bytes (valid 32-bit offsets
0x0..0x77cfc), so 0x80000 reaches over 32 KiB past the mapping.  The other
six configs (a1noc, a2noc, cnoc, gnoc, mnoc, and snoc) also set max_register
equal to the region size instead of size - 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-msm8998-ic=
c-v2-0-b1179274bd6c@oss.qualcomm.com?part=3D4
