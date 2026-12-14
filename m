Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235369;
	b=dyD/GF2s7LV/5d55lr2DwZmd2OOmXEFsHrDR6hwTeuxeE9ISHuV+ZDc+I2RZhvBSrdNN
	 t1SxGsKLoAVQqI8cM0Igv2UQbMY2mjly3bfDQ6ZvpMRLs1cCWiG8ew9RH7KUMjRsoTEXZ
	 Pk//eVxbOL7jzQ5/Xw5/to3qmUPBLGbcelTKB2ecjeCw2mmYIpV4jK+Q4hswSpnvX9nB8
	 K0qSya7GYUXV2T5LWJZtGRN+BUnXBVGbiATGExBF2cbPhyeT/LpIIQzTk2dBg6VDoLTiv
	 pipZQt8/yotwGz9NsNm1Zbq1CAzXnpYn8ibT8so9xaaLbjur+73m7BPUsELaZxoguFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
	b=VaB3qrdmNcilaZWt2nE82LBExupEjIeyHDQWoa+cqyM9lwG4GG710fvFvv8yjn8QALDs
	 oiwHJ6Weq+dtl5EiiCoKVs0vWucDJv2wvvL+AXBWvTGPGL5LEzRE9tsooxLCSDrnshOHS
	 TR1Q2T+16XmPfiAXCKfz064HPDUAzRxcgxdzIhUIhLzo7GREpRdWFPBBk7O0djRQi02hV
	 FEieeTd7U7I8E5P1cri7id+HDcKBvPJPtbTsUddXX/RdhuhM1XNTQOygl4emcsM3FJ9Ik
	 Fv3lD6taz3OO/xYnG+d9vC4X/1+ZtmVYp3J/Mc3yqPbJBdjw/yyhVJubBYPxSMI2ujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lsoqj6WU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF588606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF588606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lsoqj6WU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1615911f8f.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797235367; x=1797840167; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
        b=lsoqj6WUf2rwMPkJMRfz7ouRVuRvC/0+AnRITsOaPzdlc9mXJxj6mRUcP00G+H2HOu
         dSHZw6GHhQJlrFZuNg1UcIXpgug/ABShoQxnVSRvVazduY3eeMNxOudtnxxFVqoR6NL0
         uJTH2nZ4W83ZfHtrVWLdGVjlbF51ai8w7a9y7InHrvyYo9Yarl9kVIEDtebCsxsfwXrR
         yMKfbxaW1QlBwq9uyIjCsMblcwzQc7MkEfpzRvUlWGPvnEXbd3SIUSRHxeN0uPFuUth2
         aboFmcHoyxfFfPWP2kd9bmUKldbXjYrR94YOE/y1fAMJgkqX/+lWZye7TFgtWyxuXzmp
         VYTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235367; x=1797840167;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
        b=lKsrVdALXWx0oRkihfB6d9RQn4zm+hV4XDZbWRa966N5TUsezV+xaLV4U8vJl+HSlZ
         7Ud3L+slpw1dMn4lki8iBBE3OtYeocMS9mkVkQWXE68kcSLSigEt4htQfak9UO3Gb7at
         aAjiqaIGJlCpMe2px9uRhkkISoVVZc8LupVhENAU5a46JGMk5UhfDrnvhlCbLdEPfsvT
         vohKtpMyw8ROecBJSiNGeTLWU8PAMber74LbWpLmy/lCQVUYcAbNEDSHt58tdWnz+zRz
         56IPW7srxuHens9m2bvxI0y70b76or5zi2BuI/DeSTwwUrAK1m5DP96BbjB34C8Zf+TA
         5vFA==
X-Forwarded-Encrypted: i=1; AL+hErEa1QnylKDkc8HQnNZlpKaS3dZiQ8x3Zsq/a3RBglyFgPUZkgSFgeQYj2Jwb5u8D61Klci2zBMd9mp4@vger.kernel.org
X-Gm-Message-State: APuU4Z+cBLXrmjHtkoX6aci0jyiFg7pBIdMWJ+HyKCYCJJWL7T7WsH3k
	E5Hc7+L4vKK6Hj/JeIkfBLp4dbCOvjIrM+WnR10dCyQyi1OwuiAjF1lFWvOabCInZls=
