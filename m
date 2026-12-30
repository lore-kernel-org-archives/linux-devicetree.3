Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621740;
	b=SaJLplQa3GpBwzXOhhOsnXMGpXMZuviZuLW6BACUcMd/xNVyV3qxNNB8ZCPQS7Dom9ZH
	 6JSQIvki880CQv2tnHu5ypza4LNqXiY4CuoWbYaGpUdWVqg6nip2vgU5hmGMAmz0sV/3r
	 tYM45SMoyBGY1sbM++DmeiwIrczDjnH8R/AKmUZsnYhVU3gZeUZtvqzB3Z1g8CHRkvThp
	 eMogW6IgbdVlCz6Lap3cTiQKnxX2mnfljWjmoXX7nakp5luORumWhQoQ+qF46QJNppnql
	 C5OOLPf2yt9QSLuhTsE47Jd34K3RE/ZO6Uid9hgtMLbr1tXS3/KRgtH0/Umt0PGPGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JC5N86ztWajMDiWe+IASR6NHL75ZefN9oRN6raPfRNU=;
	b=mwGt87So3djK1iRz5upVdU7zUE9b8cIsyuGxOdI6CsAOitgGcucShxNbSBFFuzjBjkQu
	 7ep4kxYRwl9wnzCvmRUUQVryVlQcjlzJ2d/EHt3D8t5tGUGBUKRgx3WItpK6JS9poXYFZ
	 eFBEMnDNvGlvfBJ7MfiZhtZrBTCEzFvozwpIDjNX701LFFmUayqpkHGXNb/WeqnZdzmLg
	 HnsKVonkzoLSyfLEorrpz4GuQENBLQUFkvZ9OARMLRUESxS/vROre9xNALZ1a9s9Yed8s
	 FL9jO4u/51gKS2oxenDNCfUcMvXRIGzNQzDc4X6iHVlY/Issqx550vbbNnewf8SAcXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/ZuJC/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EB2606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/ZuJC/e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A062F1F000DA;
	Wed, 30 Dec 2026 09:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621740;
	bh=JC5N86ztWajMDiWe+IASR6NHL75ZefN9oRN6raPfRNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/ZuJC/euFvoZJDWjuVCRVeZfpcJTqbexc8bdfu9PUxEw/598E0rxCPXphHPp75lB
	 g4nF5IhANiOgiDmVQNmp9CHuv2Y/6LFYbxOE9JEz+wPZV7FpmyEBFR8MDug/VBDRAq
	 4pBkZcTh7SUGRpWKlLqet6ETpOhMCzQfDDSZoIfxcBJDkfFrJLLg28/2MtrRjdjeWN
	 D0yMW1QkbzfZ0dY/WhFWeAaTXmt0l3k0IwvMEaMRLepDkc3yNZrnJxXtAhDSmIqF0F
	 T6MIMzGuZowB7zu6jvrmVpEUzdXJh1NCL9nJve+2w8yQxpFiDe1XMJ+yz/FILZfgaC
	 zVBY6WSMnWYRg==
Message-ID: <sashiko-outbox-292549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] phy: rockchip: usbdp: Support DP lane polarity
 inversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230090012.347079-3-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
 <20261230090012.347079-3-damon.ding@rock-chips.com>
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
Date: Wed, 30 Dec 2026 09:08:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: rockchip: usbdp: custom DT polarity property in
  rk_udphy_parse_dt()
--

commit 1ad05427923bc91a2a44d8856fc65891ceecc0e4
Author: Damon Ding <damon.ding@rock-chips.com>

phy: rockchip: usbdp: Support DP lane polarity inversion

This commit adds parsing of a rockchip,dp-lane-polarity-inverse device tree
property in the Rockchip USBDP PHY driver and programs CMN_DP_TX_LANE_INV_EN
when configuring the DP PHY.

> diff --git a/drivers/phy/rockchip/phy-rockchip-usbdp.c b/drivers/phy/rock=
chip/phy-rockchip-usbdp.c
> index e748acdd2d313..a3620a6d5359d 100644
> --- a/drivers/phy/rockchip/phy-rockchip-usbdp.c
> +++ b/drivers/phy/rockchip/phy-rockchip-usbdp.c

[ ... ]

> @@ -974,6 +976,9 @@ static int rk_udphy_parse_dt(struct rk_udphy *udphy)
>  	if (ret)
>  		return ret;
> =20
> +	udphy->dp_lane_pol_inv =3D device_property_read_bool(dev,
> +							  "rockchip,dp-lane-polarity-inverse");
> +
>  	udphy->sbu1_dc_gpio =3D devm_gpiod_get_optional(dev, "sbu1-dc", GPIOD_O=
UT_LOW);
>  	if (IS_ERR(udphy->sbu1_dc_gpio))
>  		return PTR_ERR(udphy->sbu1_dc_gpio);

[Severity: Low]
Can this use the generic tx-polarity property and
phy_get_manual_tx_polarity() instead of adding a new
rockchip,dp-lane-polarity-inverse property?

Documentation/devicetree/bindings/phy/phy-common-props.yaml already defines
tx-polarity with PHY_POL_NORMAL and PHY_POL_INVERT, and includes "dp" in its
protocol-names enum for multi-protocol PHYs.  phy_get_manual_tx_polarity()
(via PHY_COMMON_PROPS) parses and validates it for "dp".

Adding a vendor-specific boolean duplicates the generic PHY binding and
locks in permanent DT ABI.  Referencing phy-common-props.yaml# in the
binding and calling phy_get_manual_tx_polarity() here avoids that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230090012.3470=
79-1-damon.ding@rock-chips.com?part=3D2
