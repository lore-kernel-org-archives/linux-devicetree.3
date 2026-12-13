Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162194;
	b=Ti8p0kVBZ0+aNwcYd6diXHKi2HxNXmffQc3C+wwuoSkcEOI5Nf5VisgNYn1FgQeCm99t
	 RRunwh9x0h/ChXjAS0sSE0IaV7MwVqvuqffTsgmm//+RJMm/EeuMW96NMhWIaO7osZVBD
	 0T4EipiQLwPSMiK3R5dKm3fz9EMpzTAZjUR7udm5th5e+WMUA5qXYPjm91/f0xwTYKki7
	 Ki876TpxNNU7aPTcKkmrX72mZyZ7rKK4+BhJipQQkDKYVIO2zhdAyPagowRsCF4P1A/fA
	 xAYccqJ7ssx5fHkGrkLoAgx5zzIQNJRPHWqdBNz6iY2fTDOF540frbbbmmzT4kM42wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=76h/yVgxcYTASYqsXjukLgzBg1u/rCUn/BOWh4HJbos=;
	b=aRk4ffExKGH+HJF7oL/GLOuK7UZqeI3yWrofWLCiA7HyInDeA4nREKQ+ydgN6Wt47lWd
	 /hyI8CIbJ/m8SXaTOLRdXs3+FQ+xWI+tu82Ln+sh2Qub76763hgL3VwBZgEJudTAv35bS
	 KX7rXrc/gs2yuPmrgi1KU1wkymf5Ya9oBIi/okLzuCWqZU09LwOGiHRU8PKkGD64g+x8D
	 Y7M8XV6koQ1TwosVmC7T2/COe/J9p1VVBLn/o7Ce4rAEUXy2f5WLWBYGJfBQ/5J8I5SAW
	 ZmCX64uY+0xszc2XsHqe2vMQhA3SscGwANEy4Wcvd2A017UAV+AcSWyKtaQcddZIDGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1kxUJM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD14C606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1kxUJM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605B71F00936;
	Sun, 13 Dec 2026 11:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162194;
	bh=76h/yVgxcYTASYqsXjukLgzBg1u/rCUn/BOWh4HJbos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f1kxUJM9nrJvLprEuWdnuxBdiZEI9EFrwN+suLj5AmVvyJjeT6n65+spZaUis5jB4
	 ppyknobDXOM7pm1eF5BVuXcBzeV8M3zToje+n3LaMlD4vGAB7u1Op/aFYkhlo8xc2U
	 1kgff0Vr5Ys8XbSyNXAxiDlctQa/J3CJApzQhQjt3AKh2eC1m+H/GHcTK0J4Xg74fP
	 2IicvXUntKis9m1W5OOx293FK+kZzOzebfZAx+D64+iMA/w1eg4W6TA5NbZrYAWMXZ
	 SaPBC3Srps1ygApgZmb+3JwGqdqtTSmH5ESnXA2ZDrH89n4xJcal/Mbd7wzBU9yJLh
	 ctaNu6i2qT2qA==
Message-ID: <sashiko-outbox-266734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at
 address 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-10-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-10-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:43:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bcma: spurious bridge probe on advanced eromptr in
  bcma_get_next_core()
--

commit 358e93b897da9851d8b0d1a459a1891c011a34cc
Author: Wadim Mueller <wafgo01@gmail.com>

bcma: scan: Skip cores with slave port at address 0

This commit updates bcma_get_next_core() to skip components whose first
slave address descriptor is at address 0 instead of aborting the bus scan
with -EILSEQ.

> diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
> index f764e7d1c5739..7c4dbac4206d2 100644
> --- a/drivers/bcma/scan.c
> +++ b/drivers/bcma/scan.c
> @@ -393,10 +393,20 @@ static int bcma_get_next_core(struct bcma_bus *bus,=
 u32 __iomem **eromptr,
>  	 */
>  	tmp =3D bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
>  	if (tmp =3D=3D 0 || IS_ERR_VALUE_U32(tmp)) {
> +		bool zero =3D tmp =3D=3D 0;
> +
>  		/* Try again to see if it is a bridge */
>  		tmp =3D bcma_erom_get_addr_desc(bus, eromptr,
>  					      SCAN_ADDR_TYPE_BRIDGE, 0);
>  		if (tmp =3D=3D 0 || IS_ERR_VALUE_U32(tmp)) {
> +			/*
> +			 * A slave port at address 0 is not a register
> +			 * block (e.g. the BCM47622 UBUS bridge), skip it.
> +			 */
> +			if (zero) {
> +				bcma_erom_skip_component(bus, eromptr);
> +				return -ENXIO;
> +			}
>  			return -EILSEQ;
>  		} else {
>  			bcma_info(bus, "Bridge found\n");

[Severity: Low]
Can the bridge lookup probe the wrong EROM entry when tmp is 0?

bcma_erom_get_addr_desc() only rewinds *eromptr on error, so returning 0
consumes the slave descriptor and advances *eromptr to the next entry.

If a non-zero SCAN_ADDR_TYPE_BRIDGE port 0 descriptor follows, execution
enters the else branch and returns -ENXIO without calling
bcma_erom_skip_component().  Unconsumed wrapper descriptors then cause the
next bcma_bus_scan() iteration to fail with -EILSEQ.

Handling tmp =3D=3D 0 directly after the slave lookup with
bcma_erom_skip_component() and returning -ENXIO avoids the spurious bridge
probe and removes the zero flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D9
