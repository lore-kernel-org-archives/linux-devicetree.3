Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234546;
	b=lFB0iFK3LAb+/DzbGFrePuzwKd7zRSMlBJ1AWTpX2V/9nCJms4wZPxtX062yoNo+KmTg
	 0BWHVXmrsrNpvuHSKx3D+GBKmRtZIz6OBP4/k2U2nLenuwNPpeXZj3EgGnjKsoFWfIcoc
	 1LSLT6qe4ooeFlhmPnr77N5smXrGrM0b6uah/wCJ0vIWML3WAj1fu+uCun5apDaILgnl3
	 L1GlvXBAEs2XJ2CI23OVhEg4j2MQRnXdEh/VQ49xXoSA4WjYYhwCdzRuG1ZDvo4RQlRhI
	 2CVkaOUd1FrHu+cR5sGNCd2/fUVkdpsOKFEoQpUbRNUFTQlX7g3yo4+gZT4wdI6yXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
	b=hQcwt1KAsw/hhsjldj1QAw+YTRH0jll+TNA2wCrTy2k9CrfMVhgrGyo6dfMATqd7YzZ3
	 MB7wS9HvaeKLiXrBTrAND6zRMH4MY4HwrqANNr8O8wzV0flNtDgSPZuTPdkj/MQia7J4/
	 10+SRkzbzskzJJVTSz4zjTnDBov1QwgDL+P/RS4sczE8hK6UewKR9LelarjJG0AObRk6H
	 7HQbAqumtLTs66Om2gyamuEgTw3foxW+015KU7s9XFURPYOlRqAJq2zS0f3pMTiRTOFtg
	 ny/QQ7E+DkcRKEw2vkNMORIvZ3Sd7EUY/We1lyy52f7FhTHWhU6p9NP8yTIYWgHPYZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0E2606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2025183f8f.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234544; x=1797839344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=WAWsntOrgwBRp0daVeOqBH0hrFejLFkNpOKF4JKYs8mwuszVJKPek71xqhDESDMice
         PQ5muFA91DTIpDkPyDn46XfVM3uRT90Wem3+IUO1RdHFK9wLNTne/Qld+1ZreiRy1os3
         ha6LMIVt1VjraGC0SrkobQ0wfvvljSGvJ/mzmtIBNM2QnEfqu4zQq16WlZzYeMU7BV8w
         neM4OPqeteb1EZ0i7ehskF2vDFbq9tgU9g3GBKmYWgtK4a73+qIsmGs1ScEMO4YxRBve
         n/g9Tb/XXUs8ghTfaXjsbMDLzz29INw83i0LpR0K4pPWG1PO07Y+IvWsR7BSQ1o+gAVQ
         EJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234544; x=1797839344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=QWLnT+cB9lhVp1g8sxM8wdUVNrpbd1+gLI71Zd2siviElTsNnotDeOeBhdyRW3Ygko
         75HNlmnakkEWDDv4kmB4t0PMQKWQ5Vq1DMpDr7GQl68Pv1z30BN5LsNK+kFQ8iV5y0/z
         O3LTmnDZ/poGa4Q/0Bmqv4IstI5OhFbVIDTHhFUA3lF6Q+clOqYxUAUrrdng1G2ky03H
         5zXolMt2QOkIezfwlmV8wHAB6HTUcv+Uj7WTm1fkheH1MZCVzoJ5KqFYmwisJaSDd1kS
         V8NT6rGo3PljdoY9dDcMULk17FxRSWF9XBJ5j+d8unFLl8XqANPDKbRkmQEFZaPbPoLg
         PPOQ==
X-Forwarded-Encrypted: i=1; AL+hErE2p75k9MCphAthCIbj8Ll7x1ez5XSyB2oOTVGefO1m+dVSvCIh+8Ce1SDjBKzOkB8j2HrPLJQJGssF@vger.kernel.org
X-Gm-Message-State: AB4q+uHK/hqf9Zz1xTa31BbWTrYVYSp3ZLRuT3c2rr7ogpmRn2uA7hzZ
	N59RneROHoN0ZUH/Kylgdquj9I2wbk8TSA5iBzT4T4QXPNe/a916hHi8pK53l2X3cj0=
