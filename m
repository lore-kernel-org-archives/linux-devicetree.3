Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236542;
	b=TrboUBK1AcAMuUCS8vToMs4s9CcspDgb+23FqEfGEK+5BLRxj/FeMREClVtgl2cxicZy
	 Xss1PDlzEsxduRgasuli0A7y8QqXR8/Tt/WSQj5J23iQCjW5hSbQuUKQGQJUE/i/LSUQa
	 TNsYVrprlzkuLy1GOFDMdGMCh4Clh/+SL5lUXrXQQHs0LuHhXWzPgcBeD/OOZj8htuoKo
	 KEHzRuF7tpNgvYheqLirsrsN+m6aqL+Ze+8/6LicdIWEqWO0lAYPFeGwvsxe5jLs6TPln
	 acYubFgBXp3kyUdJEm6WcN9SWyIXaYhaHQI/+NXAPp6YryV2aBQ7eW6IhuIi4niGpHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
	b=bsnhUX9/XO/gO7IPaVS1j3QvivSKjxuIdVrkDFmkyuMucefoOndzKEsBkQQGjU7116gM
	 mi61AMTft8RRA7y5mFv/3kPMJ8t92EpKHqgBGZb+2qrhBs7vr8LXjIdKZ8FKcSYlI+n9W
	 PYifw/l/U/1dRrC/QevIKXNiUA6UG6ry54bXFU8PsnlphpvwjhVqDXmgkWgFIhy+Vjx3H
	 qqX4rWwBOIvsv5SfQlWGTvKqjmgQ7AN2eJeTVDMXnIN0D3w0Q0y2XhbLudiKydFaqgt4a
	 cCZnIe1Rdbcyb+fLXDoykm1o0BlUlWazKUJLmitBhLDWOHWP2XX+fs823os+SFUkJYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="EbB4ifV/";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7948D606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7948D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EbB4ifV/
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a358881793so1800280f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236541; x=1797841341; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=EbB4ifV/MPBLBvcq2es00oj4M6Eor1qfJXQZ90NqXSND/AqrmY0/rvd9ZijWnARENS
         iZmV9sjnWFdiWjEUPd3qfSktePdlQ33dC+NseFpinMgK8V2NF3ijrWRlYC+3WWGi4J5L
         6sqT5/sPZ5KPCXDXMwUZ8mD5b4ZhJw2fIthGbiXp6hUl7EJuh5ieHHSkeRYfR2HfiEbd
         ec2zpDJml3RPmQNGtooh8Io1tqAICWGoEoBuzSPfuoiwiQg96dFWRUB0zL/gchMfjJMD
         FezRmYtvmLmRkeYr3BSbiU3ExHk/DCNj+CSxZ4UfJ6BWZ4ldvkDHDXlXCub5ouFjgODs
         licg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236541; x=1797841341;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/plLcWwUEeFcZvbsqwc8CBMw351+qus0EJ/36UWfQ4=;
        b=1XewsI42b08FGrYevn/oTtJZ/MvOqFWADq4cGWG3UlZnfMYwqRCBrlGuQgzSC5kMb8
         YK450u2Mn/wboZWE0ekyvqTnrwtjl6tL43dKeXxSmQt39z3HrmmoSJRRS+2xxYiEqZx/
         8jZimhiP2TZnBCs7wnVPfGG4dvTZrRssGgcTC3mnz+2tMGNVP33F/L3XfaHGkuek08bN
         SsF3SzRAmSl5FqEb1F3LT4Uq3DEYVChaXfcDL3Q2zPXn/OXEvJgvjyPZsUABAm7zEYOS
         2phYLz/epGAKQTLYngW/dTE9xIgdet39QLN+/89uSW4b/VHeifqa9UzwhVJi8s1tQi6l
         OuOA==
