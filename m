Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972201;
	b=ALdnyGuvf9bCHuIrPtXncmw24qKvEJxbcVAVoOSJDFCDp06RAq4T1Hr0eJNYWY4M7r4w
	 dOSTv/Ni+1uNiulGEe3DT30LcIvnbcrHpnsbv/kjjIqOJpCA2Fpwx5mepYm3IuLBPSKh9
	 TOtF4b1U73TmKxN82Fe9/VhJtYTsDQkgZVCgx/P057JjYl1iU0GrMkNY2onFqkMG/oUzb
	 mdNcNzBeYxdL7sIgznpwxZ4mzNT54Gulice8bL7Gf3RH45KZWLlYnFIVY+zTuTEMsHvZh
	 Evxof59BI0jBPhpompVDs6BZzIBJ4ERSmHhFXjuodouEiaxxUcP9KHo1d3MlPvS8OXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6JsbaTm0e/3vEgzwobhTf9SJbMV/JcDI/TnKXMhZIHM=;
	b=ty/J+a282dzg3TSEmglH7IT5JXQgjKQNLDHdAwURbM8YoeGStTLITd+1DmomoszK5kjC
	 j/wIv0Unoo8BC6N1dJ0tG4CNRCymvzeQapY/PqJQ/VDLQ1qBlshAUjf+S2DPOm55iGUQT
	 N0CfbNKoy6LuNxMPHde7Gu7gIrCIQFKSw4SjPdGdy9IObLAY+zoVIU1r8OUg2TWyB5POc
	 z2Jh2koRyWmutmUi0PDrCR38N0Ua0S14pDU+YACWgPuTynGVh3rVS3+DjmbBKi++tFdQg
	 oW7UDNXot05KlBddvM4OVXmmDt2e1LQnEqAiY3kv3kMq3Ge1CStsZZyY/oy86H4K0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCtY+3LF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6900606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCtY+3LF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9361F000DA;
	Tue, 22 Dec 2026 20:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972201;
	bh=6JsbaTm0e/3vEgzwobhTf9SJbMV/JcDI/TnKXMhZIHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCtY+3LF6k9juCYr3RNJTRVK5TN7WF3pqulMeaRElFG5X1+m1qSV6KXPDKlYsjb5/
	 v6OU4caIsUO9dXBhlPVSWBbd8J6MSBJFz8z0bjqL96y13k6pShAdB8+aMl3yChfu9i
	 g+rVDZk9GxDFpPlzHJGUV8d+pkdzViYMPQgWIVRuHtfpN1azFylBR/enVvbTiHQ0F+
	 z2HKr1+wegQxVT86yBJDdevnfRazL2Twe+jMUPpny/pgcQMq1hpH32g1+gV53290e8
	 TpPo0MH0dRuhzNBxUvEmLvVdosg8RbHsMhyn5gM3hSXSyggYaWliU7NepF/TzshnKp
	 xzAHQ1rfl3ICg==
Message-ID: <sashiko-outbox-284956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/19] spi: parse spi-max-post-config-frequency-hz
 into post_config_max_speed_hz
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, grmoore@opensource.altera.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261222203126.648930-4-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-4-s-k6@ti.com>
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
Date: Tue, 22 Dec 2026 20:43:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: __spi_setup() accepts post-config speed when max_speed_hz
  is zero
--

commit ee66dcbd578838b496b0022ccef978c83af73599
Author: Santhosh Kumar K <s-k6@ti.com>

spi: parse spi-max-post-config-frequency-hz into post_config_max_speed_hz

This commit adds post_config_max_speed_hz to struct spi_device, parses it
from the spi-max-post-config-frequency-hz property in __spi_add_device(),
and caps and validates it during initial __spi_setup().

> diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
> index 198cd81715239..17704bf7a8ecc 100644
> --- a/drivers/spi/spi.c
> +++ b/drivers/spi/spi.c

[ ... ]

> @@ -4432,6 +4434,20 @@ static int __spi_setup(struct spi_device *spi, boo=
l initial_setup)
>  	     spi->max_speed_hz > spi->controller->max_speed_hz))
>  		spi->max_speed_hz =3D spi->controller->max_speed_hz;
> =20
> +	if (initial_setup && spi->post_config_max_speed_hz) {
> +		spi->post_config_max_speed_hz =3D
> +			min_not_zero(spi->post_config_max_speed_hz,
> +				     spi->controller->max_speed_hz);
> +
> +		/* A post-config rate is only meaningful above the base rate */
> +		if (spi->post_config_max_speed_hz <=3D spi->max_speed_hz) {
> +			dev_warn(&spi->dev,
> +				 "setup: post-config speed %u Hz not above max speed %u Hz, ignoring=
\n",
> +				 spi->post_config_max_speed_hz, spi->max_speed_hz);
> +			spi->post_config_max_speed_hz =3D 0;
> +		}
> +	}
> +
>  	mutex_lock(&spi->controller->io_mutex);
> =20
>  	if (spi->controller->setup) {

[Severity: Low]
Can this leave spi->post_config_max_speed_hz set when no base
spi->max_speed_hz is configured?

When spi-max-frequency is absent (leaving spi->max_speed_hz =3D=3D 0) on a
controller that leaves controller->max_speed_hz =3D=3D 0, min_not_zero()
preserves spi->post_config_max_speed_hz and the <=3D 0 check does not fire.

Also, because this runs before spi->controller->setup(), controllers that
set spi->max_speed_hz inside ->setup() (such as mtk_nor_setup()) can raise
spi->max_speed_hz at or above spi->post_config_max_speed_hz, leaving it
non-zero despite not exceeding max_speed_hz.

Checking !spi->max_speed_hz here, or validating after
spi->controller->setup(), would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222203126.6489=
30-1-s-k6@ti.com?part=3D3
