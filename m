Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375069;
	b=FDgzq13rtQmxTrtuzMxNVStTmUq8dDx8bElWRHNc4qAGVVpB1DRinVW55ADM+VD9mdOy
	 YqzAVfBWP6MmuxAJtxWK4CqnRsmnP5/bpXPddmeoHcsEAt4THrJiURRIaQQZ384b7b8Oy
	 pdKIBU69N/Y8sNXgSusIpTVqSlP7hCbjpZsLWj7Xfexj0tq8hBWuuoAaTusuFVerKHhY8
	 cjXvHP8VjmZkl1MK7wcf+RZNZI0WZeguoU6W9s02PHiaYWHacQDDBMQp6MCTqCVh+DD2E
	 dI4pWIpkcAkR0ciTvnuC9wIVW4TkSRli53+r46M23Qq8wg3dvRcAZPJ9zJQwhUM+Iag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e+VFQbuWi/C3IY5kOXGlAiJfDtmEnOdsu8S2nU3QK0A=;
	b=XS7QIz7tJmTKyHXmuFmqQXVR7T8Kd4a0xz8+vIRfhAhA6rbFdaMazr4xO9uv+riRnXVo
	 0+9aHDF3A4uN3s7QDh4/IY60w8B6WgcULzHyjyPDcHsXw8hAE/Bai5bz+3tWC7qJBFGuE
	 Ie404xAy/fLhmKAT1HsEgDQx++QY2Kl3fnW3uqXd8KliT6f0ThjT/snKP/TTlXmzLQ+VM
	 8Z62nhAltoPb6sn0HUrfQB/kvgocEj9JBZXAjEAOUF4cotJRDSdWzPYDhJAxaiud3d3zG
	 8uj7uqTnxU02Maa3v5m+cnfPXaLwZvDSIE6dDUSYP/jO7CgI5EAVGw2AjZFPTGJ6meQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq9oxMMn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B46606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq9oxMMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0271F00936;
	Tue, 15 Dec 2026 22:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375069;
	bh=e+VFQbuWi/C3IY5kOXGlAiJfDtmEnOdsu8S2nU3QK0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hq9oxMMnUx/iV80LW9xxHRzTZRYIF2wXkgnBEaiBJVlONJOdSghedd9STCKWFqhwk
	 xZmybfATGsMXQicUuSCWAF1eg8ZP4lv900m8W2Xrn21O4S5nekJtevSttZla2zEOdJ
	 Di4VSG8aW9qua4LQzCTNeAdU/G1vXgqcmKMRSCsUIC5bWr7d0YUGV1d4P12YPaFIar
	 w5rhYZOBT4I90QNPg0OzbXbjo6+GOYFQviQc7QtKqFyrHqS4qzWpia04v07KHsRETb
	 mZpAqlXqL2M5Ukh4myvO+lFskURnUegzQA/EW8z5SaJhkePgbnltpgvcB0OQ0+nfSv
	 VB8PZAnBcFHLQ==
Message-ID: <sashiko-outbox-271548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH wireless-next v2 08/10] bcma: Reset the second master
 wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215223908.177979-9-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
 <20261215223908.177979-9-wafgo01@gmail.com>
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
Date: Tue, 15 Dec 2026 22:51:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bcma: bcma_core_enable() does not hold both wrappers in reset
  simultaneously
--

commit 1fa190f2b74ff1c6ff09b2a8d15056c48480d12a
Author: Wadim Mueller <wafgo01@gmail.com>

bcma: Reset the second master wrapper

This commit records and maps the second master wrapper on BCM47622
embedded WLAN cores and updates bcma_core_is_enabled(),
bcma_core_disable(), and bcma_core_enable() to handle both wrappers.

> diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
> index 37a5ffe673d5d..a38a9fde140bc 100644
> --- a/drivers/bcma/core.c
> +++ b/drivers/bcma/core.c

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
Should bcma_core_enable() put both wrappers into reset before bringing
either one back out?

Because bcma_core_disable_wrap() runs inside bcma_core_enable_wrap(),
calling bcma_core_enable() on an already-enabled core (such as during a
warm d11 reset) resets and re-enables wrapper 2 while wrapper 1 is still
running, then resets wrapper 1 while wrapper 2 is already active.

The two wrappers are never held in reset together, which contradicts the
commit message and brcmf_chip_ai_resetcore(), and can leave the d11 core
in an improperly reset state.

Calling bcma_core_disable(core, flags) once at the start of
bcma_core_enable() and removing bcma_core_disable_wrap() from
bcma_core_enable_wrap() would keep both wrappers in reset before taking
the second and then the first back out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215223908.1779=
79-1-wafgo01@gmail.com?part=3D8