X-Forwarded-Encrypted: i=1; AL+hErGIXjJxWmVqI9oor6ycQpf9HIW4BNZuD7WjwQHXii5F1nQ8ye7w5IaFXhR68z4ENId0w8SKTXodI8qv@vger.kernel.org
X-Gm-Message-State: AB4q+uGLjvkqcoingUy+Bbu3ebK20uZrHklVGrMXD2esmwCX9YVLMl0U
	qz8zl3bS9UyNIpdCeM14HG4jDp8y1kly0ACgB1VmeXMJXNH5pDLY6/FQNuaTwt1UJLU=
X-Gm-Gg: AZFdTZdugNQ6gaaQhsK9dXsJxfm6fwNIzx+yypP+hS2nxyLaut0rOXW5ws6KF0pRGjx
	lT7GIVpklUHvm59mcmq813Lcwn3bKF7LPZKsCnVzieXZWZLFpqpFlZG3x5w1qZDEh7E13M8BZ/N
	tjYivid53FnaggObiRADMGMuTQI4fzAQruweLYnWK3D24/qO/aJrQUi7KCWCB52BVnZGXu2P898
	YYU/F04550ufGnoRmF2gN4MRRJN646EZNF7j6WRpJU3koMGtZCchFXRSNuW1Gq1ZoXuxk6yKr1C
	Tx4HMlMGyZ8E3hrYaShaHyOsKdBt6bkMc9oZlKlkD6uDYPtI6LKP5QCveTihC82wOBlPYegzptS
	f+D+e70PmeJeDT6NcuSj/Lq1/mmlkcG+2/xZsD7dmauH9otr1cB5EfPDT1oG32CI27XYVz/Ya87
	7bF2HLPK+MuyZ75nkJtHcl1s2Tc51VBl+EHm7pFzYybD2o4swJBn+ft1hRysAb2KkGTXZPNpH+G
	Cxek/YnOmBnrOAFf9i5jCqA3wfc2e1SjIfAFJKLfjTCsx4bdf3X/vbSC+oFyH4ITv2dMJZZYY0v
	6ZnJp7Z4gkg2ppRRkZLudLknMIf9A2hSDNefAxEhO6aub96qYycnQeKsB1WiIwZ+DUVQBXXRaJ5
	J27x7Gq1mS9Zw244eyzv00tCHb2rIVgh02T1esA==
X-Received: by 2002:adf:e19e:0:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4e4e57720b7mr10239268f8f.37.1797236540904;
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm7866159f8f.13.2026.12.14.00.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:22:20 -0800 (PST)
Date: Mon, 14 Dec 2026 09:22:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
Message-ID: <ax-m6-23pnLpF2uR@monoceros>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
 <20261211171601.2032235-3-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="xhb6qjr3svpxziri"
Content-Disposition: inline
In-Reply-To: <20261211171601.2032235-3-angelo.compagnucci@gmail.com>


--xhb6qjr3svpxziri
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] pinctrl: Add MStar/SigmaStar pin controller driver
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 06:16:01PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/platform_device.h>.
<linux/mod_devicetable.h> already gives you of_device_id without pulling
in several more *_device_id, so just drop <linux/mod_devicetable.h>.

Thanks
Uwe

--xhb6qjr3svpxziri
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfpzcACgkQj4D7WH0S
/k4rDwgAsGCOJJQS63ue84OnPqLqwmgjowKKsWCdMYx2iRQ50UGjVDFVyv0L97yU
rQdlhHLufYIX4tfuKvLcI71EPRqPQA05PtgSJaIrCoqAhOUzGYjvTCDWzWYw0rdN
3AoTgsWT6Ent5df4WeGEa0aMF46ouVFRbFYDi0kxnc8l4xxZ9iqfgZ1BVM9OpnDc
FXIpWU7spbvhmNknGBPyx0zeelABt21wrDza0t4iqyZ0DDMV132oijXYODlbe9b8
yzM0Aw5dJfoiwk8QrekezTxGYdeWovnvb+C0Px0QHhHRoFxRHdaxtBOOAUIk1s3w
wHzCYcikoywI1OQh51Gr1AVvrE0smA==
=0mrq
-----END PGP SIGNATURE-----

--xhb6qjr3svpxziri--
