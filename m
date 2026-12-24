Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083617;
	b=jnQw9gXlw1Ki3BNv/FlbmOzGTzEEVHIOUpajmvFetWWCFMsmSD4L8sEmfkfrOYbH6Q10
	 eH9TrWb7BvE1hkuxfVHCYSeJKYUYw3iNu+4d2AuHRDDZF0oGRmrkuj3syOGmsvJexv3hV
	 OSPtGpo3u8vntOrLfBLsuZfHcW0uPv+7dYk6BHg6f0B5q0g0INsU5l9OB8wwNvEtkqtRI
	 Gsc/l+YmCff1fjydgc0QYjqqkoERkPTVqI6WYRMSYVz1WcHyzs/MvHr1rdeUMGdUZtY6d
	 b6QuEqU5QC6kVNSDiG2xgAUNs6pgx0vlWF/nziZJDvpUd8VmLaNCWytjvWtVeHR2J6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iKxT3qM5nbVjSsQ813BjiNg4D7XPgIbfw0cY6F9UJCA=;
	b=4c3ZOzsMvW+t5/ejlaLT25vLFxC96FEVO8PSZ+SXzNLs1qFK9zGoPuIzYZSgXjDx3Dv8
	 2Aloqf6k3AL7hLBeAfNq2ZhgklvzWIGTV75+LnCEW7GJDeVSZ3KCfLFwgHn2haS/MGUo4
	 9/IU7Wkn72AZ47MAqQMNus7mbSlWqJF0O+5AQ+EVrwTmteKuD4haFKVEAAYzbUyLPeBJL
	 7BAXKRdNCSqyD+t5/EbhbdoEHx15NsybA7bOLfkp4tkPhc0aujE9QzSEBP4osNlwZ5tT9
	 kcLKWVGqZvr7YvOEFsvrx6zmKZOyJsjrx+KRTthvW0FV6mBIR3EhHQLQOJihj/s87WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSjH+ikD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32450606A333
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSjH+ikD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9C21F000D9;
	Thu, 24 Dec 2026 03:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083617;
	bh=iKxT3qM5nbVjSsQ813BjiNg4D7XPgIbfw0cY6F9UJCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSjH+ikDb5WGVCARRHccLzsBbsPWLIXxjPBAv0HedY2QQQcgxYy0xiuyRAu3xm0EM
	 6u1MBQTpx/zjhPjAqCSO96fMY1kcnMh4CNvVobFTACTxSzwbrYATTE3iArwLnOrnUI
	 Ws5juPyFZ1Hdf4J6/4PnDOuYgxe8+RDeMBIqcAXfmGxPI9P5e1hGItaFH7V6dcwzzd
	 8qH8rjhKz8TTcteZgcPP2CowOBOY1RsWtXbLEGwjWJTJGJQn6wnBzE27VDyauFCeNf
	 bzhqd7abFvkYDAwkeWTR2P/7XmJpa38T4nzFqTHyYuhxOvF++gV/8DN2WT3919bCnK
	 NIDaY7rybgKdg==
Message-ID: <sashiko-outbox-286829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] power: supply: max17042_battery: Read the
 temperature from an io-channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-b4-max17042-v2-5-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
 <20261224-b4-max17042-v2-5-56e1d576995b@enser.io>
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
Date: Thu, 24 Dec 2026 03:40:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] power: supply: max17042: regmap leak on temp io-channel probe
  deferral
- [Low] power: supply: max17042_probe() ignores io-channels when
  CONFIG_IIO=3Dn
--

commit 3a5a42c0fa0865455da41c278ad2bbdab20530cb
Author: Erik Peterson <emcp@enser.io>

power: supply: max17042_battery: Read the temperature from an io-channel

This commit adds optional support for reading the battery temperature from
a "temp" IIO channel when CONFIG_IIO is enabled, falling back to the
MAX17042_TEMP register when no channel is configured.

> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 6c7f53dc31fc8..339f2b32f3cf3 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c

[ ... ]

> @@ -1497,6 +1509,18 @@ static int max17042_probe(struct i2c_client *clien=
t, struct device *dev, int irq
>  		use_default_config =3D true;
>  	}
> =20
> +	/* The IIO consumer API has no stubs */
> +	if (IS_ENABLED(CONFIG_IIO)) {
> +		chip->temp_chan =3D devm_iio_channel_get(dev, "temp");
> +		if (IS_ERR(chip->temp_chan)) {
> +			ret =3D PTR_ERR(chip->temp_chan);
> +			if (ret !=3D -ENODEV)
> +				return dev_err_probe(dev, ret,
> +						     "failed to get the temp io-channel\n");

[Severity: Medium]
Does returning -EPROBE_DEFER here leak the regmap on platform-probed
devices such as max77705-battery?

max17042_platform_probe() passes the parent MFD i2c_client as client and
the child platform device as dev.  Because devm_regmap_init_i2c()
attaches its devres cleanup to &client->dev, a deferred probe here leaves
the regmap allocated on the parent MFD until it unbinds.

Each retry leaks another regmap and collides in regmap_debugfs_init()
with -EEXIST, leaving debugfs bound to the first leaked regmap.  Moving
devm_iio_channel_get() before devm_regmap_init_i2c() avoids the deferral
leak; tying the regmap lifetime to dev fixes all platform-probe paths.

> +			chip->temp_chan =3D NULL;
> +		}
> +	}

[Severity: Low]
Should this check for an "io-channels" property when CONFIG_IIO is
disabled?

With CONFIG_IIO=3Dn, max17042_probe() succeeds with chip->temp_chan NULL
even when the DT declares an external thermistor.  On a gauge with
CONFIG.TEX set, max17042_get_temperature() then silently reads the stale
MAX17042_TEMP register, misreporting battery temperature and health.

An else branch checking device_property_present(dev, "io-channels") could
fail probe or warn instead of silently ignoring the external sensor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-max1704=
2-v2-0-56e1d576995b@enser.io?part=3D5
