Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925049;
	b=eN25thJshgJXeJbbA6fEOIM2JhNOfr6/AWHItiU5nC57KcOdmiDg3HYBP9DjboBGsWzK
	 eHUc16RFa5YjY48GryhnQePgnoj3FrldzCQicnVICzx5YdAyiybKf/Dtew2Qf8CBqnWBH
	 LZApThHf3e6BIgeeoYGshvIFlD1Z8TWdjlI8dU10H3l1lZYklhYQ89d/ZI4KnsneVRjBL
	 esV1jpcEOdsPHzsKQSccXFnbs3DmmhM1B31Mfbnkl8TTkTK0uSPB7Aq4h2m0BPn+2UfZi
	 kJH8+LWkqfICjSvtmA/XfWIHHLFlo0lqbQ3xFVdYWk9TI6a4gFYoxCy3q0U6MVjz1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uhTbZK9VR+9lJyJedix6iZgyw+ipjxoEXQiIwTZ+IeQ=;
	b=XLsuB+NOvsmeXeaD4wF90cbjqH/KO/HTFT7NibUK+d22iVoP0i35V9y+btlJl3RyPdnN
	 SFvHSpICsLSTEIKPCIgITfd+bGXbRGN+jPxQanTSJMPkq+eDZUftU7lYJTtTO7sodsSob
	 PtiWnH8togyCDpfprXw/X6MOWwikxE2cvYnIAgQ1B2LIxsueex4E5AnDivlxw1QZRqRHo
	 wcCsZepf6SQ8ovh/LUTFovDJF+Z6Yg4EVHaX8oPHWMPhehoxxHiaTNY3aroeAqkKG5DRd
	 y8mMEHSXQZt4ZzwLRKfyYubALAgSUjiLjD0Z3xQf6jxtSMlVvbkIj1NPL155b+jV58w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keu1rozq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C27606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keu1rozq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C58A1F00A06;
	Thu, 10 Dec 2026 17:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925048;
	bh=uhTbZK9VR+9lJyJedix6iZgyw+ipjxoEXQiIwTZ+IeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=keu1rozqo9zlekjzOvpH0ZX8riM4jzSN7r/7noPntCU+pPwLEqq9WlaX1WjwpqEZe
	 HeNXEXfhBG1T12SCvzfYUTFXWjAAde5VfxChyGYMSOMbZLvE/yKBg3vjFUuwcYDc8x
	 xA+8XtpVjWmt2O7D2iMXprujNMJmxgS+MLG+zpRjyOzokfAibfSMb2DlBqPAK7IW+T
	 7tkmLBjJXqnSJiQnZE9RPbA82O6zto9mhjOR8J3/p7swAIemZQv2UyG8ZMeaT7EUyo
	 JhtpaaI3Veu61vSW429pjVQWOJCavv4EYOE1Xcc+JcqsfATfPWilxSWTfuUHqQLq6K
	 RBLzp0sTZnkBA==
Message-ID: <sashiko-outbox-261783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 3/3] ARM: dts: renesas: r9a06g032: Add
 resets to mii converter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Hendry" <khendry@reliablecontrols.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261209-miic-reset-consumer-v2-3-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
 <20261209-miic-reset-consumer-v2-3-6fb77b895200@reliablecontrols.com>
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
Date: Thu, 10 Dec 2026 17:50:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: pcs: rzn1-miic: miic_reset_control_init() swallows reset
  get errors
- [Low] dt-bindings: net: pcs: unconstrained per-compatible reset-names
  in rzn1-miic
--

commit 8d37d73ae948de22057cf6177746eef6f205e200
Author: Kyle Hendry <khendry@reliablecontrols.com>

ARM: dts: renesas: r9a06g032: Add resets to mii converter

This commit adds the timestamp selector and converter reset references
for the MII converter node on r9a06g032.

> diff --git a/arch/arm/boot/dts/renesas/r9a06g032.dtsi b/arch/arm/boot/dts=
/renesas/r9a06g032.dtsi
> index 9f12697e6c700..6457d232a05cf 100644
> --- a/arch/arm/boot/dts/renesas/r9a06g032.dtsi
> +++ b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
> @@ -463,6 +463,9 @@ eth_miic: eth-miic@44030000 {
>  				 <&sysctrl R9A06G032_CLK_RMII_REF>,
>  				 <&sysctrl R9A06G032_HCLK_SWITCH_RG>;
>  			clock-names =3D "mii_ref", "rgmii_ref", "rmii_ref", "hclk";
> +			resets =3D <&sysctrl R9A06G032_RST_TS>,
> +				 <&sysctrl R9A06G032_RST_MIIC>;

[Severity: Medium]
Can adding these resets expose silent error swallowing in
miic_reset_control_init()?

In commit "net: pcs: rzn1-miic: Add resets to rzn1 info structure",
rzn1_miic_of_data sets reset_required to false, and
miic_reset_control_init() ignores any error from the non-optional bulk
getter:

drivers/net/pcs/pcs-rzn1-miic.c:miic_reset_control_init() {
	...
	ret =3D devm_reset_control_bulk_get_exclusive(dev, of_data->reset_count,
						    miic->rsts);
	if (ret) {
		if (of_data->reset_required)
			return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");
		else
			return 0;
	}
	...
}

If devm_reset_controller_register() fails in r9a06g032_clocks_probe()
(which still registers the genpd domain), this swallows -EPROBE_DEFER,
skips reset_control_bulk_deassert(), and lets miic_probe() initialize
the PCS with R9A06G032_RST_TS and R9A06G032_RST_MIIC still asserted.

Using devm_reset_control_bulk_get_optional_exclusive() when
!of_data->reset_required and returning dev_err_probe() on any non-zero
error would preserve compatibility with older DTBs without resets while
propagating real acquisition errors.

> +			reset-names =3D "tsrst", "crst";

[Severity: Low]
Should renesas,rzn1-miic.yaml constrain reset-names per compatible?

Commit "dt-bindings: net: pcs: renesas,rzn1-miic: Document rzn1 resets"
changed the first reset-names item in
Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml to
enum: [rst, tsrst] without restricting it in the allOf then/else branches.

Because rzn1_reset_ids expects "tsrst" while rzt2h_reset_ids expects
"rst", dtbs_check would not reject "rst" on RZ/N1 (skipping reset
deassertion) or "tsrst" on RZ/T2H and RZ/N2H (failing probe with -ENOENT).

Constraining the first reset-names item to const: tsrst in the
renesas,rzn1-miic branch and const: rst in the else branch would enforce
the per-SoC names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-miic-reset=
-consumer-v2-0-6fb77b895200@reliablecontrols.com?part=3D3
