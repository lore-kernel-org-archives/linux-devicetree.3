Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598068;
	b=OJfBqAgKsyQhPGcZ4YOqVt6QGOtW6VfLRrqL1h43FMWJVRv+oakZCsR5qSPT0YprTrgE
	 lkQAPJInrgGv7yPbPtsBY3wYC4sJpL8L92X3Fiblc1PiuCKHpvdUgoz0d/X6uEWD4mWWM
	 Zs+uldgrjUSU+p7iMt21Rnm0u92XxlKWpwHRVTgflRe2+MnmCuLL9oUlaJ29vutK7LsjQ
	 4cOnf6DiEWl51RBnJSD0qA3roD6Q8kcHygySpVXmV+bFXwW/+sk04+uIceA/pjoxRiEeU
	 MvcMLhB9/+y8miBYs8B6JqDUg1YQ5PeGWr6o3ThY0mGh3ZVkKnTEhWxQbEz8+IbU6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0AF8j3BTkdGdgsOGrQrfJtBBKgIJpSBVjz95+l79SrQ=;
	b=jkNLfLzLZGrMrNmczCXLZC0pJorkdGNN9k/eshfC3+/fWhiR/RnqssczMbsK+J/yIABy
	 UrMLOQM4KmnDoxpl9I8kGBwIanDbdBedb5CMgbBnj5zY1zfNn6sesYcarkUiMDBkysIRB
	 pdk1JsXPtmHXoOxIg8LHj7E15oSTxbIV3vY5J5EzLyZY/P/0Bx0kyY5Zniy02LW91tG4C
	 qPSkeUBVKR8avZeppWRv2zGHmL0OreyanM8RIPjMZIjq4oGX4YX2NcwssS9uw4hcH8yDV
	 JRn7SU5c5LA3uXCgzSkPn3vkFmBWdGLMq6Degt7/oycHno81fGVnsPkXFjfzQxs9aZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhXugEFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F857606A6AC
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhXugEFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030321F000D9;
	Fri, 18 Dec 2026 12:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598068;
	bh=0AF8j3BTkdGdgsOGrQrfJtBBKgIJpSBVjz95+l79SrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dhXugEFf3VauZ5ESyrYSHcT3VILZ6vYAvXKxnvK9zGh0PdzBE1UrIncb8hYH8gQqd
	 lyPszWHGNdzVxk0APH1K4EzHu5ChYXvY3o7YktDaB5uoXkFloTgAGUkQt+sGR37n1N
	 cqeKZu2D7tHZR+5BPTZ1GALnuyAHHknJej7/d3o//6fG2lufmZtWXLCYHnnGQUiTuN
	 Jk/yBOHpRGtgkm2pp2ze/79oxjiux663QdZhqpj1KJa7HLF3VPYR3uBEYT8uFy0iQW
	 Fp0pvN/Ypa2OdIc+T4I5Zl5E2haL+Fp+sqCjLF7+CLu+HwxrRScTeCSkSxR9EDppjQ
	 HSb7+chBOpt0A==
Message-ID: <sashiko-outbox-277663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/10] dt-bindings: display/msm: Document Nord MDSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-4-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-4-ee40272a9c80@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 12:47:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: non-canonical property order in Nord
  MDSS example
--

commit d37e86cd2a0f77cb17e7b5e72d5730c299f10c62
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

dt-bindings: display/msm: Document Nord MDSS

This commit adds the Device Tree binding schema for the Qualcomm Nord
display subsystem (MDSS), including an example covering the MDSS, DPU,
DisplayPort controllers, and PHYs.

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
Should interrupt-parent and interrupts in display-controller@ae01000 be
moved after clocks, clock-names, assigned-clocks, and
assigned-clock-rates (and before power-domains) to match the canonical
DT property ordering?

Also, in display-subsystem@ae00000, ranges should be placed right after
reg and reg-names rather than after the standard properties, per
Documentation/devicetree/bindings/dts-coding-style.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v6-0-ee40272a9c80@oss.qualcomm.com?part=3D4
