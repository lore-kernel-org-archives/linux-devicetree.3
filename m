Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593108;
	b=GZWoURKSh4ilBovsiQw/D9yLEde/mrU9tdQ+pmrt1tDPN0tDipV9ju6gtrMoBuvrF+EH
	 rNlbPWkk0TSlQmcrGhBw/wYWk/7wikUNuLN6Rn8H2pHk61YpcEk7Z5fyVGLharnmjlsRR
	 ENgLZBb4sdGsvxtBzWX/v6iKRubxYLUGIoOWdTbf4miZVklgU35CFt6SO5SGHVkb7erd9
	 1NNcN2lvMIGsmmlAmNRpVid7yK9CaqmcyGQdf1q+zgLLeFOmsK8rE0Iqxu/mRU8ATUoCP
	 d/TFfgPlrkH8sNd9IZphVEIYi3T4DxV4wz39DdHa+5fwaRwjk2cgbcpf9g/iiEVrufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
	b=P77RpFv6VJ6EokYGQ8NdGQNELVE+uWBIXLtjSBwKhcfOQjzPEJZL6JeQq9U0HqFOOy1C
	 p5Z/cLjGx0CRdPR/Sco3xmYN6QzeJF+4l5IVzedsIvhQl+VkG8Br75ZrPaedDazFKdgbg
	 EHwQhGwO5YHG+DCXTh8mxBiDl+c/KNpbOhmQ9I7yb0fr7n83H9ysfvgPkPgJSsKhNOjAI
	 /Snsmpx/aR/gpaAzmoibsJ5OVgJ2r9wX379/sUmR9MC9ozZ7A3TicEu/y1o0ZNtnDu5tV
	 3kj1oHDG+DvG7uB9rY31OG7TUCCB3arfesgeIdo7Fz9HqmYi7XYMi2AoZ8Fwyuafgig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="mya3/Por";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1715606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1715606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mya3/Por
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so60425505e9.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798593105; x=1799197905; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
        b=mya3/Porzk8w1JPjlvVXS2Bytqk/xTZu5arzCPBExMgcYpMy3dNUCkjZJFTJFX+FcX
         Ji4K15PbfYaTEfITrf7hA2P1sZVzA+0QSOrYkPDmtaccZTfIYMN9imzI+R/fYCmx+Dsm
         /w9Xp5jc7o83gBKlhv1NqNpu3WpWiFKpuyVlQaML6TwK0rF8q3ceGbxmfpf8/VQzRrFP
         sb6k4OlN8RFY0hsoh3T6rvRTwkTDGgAvzHUsGdOe545CixU9QhT4I3YiUSmlv1w4EFrc
         Gv7dafGoPXprAUwi3B7tTMOvcGI9XGX76ihmzcfnR/LqZa8u/U1GhmibvVQuvdeeAfA6
         KAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593105; x=1799197905;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5U5g7qb2ZBCeTqMmSoMQSRLfqxGkhI5ZES/Gkrr8Xjc=;
        b=S5bUjB+zlw+MgR+VTZgBiDqm+Eu2TilyYQ4BbsgjEnsEfEj6x4MbrdI5KvLJKVzho+
         2m+dJU8TbZ3fv14ZW/64OlGlIscccqefzGoXZJZflLRxkesIXQulcXOEshEjguMaiiEz
         tRDavFVVAphQO+xaeFQYFebZO2ewVXj42W1erZty2qlS2dpcMaMllivGxfH1v+oLOuO8
         XUmLN8QurpjHWiq3lOTr2g7P9dGoPCwSJjdImO3LMOSSBqI1HyA1sQxXY3grJ0zENn32
         jkDMxWKdNA8YFTa7stbVrgbZRQLYi+IbSSQyng73vS5zO0Pez/GYSJViT9jAybwXjcne
         /Pwg==
X-Forwarded-Encrypted: i=1; AL+hErE7Olpz5HbyrFlkWRn+TVhp/uxpL7eCd3t7mthR4EIT7HgWeilQsW941HpMs1Ce0foZNmHlhh4HnZrR@vger.kernel.org
X-Gm-Message-State: AB4q+uGuNxp59JthNB1J69/bQc02y+nwuLHgkJCki22S6b/3SUTvFI3Q
	ZWUnVgaxh1gRCgMBtRb1H+bwqCHcwMgiftNulkrb/osrcsX0YOEctD6kF9cNyIGs2JnCa7MUE77
	n2XTI
