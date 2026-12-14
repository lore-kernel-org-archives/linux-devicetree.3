Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236240;
	b=1PxGT7OSzHDrwI/VAzCCSBCRV9q6VmJ3PNnObQFBmGMf+JOwQUnQ1tQrZ1bYnTRI5KO8
	 mzrETk1ZALa/+aDpsD3xjCEumRTDeIfDAJvBW+2a0YdTcw8X1u8IL8t9ijx1odcQ2HcJX
	 qwomzWOti5vN3vzoh5Su/hihUAlZsSJ1kjhkDVaBMxTNJJ9jzJHEZdktfOf25XSPM69HN
	 YI7TjZtQwzSoL1VMo1+is5N7iPSZVBu9LYDRnCC+lNXDYOLRNz77SYAa4P59y0uYA3y5f
	 nnPqaqY+XRx6r5PAUYzwm5/L/68pc0X3lllYbXdUZeoV3MoV9ShHBauOLxboxXRhyGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u9/s7agUNxiWbyhPEiPOtcxARiH8G7ntVLYTbE8SKCI=;
	b=aqmb1d1uJ9nzkeC6Hvrbgm6yuRa7Fky6xcMihmSOz5lg2/reP5J6stZXNXG1LUlgkEm8
	 vavL756rq5lBusqHQVgXorF1rnrk22WTQa3WNsTc707F3WtfIYvjM2eTHBP6yCYb0/bkz
	 fPuBw0kSvwTaG8x1oDn1rE5OQlH5cejnMP+t4/b+Wb7nZlCr/LKwUTX1rAJk2sJ41dWkx
	 ecQcPMOMd6bPQKvMP/3OS2D2pI4IfFzJuSlkSyNVmzjY8PtMcQbNCd8uUCPzoq97gu/3k
	 RFiKYCgi/MDlWk1d5tKMJV28FXTCiZN8xOgmNTRBRD13gQHa/qBgdHFMws8O9K9xmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CwiDjrPu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E389606A6A0
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E389606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CwiDjrPu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so4816875e9.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236230; x=1797841030; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u9/s7agUNxiWbyhPEiPOtcxARiH8G7ntVLYTbE8SKCI=;
        b=CwiDjrPukUYGtbJzZ8Qc4bEz1hcqhNvXvbuqoi6uVO2i94BBcaJk0SMtdGUx2lZFoA
         sKjPbclEBEHNnb8B42BY0Lz99+UZciCdk/7iSYhJbmnJlNJMcR593RAeJ5Eybd1fLJrW
         4JaHVpIOrHkTMkHRy6z7/081RDqdOqOxSSd2SMwt0I4UENBgktWUT5S0p40q1XAK/I6i
         DPQyZ2EXYUc7HmfLxHWNnwLgK9WG3JmH1A4/1qFr/J0Rwu358d+KQdPnNJ/HSiaJM9EP
         qMzqw4oTeP73px+itVijpa8RlwH73oAM2bA9/UTbd8SdpT/cVsOMl5Cf0PwFyAQ4nNdv
         oVsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236230; x=1797841030;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u9/s7agUNxiWbyhPEiPOtcxARiH8G7ntVLYTbE8SKCI=;
        b=pT93+56IN/ZTZa1of9hZQwDnnfPIZraR9C8Gm+7yX/2LCSosHJl1wlgZHKChQkeDcX
         z1nAdkA/NXAWC9ZwgMsBu1L10Av1JnMtI9/LodZqJvdpGwCrDGXxYUttUM4Hy8By6a6c
         em2lHZwmxObklvi6CDMvNuRAd0/qJBmB0l+gEgtzNdmVgY+squ5SmCsmHZHFFqHBd0JQ
         Jd9jlbwX4K09VNz2pTzplzR+NHP+6UEoVMkYVfF4GNWllfmXa9KHtv5uZgZNMVmB0Ftc
         BnNq2PwNLPdVKFi0CJkUCIvPYLX59V/8fz5Mk9d+tO8xClYolQs2xyIFA2oxOs50Nyql
         kXgw==
X-Forwarded-Encrypted: i=1; AL+hErHShbuM+obrD74922hFKE1suLYc7+MKeaPggRwqzBWYhrg5WjGKOjLZBwaUvKks0srM4zI3bMHDFukC@vger.kernel.org
X-Gm-Message-State: APuU4Z8iUS/KmXjehnfjG1TRSTfeMABcX5SPtWhq6nHmGR9ZnJw5XRko
	O7Wch/WaYUWHFAaH5jsYTOFbJqXR9O1x860KTtbhZMz01Q9MoC7Qmwc5LrSwYDGdcVU=
