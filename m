Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162224;
	b=BIg3wunodH22lk+ZiOVjMgrmjEpwXB795vKo0WzMp96ZKFvS1hVz5vdPSbVETQBKogv8
	 rdgobiRCxZHDumZNz/Fldab39mv0TvcyxkIpela9sjjQaTQelWOyDgvrWPE3ojX0eKWod
	 CW2m12BlyNRKa3cSHxpwmL3H2L7Y6F7XTUeOtp9sESaF0oA5PtnIwxBnXKEbV42WBCJpi
	 Rbb4PiPfZU9q+083vh575GGMu9WgHKzBZACUntU7hn9P6xc0AIzINNJFHHj+IBG3KwUwr
	 //9J5l5u0W4D3NicPrfq0KxoFbF6wOThPvjxwlYt07mu6DzRpDVWWd1wodYU52z498w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JaYnmPtYHymicFkoc5RQQWIFRf4C6WMNmas4hlqrALg=;
	b=GlgtEb6FECx4h/l4EVq7nmyVUuDz68f8acz7qYsZ1CQIq5iu324EH/NlnMutrcWReSC5
	 tPGu4jjQjeixYFUo8rMkU+P/2KMQbFmdcHS3rFGjiKv4maPi3hmGcJV3ujIF5RAt1wGz0
	 boJxsn7KWjH7HSajI0UOAhi5QIj1FNdF4XjE0YnK5ebiSgI6YvXrngEMFB44XI+V8vjzg
	 +mRNjwENhnwz2VUdJHJ9U64NNjsnsu1zf6ikbGis40P+xZVEZA0cJlqpw7ef8z3l1IKSV
	 KTOnMw1pLyT6uVxw02J5uZ1qNSqg7FG+WDgpp5dfDdj9cu4HpOPP8tthDw4TXs1I21w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INePQwGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AC3606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INePQwGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C1B01F00936;
	Sun, 13 Dec 2026 11:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162224;
	bh=JaYnmPtYHymicFkoc5RQQWIFRf4C6WMNmas4hlqrALg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INePQwGyXMlbLY+UotHZbnyhES7uuQCLB9G2njFG0lS1ri5vyYT/hDhvEIILUR5OB
	 WUpELQTtozQmszcmEMJAldM3FcempXXK1/ZvBH3C4tTLXTApKwP4+X0uus4Yl3pEXk
	 DkUYwhcg7tkT4qVMEJO3VteJqJh930pBbQFJiYcLGMRYeKAw5F4cIkuVWAcKnqOTVS
	 qn/rhBHfRlZBaPTuNEdn8iBL+MPuNc8UAOslJAUnaSKqxmEgNyZgaF4JOdx0kdvQjh
	 7GDSBda+KHGuEKf87sj9ZrVdSft+BT01CN5BVhOCv8sv5xEG+V3lprqNManoLttAWV
	 Rco5de8wyKLQQ==
Message-ID: <sashiko-outbox-266738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 03/25] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN
 domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-4-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-4-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:43:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: bcm: unchecked pm_genpd_init() can crash in
  bcm_pmb_probe()
- [Medium] pmdomain: bcm: zero delay_us in bcm_pmb_pmc3_op() causes long
  IRQ-off poll
--

commit 06aabfd5b604e0a4c70626e7de88b47daaaa1413
Author: Wadim Mueller <wafgo01@gmail.com>

pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains

This commit adds a PMC3 keyhole backend to the Broadcom PMB driver and
registers always-on WLAN0 and WLAN1 power domains for BCM47622.

> diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pm=
b.c
> index 7d6b73e7514b4..0ac8170baaa47 100644
> --- a/drivers/pmdomain/bcm/bcm-pmb.c
> +++ b/drivers/pmdomain/bcm/bcm-pmb.c

[ ... ]