X-Gm-Gg: AZFdTZca2B7iYQ5gJjAJ9TRwwLJQKN7b0c0JkkIW6kocpyhdyvwvZbBEq3sHNkGO1vN
	iEvx94ygLW9LsODDgJQK241MCDnBE03POpAnX8Nd2AdACuircqp7ZNtAz7+KRMkYm94SNoTRjsk
	vw4xO6VKHLCgQbf8vWjvct+WdfNtL16ZlXKTEzhRBUodPxm+abW3b+Pmkl+Jd9TftMJRUX0f3YG
	jZqdgmh9cjaJ5wjJSJ5uaP2XsYCKtqJQIMB7VvYvfBKe3knq3ezSln+KL1yvl9YIoCyf+q7xv8I
	zRm4ujX/bocmFKSLY1MsBkh4rzMbPFI2Va8KptTVZguzGpZcBiM3O3wCOXUyfEzDpF1PZS85JDH
	IcXf/p00mhEIZvKUQk3qMA8/Ky4jiB5uKtVz3/m2aolANjZkBXCHlPhf3QOAVX0QrB/WlinO36b
	6fDljRdJZjH9ncsS2hgJ3yTzjQ3+sLxPEt+nQYf9LN18pFv7LHyU1NUkzM2IKhk65L2VaKmBbOl
	LIlPe6HPzYwyApiCQqdWWFPqDnw530GO8Z8zQqCOCgSrKQU/vbXRL+SMnthRsfhvPSebbdZq38X
	6weIIvy7aSrfBcJqDKHtzfBuYGOZbW+ZitDE6MM8J0TL5CD8i4mgc2mTwAJU26jnEHBQCIE7o/U
	1vXCIwbr6pu5OUpUFbh6WtZCMRZ1nmr74JGb1Ow==
X-Received: by 2002:a05:6000:40c8:b0:4e7:4fad:79fe with SMTP id ffacd0b85a97d-4e74fad7d0bmr2582296f8f.1.1797234544163;
        Sun, 13 Dec 2026 23:49:04 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm8193528f8f.28.2026.12.13.23.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:49:03 -0800 (PST)
Date: Mon, 14 Dec 2026 08:49:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Eugen Hristev <ehristev@kernel.org>, Chun-Jie Chen <chun-jie.chen@mediatek.com>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
Message-ID: <ax-fCPykuf7e4RJK@monoceros>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="2afcedp45ecf4wqz"
Content-Disposition: inline
In-Reply-To: <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>


--2afcedp45ecf4wqz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:03:40PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already provides of_device_id (which is the
only *_device_id you're using), so you can just drop
<linux/mod_devicetable.h>. This is needed twice in this patch and also
in patch #2.

Best regards
Uwe

--2afcedp45ecf4wqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn2oACgkQj4D7WH0S
/k4x1gf/SNq2nflZwi/gYdjGZChIn4yLgY7x0NXisbgMijPkTSSYYMBEd5tZEPTP
pOeYn3ze34fgWSXAI29KoktVEs8P0pVlkbpQMfrmwm72INa7swRbMcqh/GY9xlfI
1q23NXvqskCBA5W+SlVoo+tG/f/4y/l9kbLTyqY4hxAV7B702j6sb8CDpl2LKXOv
Ar/pr4sHJt4zS+oX9KiWfKuyhUwt8vjhDGG9MgFxBeMZbvpvCfqOGv8f8tpHFQOr
enA+FeU3PZuMC5PK/GfL3DudxafZmuVcewfoAxVv/D71gFpkWLM4S5xTkIs8w58a
FEtnvCMJLaHGRB4chduOwcJFuZVBZw==
=F0Hv
-----END PGP SIGNATURE-----

--2afcedp45ecf4wqz--
