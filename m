Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626779;
	b=w44f+cYdpryaCtoKBfMY4lbhfYSkSqZrwqsyoApq8YGQzGaGx9dJJW/0RPJ9/OLr7v4c
	 yxUIxQRrKoEnklWzlHPVIwUDgqjCT0iqP9QjhplhXqAZYNZqIqga+S7keAmQfLXdzu7HE
	 wfjlbF5X5mld94ZsIZfxwWACge4rDF5pOA8AEfKpAwypb12UU6MkuT6LeHH3jqaJ+HW0s
	 Q50kxydunUOVXkKEBHfCD6meS8wc+vBWNO6aN61OyyAFAYtBq8JzsQYJ1ac3jCWeQOH8x
	 msKNYgXQ8IRZ9ULBxst6s8x7vPDy+fOYt4qKnp0jFeZqo5GPSmzG0MPSnxH/V6q9nIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gtkFYfQ9ocR4ElPWRBnKJg0RtwPJwrHXNRA0alDRea8=;
	b=u68DanF64jG5WWGWP/iSb2Dxijo9uMZ5HheeyNKH6yigMjuRNCeCw2iNApTCeop/SpdA
	 wuvIf2rmsd9GFxdzwlvXnLfRwwnpKhhspgSt5rwX+mBo3+nIw5x6MYpoArybSqBKTgP6n
	 09756xw+4lPSgk+fye4aXnlBlMVrb7Yktyi5alfDcyA5iLVQdWkN7rJg8z9iqjZ3fSVX6
	 6xVviHV0yeA0UH3GoqoQh5WSe7k0AgwbMi7fdenJM8nfNV124nm63WnUQR6iWNWxS10Xr
	 Yx0YHUfjKfJPglkQH1TcO8GQJv9zQ1LxIj8cV+BojzALXDUZXqyS5YLVvhcftMoadxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8de3t6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2613B606A31F;
	Wed, 30 Dec 2026 10:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8de3t6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2FC1F000D9;
	Wed, 30 Dec 2026 10:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626778;
	bh=gtkFYfQ9ocR4ElPWRBnKJg0RtwPJwrHXNRA0alDRea8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b8de3t6iy2pLhTaQr2ZPSf5xkEaqXpOKIfqcSkMntZA5Y1uGKBUZTbsC+BxytY6YN
	 LxyuKDPkLgNHuVPhZ1a+Z/kbkDNsjwZw/gR/thn5ViYMwqRYHRefEmmwOjc8Sbs1G7
	 w3TiBNb98/YM4FV4wtXzWyWjXESqo/CFtXmQoA2Fi322Toy2BusElQo6Oo8ZUREENW
	 KamiQNjqu+lhI12s4vXBZWkRUIhVGE8MQDkbrOSdLaGXZnMISLDyWGOQO/0XUBKYIY
	 wo1hJbTm8mvgrrN3rWkbArLfNt+fxhlcjm2Z3RBzqbX4m6YFTzF9beM9aYY2KhOVEd
	 FbtYszizzIeRg==
Message-ID: <sashiko-outbox-292698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/bridge: simple-bridge: keep CH7218A powered for
 HPD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-b4-ps786-dts-v1-2-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
 <20261230-b4-ps786-dts-v1-2-75d7b44a4204@radxa.com>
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
Date: Wed, 30 Dec 2026 10:32:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: simple-bridge: PM phase violation in late
  suspend/early resume
--

commit 05cae11155c69660250cf5479d3ad82352ee7920
Author: Xilin Wu <sophon@radxa.com>

drm/bridge: simple-bridge: keep CH7218A powered for HPD

This commit keeps the CH7218A bridge powered from probe time and skips
toggling power in atomic enable/disable so HPD and AUX work before
modeset.  It adds late-suspend and early-resume PM callbacks to power
the bridge down during system sleep.

> diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bri=
dge/simple-bridge.c
> index a1a1d8c4c035a..fcbf48ca7cc28 100644
> --- a/drivers/gpu/drm/bridge/simple-bridge.c
> +++ b/drivers/gpu/drm/bridge/simple-bridge.c

[ ... ]

> @@ -322,11 +391,50 @@ static const struct of_device_id simple_bridge_matc=
h[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, simple_bridge_match);
> =20
> +static int simple_bridge_suspend_late(struct device *dev)
> +{
> +	struct simple_bridge *sbridge =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (!sbridge->info->needs_power_for_hpd)
> +		return 0;
> +
> +	ret =3D gpiod_set_value_cansleep(sbridge->enable, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D simple_bridge_disable_vdd(sbridge);
> +	if (ret)
> +		gpiod_set_value_cansleep(sbridge->enable, 1);
> +
> +	return ret;
> +}
> +
> +static int simple_bridge_resume_early(struct device *dev)
> +{
> +	struct simple_bridge *sbridge =3D dev_get_drvdata(dev);
> +
> +	if (!sbridge->info->needs_power_for_hpd)
> +		return 0;
> +
> +	return simple_bridge_power_on_for_hpd(sbridge);
> +}
> +
> +/*
> + * Keep the bridge powered until the display controller is quiesced, and
> + * restore power before it resumes HPD handling and AUX transfers.
> + */
> +static const struct dev_pm_ops simple_bridge_pm_ops =3D {
> +	LATE_SYSTEM_SLEEP_PM_OPS(simple_bridge_suspend_late,
> +				 simple_bridge_resume_early)
> +};

[Severity: Medium]
Can calling gpiod_set_value_cansleep() and regulator_disable()/enable()
from LATE_SYSTEM_SLEEP_PM_OPS fail when the GPIO or regulator supplier
suspends in the normal PM phase?

dpm_suspend_start() runs all normal .suspend callbacks before
dpm_suspend_late(), and dpm_resume_early() runs before any normal
.resume callback.  Device links only order callbacks within the same PM
phase, so normal-phase suppliers are already suspended here.

If vdd-supply or enable-gpios sits behind a normal-phase supplier (such
as an I2C GPIO expander or PMIC whose I2C adapter suspends in .suspend),
simple_bridge_suspend_late() can fail with -ESHUTDOWN and abort suspend.

On resume, a failed simple_bridge_resume_early() leaves hpd_vdd_enabled
false and enable low.  Because simple_bridge_enable() returns early when
needs_power_for_hpd is set, later modesets never power the bridge back
on, leaving the output dead until another sleep cycle or re-probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-ps786-d=
ts-v1-0-75d7b44a4204@radxa.com?part=3D2
