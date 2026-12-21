Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840886;
	b=IRdFjjkptxUeFxaEMBh97VSmh12pudeeryMdQ80ZQNpC3uFLD0KnKXjnoMk1ck6nBKCj
	 T42qriusnaDpcyYRPpTaeB6ANOsg23ZKyXUphd6aOgVNLeaqh2B3H+iTtuVVNW/Px275/
	 B2zSPn3y+l86b7IBO8Q3i3LEJ/uDuLsQP9JTUb5ds7rxLNthoQptptNwk2aW2dltgrlKj
	 SB/zZALW4PH+clQTu4wneHdftNtqpj71jQcnfrcRaVsidLbDgRInep+zCQKn4JafUMka/
	 +Kx09NprbnYV0C7oVY7MgFPRpcsWW5az+KmKcafdu2/GE/DCkyUF8B8G0l+mrGmpsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
	b=IXmvO/J4jtRjGVKSgPei9e+9h5NWPmsXLU/+GypOctsO39WH2gFeRMrpn2qJNfkzd/2F
	 Cb9URIkz9wZmdwlZUfkhdqkR6WP9E9Jgx22EFxm5Pa76sFlKhmHexzkY4aStJR7DKzI3i
	 NoeDRpsxSvY/sYQ/dW1AerotaxrRDNItDyNG4gzu8lb5ysZN1dF/JNn/lCE/0KBFkHWEF
	 y3qVAurCgwjF6g5SmdmuprEPoipqy3KrTzP3/1ZdojEr867c4SnIn0Y9fco/pRPfvhVA9
	 AZuFcNTYA1QA2SyK81yupC0s/wa8NAfDiUGRgqbC+b1MZcmeLy2jeHwpmXddNbubZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p3Fp2W2x;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92523606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92523606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p3Fp2W2x
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so30478385e9.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840884; x=1798445684; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
        b=p3Fp2W2xrqdgveKFtLbNCjW9/Riv4Hw0ZHtOXYnbemAr/XMuzBn/RFZq7XE/yvcq4Z
         XL/2/EgJFNWPu26MI23TIoFDi3WauLzRPA47+4zrU3hgwd/0yHDJvdnrBvZSHoc2JF9S
         joffN+o39WBvAujbx1JcTwKUd3fhLM5L+pf+KOaN/RfoqL7jpArX+QrXkSrKb/PRikAc
         9XohY8zIE4tOgrCZkbL2HFrXHhKigQ2D/e5FefenpVEBxYZt5u4KlaQj9DWJXV/EDj0D
         UbzfPLTYBEQuBBh8t7HvI53yumqcOVC0Oz0vX1znKtdwGh7yJRV5n6PhMihiPxYFxSED
         xtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840884; x=1798445684;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
        b=S396mhTa0KWGZgH1IQ9VjMoVUkKnlXU+ndoXj4bASn/dFSOKMyXnibyNFoB/XnChJu
         pvhLXnd4zx62yIewr/8sbAkGoIpNrCo+9B5VRFSQYsiROWT8igy8hSniMAbNKO7ZiRkR
         RYS7KBu6jgx86jLcnWKLP5kpPviEdlrmyu++naVL9tM0dRu6qFb3xuWSEG/1OcrmFcc5
         8aKFBV7x3YLWndoSHAeNOC5bj0Ea6oJjNBSGLNycq7Avx02xr0fN4Do25Al1VgXX8eUP
         BfB0ZyIVVyFx91PiBfoWHGDurTgbVWqyUhwHLoOb/dZuVm4S0OU2SBdVMLOPc3DyZQe8
         UNOQ==
X-Forwarded-Encrypted: i=1; AL+hErGGgO+4mvMzL6GBToJcSgWn9S4nI06MpFyc+R4udlFuqPT8EdlVe1F43Bn3NqlVtqXFh6Si20/hY62T@vger.kernel.org
X-Gm-Message-State: AB4q+uGhb184ivrMRPDUWPLBAYI0DuHhhVRgZpsbMOStXXKcxpmJGVOR
	2XF7Z7TFZbHlKT5q4wyDuF4OZSK0Y6kY6FzxmzkL8h9touUX2xVTUgZOsKDHrtRI4zU=
