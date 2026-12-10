Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929009;
	b=yG62Iw1c6dD6japBDki8HkkeQh0TlCOuOencFDxb2LFl0aSJmkGwWZvUe9r0uAMkTYLu
	 wIXsE8/P9d+RkAAOAyUZzSAhqCmVuOwpqWcy1UHINv/j9wH6oy7T0oXq9qKnOUNUjKiFe
	 oygBDV1yo/c2oumFvEAmErXkp0B9TZAkBQLTG1a1kUzb7XKHmN1oioYVqDYhLVQ9Peytx
	 jOho9vXdzy1kuw2j0Ay5WSqQ0P8qLFFHH2dK78FRqGY2qabye1wasXuosRsaQVYv7kWGS
	 Ga70GnvvbsYH4YsNqP0crWBvdYz9m6a5VrOgAaKU1UQ/jYB/QO3N7ZBTj/fiIfmMQ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lXpTQ0LcLAj1Rpup+dXIAurZTq+hAaMUObhqvedZzsA=;
	b=OEIAFdZRpls/prcIg513/6Nx/wZCxE+g7XUtKzE2edgFjTWahH/LzoVx1pj2yaadyGdy
	 VhNogtDp0xTa4v/6qsLR1XNfsoIv3lHQhyfvzGv7r87TlRTHH+M0rZwbJeXYBr8B1ev7g
	 kakbRoQB5p+/vUdK+3Amz3cJ7x7zxjIKMdMgqKrGJw7p5sBRvGuKPX/z1ippjMd9z/Fke
	 4wRwnwe7MgEeqH/5aWKUZ/pxPZ3d4YkSW44dkyRRwugBvJZdgpY88NW52M3khfDO1nlN4
	 nhVHmaoNCYrGrT0y1LSdIoyt/qW3laksT/Jk2vBeZ6L7GXg7g70vW5U0mVUych9XF2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1SJxC0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5A2606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1SJxC0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786801F0092B;
	Thu, 10 Dec 2026 18:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929008;
	bh=lXpTQ0LcLAj1Rpup+dXIAurZTq+hAaMUObhqvedZzsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1SJxC0cXdcr8Qe6jEYlV2G8rRPd7YqN33KUberI60eQhyf0AQhHnnQD0PPbdhnn/
	 CiVcOnMFsQpLqfcY+Z3T+ttCeuJ719MBQgsz5Q0SAXRyyeOG/pQC6H3/8xXb9sRR5k
	 KoN0Yv4UcodELjlxGy5+1bKrSqMTO29AsUBR7du1eRZe1+aHoQXVUaxFqQz/6XeOg2
	 rjMcGt47Enz+mdhugcDN4gYvAR+Sy98uiIHnVbpXIqDWcJumZHFOMK6RRuNwmIF4/c
	 yJUJCMmMap1/e85LRt0r/5px215E99rDnC2wJaqviocyk0JkclP7y7y39AxGLqvI+j
	 0gPtay1VeK4nw==
Message-ID: <sashiko-outbox-261883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 2/3] net: mdio: Add Cortina CS7542 bus
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
 <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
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
Date: Thu, 10 Dec 2026 18:56:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: mdio: cs75xx_mdio_resume() fails to restore manual mode
- [Medium] net: mdio: cs75xx_mdio_suspend() lacks suspend gating and
  pending reset
- [Medium] net: mdio: cs75xx_mdio_drain() re-introduces pending and
  breaks suspend
--

commit 78c481a8c3c06c1d87db63285da88ee25c7a1cc4
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: mdio: Add Cortina CS7542 bus controller

This commit adds a Clause 22 MDIO bus controller driver for the Cortina
CS7542, configuring the MDC divider from clock-frequency or firmware
defaults and adding system suspend and resume support.

> diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75x=
x.c
> new file mode 100644
> index 0000000000000..68bd0b436df5c
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-cs75xx.c
> @@ -0,0 +1,230 @@

[ ... ]