X-Gm-Gg: AZFdTZcfKRltCm1SfBJvOQky7keAAYklUSV8eJ4LREbnsvOSXx8ScjLcgR8/04JYnm1
	TQBJLCXLV9ggRhWOTtLwTHZbmmtlb+d+m3WSDBBmHchqAYJz29UezI+m9T0cqiMjX/WZb3HZQs8
	4RvaaWVHmBtWdDSQkDwcsbqFPDDakeWvEv0MPwVlckh7Fxjpgcp0k5SPWUrHjgc507etK2XUe6g
	m9BNEbKHXy20gbVedaBu1jkIvt4MN5pSNxa6PxKep1mLQ4yq5z5ZumLvirLWLWdiXceB8HSSMtW
	YkURs0aQ2vv+5szdXlgCRRzg3S/Eabba4UaceWW1S4OmhJRt9Nr/43ihD0cC5/RCiGcuPmA32SK
	MsfTQovOSzGV6PxXn3i9d1cvkMvO01sajS/gTbdSJaTehvzA0ihIr42qm1qCTq0dPJJzihGaXrH
	JCz4XdSKkcNVuIRZEr744J4cnK8IVvkIeO/EY8siCLE6bq8NFclOzLg8AdSER0m9D+rE8f19ZBo
	zl0owMkJiQ1q6Nl1WOLtGXvCF1eT5+2cWe6GNkWn67XMf9L5pfYLtkIv5Vux6BX0KHd76bqom69
	JkyzWshtb8D8/aDo27XhGWf9fvw0vV3StLgrYbrBQHo/NCG0HWMq8M8PkRP0SmcLvBjGFlQgsrb
	QYZ+bVucy7AGIuA+qnKu74wVud4A7j1GuNBvi3XQeThu/Ajkr3u6FQhu56Yw=
X-Received: by 2002:a05:600c:1396:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bc34d5ff0dmr113408825e9.31.1797236230441;
        Mon, 14 Dec 2026 00:17:10 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm186524465e9.4.2026.12.14.00.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:17:09 -0800 (PST)
Date: Mon, 14 Dec 2026 09:17:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: shashwath.manjunath@gmail.com
Cc: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] ARM: apple: Add S5L8940X (A5) SoC and driver support
Message-ID: <ax-llD-udvzTnj9W@monoceros>
References: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
 <20261212-b4-n94ap-dts-v1-3-4b9006995990@gmail.com>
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
	protocol="application/pgp-signature"; boundary="grt3ymmbokmdcdom"
Content-Disposition: inline
In-Reply-To: <20261212-b4-n94ap-dts-v1-3-4b9006995990@gmail.com>


--grt3ymmbokmdcdom
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 3/4] ARM: apple: Add S5L8940X (A5) SoC and driver support
MIME-Version: 1.0

Hello,

On Sat, Dec 12, 2026 at 10:39:07AM -0800, Shashwath via B4 Relay wrote:
> From: Shashwath <shashwath.manjunath@gmail.com>
>=20
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>

This patch requires splitting and a commit log.

> +#include <linux/mod_devicetable.h>

Please don't include that header. I'm about to remove it and the bus
header for your driver should provide the *_device_id you need. (And if
not, that's a bug that should be fixed.)

Best regards
Uwe

--grt3ymmbokmdcdom
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfpgAACgkQj4D7WH0S
/k7bYAgAqig4NSoUThe5eBBJ5YU6oqOHa9GqGBQ9w69EowSG9FlpzBhM0qCoX410
e73SYyyAbRrBtsRktwsajw2Jr/nSZgf2zdeBfsCszM+I3eW+O/E+qZ0mPxa7NlhS
uSbxk7BcESjZ7zagI8YiZbLB25z3uJ30h2rVvG7SdNnlNwtw5JG2UNBvJ1PSQg88
GUS5acrhUk1MnSiaWxoylVzAhSqwkzxr94UY9l78HU/CUft4xgzQgmabf4fTOjjK
SngBs0XmZjO14UglSKxaUxPQiWYzQ+GMqwbBDQ5PJDdMZ1Kp5YPydAmTufuoD6n9
xbsqt9sDZBY3kFv5fE7kgMcJMpyjIQ==
=+/pR
-----END PGP SIGNATURE-----

--grt3ymmbokmdcdom--
