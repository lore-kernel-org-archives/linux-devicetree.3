Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430871;
	b=yBCFbTERg51exCgQJiEKlCQ8yDux3BD3iy80XSw7WeRd6kKJ32hAdpCBXIv6aN5uzrwk
	 0zcsbaFp4Zkcg6x4WGKSNfRGWaUCBhkSenpO7SRjKFG5TA3U2EOyHHlN+7RE7C8xU+yx2
	 NYBY1iIs/VuGo+lwpDL8tSuq7AtsEKxnAJBGdntj4G+79zGSV8a5VHMCrOz3aGUCZxjb6
	 /hjGgGbTgqDNOkeoq8HHu/eRXeRgh4eXwApTZWwMPEgxDA4eDMDKOvOP9XrW5ivHkvXG3
	 amg7mvxNm5b2X4Ub9Z0fLPN/phgRbXKAMONfeQpX5xjqjYH2iQifJMidYq4IthqaveA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dEUEzkbBSaOo7W43Y7gr+bZLlA01UGJmZd66FtOoMCw=;
	b=l5CF2ajAR727mExz3ADwBMYnKObG0bdaNN+t0wsh/xnYWYaCHOA5W/etgUYZ+exbhb1i
	 mr8EUyhFztxg08r55j36ou/dcz5XJzuI0z5u17+BbyPJu1WmAqKUj3IGoAV1hqIXeEMyf
	 XPvMJPn9IZexRXRm4QVpRj6xEK5NIcjf+cRAMU7TLLgJQnMM07dwcnFFBtOY6RrBRe24C
	 61jtVv5vYbeDgH0CKQWmdTxRCdlDOQzxwlF2W2BkPY1wWnoXUuNgjwtGJUafN6DaUhurZ
	 8UWoPRN6y7m8MOPnyPGbBM2LJnLtMCFprjGu1gqPKegY4RqGVjNUbzRqWaqoIGSJ1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6WvgIKS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7FB606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6WvgIKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245F91F01568;
	Wed, 16 Dec 2026 14:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430871;
	bh=dEUEzkbBSaOo7W43Y7gr+bZLlA01UGJmZd66FtOoMCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R6WvgIKSe/cNw6Wchc8L5kLNuagMGLWFbRTO5A8G9G37ZWXIHSnTfcneHI/IyQon9
	 I3Umoez1lYnUk7a3ilgZasrZ2HW0ksfe6rnYMXJETUcN4ZjSDC33/LFSsbb31ycEvL
	 f1D5rhszumhnAy0GDth9uoK+VEhcChvjvHqvcQHptIu0krVIaGFXf4aRJsQIIkCdGr
	 sZ9UlOtH4unUYaeg7L+DsVUuGsJtsK2hhATUXueGpLGsYPm3xB4OEi7i2bJOH0HiGL
	 mEe5In2Re4xhmtdFOJ+UdO9iUU6x594CmY2Oo3dS9E9rr6A0Xf4k5YNYo1xf880XHU
	 CvNwRqP2IDufA==
Message-ID: <sashiko-outbox-273204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] spi: atcspi200: add Metanoia MT2824 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-mt2824-spi-v1-5-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-5-f588a5bd1082@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:21:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] spi: atcspi200: 1-jiffy timeout for small transfers in
  atcspi_xfer_data_irq()
- [Low] spi: Kconfig references undefined ARCH_METANOIA symbol
- [Low] spi: missing metanoia vendor prefix in vendor-prefixes.yaml
- [Low] spi: atcspi_enable_clk() inverts pclk and clk order vs
  suspend/resume
--

commit 182fff65988dc52527aa95f1adb785c898a4cd32
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

spi: atcspi200: add Metanoia MT2824 support

This patch adds the metanoia,mt2824-spi compatible string to the
ATCSPI200 driver and allows building it on ARCH_METANOIA.

> diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
> index 214850702a1e0..97eaac329cedf 100644
> --- a/drivers/spi/Kconfig
> +++ b/drivers/spi/Kconfig
> @@ -152,7 +152,7 @@ config SPI_ARMADA_3700
> =20
>  config SPI_ATCSPI200
>  	tristate "Andes ATCSPI200 SPI controller"
> -	depends on ARCH_ANDES || COMPILE_TEST
> +	depends on ARCH_ANDES || ARCH_METANOIA || COMPILE_TEST

[Severity: Low]
Is ARCH_METANOIA defined anywhere in the tree?  This looks like the only
occurrence, so scripts/checkkconfigsymbols.py will flag it as a dangling
reference and SPI_ATCSPI200 cannot be enabled for Metanoia platforms
without COMPILE_TEST or ARCH_ANDES.

[ ... ]

> diff --git a/drivers/spi/spi-atcspi200.c b/drivers/spi/spi-atcspi200.c
> index e2a6435b555e8..3b200fceed189 100644
> --- a/drivers/spi/spi-atcspi200.c
> +++ b/drivers/spi/spi-atcspi200.c
> @@ -886,6 +886,7 @@ static DEFINE_SIMPLE_DEV_PM_OPS(atcspi_pm_ops, atcspi=
_suspend, atcspi_resume);
> =20
>  static const struct of_device_id atcspi_of_match[] =3D {
>  	{ .compatible =3D "andestech,ae350-spi", },
> +	{ .compatible =3D "metanoia,mt2824-spi", },

[Severity: Low]
Is the metanoia vendor prefix missing from
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Without a ^metanoia,.* entry, devicetree schema validation will reject
metanoia,mt2824-spi added in commit "spi: dt-bindings:
andestech,ae350-spi: add Metanoia MT2824".

[Severity: Low]
Does atcspi_enable_clk() enable and disable the two clocks in the wrong
order for metanoia,mt2824-spi?

In atcspi_enable_clk(), spi->clk is enabled via devm_clk_get_enabled()
before spi->pclk is enabled via devm_clk_get_optional_enabled().  Because
devm unwinds in reverse order on probe failure or remove, spi->pclk is
also disabled before spi->clk.

Both orders invert atcspi_resume() (which enables spi->pclk before
spi->clk) and atcspi_suspend() (which disables spi->clk before spi->pclk)
from commit "spi: atcspi200: add optional platform clock".

[Severity: Medium]
Can atcspi_xfer_data_irq() time out prematurely on 1-byte transfers?

Commit "spi: atcspi200: add optional interrupt support" computes the
timeout in atcspi_xfer_data_irq() as
msecs_to_jiffies(ATCSPI_XFER_TIMEOUT(op->data.nbytes)), where
ATCSPI_XFER_TIMEOUT(n) is (n) * 10 ms with no minimum floor.

For a 1-byte operation such as a flash status read, that yields 10 ms,
which msecs_to_jiffies() turns into 1 jiffy under CONFIG_HZ=3D100.  A
1-jiffy wait_for_completion_timeout() can expire on the next timer tick,
calling atcspi_reset_engine() and returning -ETIMEDOUT.

Clamping the timeout to a minimum floor would avoid spurious timeouts on
small transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mt2824-spi=
-v1-0-f588a5bd1082@bootlin.com?part=3D5
