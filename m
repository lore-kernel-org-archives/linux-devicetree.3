Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263851;
	b=SUJDowPB4NmmG9Vg0RODrjgw7fUnLK4Y9R36GZ2EpXZF1fAGnqE6e1GR6RlaH+UAjHxd
	 RoITJmJLnJ/MGZ3YqaBjDlpVUxuLefV/x5CLe4JE3t98Jg79M/NrAIZxcnRHbIiiIfmAQ
	 i42MwHOGDJOlPFHli8sT8XDtfXNPmqvyp5EdR7ijRplmdQFnlQmZs8DS4bUZaBWnoCTq3
	 XTsm6U7RlRpkFeI5U3QzIKgr0S9+hz6DutNMiA2ighQ83w3rruXays54QLVwHj+s1YEr3
	 fc66fmKXl2GmvIFLZeApPY30u0qnEV1cBHp/YGW8eZz9LDwkjbo0GFSSK+LJSPpErRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KdL3fx+RPj9Hg2Bcl6l5LQzYS6RlX68smztFyFgYI+0=;
	b=Jh/K3+jTAJBpSP+fYTOEHT2PuzSZTHjhvn+hEI6HyzYyXK/w4poH5UEXyBAdRv8LDnk1
	 zz5464fqIXfVCx2BusHJIqtesaElHGP0lnLn4nuZDdcwwviQsVLL8SslI4dNg2FOEiCaJ
	 Hk0Fi3R1KehP8tL1jFbph9iDzB6EOBeS3+9oXyRJAXrxx0gwCEf2hvP7Jo+5tisp4cpDl
	 Nh8WfFfUDNgKHW//jLbuDosyFxIsuTJnXy8eO/lVZ6khW+EVrWbjLENprQtbef1G50CRs
	 s5fMQCmb62q1vqRfZS4J5lqf+FiCmo0LTUztndJ5pvq5B2vGePFwkuHixk87fipZfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQCaKO6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2221F606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQCaKO6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B51A1F00936;
	Mon, 14 Dec 2026 15:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263850;
	bh=KdL3fx+RPj9Hg2Bcl6l5LQzYS6RlX68smztFyFgYI+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aQCaKO6A2awJXEEXzogE5pme+oPWXxPHSYq3xa41lezr6cNYKFlSYgMkhB76x0ASb
	 C2IxzQ210KL8UPX3h9OETZE65/jQbagccYe3xpYH0n3bAIXy4dbMsjUJbIDfDVHlab
	 fbKVbzANdE2KM299tJncuLw99UVUWYLbH1Zyv2jYKXuTe7jig+kF/np8ddLsBdVZlR
	 6HJBnVcK14WbA2FPwWZiUVdceMCP7mIOUkoe03kIY8nY7BAU0bHOdGU6ZaQ5e96ts6
	 pjFCROYAlvu2+RfCDLK6EmrjKj16ghWDTYauPL4JRvklWTbxGmeqbOqM2oIMNNAll4
	 tGKyE1HdzNiTg==
Message-ID: <sashiko-outbox-268940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] reset: add Synaptics SL2610 reset controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214151910.16693-3-jszhang@kernel.org>
References: <20261214151910.16693-1-jszhang@kernel.org>
 <20261214151910.16693-3-jszhang@kernel.org>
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
Date: Mon, 14 Dec 2026 15:57:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] reset: sl2610_reset_assert() returns -ENOTSUPP on shared
  pulse lines
--

commit 81e724acaaf7cf2ea4417338ad86671c0c5ee03d
Author: Jisheng Zhang <jszhang@kernel.org>

reset: add Synaptics SL2610 reset controller support

This commit adds a reset controller driver for Synaptics SL2610 SoC and
MCU system controllers, supporting both pulse resets and sticky
assert/deassert resets via the parent syscon regmap.

> diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> new file mode 100644
> index 0000000000000..c5b65a176d5b8
> --- /dev/null
> +++ b/drivers/reset/reset-sl2610.c

[ ... ]

> +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> +			       unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv =3D to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg =3D &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return -ENOTSUPP;
> +
> +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> +}
> +
> +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> +				 unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv =3D to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg =3D &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return 0;
> +
> +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> +}

[Severity: Medium]
Does returning -ENOTSUPP from sl2610_reset_assert() for non-sticky lines
break shared reset consumers?

sl2610_reset_deassert() returns 0 for pulse lines, so acquiring a shared
deasserted reset leaves deassert_count at 1.  __reset_control_assert()
only treats a NULL ops->assert as a shared no-op, so here it decrements
rstc->deassert_count to 0 and returns -ENOTSUPP without rolling it back.

For a shared consumer like dw_wdt on RST_SOC_APBWDT, dw_wdt_suspend()
fails suspend with -ENOTSUPP, and a later suspend retry or driver unbind
via devm_reset_control_release_deasserted() hits
WARN_ON(atomic_read(&rstc->deassert_count) =3D=3D 0).

Since ops->assert does not know whether the reset is shared, either
__reset_control_assert() needs to treat -ENOTSUPP from ops->assert as 0
for shared resets, or pulse lines need a separate controller without
ops->assert.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151910.1669=
3-1-jszhang@kernel.org?part=3D2