X-Gm-Gg: AZFdTZeUglzLC0pE8EPAA/jAPiCW9YZlZA0/utgGdN39UR36pAUkcrbQHhYuXiMjEnY
	sujM/wpz3TuHjba4D1O0UKODnw0FE6bHLAEYMquMRv2xDno40DaMQGJRll/ADzbrQ0l2Gp+Ersd
	z//JEzNOJdO8N1fOa0mLvpwlWxsyx/9FDWyqCAwABn6BJ8LmuNqJbggjZQ3vRT9d2xdXdPC4bC/
	Xbm/0bu9T0TSzwDIMzPypvwfuXeiWOM8ghgs0l3UMZ6YYfy4eIzBdVrj93YfAp9haav8SXYPbHu
	GDimUQgsTxeXr8oDeZSMppkq2o9GA31d9/BVGLS0sTg4UaQbqwEIrUj8A42v2c/MAQQxw1ppp7T
	f5mwxSwPdLSaMDoyIY8zgj0SQodnZy26KyTB0j8J2Ljoqi26gw1zsVrn12Wql4/DYZPkQnPqloo
	H4Rb7LavK6vKmjsFc+vPzSdD65duVsMbfN0Cb1D/W9wp1wwao6B7JlzGgAKd0Uf9Cawi1OzW/ZK
	tkxVfG6fxcBVWKtSxwW9T8v3i6cVMdFfbZJ5opC8cYXBihbpCnRYnbTJilQZFaJ8n+mgQ1Hvlan
	YVj7D7KUOwzhgRrEP7AMpuUhpLDCtHWFreMV63LlnDQX4lQRjUTJDAOKRrtJnrWzz2vPBPgGEtd
	/8o1RoBR5hKuZxtx5yTTxFVH33jxuojr8C6VcBbR+c2WWu7nWTfYskSs7MY/U
X-Received: by 2002:a05:600c:3e1b:b0:4bd:46dd:e65a with SMTP id 5b1f17b1804b1-4bd46dde71fmr57152335e9.26.1797235367230;
        Mon, 14 Dec 2026 00:02:47 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm224379535e9.7.2026.12.14.00.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:02:46 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Message-ID: <ax-gSPRxs7ciTZ1M@monoceros>
References: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
 <20261211153336.1657776-2-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="cc6cfdivsyxy7bhp"
Content-Disposition: inline
In-Reply-To: <20261211153336.1657776-2-angelo.compagnucci@gmail.com>


--cc6cfdivsyxy7bhp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
MIME-Version: 1.0

Hello,

On Fri, Dec 11, 2026 at 04:33:36PM +0100, Angelo Compagnucci wrote:
> Add a driver for the clock generator (CLKGEN) of the SigmaStar SSD201
> and SSD202D. The register layout comes from the SigmaStar vendor kernel.
>=20
> - Each clock is a gate and a mux in a 16-bit register. Register it as a
>   composite of the generic mux and gate.
> - The gate bit is set to stop the clock.
> - Some mux inputs are MPLL outputs divided by a fixed factor inside the
>   block. Register them as fixed factor clocks.
> - Two or three clocks share each register, so one lock covers all of
>   them.
>=20
> The CPU, bus and memory clocks of the block are not registered. The
> boot loader sets them up, and gating them would hang the SoC.
>=20
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  drivers/clk/mstar/Kconfig              |   8 ++
>  drivers/clk/mstar/Makefile             |   1 +
>  drivers/clk/mstar/clk-ssd20xd-clkgen.c | 192 +++++++++++++++++++++++++
>  3 files changed, 201 insertions(+)
>  create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c
>=20
> diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
> index b9bcb5e028141..b9e9194263559 100644
> --- a/drivers/clk/mstar/Kconfig
> +++ b/drivers/clk/mstar/Kconfig
> @@ -14,3 +14,11 @@ config MSTAR_MSC313_MPLL
>  	help
>  	  Support for the MPLL PLL and dividers block present on
>  	  MStar/Sigmastar SoCs.
> +
> +config SSTAR_SSD20XD_CLKGEN
> +	bool "SigmaStar SSD20xD CLKGEN driver"

