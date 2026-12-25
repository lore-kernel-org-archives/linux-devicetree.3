Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183669;
	b=UYUUQI2u48okIeC0E0Q3hsbolSqGLkJK2yj0WzC9ZXYOp5dRIOQfaqN4D4iZh7Z/zALA
	 4/Z0nOqp5SFU+HqCr/mDIOL8j6SzTNHBAiWWsuh4xvmYMcPJYMUmtGq66qXUkhveBpEsd
	 fKw1fXx2cPmN/5ye7LDYOi7ApsKA5Hdw2RkWvcSuJq42qea//blPbQSSrqVvSDHS5rQWi
	 k04Nyt+awJmMF5QezZxhGsspzpK6l0dk8C3HJuSFohqYpBEPBIy2947TN+C0K3Q/l0aMM
	 wdNG0bgj91U+S/JKiNb4b1NXrIRehPYd52LChTPMHghdxEP4Uv/gEfVnk/v89/K37IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l7eG+PXjcOy1IpZFUQuWNWpRChr07OiMmkc4yii4hqc=;
	b=kLZrcpFNLOnjtDWuO9T+LjRuqEpzBLC1C8ViDT3kwqOXxYuLZXlrnQoRM5pBRIc4G+Cn
	 BkODoqVCqWMt8slqiVNSRAvcBSMktRSDokcTU3ePWi3AXujV4NdpptEtHYaHINOeZzS1A
	 4lG4N6nAx/jP6TG1ZoVzR382b8uwOvaDnwqW2TuZ45wLWVBnqCDtueNYeO30osYjwwY+R
	 9XGVnlyUfo0rVkTwhG3MY5HwezAcJuqAmXl6Ae5H23pNCXfPKMkddmXzG4QZHgrLI2Trk
	 Iy87U/O6bk1QmiEMCAMguZU98v4eBsfFWsmANZkrQ9CFCW6e9OA/7QTEJ2DhddTG9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jetl8ofo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8D4606A31A;
	Fri, 25 Dec 2026 07:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jetl8ofo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10B51F000D9;
	Fri, 25 Dec 2026 07:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183669;
	bh=l7eG+PXjcOy1IpZFUQuWNWpRChr07OiMmkc4yii4hqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jetl8ofo7ys4taZzJXv+CGWkKXDF0zXaAdaK++UcK8kMwQgR8f5IDhInMzj1HmN67
	 ynoDmxYjfLYM1IAInmN/CXvcCwzZvlEBpS5z6SuLbF9qpgigqWM9X/Sef4c8+EXWSF
	 GJT5T7oJ1uFl9LL2QYPoToqoHYrsSUeLceI4o9lQ4w6UN071c758MZmeFvP6423FO4
	 xxhG1tJKFlKJpJVwqBSW7UtT3tZvS7OGcOXrGXjXjAIJ8TO2iioW4fdFslqRupiT0T
	 FAvmFagcwwrRKtXcKO0qXLlXmNzsZzb56bQT86YXatAGzmDbdBGKDuJk3kZ0LoNIwm
	 pHPJWuW+BETDA==
Message-ID: <sashiko-outbox-287978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 2/3] arm64: dts: qcom: nord-ride-embedded: Enable
 eDP0-3 display output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225070901.1302584-3-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
 <20261225070901.1302584-3-shengchao.guo@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 07:27:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: nord: incompatible sa8775p-dp fallback breaks
  mdss1 DP
- [Medium] arm64: dts: qcom: nord-embedded: missing pixel2/3
  assigned-clocks on dp1
- [Medium] arm64: dts: qcom: nord-embedded: truncated MMIO reg sizes on
  dp1 PHYs
--

commit 2cbe452ee9a7a361612f579ee0307354c2eb56e6
Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

arm64: dts: qcom: nord-ride-embedded: Enable eDP0-3 display output

This commit enables both MDSS instances, all four DP controllers, and
the eDP0-3 PHYs on the Nord Ride Embedded board, and describes the
eDP0-3 connectors with their data lanes and link frequencies.

> diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64=
/boot/dts/qcom/nord-ride-embedded.dts
> index cc1c39a1680a5..623db1dde2aef 100644
> --- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
> +++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts

[ ... ]