X-Gm-Gg: AZFdTZcSNVtzem+Q7kZKv15Iq/aO9KTODKVSEs2iOm7bpiKqeRWySxCVERINBrG7fM8
	PsQ8ZYs1COxeXdMdp51znXC6sU1RljFDow1SJGLb8iNxRD54QBb7ewWf+w9i/2GDsYwtAvETNpw
	/41OXmlJrQtXulK2MXWHrvaPuvlyOuDr+uKpzCVW1H8Y2ob2kPpFsrRguiXEbME977zUTIE2O5j
	NBzg0gyOWW8qGuK31EhIrD8nKLuvMwP7ZzC8x1bfvZarx7BcRAbdCWz9OQvuaADhb2yf/z7+2GN
	Frh5UuXzqA1X7F6W/VsPZrEcjIpwZ57GBlUSsapWMf/JH/2ooMSHl2lOPNjjNWdDBi9yJJppUGt
	1/b8su5Gvd9Za1dK+RnAVgdnWA7FQhJLwgRDazXcRK48pGtIEXwTvfZ9LccWv4UEmWhAULxDTeE
	KUN60zuUK9H8a+R0hV40Df55ot9W80Q7xeCgFpJw3DXGigboP6PbLmoq4Eob0YVPfWWqAZyXOMw
	KSy8IW3NLr0hTXYdJ5DnaNt7Gysl0RI0/Tz0bGTe0l2mdZJ6f1X+8HcGehrzefa+521t4X1i0U3
	4cmC7KEcdEW43awYVg9MONUmevd7mn/R6PEs1VY1g3odNPi0W8tkRVnc
X-Received: by 2002:a05:6000:2285:b0:4ef:debc:4031 with SMTP id ffacd0b85a97d-4f005f070c8mr38964165f8f.22.1798593105390;
        Tue, 29 Dec 2026 17:11:45 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm71479013f8f.40.2026.12.29.17.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:11:44 -0800 (PST)
Date: Wed, 30 Dec 2026 02:11:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: lyf98405@gmail.com
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
Message-ID: <azRZTL52E8QFuq7y@monoceros>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>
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
	protocol="application/pgp-signature"; boundary="3yv47jgbezb6g65m"
Content-Disposition: inline
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>


--3yv47jgbezb6g65m
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
MIME-Version: 1.0

Hello

On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei via B4 Relay wrote:
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/completion.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/math.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/reset.h>

<linux/platform_device.h> already provides of_device_id with less build
dependencies added than <linux/mod_devicetable.h> does. So please drop
the latter.

> [...]
> +static const struct of_device_id hi3516cv610_i2c_id_table[] = {
> +	{ .compatible = "hisilicon,hi3516cv610-i2c", },

Please drop the trailing , before }

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, hi3516cv610_i2c_id_table);
> +
> +static struct platform_driver hi3516cv610_i2c_driver = {
> +	.probe		= hi3516cv610_i2c_probe,
> +	.driver		= {
> +		.name	= "hi3516cv610-i2c",
> +		.of_match_table = hi3516cv610_i2c_id_table,
> +	},
> +};

aligning the indention in only 3 of four cases looks strange. IMHO the
sanest option is to use a single space before each =.

Best regards
Uwe

--3yv47jgbezb6g65m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAms0WkQACgkQj4D7WH0S
/k6FZgf/VZPi2/it+jhkh4x/s6oqjmtN+y0bpgkPW2WteF5FrH60U6gCzZt7+jJk
xjuaDFMDR/kt5kBTcYEcU4KFJV4yP8dsg1WzJ9QKQNPi+x0sx7NoTJcN4CYjgUY3
eTlCqXjXJaqqtn0wYvNAG7uHGQR8MtEVuSlOFNBjBeud2F16nbHamfCd+eMSKEYd
LzJbZOizUk4cMuqnyhrh1RBZvUQB4j9Uv+abErdKfn0J+gqiDVRRd1N3VqdpDAa1
oxiM7foLphN8Z9et993fvxBrcBA+DD6UJ6ozAzLXTSkyoq0TdBVExK06eqmibmdi
SULpR21FXmpQgwcbpQr7zDZksJTjUg==
=fw4t
-----END PGP SIGNATURE-----

--3yv47jgbezb6g65m--
