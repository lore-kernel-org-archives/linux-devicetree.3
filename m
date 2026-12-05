Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460418;
	b=udmYnxJj7RxmcZ+6nU8YAtBXR3dzVB4GzHAb8vvK0gU2C5od0X9LKDNab1tRuqJb94jj
	 GlM42hPo/MK/iM9KM9yDq33k6QCKeqNq9h39/MoOM4gtKs3tETMuxhuTxHD/cXIok298o
	 po6IbOH7DF5FspnywTNHtE7NEa2qLJs4Dv/D4lw4UbAL2BR4zUwO2OsuMyVI4Kn2AzQcv
	 Lp1P3O9M1VknyTcGJIccvmVsKcO6Cg/sQ4+JZeSza4oCrM30B1nS98luCdyBdZHmKT/Tc
	 4QbttHyZhHBJ1s/8KGXRXK4t46Bly8UZy8PXbLB5o01sggO16JBPOTVXIRbFpZn2cxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
	b=ymorfqQf9jn6PNbefB9kQnlaHZpgHjhuozwpfjBnsPaWJ7SvbIYkMGvHpKsq2XxJygrc
	 DXAjiFGSpQnG+3MRzuRkBBz+JrD215LxKCVe/nCy0DsuFXK2VI4CKV69tWN+aadow1FiZ
	 LKM5o6Ef+fkONkOwluzVULsjRDH2RLD+ZiSZSD9I+T+sXdMXygJFREdzu8PoX40fhNyv1
	 ial/zNCMMtJHZ8XnuvJ6dI+MaY208/+lrIRj2aOOZd37IdZas4lovKe15AD/w64fWzBpx
	 d8Fv7ILeHw9M2m6BX/reXWkpue/2JimGDV8aLSm70ljNKQEY2KQQwlwJi4K6Ow5LQ1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tISfbd1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF33606A332
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF33606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tISfbd1p
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so2462907eec.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460417; cv=none;
        d=google.com; s=arc-20260327;
        b=KNwDLDKvwJMt4dyJXWsbbiNqp6RWcsVfDVl17QD2AAwZBHrJRL5TL+2cGHKbVI4y+2
         1qRxR6vmiUvkHtaymLuLzrDOdL2vnonrrSrSvyKMb+bOZWtAJjNXCxr9gfRaZSdW2GRZ
         2Jw6b4o8PPedPM59W8OouBsVLQDHWcCPl+ypCuu9tBxvQ1rKWZ5afJLlrpGhaduBR8Wi
         T1kbM6Q5hndMTi3Dw/LBIv+zs60eDqOjho7ZN0dNBlTqXjPF779MXSOs+mDwzZKDvbqX
         ICCXbAzbaVTzCn1rDUE//cY9dHyeOYpQNVjB4XY8jNXbL9cDyYgmBhzdFUybJuhwK8ed
         icIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        fh=jsY+1LrsswH5m3foHy7fkJAogTiqs7xbACrmRJGfoxk=;
        b=RcIXLOh0QGFiBuU9qRS5YjwVG8TdHNXM6CTSoAU09GzhQCjzrYVEOQsMM/31rmfZ5W
         ldEMBFq3bS5Qu+WgY6rPWDdrC0E/Tj8qNYkBIGDWeoKcpXdOuN55WxNuDsnx1dRXuF6L
         5n/vQOhlSgK269ZDZ15ys3wqsVN9wgMCaVEg4DNaP34To6gMZBgxmxvCD4uCwY5sejws
         qua/aIfDYruKd/8Sp4uNTRAohZA/QHiu3SObD//mALzr8N7+z0hanKT6s3IOxPoMyXA1
         fYJ7W8J/nAboGgyy+fULurSZePOE4TSUTos5+1HpPYIrDlJnGNtTt8soq4M0rodWUZ51
         scpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460417; x=1797065217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        b=tISfbd1pYmSjHSNn798vcoPZyyrpGkxgoeVP7xicjJht+4R2B7wvWOdme+zjvt5GRo
         NopM6GzaDQ4ssUyhW4P8A3GwqWoPvqzWE6IhwXSKA/EpfC2d05lUPb/m/840/KxzouKa
         0cU76mgmEprlBDy2MG9uNOivy8qryt1N5JNtfwhVn/PXOWISpkrtF9h80nCSMEJuutcW
         tTQXVJIM0/FWao3k3Cr4PlLTrolvJMDfhiEeQA8OqxWoZfT8AHhHYiLTX9iSZ7XwNlEc
         pCSykeZUCGWqr2gkr65Qk/0rwDhvGit4ZvB2bH7/h0/zBrILrgnSLh4VxU/XUzwbTHsS
         k3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460417; x=1797065217;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iH6YIDDnzApt8w4uVlrwzkAlPJJiFIFoiehM4jJUX5o=;
        b=ePcNFJDaD4fp7GyubdgZxSCH4WDd6hp3uYhdDaTMI3OeJrbAMjf2pjbByisXJWvTjs
         33kTBhPknKV5Sz0uL1MzOpm+Jm1EIKSaVKZ7UEOtPSQXiAMSt+UExdNg4s9R0hF9dcMS
         IRGjGL+c4RnVkIGJ9ts42ByadQdMNQg/rOKKG6yRxiOhZSAqw8V5Dp5q7ZUdnj+cPe3O
         XpJApEptGMWUfXZ14oKCEZMC/FcO7yLB1sZXoGWkyV5yjjs5fWj1q3PbUp4zH1dArRrw
         2qN00Pe/yrtn5agLUzDC9+yv95V9xcRwDJmn9V+/XD8flEQCxR1mSrSBkyBGbrTjBndQ
         2e6A==
