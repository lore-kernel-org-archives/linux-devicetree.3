Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183817;
	b=KTl+sM9NYyjdWI9sIKJN6L94rgpcglSk6Dvaej9oxlJSugAWwzXH76jJI7+od1XYS1iC
	 OT83CwfErLc51VXQa7akt+jazElOZdiOjNxmBmyNjBcuZUnF/4qn/FCWcgN+mI74G4EP+
	 S0XiPWRtIsNlR0s5LRckjMcU0h7UETJHuSPd9NcytRIVPOlyn5uqt3zytz1YNbkyLm0yb
	 gVw3ezxYL+yHpU9ccSs1VvT4Y6BcsYIXbBDArtEbZFDRGz9LlbUZ88FAYOXqSO40inuIb
	 GKGPaI/zIOce7R/lrQAOe6wNuVpHG1bSHDLxdRr4QPQhTqUhUF/AHSyvdkShjbjKy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EUhIxUGGGZ1zt+yghiMmfTXj5nKkOOlF9MXJVhxqZRs=;
	b=GkwVqkqIGTj9ToqCduSFUF/vYSNxovOFZec8fweJ/MF4JTTZH69V2+tp00UywbWQ+8h4
	 uawbmWd7yQD305hyRm+dZl412XdA/ubqcWB3GdgKFBzKaks7MQNkNChopwfXFfN1xMY2r
	 4KTARbQRjCKtY86PNAP+17uDLB0UdQlT4hJXjAyIXg/9+/KvsbnRXl4iGBwW7WrhsxpFL
	 Z08VRKinl4IMQjQilViLMwhddycIXmKITxjJXkYD354g96Od9mMLsvxP3teOQICpCwyfH
	 3StjoETE4q1u+1Yljy6zgiDZWpp2xXsa1rqd014P2vZbA2oU6ffit6OZCNqs6U5FOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIinWZ4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1916E606A31A;
	Fri, 25 Dec 2026 07:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIinWZ4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B32231F000D9;
	Fri, 25 Dec 2026 07:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183817;
	bh=EUhIxUGGGZ1zt+yghiMmfTXj5nKkOOlF9MXJVhxqZRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gIinWZ4GgG/5F8ZkDSJ5fWw264dn/UFJl0oOeOXE7OGdb4v8JxNIBxUw0hSi0RRma
	 wRAnodWp+VFVfq6DSd2R8M1mV1N19YGiM44Jt8wiFtLvfID9SFHbDmlZ9Fm/LAnbkL
	 egmqC/eV+obpvuOlji4vmw9bVcfmOIPM/jNSxhy3tDljvoFCZ1+sB5jHXtmS8KYocL
	 6Dga+F999JzI7fXR3zWEYs7urMIuQa53vYyiiGlriseKIWLftfw+9lt5qDOjVOE8dj
	 vXa8Vm4RomOwNnQXRpSzhtFpHErO5TI+14GGCrctZtqm9sqvIRIYPLjGrRzGDWKWXR
	 6JUjH98j0TR4w==
Message-ID: <sashiko-outbox-287983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 1/3] arm64: dts: qcom: nord: Add display
 subsystem nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225070901.1302584-2-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
 <20261225070901.1302584-2-shengchao.guo@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 07:30:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: qcom: nord: invalid sa8775p-dp fallback breaks
  mdss1 DP probe
- [Medium] arm64: dts: qcom: nord: mdss0/1_dp1 omit pixel2/3 clock
  parent assignments
- [Medium] arm64: dts: qcom: nord: display compatibles lack DT bindings
  and fail schema
- [Medium] arm64: dts: qcom: nord: mdss0/1_dp1_phy have mismatched
  truncated reg sizes
- [Low] arm64: dts: qcom: nord: standalone DP PHYs placed under mdss
  instead of soc
--

commit b9a28e0f5d379e55f9771ba73ebd15f9bb016237
Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

arm64: dts: qcom: nord: Add display subsystem nodes

