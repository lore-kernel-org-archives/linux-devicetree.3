Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206037;
	b=smvbGOlpndePaWIUJYRBhbNhAwGRkfjzw65oYNDeyDcwqMkSEn5yxUxROhV7w6TbaG/L
	 VNgjZKwz53i8lStn1JUDEO1m7GGR6X3d5FEScN2oC16zKWY5yeAoelvEFVI80Bn7/Nw/M
	 owMxsvYbX+g5vGazZWzzVZW/ZHNvUoBoJGqYsD9CNIrS7RCNRdMZfEvzJds7sJRpDjxxO
	 2kQVbkK4W1P9+jn7iqVQhC6HjqVwkWqkQKgt8zZDRaWoGOfj77l+9jLXGN5d3qNVgIM65
	 9948s0dzY+bSeKwHUMQtYbJrlhs4Ee360tLy1jLmyy+k0TXFiwqdnCfhnJpBwt01Ffg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
	b=Gg/p+nuRocTQZtdTEsUNmbzYMHv9JwaPE4xEzqztjDQeiQ6/hBQBRkKpz+uUtu6YSGlN
	 hRvBjbL99kFZhL6q5Brtpdq0s8mysbcSVWBsJRlZ4NKlBciu9gF+dwAnV4YyOpFCu2q6e
	 EWYTysADTT+mMjzq/p3Gx7NC4ARAZf6wmFCveC0RMNxfppN1XlbNZWetqhnQtMtXj9Vjg
	 71Y3rUkrns7bzkmHDuqI2qwJulE1rCHC3zial2pNKfYxEsNlFax4hmRZHhuuJQD4IKecm
	 1pDDfIQuhKTZ8XrTxx90RYpqxcFNHkiNoUoSJ/DLRIGdE5Kh/HD3xRN/YOMu25Q290A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQk9Ni0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0FE606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0FE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQk9Ni0D
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-6806ed4e83aso718742d50.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 15:53:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206036; cv=none;
        d=google.com; s=arc-20260327;
        b=LPKRZIdURTiwGo9HwsL31ApoTh2mNn8sc5/llYW0vGHIXSCCaGPl5NWe9ykWDO5nLP
         cEB4WMjSLfwAzuqwyHtSWfEtGlRuU7NyIs8xfyHGe9Pbsn41+aLBJjq2vYq094kpDVIS
         UHNgunyGeEPNw8Gi9hhCQShz41PoFFEQqwmRCEJk28CqWcv6nDu4tdrNE6GntOXKXadc
         QwL/b88taADgjJlnUFbhnAD67fOXBeqyYE4Yz8QTx3rdUdYcsD+QQwGNhQR6+K2tZZ9J
         xXYtvyFnKvsn9/GPx/wPxbAWV6NQMlYKR04fY/+SC9qZOOJkeLWZLdV9NXJ8H7m+6C2T
         ZyTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        fh=m7W15hFnOzkljyuH0E4iX+OutMa22AryQtLMTBlJH4s=;
        b=n6xERTu0z0aBOcbArmTcki15YJ5Yo0KzKKhoKtahePz+YsBhSry8xO+xa7hBpRGUHf
         qzPuydjZFiSM5rbQ/8fS/mli0TF41urklZ+5V2T9moHuj8u4uFxV11+y/Z/9lw0iN0B9
         IVyuAKg6Tz0kxt91XM4WCW7vx02JuEsBmuN4FWZRCZdqfLDn3sDfvZZa7/LkvfijtuY5
         r9CxJ6QzOzMjDAlA0bpo+UIIFJGEnLBiOmdbs7hh+hunBdHud8p8MNfBegStQGXh3JI5
         YTqhEzfKwujRHQdJPciOLH64a/h6Vop698T2VeUNuZh/KNgylSbJLlG4OUk/VxnAPLNI
         oKlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206036; x=1797810836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        b=oQk9Ni0D87cJR47OR1VGX6BMgh+AfjpuctXbNQpth5vxX4dHheBiED84A86/0uX1Do
         x2kwwLc1zpv0dK6pXrQsX2nUGUffgQOf73fQxVrnH63A7wg5BpRN0sci4R3JBhWk1GjN
         YpzpDPrg4SzzYfNMtYlJff24B2SrMTkOwAXA1JrqFE/Yxj1Az3Bpmeu6bwutzQa/vm59
         FClN+9ETOsiuGJCht81yyIXNOVHL0DIEhcHE65NsbcAKsaPQyXbADA8vMIMEwCJgowL0
         XU4opaHJIEI0Za/IrTbB/iDp7PDNxq+jQhqQ/YF8644GH6wtUwBO7NBDBDuxEtqdzwA8
         IYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206036; x=1797810836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        b=ftB2vblMHJZe1/x+5I9E3dr1OiQ4NKN2B7/9f7XS1EbXL6sxl5tCcypbPOzUqwtWmO
         PG3YjRQ88FVZqOzDUrS6RITftir3jbXNCqEiv/YCfKSYQnsPxavV3hbG3c9q4fh7H4pJ
         TxZXUJP975TEiw5eDLNaxheDA9DkNXQraO5OWKnRwcEaR1ZfP5m9T4Kwe9/9Gsk4N6wd
         p6ix7qdXwN3yu92VOESQ749URUMxCrDTKq/EjcGc2xBLUjxqjckHRJ6Jdziay36kRnol
         fl7Mzz+h6O21BMkIVRxNy4ey3zpTWAU3OW8iojplLfpq5MCcy5wIfrnX36K1V2rPJY3u
         oUHg==
