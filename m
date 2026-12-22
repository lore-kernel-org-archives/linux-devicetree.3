Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972208;
	b=hyDNIUBzTz1R8BFngGECqdjxbjrVzB/1HtXNkrxtfFJkDSa0J11buQ9+psYpr10pz0vw
	 ggFHzut3BfXn2D+bskij1RHX7QbzDAHnsYQjog4etjHfrs9x98sLUgovwdT8dGc823K+E
	 3fRnLd8JPBiTeMZVh/0PATSqdZDJnmDju/5wpwFMvw9p/4N+5t448UPW6z3RZs95vJTYO
	 Vc3qnSPjo99PJ4hbIbUUP8GB2k+LcKUPCkVekAof5DN9qlUW6edHcdHFC+dc14kF0lVdX
	 Hg5/ILQaw6L1oTL1PnvUzj2b0pBNtSzEvn0kHodkgIBsWid7vfLEkobp5dkZVP0j79Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4P/WTDP4CZLpO8h/Fnwi/SFmK21PoAlau8Um84M6oWw=;
	b=P2hn3Cd3qUBNUfgjS21GMpkxQDDwZarV/gEBgOKjSMNnwrqUD/F32iRxUvV33JOZlN6R
	 zgz8OVO+MwTKWrCSJj6j6RPVNQxsi99I2XHiokH8iFPsmKaIXpKbjn1x6qlts096+xo6R
	 2oDCIpIRPqJ2fP79WoIYVEUuE66boz74pr4jub5KpdMls+UDeSktEePuPt52Vx9BtA/7A
	 ytQ/5PGQxrcHmV8WYdjX/Na2I2cMCyijVk/wb3ArR3f96jFMz6DKIMovX0n73XTFrlt6s
	 ou7qwTGmEpm6s9zwbi8Kt05nQSknznt5/Kp3c7qlCp43mpfFwehcHdrXZKwF2n3rhSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOIkD0bg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD99606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOIkD0bg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C281F000D9;
	Tue, 22 Dec 2026 20:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972208;
	bh=4P/WTDP4CZLpO8h/Fnwi/SFmK21PoAlau8Um84M6oWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOIkD0bg8jNlWzMGtg9omVCEPcdJyG/7cTX+8RLr+NjUbqs2/dOw/glcQGGX9F8kA
	 uvGzCt+RrPsy5s6x02Tzrkltt1FIPOic7ANIptm8mFNNiOyq5Hs3loc/Z5ehT8+BHr
	 3AdtNXP7LcH/265le9O1aE44aoloLHV0ZKnbK3gfjoOqKMdJypGNfjwuUNHgABCXP6
	 gI0cBFfDnmFmlYI3DNcSsRnRbNhgtOKlpOhEY0DuM7578alNn02Gw72nFNCDZYoOsx
	 TZ3J7lsMkpdmMu2UPN1UJ1QL+Dwgr1KZ/PAtdzB5BZNkbqr4eJcG2LnyiSbIR7ocoK
	 yfHKqltdYgFIg==
Message-ID: <sashiko-outbox-284957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/19] spi: cadence-quadspi: skip DDR PHY tuning for
 2-byte-address ops (i2383)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, grmoore@opensource.altera.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261222203126.648930-11-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-11-s-k6@ti.com>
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
Date: Tue, 22 Dec 2026 20:43:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: cadence-quadspi: cqspi_am654_ospi_execute_tuning() leaves
  stale PHY state
--

commit 9cbcddd4c35d83dfe85800e6680d6eca8c11c395
Author: Santhosh Kumar K <s-k6@ti.com>

spi: cadence-quadspi: skip DDR PHY tuning for 2-byte-address ops (i2383)

This commit adds the CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR quirk for
AM654 OSPI and skips DDR PHY tuning in cqspi_am654_ospi_execute_tuning()
when a DTR read operation uses a 2-byte address, clearing
read_op->max_freq and returning 0.

> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-=
quadspi.c
> index cc66a000ad823..ddb314eebb109 100644
> --- a/drivers/spi/spi-cadence-quadspi.c
> +++ b/drivers/spi/spi-cadence-quadspi.c

[ ... ]

> @@ -3171,6 +3174,18 @@ static int cqspi_am654_ospi_execute_tuning(struct =
spi_mem *mem,
>  		return -EOPNOTSUPP;
>  	}
> =20
> +	/*
> +	 * Erratum i2383: in PHY DDR mode, a 2-byte column address locks up
> +	 * the address phase. Skip DDR PHY tuning for such operations.
> +	 */
> +	if ((cqspi->ddata->quirks & CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR) &&
> +	    read_op->addr.nbytes =3D=3D 2 && op_is_dtr) {
> +		dev_dbg(dev,
> +			"i2383: skipping DDR PHY tuning (2-byte address)\n");
> +		read_op->max_freq =3D 0;
> +		return 0;
> +	}
> +
>  	if (write_op) {
>  		/*
>  		 * For NAND: write the calibration pattern to the page cache.

[Severity: Low]
Can this early return leave f_pdata->use_tuned_phy and f_pdata->dll_locked
set from a previous tuning run?

spi_mem_execute_tuning() clears mem->tuned on every call, while
cqspi->f_pdata[cs] persists across slave unbind and rebind.  Because
f_pdata->use_tuned_phy is only cleared in cqspi_phy_tuning_ddr() and
cqspi_phy_tuning_sdr(), early exits leave it stale while mem->tuned is fals=
e.

Once commit "spi: cadence-quadspi: reprogram PHY DLL on runtime resume"
checks f_pdata[cs].use_tuned_phy in cqspi_runtime_resume(), that stale
flag triggers unnecessary PHY DLL master setup and resync polling on every
runtime resume.

Clearing f_pdata->use_tuned_phy and f_pdata->dll_locked on entry to
cqspi_am654_ospi_execute_tuning() would keep controller state synchronized
with mem->tuned across all early exits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222203126.6489=
30-1-s-k6@ti.com?part=3D10
