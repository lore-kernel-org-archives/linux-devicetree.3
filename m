Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841226;
	b=4P9fGGg+fgVOkASv4WLnegfxXIA5CrN006+RwZmgl1PXghh7cJbPUMgUlgkzbV9vw6aP
	 3NG0Isxn+OID7fCRozIIEhI6iOLtIuuZh5RnoQC80SvqOP7w6ElEgT8J2ulbDVtiyv2V6
	 X+AxT0sSLI33l/4J8Tx+fjcHrXR8dJu7qY3arnmSCAZggsf+GQ+7xd4AQOlJtaNWTRinM
	 IoTZBgAZoCjKScjReZoZzCC56Lt9tZwELyOlzEpVEt8t8xqRoo1fkwmjOUD/QDyZwqFcg
	 CnGMjuEwoDAjzFMUn8VAgzAE4cvUKA4j/Zeav0FPr8qDnaGehqMICC0eCPbB1JEeCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
	b=vIyTU3g0JdDL/SfFzpNJCmG+DaPaBq+WzOPXg5iBTto/K0HIJ7eELdvcY1r1zP+oLS2c
	 zuxMlpX05IDh3PYk5/eSgJZ4uAdTf6yA+regi4Xxsynqf91QafXYpm2PtFf71/n+l/ZSU
	 r1levQXqH3D826fJT4abFAa73OewO78kWSXCoZSIEw7OfLi7m+DUqcNZxN5zzok0eIDuh
	 v9eDYqjSo0Zk6NBCzXOYLlat93XA1GCseLaPi1SPOtWQBCYUlY4ix5P1ZOTkAS6OsQERD
	 GScUEWVxdM2OpaMbMg4nnYlfEQA2HVEpWXEcwIz7XAho3q5XhXY1fddrD089TlgV4Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7BD606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso39127045e9.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797841224; x=1798446024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=AwtiQXWWb84Yt2PElBc2CYR0aCbhi2PajFbByIQwAko0q6E70cpIMi230P8SvqpmsD
         Iw00SCInoRlhFnfaD7M/40T3E0Z0uRka1mNYPxjpu60F9dh7XEdWQ6Dor+g5nns/CUkF
         aG+HSNP7F8WH++Hxjt197cXmXe+GZK2gB8Wldmg2mtpi5auQUCZoJHTLNBagmve7r2nk
         SnNIHUhtLPg35D2TtWrOpXxUzNeWYAY/8R7MF6Ax+Qa9RY7lwsyIjY5x0aHRb4vxNBfw
         xFUHiuhKaSdMf731hS9oyzV4PYaArwCCKy0pykmBeDoO+wlULz+f9cDEFB/NhcXb2YDM
         My5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841224; x=1798446024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=1ZuLhFBEGvYL+qtiwz4T9tRRry7zmDxwOzqjjB5vrpvaW4vrfvM8YnQLR/PLqOxXcB
         I2HddESir7p4Udffel51/dMCNCZxW6hnIA/IqK/K6UZG9dAuuoXb2VRbDKbjE1kzxVaw
         OXju5xnLeG4a5tAAVWp8seF9Epaio4zi8DAGhbSgUWZZSTC+IhK/EsQzRniFF2O2rCgH
         fzoBkzr+IA3TSJ+o1PIdoEropzpclZiqWfp1O6/QA9OefC4XyfYO9fLJRs7WO1t/vLJv
         Ek4lX4d3XfYqIjrpd/8u+3wCpMITXGCbzSUGLLBT8lo4lOGGKRvBqsgi03+4zx5nzFcW
         SQHQ==
X-Forwarded-Encrypted: i=1; AL+hErETaVRgnAva81U0TpGI5Hrr0qpbK+okyOcePIPqdx0uQyoFCs4N/JnNbH6qJ7qWh4sA4FpDFp9bhHsX@vger.kernel.org
X-Gm-Message-State: AB4q+uE8/e070/D2XrUMGzGzy8ZEzKPPAx12becDfKBGNKrXhKO3z+mo
	ai20ZgytNShF4Qxb4b6Y52LGria+dl2g4KJIOW4xjxAhD2kbayIlHcZ/kwDVF/REbhE=