X-Forwarded-Encrypted: i=1; AL+hErFwsuZyVT4MQanMPKy3FSJYrM0HPIeRP6YXIRHJcwSYu0qE26R04+F+EHJA5Eemw235LHK41ncz/VtC@vger.kernel.org
X-Gm-Message-State: AB4q+uGGSOPDReIzteKJDmxkvXSYhmEs4YSoVK9dMvtb3q7setxOgVt9
	+qxr1xpLjjOe0yntytLQ/fHAS7tmxwi8mpYUOL+w9YUwDo1E24MkxXG6P5HEh3TXnt3+ENNcwdy
	Og36b+RgxIKK0zRSeN2MJhWkyh/DMvbw=
X-Gm-Gg: AZFdTZcrC0+qxiZwIZ0uA1OV16tGIAo0GXIjRKwkeddlR46Pcse97/tydwqqytSBVob
	aWjNXkOumRkK91/3F4SXRxbLNaYN/Agt6DMuC7vXC7eDT643FdaZal5k+zbK1CfWKc4I7wtgx/f
	EHFGEI95n1gKAw5pIKvQfCKGvpwOeqs+Uk5w03PRteSG0mrV760UDn6TNvpjmUai39d5fgMXsPI
	Tn2DbaF6LHTOnD5YQBpwZGi3eMfJEBDWKwAbLanHQvUI8G/rOOTpf5mcHeSvb/j+eHQyKzNqMgZ
	sgtym2j9PXnFKFnmXxaqCPnkWk88QEssodCHO9b9FJ9hwIHu+MWv8dBvP3y9+Bl9fJmNpvb4Z90
	mVYSaXrPOL048QzgslldSV0lrLs+sR8IcjsWf0oeUGQFILhrLyOLaubVqU66RLbQPcC25BFYd0i
	SW/LNStGZuG13U04EVv2VQLZyV8CPl2Bu+OZUKHr0qrirLg7F/fME=