X-Gm-Gg: AZFdTZc0gaDZoZYcFsAeKFyrg5d8Z9V1rlj2v9cZb5vavSE4ApZYjRYYtfT2cZ/0hgG
	PgPPdk9J7AwBMNKcU8BeJKPlbRKnsxA7mQUsoiAD57LGq7qeVlD535AX1/u6jVTsx48Stb0XeDW
	D3d0eEOmlZGqBMnbmKXrjM6dud9jkubGwXIS8sgnWtq9C70WLt/K5pBpEPwxtYU5CEX9j7ZnhMM
	0x/0iHE16irCqzjw4ci37N55cGnzck7PT5/UYDS57Az8vrSTLpkBDMNDAsNM7HqwOgN1dyo5zAR
	6CkbKhhpiUDUGanyXDXWQXBRte+XoMhmFCWDj26FC/p5ayAYfOy4MyBBX0xa79dV9HbY8/x2xlo
	OWoM1fzgQDEybe9CFvWIAVeCM93JLHRJbQDTne27OA6jrcoam7p+fOb8qOSux1sVt4EYun6SWvV
	p6AuKvMqkB9yeT9S9h2xgNNrMra2vlBkyaYP74DH7+H6WPk9XToUUHrufJfdcZkWJcnoxQ83Znq
	svkk0U79ugrM8u3zbQ/AZZvznkwOd9CCukWAkhg+1WU/B1XuoVC0+gi7wOQ+cIYZgZnG/8aCg7x
	YayxWIiG+MI1ghN6yrCut5dZXtSzJrktQZVqe8FkyyFj7hQ/qf7qU85nkeaZcl5Kh2RgFsxTp7V
	xQdBX8Itu5io6eDxnfRWVTUZ5eEanGL316YXdIQpMXYBYlKPz2lHzgQFxu9E=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr101632805e9.17.1797840883973;
        Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161257025e9.4.2026.12.21.00.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Date: Mon, 21 Dec 2026 09:14:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
Message-ID: <ayjfacqcPrXffKNR@monoceros>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pwdcg74ivw3lyzdu"
Content-Disposition: inline
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>


--pwdcg74ivw3lyzdu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 11:55:14AM +0700, Alexandre Hamamdjian wrote:
> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <video/mipi_display.h>
> +
> +#include <drm/drm_mipi_dsi.h>
> +#include <drm/drm_modes.h>
> +#include <drm/drm_panel.h>
> +#include <drm/drm_probe_helper.h>

Please drop <linux/mod_devicetable.h>. <drm/drm_mipi_dsi.h> already
gives you of_device_id with less build dependencies, so you can just
drop the former.

Best regards
Uwe

--pwdcg74ivw3lyzdu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3+0ACgkQj4D7WH0S
/k7EIggAh1PG9dun4u4zxI8XnsMcS2jwhj9Bki+Y3L+xy9HRTHSD3Rl9zTXC/2H6
KFt2O+pgRoN7vSPWL8nz5UdmsMIwYpFjulP1fbYAKKeG5YpxMvZ838vn8WapU0L/
p0qJPqDHxuB+na5GrsOM/z4DVCaX/0H3x4cPXejxa5iMyGxUgt5s22VT7vr2AVOC
tR8Oy+/igFw4gSEOAGuojsmkNAxaPte1ZYuDx+sl2pNka5YPoDFBVR26MVzB13Kk
WKAkxpysEcHs0kYnIlBxl7chPkn2yiFjuVYCMK1AgkCr+kkl3PhcB6xpjzzBMq17
2kgJtqM2zMt2UMoRbZMXQ2KP9qKwlA==
=eoMe
-----END PGP SIGNATURE-----

--pwdcg74ivw3lyzdu--
