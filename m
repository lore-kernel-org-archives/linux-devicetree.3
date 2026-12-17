Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477977;
	b=qpyLgEM8YLKSOxNpll8O3If0G339uumG6mm05EJH9k5L0EIMrXU8piiCdOOvJEl/uKwg
	 MpeawSf/ykk5+22+JMqeX2AmqyuZjp/6/o0O+yDiAA1eYaRAAwwIDcY3BtPxyQKyxlc56
	 cI0+UQip3S5NHkLMDbFwMgT+vjXoxdwPdFIC9IVLgZsDrp8M8u8pN24QBoxK31NS7KX4f
	 JaGjza1OzJEj4TxlFiHOeS/mMyGPpDwM2263nQOLgDyS2xlkzZ6BqyOQ5xDSmlLTicToz
	 enootv+oEt+nTeD7+98dGAwSAF551wCJHK8xOvdgh8Sy4ENO6+K8p9GeE4EIx6MWYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+/tiMYbDcSf24KQEqd5PxG+LyGucqdU48CuuWpReWB8=;
	b=c7LobBI/8CMG7h6BkmcUhnYZQXvPwtUv0dWv6o6s2NY5ZFTd9sesY5fTTceA48p0W6oE
	 Jz2MwXZEsW1jjjHZz7yrMVUVrP3Ps+Oo4IG6iOPkqcWc5XncePIDXZDnxn1yl4g4lKOZP
	 2eFouQWWSWfkmLBSjp6dXWpTak1ZFPjL/PUVxezC88Al8GDRn8HhuLJWXzEKLjKHUu2Nm
	 lTDIu3Es9ibAtgndi2Bm+ISyJZNp40NGwJozX600Era53koTgdk6n1fZHVxY4O0g4Xwll
	 GXoYe1+X558ixJ6aNqN0MG1j1GqFhc3/e6PtIPlryuU3PJLbYsZHOTs5GQ+futf7aNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs1tpnAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE071606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs1tpnAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35381F00936;
	Thu, 17 Dec 2026 03:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477977;
	bh=+/tiMYbDcSf24KQEqd5PxG+LyGucqdU48CuuWpReWB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hs1tpnAGqTc0ndzlC//1nkU45DOuKBw0VSpiCTedwfDC1+2kQwV3oe83fSOAJI+n1
	 Xdjx+VAZfl7Asj6+ooBqBoaPT+D5PNwaou+fPTUOJd1x0k8sVd6Xl89uPoMMboLUSy
	 4zaxDmXb9Mf77EGpq2wrxppRexJs/uuWuYqZ9CKGVwG55gYHWYazwciGyS3xIfOglS
	 5OI2RpsLZhCaRnRr1EYNO9R/eO60bgBlVtxo7i1KxJjzghkYopKTsEnc5OwPgx77mN
	 bfJKg4X13ahJc1PMr3LLuAgOriynJotouQzYVegBank56pS2QwyD5cGGDU81fFgLUP
	 hBdtsuFy7DBwA==
Message-ID: <sashiko-outbox-274401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: msm8998: add interconnect
 provider nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-msm8998-icc-v2-5-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-5-b1179274bd6c@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 03:26:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: msm8998: mnoc breaks probe/sync_state on
  clamshell boards
- [Medium] interconnect: qcom: msm8998: max_register exceeds DT reg size
  causing OOB read
--

commit 42ed489cd9df304df42fb9af3f1286c230350347
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8998: add interconnect provider nodes

This commit adds the eight NoC interconnect provider nodes (bimc, cnoc,
snoc, a1noc, a2noc, mnoc, mnoc_ahb, and gnoc) to msm8998.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/=
qcom/msm8998.dtsi
> index bd8b69e323e12..3824ebcc5fbf2 100644
> --- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi

[ ... ]

> @@ -859,6 +860,13 @@ qusb2_hstx_trim: hstx-trim@23a {
>  			};
>  		};
> =20
> +		bimc: interconnect@1008300 {
> +			compatible =3D "qcom,msm8998-bimc";
> +			reg =3D <0x01008300 0x77d00>;
> +
> +			#interconnect-cells =3D <2>;
> +		};

[Severity: Medium]
Does the 0x77d00 reg size here (and the reg sizes on the other six MMIO
NoC nodes) leave max_register past the end of the ioremap mapping?

In commit "interconnect: qcom: add MSM8998 interconnect provider",
msm8998_bimc_regmap_config sets .max_register =3D 0x80000, and the other
six NoC regmap configs (cnoc, snoc, a1noc, a2noc, mnoc, gnoc) set
.max_register equal to their full reg size instead of size - 4.

qnoc_probe() passes desc->regmap_cfg directly to devm_regmap_init_mmio()
without clamping max_register to resource_size(res) - 4.  Reading
/sys/kernel/debug/regmap/<device>/registers accesses inclusively up to
map->max_register, hitting the unmapped vmalloc guard page and oopsing.

[ ... ]

> +		mnoc: interconnect@1740000 {
> +			compatible =3D "qcom,msm8998-mnoc";
> +			reg =3D <0x01740000 0x10000>;
> +
> +			clocks =3D <&mmcc MNOC_AHB_CLK>,
> +				 <&mmcc MNOC_MAXI_CLK>;
> +			clock-names =3D "iface",
> +				      "mnoc_bus";
> +
> +			#interconnect-cells =3D <2>;
> +
> +			mnoc_ahb: interconnect {
> +				compatible =3D "qcom,msm8998-mnoc-ahb";
> +
> +				clocks =3D <&mmcc AHB_CLK_SRC>;
> +				clock-names =3D "bus";
> +
> +				#interconnect-cells =3D <2>;
> +			};
> +		};

[Severity: Medium]
Does leaving mnoc enabled by default break probe and interconnect
sync_state on the MSM8998 clamshell laptops?

arch/arm64/boot/dts/qcom/msm8998-clamshell.dtsi disables &mmcc (and
&mmss_smmu), so on those boards qnoc_probe() fails devm_clk_bulk_get()
with -ENOENT for mnoc and never populates mnoc_ahb.

Because both nodes remain available in DT, of_count_icc_providers() still
counts them into providers_count (8), leaving icc_sync_state() stuck at 6
and preventing interconnect scaling across the other six NoCs.  Disabling
&mnoc in msm8998-clamshell.dtsi would match &mmss_smmu.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-msm8998-ic=
c-v2-0-b1179274bd6c@oss.qualcomm.com?part=3D5
