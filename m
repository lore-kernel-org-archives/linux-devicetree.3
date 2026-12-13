Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162201;
	b=iMEMxM3THPSgROTLuO3Tngv5jPf+Qc6JF9F/y3yv2jc8A5UNWDh/jYxHsru0nXva6WY9
	 VTacDrg5RLpmzco7lAn0LA2y6yKrVYNO+UZHGMyfPd8JD9MtCEN+mHIwB2xoJ+xBGlU8F
	 t3yzcTYHLAaOIT2zvhF8nZDivhGx4cO8s7cQim6Q/8SYkqplG9k8mslkNGLL6RQ1EtWdz
	 4xNNJHcygZqG2ao/V/WaITNir5vIOtDxaBpm0WBk/srnUeT5coP82B+Cmp/+TCABtsXUY
	 9IwwK0mlc/lmocQSUzlLhsGeiB2n+BgjS0RDG1FCrH8jtP7XJpoOzd5C0u0tCg4HWRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8uec6whS323KhDmVCP/RgQEwCRqu1RyXJnfPTkHMyRc=;
	b=q3F9Jbv8Cx2OKoEM3aqefvvwInxCq6/5jF3D7rYexZ5acw5FNx6I//oqTuSoZFKcP2w7
	 CTwmcznmUPkmv4dXg16X251NqDmTKSl7wkTJROdi+VN9UXnppriEpZ/Kz363W6JB4csmG
	 Gy+A9GIDy4qq2YVJ6uPhrRS9ri9z32ketpIQZgmNd0Tf2v+qwlnUw+DnAIJlSXW4tmUrB
	 yeMrGDfnrUDH6IVf9HR0nigthB+nnUtsiN2Kicf/5mbDE1O6YpEdPCAkZKiIN5UyKxpni
	 Cw1l7hrXTw5n7GJjN2ZzrlqZbTVvXJfvIUWCxLfsy/HBC2yuSUPpbARf1Z4Xj41ETxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONf0BHMs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7490606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONf0BHMs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0863C1F00936;
	Sun, 13 Dec 2026 11:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162201;
	bh=8uec6whS323KhDmVCP/RgQEwCRqu1RyXJnfPTkHMyRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ONf0BHMs5MQpNnC44zCI4djuSAFVcjhe/QmtcqPdci7hzYoyolOO+UnrSFYcwhUFy
	 9b7+Y7Vj9mcCiYKR2grikpsh4IYZ8d1SEvn/gGYUCcYD1pYeOXX27E0dni+DWeEBsI
	 8Wra2rsakV3kMp0r/aQw0T5OhXr3wRVttqeCN2+eMSss4BIVl1BW/Nf2xf1I1ePntj
	 kgnLggdAkyJYJKQtgOJbFdDr4CZYXQeI4JYW7DpglGwlAkjsElFEHQnMOLOdnVXp9X
	 FI/Ze2juRxpxl4BTccXdjlzrA3wCHTSqMHRa7DwJ/d5G0FqMyyPqr7c0C2EEOSdYnn
	 PuocNwDiW4adg==
Message-ID: <sashiko-outbox-266735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-12-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-12-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:43:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bcma: bcma_core_enable() does not hold both wrappers in reset
  simultaneously
- [Low] bcma: bcma_core_is_enabled() ignores the second master wrapper
  io_wrap2
--

commit 3f14677364b93b6f1a56d49dc36004fa8a6d63fb
Author: Wadim Mueller <wafgo01@gmail.com>

bcma: Reset the second master wrapper

This commit records and maps a core's second master wrapper on the BCM47622
embedded WLAN bus and updates bcma_core_enable() and bcma_core_disable() to
reset and enable both wrappers.

> diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
> index 37a5ffe673d5d..1cda615a5a21a 100644
> --- a/drivers/bcma/core.c
> +++ b/drivers/bcma/core.c

[ ... ]

> @@ -39,37 +55,55 @@ bool bcma_core_is_enabled(struct bcma_device *core)
>  }
>  EXPORT_SYMBOL_GPL(bcma_core_is_enabled);

[Severity: Low]
Should bcma_core_is_enabled() also check core->io_wrap2 when it is mapped?

Currently it only inspects the first wrapper via bcma_aread32().  If that
wrapper is clocked and out of reset while io_wrap2 is still in reset or
unclocked, bcma_core_is_enabled() returns true and callers gating
bcma_core_enable() on it (such as brcms_b_attach()) will skip enabling it.

[ ... ]

> -int bcma_core_enable(struct bcma_device *core, u32 flags)
> +static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
> +				  u32 flags)
>  {
> -	bcma_core_disable(core, flags);
> +	bcma_core_disable_wrap(core, second, flags);
> =20
> -	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flag=
s));
> -	bcma_aread32(core, BCMA_IOCTL);
> +	bcma_wrap_write32(core, second, BCMA_IOCTL,
> +			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
> +	bcma_wrap_read32(core, second, BCMA_IOCTL);
> =20
> -	bcma_awrite32(core, BCMA_RESET_CTL, 0);
> -	bcma_aread32(core, BCMA_RESET_CTL);
> +	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
> +	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
>  	udelay(1);
> =20
> -	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | flags));
> -	bcma_aread32(core, BCMA_IOCTL);
> +	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
> +	bcma_wrap_read32(core, second, BCMA_IOCTL);
>  	udelay(1);
> +}
> +
> +int bcma_core_enable(struct bcma_device *core, u32 flags)
> +{
> +	/* Like the vendor code: second wrapper first */
> +	if (core->io_wrap2)
> +		bcma_core_enable_wrap(core, true, flags);
> +	bcma_core_enable_wrap(core, false, flags);
> =20
>  	return 0;
>  }

[Severity: Medium]
Does bcma_core_enable() fail to hold both wrappers in reset at the same
time when re-enabling an already-active core?

Because bcma_core_disable_wrap() runs inside bcma_core_enable_wrap(),
calling bcma_core_enable() on a running core resets and immediately
re-enables the second wrapper while the first is still active, then resets
the first while the second is already running.

That does not match the commit message's sequence of putting both wrappers
into reset before taking them out again, and can leave the d11 core in an
improperly reset state.  Calling bcma_core_disable(core, flags) once at
the start of bcma_core_enable() before enabling each wrapper would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D11