> @@ -622,6 +670,82 @@ vreg_l3l_1p8: ldo3 {

[ ... ]

> +&mdss0_dp1 {
> +	status =3D "okay";
> +};

[Severity: Medium]
Are DPTX1_PIXEL2_CLK_SRC and DPTX1_PIXEL3_CLK_SRC missing from
assigned-clocks on mdss0_dp1 and mdss1_dp1?

In arch/arm64/boot/dts/qcom/nord-embedded.dtsi, both mdss0_dp1 and
mdss1_dp1 declare all four pixel clocks (stream_pixel through
stream_3_pixel), but assigned-clocks and assigned-clock-parents only
reparent DPTX1_LINK_CLK_SRC, DPTX1_PIXEL0_CLK_SRC, and
DPTX1_PIXEL1_CLK_SRC.  Unlike mdss0_dp0 and mdss1_dp0, pixel2 and
pixel3 are omitted.

Because msm_dp_ctrl_clk_init() never calls clk_set_parent() and
clk_rcg2_dp_set_rate() preserves the existing CFG_SRC_SEL parent, MST
streams 2 and 3 on mdss0_dp1 and mdss1_dp1 stay on the default BI_TCXO
parent instead of the DP1 PHY VCO divider clock and fail.

[ ... ]

> +&mdss0_dp1_phy {
> +	vdda-phy-supply =3D <&vreg_l2h_1p2>;
> +	vdda-pll-supply =3D <&vreg_l1h_0p9>;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Do mdss0_dp1_phy and mdss1_dp1_phy have truncated reg sizes in
arch/arm64/boot/dts/qcom/nord-embedded.dtsi?

Both nodes use compatible "qcom,nord-dp-phy" with the same sub-block
layout as mdss0_dp0_phy and mdss1_dp0_phy, yet declare SA8775P reg
sizes (0x200, 0xd0, 0xd0, 0x1c8) instead of 0x1d0, 0x128, 0x128, and
0x200.

That truncates TX0/TX1 from 0x128 to 0xd0 and the PLL aperture from
0x200 to 0x1c8, cutting off QSERDES_V6_COM_CMN_STATUS (0x1d0) and
QSERDES_V6_COM_C_READY_STATUS (0x1f8), which leaves the DT resource
bounds wrong and breaks any size-checked MMIO accesses.

[ ... ]

> +&mdss1_dp0 {
> +	status =3D "okay";
> +};

[Severity: High]
Will mdss1_dp0 and mdss1_dp1 fail to probe with -EINVAL at boot?

In arch/arm64/boot/dts/qcom/nord.dtsi, mdss1_dp0 (0x08d54000) and
mdss1_dp1 (0x08d5c000) declare compatible =3D "qcom,nord-dp",
"qcom,sa8775p-dp".  Since msm_dp_dt_match[] in
drivers/gpu/drm/msm/dp/dp_display.c has no "qcom,nord-dp" entry, both
match the "qcom,sa8775p-dp" fallback and use msm_dp_desc_sa8775p:

drivers/gpu/drm/msm/dp/dp_display.c:msm_dp_desc_sa8775p[] {
	{ .io_start =3D 0x0af54000, .id =3D MSM_DP_CONTROLLER_0, .wide_bus_support=
ed =3D true },
	{ .io_start =3D 0x0af5c000, .id =3D MSM_DP_CONTROLLER_1, .wide_bus_support=
ed =3D true },
	{ .io_start =3D 0x22154000, .id =3D MSM_DP_CONTROLLER_0, .wide_bus_support=
ed =3D true },
	{ .io_start =3D 0x2215c000, .id =3D MSM_DP_CONTROLLER_1, .wide_bus_support=
ed =3D true },
}

msm_dp_display_get_desc() matches res->start against io_start, so
neither 0x08d54000 nor 0x08d5c000 is found and msm_dp_display_probe()
returns -EINVAL, leaving eDP2 and eDP3 non-functional.  Since the
fallback ties the driver to SA8775P MDSS1 addresses, "qcom,sa8775p-dp"
does not appear to be a valid fallback for Nord MDSS1 DP controllers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225070901.1302=
584-1-shengchao.guo@oss.qualcomm.com?part=3D2
