Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430241;
	b=tu0KrIDiC2XMeZ8Tvc/akZujk3jiEonQ3FjxFYb39AGIUNKzdV5GN5VCIFvUhSfoNfgF
	 VDkp9NwQql6sa+7bbRw3X50/mdwrCJzFHr/kk+pGuBNDFezwD7FQafaC/wry1GfnF/ZUa
	 U63L7uaJVDihql0LG557durG8ukILjuwAnDMPS13sJ6B9VIJyfS0lNdchd0Wn/oV5iIyi
	 kOBevFG6aGnCNgga9X5xE9EMfrFv2sSKQ3K1gwLtjGj28OrBJCisu+VmtP+qN/15pOHK+
	 5KHzK12OJg3KtL20MGrW9qcsfT7EAWCgX4RitM7hi+cOvqF1MCRW6dJ1p2cdKValLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5FmTupAIjfGJPGim1R0ZaC45UQxLUqUuC3OHY/x9x9o=;
	b=NpDpOzBgpLWvISerIyFtTqNKTHNODPYlLpwE5cjSa/0Hb/+fVL7DhPYegEegVwdLf2ac
	 bAQ0Sj3miHZ/en+ji/9KQFeX4MsgFH0T2e3OoU6rT7IlCaysVk0EKIlHJzz0zRzk9AeV+
	 a7dabFB2Xm0pETsAWK86QJk1GjI/MJ0Vjg1cP+jrgfai/MXslBuIXe/JxL7qCH4O+K1kI
	 LEeqGkzkqCmTNhpb+KVZchcHEOIQaJ6y3GNKXJhjLz/njo82xUi4DGCh2g38Owy1R8XRn
	 C+5l/wfIZHH3v3UayDrGXFNIIdHoOIDCJEHYk782M7Bvcz8fBiOdxwED8IXiO560eRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cs6qK7DL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D65606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cs6qK7DL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7FBE1F00936;
	Wed, 16 Dec 2026 14:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430241;
	bh=5FmTupAIjfGJPGim1R0ZaC45UQxLUqUuC3OHY/x9x9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cs6qK7DLP8ivNFfmBlzmoDOW6hcU2t/4PJfHn3f719asYPgftbQfmtZ6OhjMbGg6g
	 R+FFpK+2g2D5nRGt+h+xbFddVo3u6GpfRi4mNIILXJs5PDlok1MpAUoG6K8Nyg5OlC
	 ZUFcvcozKtsDRnPDWdm+n8RceFgmiUonDPC71gvALfpiIZU2KUKo0QNP07PbHXQvNa
	 7GmINaf/MoadTanUqjfW88vsO6ARapOfp29TThG/rHdeM+SxvWHXqmy0dkj45xs0d4
	 IAdc0OuDF4s5DG+7BJoDUfvEaiPjA1Ed7ChzLbWWM2Jp28jR61MQcNidwVapYlEkC3
	 R+JBN5hq0O5sQ==
Message-ID: <sashiko-outbox-273168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] spi: atcspi200: add optional platform clock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-mt2824-spi-v1-4-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-4-f588a5bd1082@bootlin.com>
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
Date: Wed, 16 Dec 2026 14:10:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: atcspi200: atcspi_enable_clk() inverts clk and pclk
  enable/disable order
--

commit f88eebd2eb747fafff510dd06facae91c22bf649
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

spi: atcspi200: add optional platform clock

This commit adds an optional "pclk" platform clock to the ATCSPI200 SPI
controller driver, enabling it during probe and managing it alongside the
functional clock across suspend and resume.

> diff --git a/drivers/spi/spi-atcspi200.c b/drivers/spi/spi-atcspi200.c
> index 07ae67f2aa3f6..e2a6435b555e8 100644
> --- a/drivers/spi/spi-atcspi200.c
> +++ b/drivers/spi/spi-atcspi200.c

[ ... ]

> @@ -735,6 +737,11 @@ static int atcspi_enable_clk(struct atcspi_dev *spi)
>  		return dev_err_probe(spi->dev, -EINVAL,
>  				     "Failed to get SPI clock rate\n");
> =20
> +	spi->pclk =3D devm_clk_get_optional_enabled(spi->dev, "pclk");
> +	if (IS_ERR(spi->pclk))
> +		return dev_err_probe(spi->dev, PTR_ERR(spi->pclk),
> +				     "Failed to get SPI platform clock\n");
> +
>  	return 0;
>  }

[Severity: Low]
Should spi->pclk be acquired and enabled before spi->clk here?

atcspi_enable_clk() enables spi->clk first and spi->pclk second. Because
devm releases resources in reverse registration order, probe failure or
driver unbind will also disable spi->pclk before spi->clk, inverting the
ordering used in atcspi_resume() and atcspi_suspend().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mt2824-spi=
-v1-0-f588a5bd1082@bootlin.com?part=3D4
