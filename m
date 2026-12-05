Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463723;
	b=pBLlO3AwZCgHs6m1bFPNGAU7oS44GbrXIWNRs7FLO3CPgSQfebGmGoRAGcGliLQT+xDG
	 CINf0HSZSer5gNg3/Z+fnLKCgHhNF1Ey1zqQuNqlV2rtcPsHzNrd2n/F/v6TFpqczIfUF
	 LxnbOK3bSg361+Z0ACmGwf6fPblPpBpS/sxgDa14fDOwK8i9qWsa+DFoItUWNSc2R/9C6
	 Nh9foCb/EzgqRkR9gLImfGpgkS9DfYdt6qJUrN3E7KcK2/zG1XflsKeYQYwh8vlqRx1KX
	 e3uabIMXA2B6FQMONd+xqWBCg35QkvPRZ6BtFn5tNi7aZPgM7bJ0wAKuRN/sXLHGNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
	b=oQUuBjR8gas1uaXDPC6GguZ4KTQwY2TILva8BJy9x8kDRHH0DldoDbh/LGrPt+bZCUtL
	 3pd1QSi5rvbGllx7ZPexmcZZGwDYyWDhxBD6SW9rYommLT2FoggSbpSCqcotYu3qxTRQf
	 8YmKDAHyWEu6V81+9vyr0UiAj9/JJmsmjulm4JjTWld+9h/lDoJdJUW+wolMz/Xc8l4wl
	 gfOZAZblYp0wTA+mH+t+ruJ1+AZTAYNMSoPuAGws+RbMFTiHog8RYYKToN9eBuWu3CmIh
	 mFXsaTOYe0q/ljPOoInAVUizx1u0EE7fLSV35+9Xl3oTcs7gEXKSGN0F6OI50XGGlqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A0yoMfdy;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB575606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 09:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB575606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A0yoMfdy
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso16046375e9.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796463721; x=1797068521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
        b=A0yoMfdyxLXcdnlWGPl39pJ0PrFAdkp25oHiPaKp7zWyd853W0p8Y0ammFXBTo3uPN
         RLxAkkjfwdUJhT5Q50XXDpjEmMKyz8tao9iIw3/kcSkTABhQwUbVzEAB8Frck3Tq3X80
         utO5TJ/5eM5MoYVAyOCDL/ZWMax7hb1C9QfMaGa2HZaOeJDNWUigdnoBL1dJurvOAiSR
         0+/1gbJjddhwkDi0OQ3pRuLrh27rGayp6bcs3NMWFD+RsHgBaXLwEe0bwIcKK6r5qPYm
         6xo/30o+8tqs/uyKTRvp4dTPk1IRWEHeBuCDVHgHYuI6iITE/jOZJYs2ciOIxtC1obzv
         YoTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463721; x=1797068521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSeGWcK0k0dZLna+R6T/Z23TcS9TZHRtOwJOXSVIMaA=;
        b=Ln8OZ0OosJ1kisgnSdkFml6B40OgQMNXHFSNWnP2OeWTmNSXxbI7a5NIbAWwa9p4Jp
         nTXrEj+rqrc750OWrrniPsE2GanX0+owJ9TI2/iMk6cX5l/VFVM7cdOxYr7DSCZGI7qe
         1ZWtjG2YRK4D5iu2RlKsZgL5MCKv791DRaiJPhoqcY+/Nmb0YVCo5nPWInU2khQxqO1J
         g/sPDZ9SRqgXj16eQ0DRKSSnJOq3gbZ8AckCdg3VgZDVvwv3VI8BgpKoaxr9uobYNx7V
         ImRft1wLaz+gDYiON37udZGNI+VOBaX3NGgAr4mzUdN0No//E5U7vFfKulqsNiX1O/ym
         dAPQ==
