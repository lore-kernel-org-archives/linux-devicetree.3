Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600272;
	b=xQNPDwYDTv+l6By/9i9ZCk98fKyTjIaXS7a+ogpfqDNxbtGa2SwDkVsr6RZTbTk6IaU+
	 qcKXrJNFJCdljav4hTbB0HMNdcYz53PjiDvSC7NVgIBk1BlQyirs7FFAJ+to9Yp/MtDRn
	 9lJuOcMGtBtrNAMp4xGYFxP64yYbnLBIcqeSLtxlmHkEp/Ohkk1+YLOWL6lniOW7ryr7C
	 Whi0vsi4WODXb1eF6CnAVMYXTRDzCQH/qkXJzCoYUO7bu9mo6v8HcT9xMuGAStad/slg3
	 WI215QzuAxmreETBRPQRm0G+FnzFzLCLYCzCGuF42G2K88WlX8N/Adx8iEnM4fk2u4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qbwLwxh9PCNxcR3qOkt+/bj1h7C21C5SsfQbDg2x/1A=;
	b=sb5aa0pk0xQlljwZBYiL3COiqQgv1r76a88Smr8waTE82qDHJ0dR0LrnnmvNGOHigiNe
	 HZA2iHyQJj7PJomoq+5VdNkbvqrg868a3QxN1RvbPPQg9l/vhFaKP2w2IkwSyHt7eqZGo
	 tfU8NW8zwdhBx2oCvtI+NlmjdKgLXyBYWp6TquAmDpevPpy/wdfExD2jfMzx+dnJXx3K9
	 Ex9M6v9J/6Ic5GAdYHqumw4kpzECKrC1GoNEteOtChmjC3fL++lQovZ9cgWgOa+OxL3Ed
	 Zba41hqRs7D/7g1V/EN5TeCyPCI34hiP/mZHC86RaHQd5pJHbNFsQi1TI4P7v6TzUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqILzv6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACB7606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqILzv6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417861F000DB;
	Fri, 18 Dec 2026 13:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600272;
	bh=qbwLwxh9PCNxcR3qOkt+/bj1h7C21C5SsfQbDg2x/1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NqILzv6dO9e4OYXqY0g21XWbzvDsApe3inmrcr2r/T0eI8GHLv9sTRXJSotof3wSt
	 xcYcCYRC8G6d4XfbV8Szp1RpGi3+Sa5/3oWlQ0Gl5GVAJE0DV6VhMAJWJEFUX0mjL0
	 OwCuQiV3JslayrnQ/7MOEh04jwaXck1H3TgZ1X45URvlcIwq5yVp9EO+F8azMD4/gS
	 rP+H7q3LKEFtCYSGvm9AiMBqA9UzcJrQf4vD3B09QgPP/0k5Tr6n+lc5jfscaPxe1s
	 s1DRg/mWZ8EuVVv6dxDwQzN9vJVA0F0EqjhBnObWNjSPExpVGFvKxOCtRHLRrQMNNa
	 7BNPqs8IqrBPg==
Message-ID: <sashiko-outbox-277767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/10] dt-bindings: display/msm: Document Nord MDSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v7-4-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-4-4c8863a69d98@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 13:24:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: non-canonical property order in Nord
  MDSS example
--

commit c17deb5e0569414b723c9dfdefc02c27d0b7b1d8
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

dt-bindings: display/msm: Document Nord MDSS

This commit adds a Device Tree binding schema for the Qualcomm Nord MDSS 12=
.1
display subsystem, covering the MDSS wrapper, DPU, and two DisplayPort
controllers.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss=
.yaml b/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss.yaml
> new file mode 100644
> index 0000000000000..db4379008c58a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss.yaml
> @@ -0,0 +1,409 @@

[ ... ]

> +    display-subsystem@ae00000 {
> +        compatible =3D "qcom,nord-mdss";
> +        reg =3D <0x0ae00000 0x1000>;
> +        reg-names =3D "mdss";

[ ... ]

> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        ranges;
> +
> +        display-controller@ae01000 {
> +            compatible =3D "qcom,nord-dpu";
> +            reg =3D <0x0ae01000 0x8f000>,
> +                  <0x0aeb0000 0x3000>;
> +            reg-names =3D "mdp", "vbif";
> +
> +            interrupt-parent =3D <&mdss>;
> +            interrupts =3D <0>;
> +
> +            clocks =3D <&nwgcc NW_GCC_DISP_0_HF_AXI_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_AHB_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_MDP_LUT_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_MDP_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_VSYNC_CLK>;
> +            clock-names =3D "nrt_bus", "iface", "lut", "core", "vsync";
> +
> +            assigned-clocks =3D <&dispcc0 MDSS_DISP_CC_MDSS_VSYNC_CLK>;
> +            assigned-clock-rates =3D <19200000>;
> +
> +            operating-points-v2 =3D <&mdp_opp_table>;
> +            power-domains =3D <&rpmhpd RPMHPD_MMCX>;

[Severity: Low]
Should interrupt-parent and interrupts in display-controller@ae01000 move
after clocks and clock-names (and assigned-clocks/assigned-clock-rates),
before power-domains?  Canonical DT property ordering puts interrupts after
clocks, matching the parent node and the sibling displayport-controller
nodes.

In display-subsystem@ae00000, ranges should also move immediately after reg
and reg-names per Documentation/devicetree/bindings/dts-coding-style.rst and
scripts/dtc/dt-check-style.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v7-0-4c8863a69d98@oss.qualcomm.com?part=3D4
