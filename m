Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162112;
	b=Z4uy8i6sCq/bJ64w7TixulKT97tcJRGqKcZ8vF1EObZPFhT/V7pAFZhxBgxLw5ZtZsCq
	 p4Hnk9PV7HyAO2Mg7H/zcc2clf3mGOAL/sfC4vQ81So8OKhN9IqsTdvulD94ii7Z0PT0o
	 HPUnG/RDEKTvCeOPYqH9/nRAQIICl3IdZTsstQsqVluSSxL4PoHW/Ir9MLY33c35Qb3Vq
	 OKfVeUN54HPk8vjMbPpyfqmYACmC+ElLo+s1/ywCgSaxP7oS4ZQ3ixsExVlKM4SUwbZMa
	 TyY85TDO7x9buSFTDIwltY4yDa4WhiN65cwR7X1rZ862EXTCVTTHvXtyklS/OQ1pw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TqeXufJwfpTLfM1Uqu6NKp9a4PzkhNQR/VEpzR0xRDM=;
	b=0vKwpSMWqRoycQrw5Xc/4Ncm6pCKrzsyin+/QPcZSqGSahN4tZc30nVyD0H2PwYGjlo8
	 cLINNAMxNMgTuDJ2R5za6CoDzs7j0SYtFx4g5GZs8PqsxKkQnuYdhFM+tECmVO9Fpd6Il
	 zQrihJyzbBF6/quzQiY1GNCGU677i0OU/QulygWRFxzPO/WycTU6uq4T/WrED3H11MmkH
	 mZGbXLCVeE2348dBUkCFAQLtsZgs5lC+ibBirj0JlgTfHPPYzRyx6a8Y1vqt1cPGzmN+U
	 niq2G5azx8nfIC9oTC9zOSQWru2wcTsPMY8hOMFNdDTV0LZ/0L5SYex3WNXgEfyy0pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJOuAPPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A9C606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJOuAPPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922AE1F00936;
	Sun, 13 Dec 2026 11:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162111;
	bh=TqeXufJwfpTLfM1Uqu6NKp9a4PzkhNQR/VEpzR0xRDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UJOuAPPCZebnFCuHDosQzGf9zo366u/ooGGM03HjptkNfP/MEp0urovJ2k9FbMZfz
	 JC11HFreU62ATRegfs/qrn+kFlVvcDHxFUmT0srF2Rz1nbyxRgH6OFHu/u/Fay7l9g
	 Jyylk5RJ4sg82Q52Oxqdv1wvHzpSZyat6PQFNMu5PDh9XLzqfeFzE7B4H7TaWB/52k
	 QH4XrlXxohG05EcLPmWN3iIJGW7k48f1vPmqZnuMwl7scm8n51/d3NOrlvIYVFvAUx
	 gHCQY6nrHHsBbfwnIu167Euawv7WKYVrbfQMWETDFfP2KUTVfO41HmfDBY3cjpxlWa
	 Pvt0IJc/A0n/w==
Message-ID: <sashiko-outbox-266729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev
 128 to 132
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-13-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-13-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:41:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bcma: missing readback flush before reset release in
  bcma_core_enable_wrap()
--

commit 9298b815d20e21b13e3411f5dd33df87c5ee5b55
Author: Wadim Mueller <wafgo01@gmail.com>

bcma: core: Pulse FGC after reset on d11 rev 128 to 132

This patch adds a force gated clock (FGC) pulse around reset release in
bcma_core_enable_wrap() for 802.11 cores with revisions 128 to 132.

> diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
> index 1cda615a5a21a..438a771f5bd36 100644
> --- a/drivers/bcma/core.c
> +++ b/drivers/bcma/core.c
> @@ -80,19 +80,40 @@ void bcma_core_disable(struct bcma_device *core, u32 =
flags)

[ ... ]

>  static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
>  				  u32 flags)
>  {
> +	bool fgc_pulse =3D bcma_core_needs_fgc_pulse(core);
> +
>  	bcma_core_disable_wrap(core, second, flags);
> =20
>  	bcma_wrap_write32(core, second, BCMA_IOCTL,
>  			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
>  	bcma_wrap_read32(core, second, BCMA_IOCTL);
> +	if (fgc_pulse) {
> +		udelay(1);
> +		bcma_wrap_write32(core, second, BCMA_IOCTL,
> +				  BCMA_IOCTL_CLK | flags);
> +	}
> =20
>  	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);

[Severity: Low]
Should this BCMA_IOCTL write be followed by bcma_wrap_read32() before
clearing BCMA_RESET_CTL?

Every other wrapper register write in bcma_core_disable_wrap() and
bcma_core_enable_wrap(), including the non-fgc_pulse path above and the
second fgc_pulse write after reset release, reads the register back to
flush the posted MMIO write.

Without that readback, clearing BCMA_IOCTL_FGC and releasing reset can
arrive back-to-back before the clock-gating change settles, risking an
unreliable core reset on d11 rev 128 to 132.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D12
