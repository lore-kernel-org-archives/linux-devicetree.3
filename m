Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798691900;
	b=t/SjKKTXZFDVAvbWz6VA16zlrE9ka2o3+Khla+tjd5ptNTvhB1AxbNZP+iPywltjVTQx
	 ktAr6ZIkQAYi+zNbGnl8Zq3+Fadp7en+YDwXdlCH043e5f3U9y+NbGW74rmPfzDki7Iey
	 MgcQ8R4UR+dJAjI8eLOccL1d2qt88stwUUtY5AKozj31LV5cKDPF4Sk7jSh8NaShncxfX
	 w85e4GGRsNGfzTMj/LrUnz9mxyoaqMCUV72EX3xAA9GrBV8RVVCnh07AkJi/KUyPROPbC
	 BqU9z9ZcuE3fGBwIiaYkCCVIbh+W/jIciqEICsEC+SjoaZ7o6/WoNP4iJ99Uimv74gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=azMlMWmJ+Sio+b3aIahVazMIQGZMuX3Y6WzsWRGC0Kw=;
	b=EvAwh/y6Moi1ML16D054udbJLsJjPaXriQmqJ+wUy2o6OMr1nYftY52nPaodUOk7D0C8
	 FxU2/Thl2m3s/sxMwjgLzfyssNThDQMZ1mE+VJ1r9SjHtZK0u1cZUozZQBnXkjdnxuaJL
	 miJsRwjMwIyJXjYBfZPyB4aE6AkPcyNqMLF83IeM+fcIVcW2PnVDgiueaBk8R5iKYdmy/
	 cvJqAOG1Ro0iBMIcAATuVfFf0Nf154glX+Byp83MA903i2UsqQvANYBNTRzOfHWAJZKTD
	 1tuKIJevabO+j5G98f+MtRIMDP0a/9rWFTw+PtT9vz7gV4MjNWQpPwLmKPuxa79HRiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyLtXQvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BFB606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyLtXQvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F276B1F000DA;
	Thu, 31 Dec 2026 04:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798691899;
	bh=azMlMWmJ+Sio+b3aIahVazMIQGZMuX3Y6WzsWRGC0Kw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SyLtXQvJiLG3Cdbd5ztuq5jZj1lWxKJIe4/ZTSHlxqKPKxOK9ZtueNRVG1Sj+b93D
	 cphMFzhINtUK6b3wfc6+L6MtY7iEgZ9mlAt/4eVetfjsBahKy2GMLLNYpBG2g4CBWh
	 XUR9VxfbYLY0h1VHIaMY9Pic6Sga9FwuR06yx8ztG6mO+qPLdMFWcO4WPDOKs2zlaV
	 OIhHOPguYux06CMrHyw/PMfJkH/sHuUd4iFC6onIw/p5LVNKcmxJYDeWpXMzooUY5p
	 yn3Ixy7itMji+2Qlf93uKhVLvyr1wgfaXb7o/QOILgo9/gTw70/De4+oIA+cX3n3Qz
	 e+pJSCYiD7e+g==
Message-ID: <sashiko-outbox-293582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 03/19] spi: parse spi-max-post-config-frequency-hz
 into post_config_max_speed_hz
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261231042344.2052320-4-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
 <20261231042344.2052320-4-s-k6@ti.com>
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
Date: Thu, 31 Dec 2026 04:38:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: __spi_setup() clamps post_config_max_speed_hz before
  warning check
--

commit bb9c1fd7ae373fd915d3e6c42f5091447634c4b8
Author: Santhosh Kumar K <s-k6@ti.com>

spi: parse spi-max-post-config-frequency-hz into post_config_max_speed_hz

This commit adds post_config_max_speed_hz to struct spi_device, reads it fr=
om
the spi-max-post-config-frequency-hz property in __spi_add_device(), and ca=
ps
and validates it during initial setup in __spi_setup().

> diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
> index 198cd81715239..179b51c80f83f 100644
> --- a/drivers/spi/spi.c
> +++ b/drivers/spi/spi.c

[ ... ]

> @@ -4444,6 +4446,21 @@ static int __spi_setup(struct spi_device *spi, boo=
l initial_setup)
>  		}
>  	}
> =20
> +	if (initial_setup && spi->post_config_max_speed_hz) {
> +		spi->post_config_max_speed_hz =3D
> +			min_not_zero(spi->post_config_max_speed_hz,
> +				     spi->controller->max_speed_hz);
> +
> +		/* A post-config rate is only meaningful above the base rate */
> +		if (!spi->max_speed_hz ||
> +		    spi->post_config_max_speed_hz <=3D spi->max_speed_hz) {
> +			dev_warn(&spi->dev,
> +				 "setup: post-config speed %u Hz ignored, max speed %u Hz is unset o=
r not below it\n",
> +				 spi->post_config_max_speed_hz, spi->max_speed_hz);
> +			spi->post_config_max_speed_hz =3D 0;
> +		}
> +	}

[Severity: Low]
Can clamping spi->post_config_max_speed_hz before the <=3D spi->max_speed_hz
check emit a misleading dev_warn() on valid firmware configurations?

Earlier in __spi_setup(), spi->max_speed_hz is silently clamped to
spi->controller->max_speed_hz.  On a 50 MHz controller with a valid DT
setting spi-max-frequency to 50 MHz and spi-max-post-config-frequency-hz
to 166 MHz, min_not_zero() overwrites post_config_max_speed_hz with 50 MHz.

The <=3D spi->max_speed_hz check then fires dev_warn() reporting the clamped
50 MHz value as if the firmware rates were misordered.  Checking the
unclamped value before warning would still zero post_config_max_speed_hz
when capped by the controller, without a spurious warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231042344.2052=
320-1-s-k6@ti.com?part=3D3