X-Received: by 2002:a05:693c:831a:b0:383:b90a:3535 with SMTP id
 5a478bee46e88-387521b3227mr4437025eec.24.1796460417211; Sat, 05 Dec 2026
 00:46:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204060605.20688-1-clamor95@gmail.com> <20261204060605.20688-4-clamor95@gmail.com>
 <sashiko-outbox-249210@kernel.org>
In-Reply-To: <sashiko-outbox-249210@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 5 Dec 2026 10:46:45 +0200
X-Gm-Features: Aa3M54pvENreVrBrLdkaycmcU5BJIPRyPRb8HVSM8shBuZ4ITC6qaSkgErojhfw
Message-ID: <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>
Subject: Re: [PATCH v8 3/4] mfd: aat2870: Convert to use OF bindings
To: lee@kernel.org
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 4 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:26=
 <sashiko-bot@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mfd: aat2870: unchecked NULL of_node in aat2870_i2c_probe()
> - [Low] mfd: aat2870: unused MFD_CORE select and missing OF Kconfig
>   dependency
> --
>
> commit 8eae6697bf7acb1c55037a0723f2cae6756c9ef2
> Author: Svyatoslav Ryhel <clamor95@gmail.com>
>
> mfd: aat2870: Convert to use OF bindings
>
> This commit converts the AAT2870 MFD core, regulator, and backlight drive=
rs
> to use Device Tree bindings and gpiod helpers, removing platform data
> support and the MFD cell registration table.
>
> > diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> > index c7ff8997beb15..889155282b82f 100644
> > --- a/drivers/mfd/Kconfig
> > +++ b/drivers/mfd/Kconfig
> > @@ -130,7 +130,6 @@ config MFD_AAT2870_CORE
> >       select MFD_CORE
> >       depends on I2C=3Dy
> >       depends on GPIOLIB || COMPILE_TEST
> > -     depends on GPIOLIB_LEGACY
> >       help
> >         If you say yes here you get support for the AAT2870.
> >         This driver provides common support for accessing the device,
>
> [Severity: Low]
> Should MFD_AAT2870_CORE drop select MFD_CORE and add a dependency on OF
> (or OF || COMPILE_TEST)?
>
> The driver no longer uses the MFD core API after switching to
> devm_of_platform_populate().  Without CONFIG_OF_ADDRESS,
> devm_of_platform_populate() compiles to a stub that unconditionally
> returns -ENODEV, causing aat2870_i2c_probe() to always fail.
>
> > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > index 5d43fd1da96e9..f5409dd91efb3 100644
> > --- a/drivers/mfd/aat2870-core.c
> > +++ b/drivers/mfd/aat2870-core.c
>
> [ ... ]
>
> > @@ -347,60 +307,27 @@ static int aat2870_i2c_probe(struct i2c_client *c=
lient)
>
> [ ... ]
>
> > +     ret =3D devm_of_platform_populate(&client->dev);
> > +     if (ret) {
> > +             gpiod_set_value_cansleep(aat2870->en_pin, 0);
> > +             return dev_err_probe(&client->dev, ret, "Failed to popula=
te cells\n");
> >       }
>
> [Severity: Medium]
> Can this populate the root Device Tree node and leak child devices if
> client->dev.of_node is NULL?
>
> Because aat2870_i2c_driver retains .id_table, an I2C client can still bin=
d
> without a Device Tree node (for example via sysfs new_device).  When root
> is NULL, of_platform_populate() falls back to of_find_node_by_path("/")
> and populates top-level DT nodes under &client->dev.
>
> On unbind, of_platform_depopulate() skips cleanup when parent->of_node is
> NULL, leaking any devices populated during probe.  Dropping .id_table or
> returning an error when client->dev.of_node is NULL would prevent this.
>

Should I drop .id_table? Since this driver was set for removal due to
lack of in-kernel users I see no benefit in keeping .id_table. The new
device using this driver (LG Optimus 2X P990) I am going to upstream
relies on device tree.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.20=
688-1-clamor95@gmail.com?part=3D3