> +static int cs75xx_mdio_configure(struct cs75xx_mdio *priv)
> +{
> +	u32 cfg =3D readl(priv->base + PER_MDIO_CFG);
> +	u32 previous =3D FIELD_GET(MDIO_CFG_DIVIDER, cfg);
> +
> +	/* Switching from active automatic polling can stall the engine. */
> +	if (!(cfg & MDIO_CFG_MANUAL))
> +		return -EOPNOTSUPP;
> +
> +	/* Finish any outstanding manual frame at its original MDC rate. */
> +	fsleep(cs75xx_mdio_frame_us(priv, previous ?: U16_MAX + 1U));
> +	cfg &=3D ~MDIO_CFG_DIVIDER;
> +	cfg |=3D FIELD_PREP(MDIO_CFG_DIVIDER, priv->divider);
> +	writel(cfg, priv->base + PER_MDIO_CFG);
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	return 0;
> +}

[Severity: Medium]
Does cs75xx_mdio_resume() fail to restore manual mode if PER_MDIO_CFG loses
context across suspend?

cs75xx_mdio_resume() calls cs75xx_mdio_configure(), which returns -EOPNOTSU=
PP
when MDIO_CFG_MANUAL is clear and only rewrites MDIO_CFG_DIVIDER.  Because
MDIO_CFG_MANUAL is never set anywhere in the driver, a suspend reset with
that bit cleared fails resume and leaves child PHYs on an unconfigured bus.

If refusing to set MDIO_CFG_MANUAL on resume is deliberate, the commit
message contradicts the code by claiming resume restores manual mode.

[ ... ]

> +static int cs75xx_mdio_drain(struct cs75xx_mdio *priv)
> +{
> +	int ret;
> +
> +	if (!priv->pending)
> +		return 0;
> +
> +	ret =3D cs75xx_mdio_wait(priv);
> +	if (ret)
> +		return ret;
> +
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	priv->pending =3D false;
> +	return 0;
> +}

[Severity: Medium]
As reported by Andrew Lunn on v1 [1], should priv->pending and
cs75xx_mdio_drain() be removed?

priv->timeout_us already covers at least twice a Clause 22 frame, so
priv->pending is only left true outside bus->mdio_lock after a timeout.
Propagating cs75xx_mdio_drain() from cs75xx_mdio_suspend() then returns
-ETIMEDOUT and aborts system suspend when a prior transfer timed out.

[ ... ]

> +static int cs75xx_mdio_suspend(struct device *dev)
> +{
> +	struct mii_bus *bus =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&bus->mdio_lock);
> +	return cs75xx_mdio_drain(bus->priv);
> +}

[Severity: Medium]
Can a transfer issued after cs75xx_mdio_suspend() returns start a new frame
while suspended and permanently wedge the bus after resume?

cs75xx_mdio_suspend() drops bus->mdio_lock without marking the controller
suspended, and of_phy_led() registers PHY LEDs without LED_CORE_SUSPENDRESU=
ME
on the non-freezable leds_wq workqueue:

PM thread                         kworker (leds_wq)
cs75xx_mdio_suspend()
  mutex_lock(&bus->mdio_lock)
  cs75xx_mdio_drain()
  mutex_unlock(&bus->mdio_lock)
                                  set_brightness_delayed()
                                    phy_led_set_brightness()
                                      ...
                                        cs75xx_mdio_xfer()
                                          priv->pending =3D true
                                          cs75xx_mdio_wait() -> -ETIMEDOUT
cs75xx_mdio_resume()
  cs75xx_mdio_configure()
    writel(MDIO_CTRL_DONE, ...)   <-- clears DONE, leaves pending =3D true

Once cs75xx_mdio_configure() clears MDIO_CTRL_DONE without resetting
priv->pending, every later cs75xx_mdio_xfer() polls in cs75xx_mdio_drain()
for a completion that will never arrive and fails with -ETIMEDOUT.

Tracking a suspended flag under bus->mdio_lock and clearing priv->pending in
cs75xx_mdio_configure() would prevent both the post-suspend transfer and the
permanent wedge.

[1] https://lore.kernel.org/r/e55e5103-db9c-43ed-8bcb-406909fe8f5f@lunn.ch

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-cs7542-=
mdio-v8-0-d94db449281a@gmail.com?part=3D2