X-Forwarded-Encrypted: i=1; AL+hErGf6KUI+4lstq+vq/wmJzEcWwr/S1hHpCDBVO6j8z3MXP54AZWOg2APQTp9WBV6oPDZSBZ32jc5ZdTh@vger.kernel.org
X-Gm-Message-State: APuU4Z+OLe0B5m1sFdU5RaWWKlK7q8BKByKzsxQLMrogEfsOjJbcWH02
	IV5BEOV/18OkRvJihzVYBoyBILjAK+nSgzZTy/jdAp9fMwdp1kWL4aOQ5ch6cROQpFQ=
X-Gm-Gg: AZFdTZdaD47esLeeypGEAAt4k2oVhK+RRHmjpE2w05vmvTvCg32ZABldVofievtfzB4
	u+V44lnq7rJDjFlImZkODVxc8Un/Htg3UaqVBcaTZkDWBht6HqTsBnmZIUIlcS2JtsepMIsuk+1
	KMX84Xq+M/TCfnEw6EeaLweqXZyeVuhcaOYB51EM2PvxCbyomtoz5Ez3yYpYO2nnyKePzOO+R0r
	gsbT8Wz/+rKr2NO7Z4J0ST1JKrOGw/ewmmtOBMCk6Q8Gx7IsH/L1viDDmKs7oBTVsIlv4wXXO9e
	Z9oyxQey1I8hApNrcRc4cVsR+xiNRG8EXcszHBjEpSYI4VOMamLfDA0IaZMLHNzoiz8m3EhmXXg
	0BeLHCAvEsH3fFpdXCafEkS2jxcuYvOeZ3w0FBXwo1tbqxPJzo5m+esgtskGr5yVX1Ag8c0exEi
	vnYAmQDPlBQLxSPJD+R0F/XwWzSeVui14PxG5c+Pv5XFSvMpNc1SrOj63tHXvJKqwHBhFgkWsXH
	zP0uLXmIVGMQFIZNvhlWfjN1bp7ngV3pgB3JGZRMvExJUbQuI1vXXQ9cKG5uC84aHNnvR/3E/nS
	LSjlwgdYkX3oyRq5l4KdFTKxlvUVzOJ+
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr85942775e9.16.1796463721328;
        Sat, 05 Dec 2026 01:42:01 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm26755905e9.4.2026.12.05.01.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:42:00 -0800 (PST)
Date: Sat, 5 Dec 2026 10:41:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: NanamiKite <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <axPbj0CCDLDbnZ5Z@monoceros>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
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
	protocol="application/pgp-signature"; boundary="fjs6tejx4dihn2g6"
Content-Disposition: inline
In-Reply-To: <tencent_9200994207A2F601959504D19340EC540707@qq.com>


--fjs6tejx4dihn2g6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 04:55:04PM +0800, NanamiKite wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id, so there
is no need to include <linux/mod_devicetable.h> (which pulls in a lot
more *_device_id and thus introduces many unneeded build dependencies).

I'm working on removing <linux/mod_devicetable.h>, so it also helps me
if you don't add another user.

> +static const struct i2c_device_id qmi8658_id[] = {
> +	{ "qmi8658c" },

Please use a named initializer, i.e.

	{ .name = "qmi8658c" },

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, qmi8658_id);

Best regards
Uwe

--fjs6tejx4dihn2g6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsT3EEACgkQj4D7WH0S
/k4/ngf/dilSQTYbKjksuA7XkgqDpDoITPdch0CSJbt4rLVqAUXW+kq+00oq13hk
4JUXB+fZqbgI0jcClhC0aXTMYoK26+nLEsJa5PwwWlERbuel4vHajcUhzfUEfjKh
LBZP1m7EIMEro9E3R3+w0YjkqjtKdSNOdeEtXLg7DMfxIFdoVdJsWDpbfPplEaeL
YnDQsu5KzCFbZCeMvyx9IvKppNy62mS+Ub2rfRdh+OcRINfrRz/jlOszhbxghKlM
925yskXmJ7RTZVPiP8rZe0UALnTIYua8oF0p7ff+MKoXDUAH+o9R6sHKnoUGQeJQ
YfzBmpNtwiJagQmSOpzgt9J878wOxA==
=pRju
-----END PGP SIGNATURE-----

--fjs6tejx4dihn2g6--
