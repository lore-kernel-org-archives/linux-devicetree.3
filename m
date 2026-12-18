Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552791;
	b=C7GVFHiE8zJutalehryjn+VC7TkTjYA9zS5ogx9P8BlY4kStSC2uHNr1xRtGVpLwVybA
	 +4Sc3m+SMqPWrdJjmr28iOATzMAl2LQOGsi/vtOVd7aKCjBgQb/ivjHPwP13uPpuUhSo9
	 W4hWmzqRlBFOmk9+wI4LSL0AYre4mbg8xNk4Jk1Ggcq0UKPJTNOTJ6pD9F4BjVWBPDBE2
	 +12HeYrx76G1xyl5/tKF/vjM3glVdl9AIpEFQRenL8782Mjo6FMY4dQ7YgJRqd66GnH1f
	 BkpFkCme9mzadvSo5RYTNgJgqWW+P5sNtXnkk+dqJgPvsXmPppbxDFvky+GJH7sVsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nc0jfQOEIcI5ZMRZOScD3qOZNlPb4wRxFnS6kDvyRVo=;
	b=OGjhBIifnqLGotb/SOKhSPIgpRWqp2PTo1gcJ8bu+lIAPqf2dN5ZrZaJeb8DvDXaKPkr
	 k9HRaAnBHE7Ekik8gCV/QvF+rHWx1QYko/bPMXCdEtMqk9LNVJ5tDetAJHNJmTJtRybw2
	 det/B4uzOgj1pis7yrXxVYWyRTXqWnn1x00yu6awV3vMUu+3XkM2aDpIeAriQm62GF53o
	 dc2JbmpN6Xc9X5AMzVkwts2EZs5TSfbDHZF0hqETIpMk7hbTDKbrSrqgMMRbdCH0VArwC
	 1M4sOb3xSjHizItYBCI48sWUt7S0jppWuz8vpqzNCqy0UFwt6pep9ij78Q9Dx9LPkpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNCR2MiL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCF6606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNCR2MiL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32201F000D9;
	Fri, 18 Dec 2026 00:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552791;
	bh=nc0jfQOEIcI5ZMRZOScD3qOZNlPb4wRxFnS6kDvyRVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BNCR2MiLoj5RIQv8bYWsPgNrKSRfUGsow4RL1YEnqRJ3i0bOJZwXiKYcl9BT7ZVI7
	 WTxXfRZRsAmcrxMYSjv3i0TwP4wMuCTI49S5IjGMJkkPPTwiOANLoHGYDyX7hc1M0W
	 yvbB4gcI0i/XeO1ZjJumwPWC5mnYmDIcGGpTAHoz/C2UitHMHsz6Mw/rH52eQYDmvI
	 MdxBUPpfKRb1bAKssx5kGdoSYXCe8MAezHczeBGY2D/4s2VQt4heqprg+Eg+Mk8dx/
	 nru9GH4hVewF/ohoyAujJQLtzyq2up+Y6qdHbztXfAEhByUWxcru+W436zxe2zQUKM
	 oBwoov1Lu8zig==
Message-ID: <sashiko-outbox-276467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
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
Date: Fri, 18 Dec 2026 00:13:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: phy: qca808x: power rails enabled after reset deassert
  without reset pulse
- [High] net: phy: qca808x: misuse of mdio.reset_assert_delay for
  power-on settling
- [Low] net: phy: qca808x: unconditional fsleep() in qca808x_power_on()
  if !REGULATOR
--

commit 945537feeab7add9d38ac402f715f09e816c410e
Author: Daniel Thompson <daniel@riscstar.com>

net: phy: qcom: qca808x: Add regulator management

This commit adds optional regulator enablement to qca808x_probe() so
board-controlled power rails for QCA808x PHYs are turned on during probe.

> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808=
x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c

[ ... ]

> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct=
 phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
> =20
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] =3D {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev =3D &phydev->mdio.dev;
> +	u32 count =3D 0;
> +	int ret;
> +
> +	for (u32 i =3D 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret =3D devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret !=3D -ENODEV)
> +			return ret;
> +	}

[Severity: Low]
Will count always reach 4 when CONFIG_REGULATOR is disabled?

QCA808X_PHY does not depend on CONFIG_REGULATOR, and the stub for
devm_regulator_get_enable_optional() returns 0 instead of -ENODEV.  That
defeats the if (count) guard and runs the delay on every probe even when no
regulators are present.

> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);

[Severity: High]
As reported by Lorenzo Bianconi on v2 [1], is phydev->mdio.reset_assert_del=
ay
the right delay to use for post-power-on settling?

reset_assert_delay is an internal mdio_device field holding the optional
reset-assert-us pulse duration (0 when omitted, as in the qca,qca808x.yaml
binding example, or 11 ms on in-tree QCA8081 DTs compared to 70 ms for
reset-deassert-us).

Right after qca808x_probe() returns, phy_probe() issues MDIO reads in
phy_disable_interrupts() and qca808x_get_features() -> qca808x_is_1g_only().
If the PHY is not yet ready, an MDIO error or 0xffff read makes
qca808x_is_1g_only() return true and silently downgrades a 2.5G PHY to 1G.

> +
> +	return 0;
> +}

[Severity: High]
Should qca808x_power_on() pulse the hardware reset after enabling the
regulators?

phy_device_register() and phy_probe() call phy_device_reset(phydev, 0) befo=
re
qca808x_probe() runs, so the regulators are enabled while reset is already
deasserted.  Because mdio_device_reset() returns early when reset_state
already matches, later calls such as phy_init_hw() never toggle reset eithe=
r.

On boards with both regulator supplies and a hardware reset line, the PHY
powers up with reset deasserted (risking back-powering through the reset pin
and invalid strapping) and never receives a reset pulse after the rails
stabilize, which can cause initialization failure or a dead link.

[1] https://lore.kernel.org/r/atDz2hJ6xpA3p5y7@lore-desk

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001248.2558=
159-1-elder@riscstar.com?part=3D2
