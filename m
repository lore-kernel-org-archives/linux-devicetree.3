Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697416;
	b=SPCKVEBvxuUsHBfm66Siv8VkMc02TMeMQ4VvTEw+FlWTCH2LWk88qBk81kPXKwkcgnIU
	 yL+cseQaaucC9W1jMmNAdJpYRxnShCZHFzMxc9wC9AqQXtXsYu+Qrs+cpkrgZyCoJLHY5
	 ELYmhM21NV7LeQ7PdMCjNr6MwPYgyvxtaFp+TmUgyvf14eGvTNcrcQfJTSJpO1XkvtWEC
	 gnXGmlN/tI0bo0uifSllhcCuHrksH6LZfGo6g22STL56on6b2mPf3xwRwEk0zISr33Vq+
	 ckWfzw1hBvxr1nT2L6F3Qq4g+70p27bqS++GpH/m71u7WLAexnTjxA6ibXHF/a6MYWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RoTb9lnx4Cct1VcYpLTl8Ob7oUkrp7ABxax9F24elBo=;
	b=xyiJhLQdcYMvX+mASpMXwD5kr5qmJ+2hoWjrM2Img13sU5nPfOfF+5RYSmbWmgGT4LU7
	 oOUmZf5dTTuESwAzylCOKu8n6MsxNr4wNetPsV/PhS25EHBd+jOGSP5VdbD7wpXZJfOmv
	 rZkjnqxnPBck9Op3YaKVMyxgGBjkqTas1ojj+dBvQeCZo3J8pjPhKYymOHM8yq8jMbPfO
	 sByXlyASYfbe0cG7fy12LiGjVLx6F4XLIuguRwAA3lYSSaF6T2nJ8XhbaleG+TFxeh1UR
	 BMy4tw1wn//sg8tumolxs2v/FFhOBw0Kn3bly2FHpx6BaOq7kfUOa+6EOV7sw1XlIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YifelCDW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1007A606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YifelCDW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CFB1F00936;
	Tue,  8 Dec 2026 02:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697415;
	bh=RoTb9lnx4Cct1VcYpLTl8Ob7oUkrp7ABxax9F24elBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YifelCDWCD9Ols8gOXpGIgckKMiPwypLdrkoMxwmWGZlZFbzM6/x6+E6XeFGpdCCS
	 9GBAJgeq2STtode85L3nU3ZhtaFg4yMkuv5PEo6z2fbsNsVCniUVcUnI92XaOtBb5r
	 r3tR9EK0F62SSkpPLoLZKqWWQjN2F067M39+/0cUZTnU2dnQelFNYMlAycv+ezlUEL
	 2e0CH/nx0BVpu8lraZsDdh5k27s1Sa98EAcXTIXjiDmBGbpnh0EDC1RUXUbUQY/tYO
	 tdmndEsay4EsfwS3XZp6/dO9LUU8Mb23E0/xhTrZ+AGkaTc3kBAOzgL+crMH8YwdU0
	 fwPaRajtdQFwg==
Message-ID: <sashiko-outbox-255647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] phy: cix: add Sky1 USB/DP combo PHY driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208021548.1408492-3-gary.yang@cixtech.com>
References: <20261208021548.1408492-1-gary.yang@cixtech.com>
 <20261208021548.1408492-3-gary.yang@cixtech.com>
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
Date: Tue, 08 Dec 2026 02:36:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: cix: duplicate common and PLL register entries across mode
  tables
--

commit 6e50f80405b4d1805c1c2d8c29868291fc8be90e
Author: Gary Yang <gary.yang@cixtech.com>

phy: cix: add Sky1 USB/DP combo PHY driver

This commit adds the USB3/DP combo PHY driver for the CIX Sky1 SoC,
exposing separate USB3 and DisplayPort PHYs with Type-C orientation
switch and mux support.

> diff --git a/drivers/phy/cix/phy-cix-usbdp.c b/drivers/phy/cix/phy-cix-us=
bdp.c
> new file mode 100644
> index 0000000000000..257310ea2380c
> --- /dev/null
> +++ b/drivers/phy/cix/phy-cix-usbdp.c

[ ... ]

> +/*
> + * USB 3.0/3.1 Type C Alt Mode
> + *   port 0: USB_TCAM; port 1, DP, 8.1 Gbps by default
> + */
> +static const struct reg_sequence sky1_udphy_usbdp_conf_normal[] =3D {
> +	{CMN_SSM_BIAS_TMR,              0x0018},
> +	{CMN_PLLSM0_PLLPRE_TMR,         0x0030},
> +	{CMN_PLLSM0_PLLLOCK_TMR,        0x00f0},

[ ... ]

> +static const struct reg_sequence sky1_udphy_dp_conf[] =3D {
> +	{CMN_SSM_BIAS_TMR,              0x0018},
> +	{CMN_PLLSM0_PLLPRE_TMR,         0x0030},
> +	{CMN_PLLSM0_PLLLOCK_TMR,        0x00f0},

[ ... ]

> +static const struct reg_sequence sky1_udphy_usbdp_conf_flip[] =3D {
> +	/* common_part */
> +	{CMN_SSM_BIAS_TMR,             0x0018},
> +	{CMN_PLLSM0_PLLPRE_TMR,        0x0030},
> +	{CMN_PLLSM0_PLLLOCK_TMR,       0x00f0},

[Severity: Low]
Can the register writes shared across sky1_udphy_usbdp_conf_normal,
sky1_udphy_dp_conf, and sky1_udphy_usbdp_conf_flip be factored into a
common table with smaller mode and orientation delta tables?

All three tables repeat 85 identical common timer, PLL0/PLL1, PIPE, and
PMA entries verbatim, and the two USB/DP tables also mirror each other
across lane indices.

Identical per-lane timer, PSC, and REE writes are also manually expanded
four times even though PHY_LANE_STRIDE is already defined, whereas
drivers/phy/cix/phy-cix-dp.c avoids this repetition with a per_lane flag
in struct cix_dp_reg.

Factoring out the shared entries and per-lane writes would cut down the
duplication and reduce the risk of the tables drifting out of sync on
future updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208021548.1408=
492-1-gary.yang@cixtech.com?part=3D2
