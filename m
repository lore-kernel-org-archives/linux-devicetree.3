Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959786;
	b=EJ93a5meHpqYTh/A2miYHR36SMucmVVfccpBsz+qJ1WN4OSIXwtSyCYNqecy7FDrPJ8A
	 2n5DDH+a+ym7WYqaqZQ1Qs9Jpjm95cTmAsVJAdiI0Kg/UTwc9NLkLwID5Bw+wfGVBNheQ
	 +MLNGmd35JxfWwknISXzvYKl7qblQJgNa7kcI6GeL5j/zp8ioAH5F65qp7WJl54XS6lU4
	 7lOxEDDW9rKIcOby3JNZFgriKSVpoul5iZX9QmKR9NXgVMkGaIGWBFZ3bttxRCMxFtSv7
	 l65hK8AMqI6G/4rJxR8Y0nwv9mFk1CH009wG+h/7Le1+wicgx7jFn2ugTDqqM5bFcvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nF7t7JoBoqJMpE3fLwXoVVFyi1gfMICIRAbN8op9HbY=;
	b=XdSmIl7s5sXbM+V2udQ7K4m3R6cLMtfr/HmeSRB5v1ltYDjMxF393YROiV6VFJiqUuNz
	 Z1XeKuM8UaK7sfFzkylg+c1QT7tUKw2jBdKdBjEC8oVOuvKDa9EoWK/MUZwshR8T5AavV
	 ZyJMHWBWhqGw0M82GjK8MtWAE55KfByDiR1z3EJ9IbGHqy18seMiJ9R7JcH7eFdEJc6p5
	 jl5pLVdxIy3bgLCrv/rLqsgfL8V1VHk9rbPKDPdeO8QsYwRQpcbV+Me9HKLwAhLtQ1UUE
	 /zF6hNVQHn76sTVzTejW8gYwBSpJMQZijx1GSLt8+L/vRhUxmFQfrpNva8pVbWK5nxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9KJjyme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5872606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9KJjyme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F031F0092B;
	Fri, 11 Dec 2026 03:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959786;
	bh=nF7t7JoBoqJMpE3fLwXoVVFyi1gfMICIRAbN8op9HbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F9KJjymey186Hr5jmIkjnjYGt4GF0xZMyRwa42ne5oyq6asZ66sfPZlzJLaV7eyZ/
	 kOsc2Xpm3NjrUNMMvXxzwJBFu1tKRoCRvH/5USVHKQi7E9YLeRbRe20koAK3NqyoQ6
	 buhtg/PlW9CbNqrXEJc/qBwXYcaGzX/7rrIve7cbjLLy94d5iHSgbEq2tcdY6PjVfe
	 kkTs5kCZ4S4urdkcebKJn01eq5+XB84xz5PgOcNH6ngqtIyUhALMfOOaer05lCdlMT
	 h/DZxZtnU9PQAQbvSHYi3WDXiKq8abguBVDiBHux0ypVJvunRq/Dj9ls0HP8gz2Pwz
	 /r5WFWuyptDaw==
Message-ID: <sashiko-outbox-262515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Chen" <ryan_chen@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
 <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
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
Date: Fri, 11 Dec 2026 03:29:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] edac: aspeed: read ECC fail address before status in
  ast2700_irq_handler()
--

commit 823a18d9ec3c2eee69a207e5f7ea8d0af6995bce
Author: Ryan Chen <ryan_chen@aspeedtech.com>

EDAC/aspeed: Add AST2700 support

This commit adds EDAC support for the Aspeed AST2700 memory controller,
including its register definitions, interrupt handler, interrupt mask
configuration, and device tree match entry.

> diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
> index 94aa0f9ffff94..5642f3ebcea1a 100644
> --- a/drivers/edac/aspeed_edac.c
> +++ b/drivers/edac/aspeed_edac.c

[ ... ]

> @@ -214,6 +231,53 @@ static void ast2400_set_irq(struct driver_priv *priv=
, bool enable)
>  			enable ? ASPEED_MCR_INTR_CTRL_ENABLE : 0);
>  }
> =20
> +static irqreturn_t ast2700_irq_handler(int irq, void *arg)
> +{
> +	struct mem_ctl_info *mci =3D arg;
> +	struct driver_priv *priv =3D mci->pvt_info;
> +	u32 int_sts, ecc_sts, fail_addr, clr;
> +	u8 rec_cnt, un_rec_cnt;
> +	phys_addr_t addr;
> +
> +	int_sts =3D readl(priv->regs + AST2700_INT_STS);
> +	if (!(int_sts & AST2700_INT_ECC))
> +		return IRQ_NONE;
> +
> +	ecc_sts =3D readl(priv->regs + AST2700_ECC_STS);
> +	fail_addr =3D readl(priv->regs + AST2700_ECC_FAIL_ADDR);

[Severity: Low]
Should AST2700_ECC_FAIL_ADDR be read before AST2700_ECC_STS here?

With single_addr_reg set, count_errors() suppresses the shared address
only when rec_cnt + un_rec_cnt > 1.  If AST2700_ECC_FAIL_ADDR updates on
subsequent errors, a second error arriving between these two reads can
replace fail_addr while ecc_sts still reports a single error.

That would report the second error's address under the first error's
event instead of suppressing it.  Reading AST2700_ECC_FAIL_ADDR before
AST2700_ECC_STS avoids this window, as any second error between the
reads is reflected in AST2700_ECC_STS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-edac-v9-0-=
c8fa9101bb42@aspeedtech.com?part=3D9
