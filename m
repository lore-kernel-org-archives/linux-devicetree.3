Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031224;
	b=wiHPMMOa9MnyeqC8VP2AjFpPyYYFuizvqoxHzHw/3zaHWVT+uORkDrTTDVnqgGTzZ4pv
	 cFM5wXEzpBAhJOutZXWfWemioT8R4aZvLZ5ru5x1vpjpY5LDEL3KKkg61Ptl8U9D7pzYC
	 NVrWYX15W2UYVDmgkOi2LGHkNg7yau2YOwrVJ3RGxKRnJuLOAg70M4IeaU/UQ5Swk1oxZ
	 Om4+hjoRfVOcJm3YM1fkqaz35oQxrpXFyl+Rt3ySabAa7qZMWen42zg1emiigZAB9xsPm
	 wtlxs8e3xwUDP0Y0CVV1Kb2OHsyhMlt2hZVgGgwpEYPzMHXvtEdjkNjpfTNfr1552ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
	b=BQ8pLZvZL7gJ99u3wo2GkNH1turltLVz5RqzXnDV6BswjXrOelZspZlJ7dN/9VWWgtp6
	 kwo4IO80GAab+9qNaLYWIVGiWq0BusHkPVSYHmZXP+25cXLyLrGgPQoC/6CcmgFjJyPNT
	 OBJ1on5L3gZmxkwm4pAplNuk7EorvSMIPDgiR9zGKdOckA9q010hQi8u0t5tbhczJkTBK
	 A8y0IM/Zwh50etYdnUhgwTAMGt4Ux0UT8QjtiUaTIEfoMsDKCtJLCnS+nE8taU1P7JsaW
	 xN5y6bHXda0TaVE07lSa3Vzj61VSWLQYoBX0fBSlmDTBVUkWeTWSwnWHsAQBmBZKsjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B06606A69A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B06606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso101966975e9.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031222; x=1796636022; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=cbNOetncd2auqo09tA0f0FkxacsV4IF+/IV8AHq1TOD1sy8Q0r10BnUeYwbJPktzcB
         X6ChX8FhDsx/eE/nZilByN8CqWHKCNa5sfknRPj8ouD06Plt1FPWbWTqNnqmU4O6GlMt
         gsfs/TDrxFuOwAq/VQn0NaNr7svaH6P548DhlDuh8g6IA3AzoGLzn0mwdMx7EJzjachw
         qt3rr4oNyv+btJ56DtregX/aTm1pLiyaY+TEiFiEV3/c5W1tsnvwBzJA3XAxzFg/tGUq
         R4fzYc80eoZJnIGyoAuyY3FwCoO0DiwgIR0hOclrlSVl6L4bDLk1C2kcy85wo9GDhD4Z
         fmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031222; x=1796636022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=MJxhZyGGLKttbcm02puBcv+HZruY9Rdm6kNw1xVOmaot3uSd8Te/U5HDqWgYqc5bm2
         4wtlo/kCrgzv1vNRw1xzBGljqNGwi1uLRol4JF2xcjNkVt51xPUeITzxo//S/FXxDR+x
         WxEarsc6FSJ5jqcMvjcn7uZgdCKTMYq9nJvopKe9nTdEBOamhSjtnCphR21extWlefNL
         weQcatY5lGjwnYemS+49Hjzw9eyPpB0jDgvN8OVhOu43LhsCpx/CzABN7BedgeS/jdT7
         TgUoGJ8u0Bp8HHE1pT1ZW1KXYMXm9WjPK7XYFbneh8o8fdb4OE0LHRfjSYVJd7lQokVX
         G2qA==
X-Forwarded-Encrypted: i=1; AL+hErEy3Nt96DicSf+8N3W+VROxp9EF8cvvU438/Y1ctjtgDJsXXv3D3yWrB+GFVcJthGFwiLUNcLhT8b28@vger.kernel.org
X-Gm-Message-State: APuU4Z+Zz/UDXVFjNGvVPXxzTX1SxkcJt5rlynHKarCIvN73jwYzTTLW
	BCf8aECmj04JaTYlWdMCM7yFLVUy7TGuTC0ymksYMIydZ0zbxqIxvKSU03b4C/E74R4=