This commit adds the MDSS, DPU, DP controller, and eDP PHY devicetree
nodes for the Qualcomm Nord SoC, wires the DP PHY outputs into dispcc0
and dispcc1, and adds the eDP0-3 hot-plug-detect pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boo=
t/dts/qcom/nord-embedded.dtsi
> index bedbdac1dbde6..4e96c9a8a0614 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -380,6 +380,373 @@ &config_noc SLAVE_QUP_2 QCOM_ICC_TAG_ALWAYS>,
>  	pinctrl-names =3D "default";
>  };
> =20
> +&mdss0 {
> +	power-domains =3D <&dispcc0 MDSS_DISP_CC_MDSS_CORE_GDSC>;

[ ... ]

> +	mdss0_dp0_phy: phy@fc3a00 {
> +		compatible =3D "qcom,nord-dp-phy";
> +		reg =3D <0x0 0x0fc3a00 0x0 0x1d0>,
> +		      <0x0 0x0fc3200 0x0 0x128>,
> +		      <0x0 0x0fc3600 0x0 0x128>,
> +		      <0x0 0x0fc3000 0x0 0x200>;

[Severity: Low]
Should these DP PHYs live directly under soc instead of inside mdss0 and
mdss1?

The four PHYs sit at 0x00fc3a00 through 0x00fcca00 in peripheral space
outside MDSS0 (0x0ae00000) and MDSS1 (0x08c00000), and are powered by
RPMHPD_MX.  Because mdss_probe() calls of_platform_populate(), nesting
them under mdss0 and mdss1 misrepresents the address-space topology and
couples PHY device creation, teardown, and parent hierarchy to MDSS,
unlike standalone PHYs on sibling SoCs such as glymur.dtsi.

[ ... ]

> +	mdss0_dp1_phy: phy@fc6a00 {
> +		compatible =3D "qcom,nord-dp-phy";
> +		reg =3D <0x0 0x0fc6a00 0x0 0x200>,
> +		      <0x0 0x0fc6200 0x0 0xd0>,
> +		      <0x0 0x0fc6600 0x0 0xd0>,
> +		      <0x0 0x0fc6000 0x0 0x1c8>;

[Severity: Medium]
Are the register window sizes on mdss0_dp1_phy and mdss1_dp1_phy
truncated?

Both nodes share compatible =3D "qcom,nord-dp-phy" with mdss0_dp0_phy and
mdss1_dp0_phy, which use 0x1d0, 0x128, 0x128, and 0x200, whereas dp1_phy
uses 0x200, 0xd0, 0xd0, and 0x1c8.  qcom_edp_phy_probe() maps each entry
via devm_platform_ioremap_resource(), so QSERDES v6 PLL status registers
(QSERDES_V6_COM_CMN_STATUS at 0x1d0 and QSERDES_V6_COM_C_READY_STATUS at
0x1f8) and TX registers past 0xd0 fall outside the declared resource
bounds.

[ ... ]

> +&mdss0_dp1 {
> +	clocks =3D <&dispcc0 MDSS_DISP_CC_MDSS_AHB_CLK>,
> +		 <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_AUX_CLK>,
> +		 <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_LINK_CLK>,
> +		 <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_LINK_INTF_CLK>,
> +		 <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_PIXEL0_CLK>,
> +		 <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_PIXEL1_CLK>,
> +		 <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_PIXEL2_CLK>,
> +		 <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_PIXEL3_CLK>;
> +	clock-names =3D "core_iface",
> +		      "core_aux",
> +		      "ctrl_link",
> +		      "ctrl_link_iface",
> +		      "stream_pixel",
> +		      "stream_1_pixel",
> +		      "stream_2_pixel",
> +		      "stream_3_pixel";
> +
> +	assigned-clocks =3D <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_LINK_CLK_SRC>,
> +			  <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_PIXEL0_CLK_SRC>,
> +			  <&dispcc0 MDSS_DISP_CC_MDSS_DPTX1_PIXEL1_CLK_SRC>;
> +	assigned-clock-parents =3D <&mdss0_dp1_phy 0>,
> +				 <&mdss0_dp1_phy 1>,
> +				 <&mdss0_dp1_phy 1>;

[Severity: Medium]
Should mdss0_dp1 and mdss1_dp1 also assign parents for PIXEL2_CLK_SRC and
PIXEL3_CLK_SRC?

Both nodes declare stream_2_pixel and stream_3_pixel, so
msm_dp_ctrl_clk_init() sets num_pixel_clks to 4 and enables MST streams 2
and 3.  Because clk_rcg2_dp_set_rate_and_parent() preserves the existing
hardware parent and the DP driver never calls clk_set_parent(), the two
omitted RCGs stay on BI_TCXO instead of the DP1 PHY VCO_DIV clock.
Either add PIXEL2_CLK_SRC and PIXEL3_CLK_SRC to assigned-clocks and
assigned-clock-parents, or drop PIXEL2_CLK and PIXEL3_CLK if DP1 only
supports two MST streams.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index ed6ef7bdc4961..ee42492d6488b 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -2379,6 +2379,136 @@ q6prmcc: clock-controller {
>  			};
>  		};
> =20
> +		mdss1: display-subsystem@8c00000 {
> +			compatible =3D "qcom,nord-mdss";

[Severity: Medium]
As reported by Bjorn Andersson on RFC v3 [1], do the four new compatible
strings (qcom,nord-mdss, qcom,nord-dpu, qcom,nord-dp, and
qcom,nord-dp-phy) have devicetree bindings in-tree yet?

None of them appear under Documentation/devicetree/bindings/, and
dp-controller.yaml rejects the qcom,nord-dp / qcom,sa8775p-dp pair, so
dtbs_check fails on all Nord DTBs.

[ ... ]

> +			mdss1_dp0: displayport-controller@8d54000 {
> +				compatible =3D "qcom,nord-dp",
> +					     "qcom,sa8775p-dp";
> +				reg =3D <0x0 0x08d54000 0x0 0x200>,

[Severity: High]
Does the qcom,sa8775p-dp fallback break probe for mdss1_dp0 and
mdss1_dp1?

msm_dp_dt_match in drivers/gpu/drm/msm/dp/dp_display.c has no entry for
qcom,nord-dp, so both controllers bind as qcom,sa8775p-dp and look up
their base addresses in msm_dp_desc_sa8775p.  That table only lists
0x0af54000, 0x0af5c000, 0x22154000, and 0x2215c000, so
msm_dp_display_get_desc() returns NULL for 0x08d54000 and 0x08d5c000 and
msm_dp_display_probe() fails with -EINVAL, breaking eDP2 and eDP3 output.

SA8775P DP1 also only supports two MST streams whereas Nord DP1 declares
four pixel clocks, so Nord needs its own standalone qcom,nord-dp
compatible and descriptor table.

[1] https://lore.kernel.org/r/axCmNF-ztB3bdQja@zenbook

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225070901.1302=
584-1-shengchao.guo@oss.qualcomm.com?part=3D1