X-Forwarded-Encrypted: i=1; AL+hErHc7QgMQjjp9rs8rQlLJ0yPGi/ffvfiZBWlYYZd50A6MeTzDgcmsosGdm9sIzb80i1phIz4koLgbre9@vger.kernel.org
X-Gm-Message-State: AB4q+uGVPoN4s8TfmHWBpJSEb/YcD2uqoJrIrABfSuLka3pO+NMT56ba
	XE1q4GfX4sg8Ke85gQ91LceOwwEKdm5DLXOPyMZDCfu0qXVqZ8BC9vtZwxSmieQPYLciOa3na6A
	xQt9UPtuNM7Na7MiadgW8db6OZw2WX3A=
X-Gm-Gg: AZFdTZfGTDeqbX/AqYFbdj3+ikk5bbpLV/mYUZs+BrignBSnbsAxL9ssaMVVd2sbK2Q
	Lmc/V58sW2qGCb5VoBsa9bDO/IZWWTkXAqaRYnuFCOynccivw14MGpNJhCiBfndccmDX1pttyDh
	uhjjW01dH/zw7yw+kKy6FIBUHE+NSzC5XcIXaevkMMrwofh4i8YVJq9yO+kw1TNxBrAz1R0FxP1
	MTq6wx15WfITSZguAS9zRos4N+QuDcXvkbIXl9T+0fuH/wqZVn/r8vANXKkKgsm4RouK/JzNczf
	ppXQuv6bEiK/walqfXQUKbg3MJdVRyTGcQigGQA3TW+h9yioWLPafi2B8t6Vwka29AJmeu3sJSA
	2mmXQs0qmNCsP3+vM+m+PdpQAUCEcDH6J5qkFkgT8Tf6/Gsyk/kyvuPiMRHwjheh+WMf155Q6sT
	nygzdBjcJ+SJVAD5KuK0rGYZAFznjzJpxWnK+570PUzKeymVV6KNMwzRsyrHVLNPYGpWs1JWmOI
	qK9c868uWsBTE2ssI5VLzZ5U7qzj2A4vwEWLXzqqQ==
X-Received: by 2002:a05:690e:c4e:b0:67d:bcce:d615 with SMTP id
 956f58d0204a3-6805e8ee2d9mr2169498d50.10.1797206036494; Sun, 13 Dec 2026
 15:53:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 15:53:56 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267295@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-1-a2e0513944e9@gmail.com> <sashiko-outbox-267295@kernel.org>
Date: Sun, 13 Dec 2026 15:53:56 -0800
X-Gm-Features: Aa3M54q_HxVlRwVxPeycXp_5kTmYu7XZ_NyHFQThxP2lLdeyk9gVD3STkZhtWNw
Message-ID: <CAKb52UThG71yVm8Us3GFn0n8FzxUUhoQPCphEn_H84KNeYivww@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can a transient MDIO error in mt7620_ephy_init_shared() permanently
> lock out all five MT7620 PHYs?

Yes, for the lifetime of the PHY package. In v4 the once flag is set
before programming starts, and subsequent calls return the cached
error.

In v5 the driver checks init_done under the package lock and sets it
only after programming and page restoration both succeed. Another
config_init call can then retry a failed sequence.

I simulated a single failure at each MDIO operation in a host test
of the driver functions for both package variants. Across 68 cases,
all five follow-up calls per case failed in v4. All 340 succeeded
with the change in v5.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-1-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:20 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: phy: mt7620_ephy_config_init() permanently latches
>   shared init failure
> --
>
> commit e8185a961cbf02ae70fd4add87d3fd53fa7de3f7
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: phy: add a driver for the MT7620 embedded PHYs
>
> This commit adds a PHY driver for the five integrated Fast Ethernet PHYs =
in
> MediaTek MT7620 SoCs, programming shared analog tuning registers once per
> package and per-port tuning values in config_init.
>
> > diff --git a/drivers/net/phy/mediatek/mt7620-ephy.c b/drivers/net/phy/m=
ediatek/mt7620-ephy.c
> > new file mode 100644
> > index 0000000000000..c7f6aea866402
> > --- /dev/null
> > +++ b/drivers/net/phy/mediatek/mt7620-ephy.c
>
> [ ... ]
>
> > +static int mt7620_ephy_config_init(struct phy_device *phydev)
> > +{
> > +	struct mt7620_ephy_shared *shared =3D phy_package_get_priv(phydev);
> > +	int addr =3D phydev->mdio.addr;
> > +	int ret;
> > +
> > +	if (addr >=3D ARRAY_SIZE(mt7620_ephy_local))
> > +		return -EINVAL;
> > +
> > +	/* All ports must see the result of the one shared tuning sequence. *=
/
> > +	phy_package_lock(phydev);
> > +	if (phy_package_init_once(phydev))
> > +		shared->init_err =3D mt7620_ephy_init_shared(phydev);
> > +	ret =3D shared->init_err;
> > +	phy_package_unlock(phydev);
> > +	if (ret)
> > +		return ret;
>
> [Severity: Medium]
> Can a transient MDIO error in mt7620_ephy_init_shared() permanently lock =
out
> all five MT7620 PHYs?
>
> phy_package_init_once() sets bit 0 of shared->flags irreversibly for the
> lifetime of the package.  When config_init() fails, phy_attach_direct()
> detaches the PHY without unbinding the driver, so the devm-managed packag=
e
> state stays alive with shared->init_err latched.
>
> Every subsequent mt7620_ephy_config_init() call on any of the five ports =
then
> skips mt7620_ephy_init_shared() and returns the stale error, leaving all =
five
> ports unusable until all PHY drivers are unbound and rebound.
>
> Since phy_package_lock() is already held across the check and initializat=
ion,
> tracking an init_done flag in struct mt7620_ephy_shared and setting it on=
ly
> when mt7620_ephy_init_shared() returns 0 would still serialize all ports =
while
> allowing later attempts to retry.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D1