X-Gm-Gg: AZFdTZdQc+ThJYC2StOwpwyp4xqO/oX/wRryU3OMTWr3RUPELhxwhp2H6gduiBCX11+
	m/+GI88O7qlc9UQnkfrJdKhP1umbLQnYE1hwQ5IU4YVeDW8tvljq8RFI1qc/HqOIV1sDJU67Rg9
	wvgM9pm0eBhzh/7SOY+Ky56wiafaHoBS7YvL9CWffy0ALKKQYq1kBlZzD3IL9TsvwGUbr/2dQVt
	ExoIMSLhb7s0peCZ2dTyqAuIHconet7EWJV0AWYJQeW1VjZVRS6Em6Z5LlNMLdC8xl622fY/18X
	NPl9GtL4W8kyPcwLWMczaK+1+Od7xNp7g/XYu8wF9xwPu0BfsmkwXZvfpURrAyeE3TkHd6ks0Uf
	3fsIz9Iepn2zoPuMJYZVUmYdGXCayKe364aTdh7CrK1BCawJGhpUCEe0Lfl2cgsKFEELN9Bwm7s
	mR+Bl8l/2VrxySfl9Jsw8Dd0H3LlA/Kp/v33nFwuMb3A1p7GwBcxeJKxHkpy4+QxdO/+lgFg1Pv
	UG4fNTVMuwg+tKeCmuCM5VerIJ0uln/ayKkqNuLRMnpHxi9WRe+OSiVm+PYpiZJCYaMShQln+X+
	xYpe1cU1/D6tSMFm+TG6f6cB0AOCkByJ3S1XqjGRp7ts/j8BcwTHdtDY2WHjLyDRxX1s6kFR+pM
	1OKCiWeImjUpsL1qrj6KsOquUap4lw0FwAPZv
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr669690545e9.17.1796031222076;
        Mon, 30 Nov 2026 01:33:42 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989e3sm64820371f8f.52.2026.11.30.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:41 -0800 (PST)
Date: Mon, 30 Nov 2026 10:33:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, David Collins <david.collins@oss.qualcomm.com>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1BmxXL1y-JYj7X@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="6gqmpodsjyzi4grg"
Content-Disposition: inline
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>


--6gqmpodsjyzi4grg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id without the
unneeded transitive includes that <linux/mod_devicetable.h> has. So
please drop the latter to reduce build dependencies in your driver (and
to not interfer with my quest to remove <linux/mod_devicetable.h>).

> [...]
> +static void pmi8998_haptics_shutdown(struct platform_device *pdev)
> +{
> +	struct pmi8998_haptics *haptics = platform_get_drvdata(pdev);
> +
> +	pmi8998_haptics_stop_all(haptics);
> +}

Is this really needed? If yes a comment describing why would be awesome.

> [...]
> +static struct platform_driver pmi8998_haptics_driver = {
> +	.probe		= pmi8998_haptics_probe,
> +	.shutdown	= pmi8998_haptics_shutdown,
> +	.driver		= {
> +		.name	= "qcom-pmi8998-haptics",
> +		.pm	= pm_sleep_ptr(&pmi8998_haptics_pm_ops),
> +		.of_match_table = pmi8998_haptics_match_table,

I'm not a fan of aligning the = in such initializers, because it tends
so be broken by later patches (or they have to touch more lines than
necessary to reinstate the alignment). Sometimes the alignment is even
broken from the start ...

If you ask me, just use a single space before the =.

> +	},
> +};

Best regards
Uwe

--6gqmpodsjyzi4grg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQvEACgkQj4D7WH0S
/k4q9QgAtXTt/n345SjxFP7FNSYEFuRlMGc+BkBt8SCg0GvpUoAKj6sPgUpSrqBO
aFhW7wKBaAbqxYonmb9i+0JjvpNTZ+DP0xjrWqxez9V0W85i2o489RCNf668wKQ5
fknVMXNZK3K6JK8UFaM0xKdRS44BClOc/ewz+fsrgWtFUCseoKmYLTZuVMjxqyWL
YQ2xKQDvLOzVHHtLTzoEb84fkj4bspslrSf84LPvlF7QuodvjWM1iAK3p9XCSTIt
SEQ2CAqCdF95T5V2cR+eMfzNUHR435JMcWu3Yq6iYfsJDP0V7X4lhXZ39AIFo+Es
BuSiaCCJ6TTKu804w8asiSrDWFUu+g==
=VWAU
-----END PGP SIGNATURE-----

--6gqmpodsjyzi4grg--