> @@ -255,6 +278,108 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pm=
b, int bus, u8 device)
>  	return err;
>  }
> =20
> +static int bcm_pmb_pmc3_op(struct bcm_pmb *pmb, int bus, u8 device,
> +			   int offset, bool write, u32 *val)
> +{
> +	u32 nregs, addr, ctrl, tmp;
> +	int err;
> +
> +	err =3D readl_poll_timeout_atomic(pmb->base + PMC3_KH_MUTEX, tmp,
> +					tmp & BIT(0), 0, 1000);
> +	if (err)
> +		return err;
> +
> +	nregs =3D FIELD_GET(PMC3_CONFIG_NREGS, readl(pmb->base + PMC3_CONFIG));
> +	addr =3D device * nregs + offset / 4;
> +
> +	if (write)
> +		writel(*val, pmb->base + PMC3_KH_WR_DATA);
> +
> +	ctrl =3D PMC3_KH_CTRL_START | FIELD_PREP(PMC3_KH_CTRL_BUS, bus) |
> +	       FIELD_PREP(PMC3_KH_CTRL_ADDR, addr);
> +	if (write)
> +		ctrl |=3D PMC3_KH_CTRL_WRITE;
> +	writel(ctrl, pmb->base + PMC3_KH_CTRL);
> +
> +	err =3D readl_poll_timeout_atomic(pmb->base + PMC3_KH_CTRL, ctrl,
> +					!(ctrl & PMC3_KH_CTRL_BUSY), 0, 1000);

[Severity: Medium]
Can passing delay_us =3D 0 to readl_poll_timeout_atomic() turn a 1 ms timeo=
ut
into a long IRQ-off stall?

bcm_pmb_bpcm_read() and bcm_pmb_bpcm_write() call bcm_pmb_pmc3_op() under
spin_lock_irqsave().  readl_poll_timeout_atomic() does not track wall-clock
time: with delay_us =3D 0 it skips udelay() and decrements its nanosecond
budget by 1 per loop, doing 1,000,001 MMIO reads per poll before timing out.

If PMC3_KH_MUTEX is contended or a keyhole operation stalls, this keeps IRQs
disabled for tens to hundreds of milliseconds while hammering the shared
hardware mutex register.  Passing a non-zero delay_us such as 1 bounds the
poll to roughly 1 ms.

[ ... ]

> @@ -344,17 +476,35 @@ static int bcm_pmb_probe(struct platform_device *pd=
ev)
>  		pd->genpd.power_on =3D bcm_pmb_power_on;
>  		pd->genpd.power_off =3D bcm_pmb_power_off;
> =20
> -		pm_genpd_init(&pd->genpd, NULL, true);
> +		if (e->always_on) {
> +			err =3D bcm_pmb_power_on(&pd->genpd);
> +			if (err) {
> +				dev_err(dev, "failed to power on %s: %d\n",
> +					e->name, err);
> +				goto err_remove;
> +			}
> +			pd->genpd.flags |=3D GENPD_FLAG_ALWAYS_ON;
> +			pm_genpd_init(&pd->genpd, NULL, false);
> +		} else {
> +			pm_genpd_init(&pd->genpd, NULL, true);
> +		}
>  		pmb->genpd_onecell_data.domains[e->id] =3D &pd->genpd;
>  	}
> =20
>  	err =3D of_genpd_add_provider_onecell(dev->of_node, &pmb->genpd_onecell=
_data);
>  	if (err) {
>  		dev_err(dev, "failed to add genpd provider: %d\n", err);
> -		return err;
> +		goto err_remove;
>  	}
> =20
>  	return 0;
> +
> +err_remove:
> +	for (e =3D pmb->data->domains; e->name; e++)
> +		if (pmb->genpd_onecell_data.domains[e->id])
> +			pm_genpd_remove(pmb->genpd_onecell_data.domains[e->id]);
> +
> +	return err;
>  }

[Severity: Medium]
Does ignoring the return value of pm_genpd_init() cause a NULL pointer
dereference in err_remove?

If genpd_alloc_data() fails inside pm_genpd_init(), it returns before adding
genpd->gpd_list_node to gpd_list, leaving the list node zeroed.  Because
domains[e->id] is still set, of_genpd_add_provider_onecell() fails the
genpd_present() check and jumps to err_remove.

err_remove then calls pm_genpd_remove() on that domain, where genpd_remove()
runs list_del(&genpd->gpd_list_node) on NULL pointers.  Checking the return
value of pm_genpd_init() and jumping to err_remove before assigning
domains[e->id] avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D3
