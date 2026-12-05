Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443083;
	b=R3mDLa3eOggPZeQqGF77U9qdfnICF838xmx7bFWj5KX0gHhrWUyBu2p/TZTgpGgYlGl6
	 W52ezLjIS69QH74U60yh7Vl1L0zp9CE88iWBV1akNjYt4VLGEL3s00sSW5SJnPwXVXrXs
	 iI+DiXH4N3zMiJEVlBOpqgS+CMd6Es3QLRXyHif0N5bIWpkZQEnQH4Y+i/d7mS5HXHja2
	 jfauQUJMqmosNVOt8+P17OZQZDaa+pxqDLVdi/ddfidy6S1vlxOynCG/7lJURnBeaHwYo
	 5BR5g9zGDnbZHR0RygQeROcYPGOLA9Pl7t1mWJRgko9RJrhaGF6HHVnywSc4DkykqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=45wZLv4HjN43yriw++G6+q5H3NZuKIcye3Ynx4Ar4As=;
	b=SIL45MgRug5rHXVj0/a4RtIiySrHTay2qtJLwZhFwqHN1HEK5t8zpcCCw0L+pD1TKtsO
	 zJBQJQjm5qfBxm36d1ey+k4FuVXB0q3OTizOtZUzeblL868vnPpzOgmnznVyqLZNmMi0S
	 ZjOPTzi2m6J/Qwp5LnC2CLHQmGgEBMH3lpWqvK5fLjtN0blWLVK2PoD6JQ0EQMCqeSbN4
	 FBAsykFkdBpPabKyBJg8oBERF1eavVMt6RT991rNF85xbGji1/+6OCcIR42rJ6KQhB3QH
	 p6JgoVyrsA8V3ofX/bRZAFru/wAf0JtviTYpbn9xT63eRejvM/WC5zf6h9qIkRe9rLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzkO1Wig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABE1606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 03:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzkO1Wig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7721F0092B;
	Sat,  5 Dec 2026 03:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443083;
	bh=45wZLv4HjN43yriw++G6+q5H3NZuKIcye3Ynx4Ar4As=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RzkO1Wig917Asqy6dxi5kg1+FlfH7Dir+47whUr4i4+2q0JDWw3bzltKvuRP/SEPx
	 dNk28gMTUzDHja44QTK8cmXV9kbw82gI61YQBdnT5JzvrvAWrChplNPAO+sfaIHrJz
	 sCFIe1QNwOpHuO8L4eyOL/U/2spO4KlMssI9trITqqicENmIPxXUruAMcga/xZNzDb
	 dczZVnsz0kgq+2adp4oFv3DiwlMAOcCTAHNqTIHFAQrsp76pBmkQtP/m1g9+oDQDza
	 +GmfE20DNAXRM2rZdk11VNFRB5WPFiXyUGfaBcBwdSAJkWPHuSAJ0PTdDj/WVhyEdO
	 rA64UShEblHNQ==
Message-ID: <sashiko-outbox-251027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 2/3] net: mdio: Add Cortina CS7542 bus
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-b4-cs7542-mdio-v5-2-c9b9b51bf58d@gmail.com>
References: <20261204-b4-cs7542-mdio-v5-0-c9b9b51bf58d@gmail.com>
 <20261204-b4-cs7542-mdio-v5-2-c9b9b51bf58d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:58:02 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: mdio: cs75xx_mdio_wait() uses 1 us sleep in
  readl_poll_timeout()
--

commit 4c7efb2b12f84962992af0098d7dfb6dd1589019
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: mdio: Add Cortina CS7542 bus controller

This commit adds a Clause 22 MDIO bus controller driver for the Cortina
Systems CS7542 using sleepable register polling and managed device resource=
s.

> diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75x=
x.c
> new file mode 100644
> index 0000000000000..0405723eb7932
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-cs75xx.c
> @@ -0,0 +1,126 @@

[ ... ]

> +static int cs75xx_mdio_wait(struct cs75xx_mdio *priv)
> +{
> +	u32 val;
> +	int ret;
> +
> +	ret =3D readl_poll_timeout(priv->base + PER_MDIO_CTRL, val,
> +				 val & MDIO_CTRL_DONE, 1, CS75XX_MDIO_TIMEOUT_US);
> +	if (!ret)
> +		writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	return ret;
> +}

[Severity: Medium]
Should cs75xx_mdio_wait() use a larger sleep interval than 1 us in
readl_poll_timeout()?

poll_timeout_us() calls usleep_range((__sleep_us >> 2) + 1, __sleep_us), so
passing 1 results in usleep_range(1, 1) with zero slack.  That disables
hrtimer coalescing and arms an exact 1 us hrtimer on every iteration, where
timer and scheduling overhead exceed the delay.

A 64-bit Clause 22 transfer takes at least 25.6 us at 2.5 MHz MDC, so every
MDIO transaction loops through dozens of 1 us hrtimer wakeups (and up to
10,000 on timeout).  Using a sleep interval of at least 10 us (for example,
10 to 50 us) avoids hrtimer thrashing and allows timer coalescing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-cs7542-=
mdio-v5-0-c9b9b51bf58d@gmail.com?part=3D2