X-Gm-Gg: AZFdTZc93gS/Xs1/+AR+i7JEBXUsPLkphP6PV1L3U7oN91Zj4yep6xyArK31D/gy/C0
	sIQ+PwyUDuwwsnyxs8B1VMrtzrYZRO2UTbQDuYdzYhKudAMObmkdh0n4Sb8cq+PWsU0EJERnZq+
	Uif8GWpaiaKgOQZGVBVMkGYCPLpe6iVJp4Q0S3m29kNZuN0C1HMBmtzox87t+TXxRZEqZ0Ctkdr
	k7tS+vMGc3Wjs3ByNBWgGga65plwPYblfWB2czFdhB3dZgG52AR6i56/9RnmGkQ2pDKVxe0QKhS
	egIqCAaytGrEGgKtqOm5cpa/1tiEFtpPd2uRRlR8pfAsIK/WW9UNIUt2wiCk8sjpkF58S3E+7V4
	MRN0irRrDcf6nEeGeFOLQdzXenwPASFdcZWpQS1oavvUOpbjHHaQzzL6R35yfSq9iv4+N9yasGY
	gNb89Vke4Hmu+klP9baOEvgoZBilBjH+gTGxz5sqULWUUlEPRF+ZvhfGoDuWjvYCx8RSRahOt8Z
	1KTQXrtXaeYlW8CVOZLIAbDkiZqMS6364IdsiwY7ALkc7l0H+kWXKzkwzMNaqUX7XnEfB0mPw6v
	kMk57+2gcZ9CkbZShxDm95bRq+E9MOyzaX/YhRiamOkJl5K/zpii+9SEdhCocbTKPMfxGVBtcmc
	rLyuOYDDOgycHdKr+v39HEqBasBD4T25rckrD2g==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr79316745e9.27.1797841223733;
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161615845e9.4.2026.12.21.00.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Date: Mon, 21 Dec 2026 09:20:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
Message-ID: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org>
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
	protocol="application/pgp-signature"; boundary="vwg3urcuurkxt35l"
Content-Disposition: inline
In-Reply-To: <20261220222937.3460442-4-alastair@d-silva.org>


--vwg3urcuurkxt35l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as that introduces many
definitions (and thus build dependencies) that you don't need in this
driver. <linux/platform_device.h> already provides of_device_id, so you
can just drop <linux/mod_devicetable.h>.

> [...]
> +static const struct of_device_id sun60i_msi_lite_of_match[] = {
> +	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
> +	{}

Most of these structs use { } instead of {}.

> +};
> +
> +static struct platform_driver sun60i_msi_lite_driver = {
> +	.probe = sun60i_msi_lite_probe,
> +	.driver = {
> +		.name = "sun60i-msi-lite",
> +		.of_match_table = sun60i_msi_lite_of_match,
> +		/* Power domains cannot be removed if in use. */

Is that something that the subsystem should enforce without every driver
having to set this flag? Is this a good enough excuse not to have a
.remove() callback?

> +		.suppress_bind_attrs = true,
> +	},
> +};
> +builtin_platform_driver(sun60i_msi_lite_driver);

--vwg3urcuurkxt35l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso4UEACgkQj4D7WH0S
/k4ouwf+NCNTlsNUekQJK0XNHRYgAQMR+37mQ578y3n6hcNA8pvK0iX2//dzATzY
86bD+jKlCwJ6a/oNamm1qbUiXPoFDBOSe7344T8F9Ciak0X9xSVJsbIHrxiTM99U
6mDOwYINhf2EbpLbq0fXrDT9mwmoqIsn8MmJoIP48tqHSMi6YyOT+n+Nr/VPJtaU
3s7lzoTqsBoiHMfzQdi5s8k609gRJif5EjYQd1wSltWuBnZ+h62z25OtAL0178JU
Wx2xVTKaLwfVwo7Wsbg/1nSBzzJDuvgjVzs/BbhoJVqwtZbv1iS+3K5vvUjDa7EI
KOzJnYYEE7aAGeL+bVxzfOaML7dOKw==
=3obn
-----END PGP SIGNATURE-----

--vwg3urcuurkxt35l--