This cannot be tristate?

> +	depends on ARCH_MSTARV7 || COMPILE_TEST
> +	default ARCH_MSTARV7
> +	help
> +	  Support for the clock generator of the SigmaStar SSD201 and
> +	  SSD202D. It makes the clocks of most peripherals.

s/makes/provides/ ?

> [...]
> diff --git a/drivers/clk/mstar/clk-ssd20xd-clkgen.c b/drivers/clk/mstar/c=
lk-ssd20xd-clkgen.c
> new file mode 100644
> index 0000000000000..d857861601c40
> --- /dev/null
> +++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
> @@ -0,0 +1,192 @@
> [...]
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/clk-provider.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/io.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/overflow.h>
> +#include <linux/platform_device.h>
> +#include <linux/spinlock.h>

Please don't include <linux/mod_devicetable.h>,
<linux/platform_device.h> already gives you of_device_id with less
unused build dependencies.

> +#include <dt-bindings/clock/sstar,ssd20xd-clkgen.h>
> +
> +/* Input clocks, in the order of the binding */
> +enum {
> +	IN_XTAL,
> +	IN_MPLL_432,
> +	IN_MPLL_288,
> +	IN_MPLL_216,
> +	IN_MPLL_172,
> +	IN_MPLL_144,
> +	IN_MPLL_123,
> +	IN_MPLL_86,
> +};
> +
> +/* Fixed dividers of the block */
> +enum {
> +	DIV_MPLL_288_2,
> +	DIV_MPLL_288_4,
> +	DIV_MPLL_216_2,
> +	DIV_MPLL_216_4,
> +	DIV_NUM
> +};

For my gusto these names are too generic.
drivers/spi/spi-amlogic-spisg.c also has a DIV_NUM, so looking at a line

	struct clk_hw *div_hws[DIV_NUM];

makes me wonder if DIV_NUM is a global constant and jumping to its
definition might also confuse your (or my) editor and pick up the spi
one. If you ask me, add a driver specific prefix to all these names.
Also applies to P_IN, UART_PARENTS et al below.

> +struct ssd20xd_div {
> +	const char *name;
> +	u8 parent;
> +	u8 div;
> +};
> [...]
> +static struct platform_driver ssd20xd_clkgen_driver =3D {
> +	.driver =3D {
> +		.name =3D "ssd20xd-clkgen",
> +		.of_match_table =3D ssd20xd_clkgen_of_match,
> +		.suppress_bind_attrs =3D true,

IMHO setting .suppress_bind_attrs =3D true should always have a comment
about why this is set. None of the few reasons I'm aware applies here.

> +	},
> +	.probe =3D ssd20xd_clkgen_probe,
> +};
> +builtin_platform_driver(ssd20xd_clkgen_driver);

Best regards
Uwe

--cc6cfdivsyxy7bhp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfoqEACgkQj4D7WH0S
/k6ypgf/b5ZmKxDkI6WuH7z1+pmXS728JFp5BL8plVf0EA1nHohYp/5c+TIi0uZU
GsQEUmGg3Q+9Pm/sxcDIWXZmNNM9evd3Ze/d1sTMvthHe8ATrI1AihHMN/Dd/62f
PDpkvAVRDfZL7mdsloNGwi8Z5H+uy6YFM+g3q1tH8oTID8ysr9dl0FigIcp5eSk1
Frn5I0J6thOiRvZh4mK6uKj8xYDpq2IE0lYPz2MekaxkBBIjJ89ILBwXUqxmPsv7
BEBwpjNIuVGQd2IH8gICqnspEXxaeHCHSpWCWliJ0AUdLax93SNhLc1yn2bMyJC1
ak0Eu1x67py6NtjXeiDQSaPJArymxA==
=khLs
-----END PGP SIGNATURE-----

--cc6cfdivsyxy7bhp--
