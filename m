Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712671;
	b=UDybM852PeHkHH1fe02USE/uP+za2DuETCC/pnMFBGnf+SPlJvbmputseAQvX4dWvTc1
	 p9GPFZAJhQtD8FlG49Zj5si/ZwCePTvU42TPnYGcigBnnmTexJW9iHuceb3Rhnq252eHX
	 K2fj8OIcE2eZD1o5vCCSnOfhKk6V/4xH3puSPwPtkWU3fCQLJzgaMBtLBX7IRW1qrPOln
	 /qaFMX7yrr3c/147o39j9g7pDjSwFayCYEeVuj4sSrhzZaQ0EFdEIvaQ8FVGoECNukid0
	 d7VmloSO4/lM6ecwFbz528cpok1nxCJOrH6tqhj6LT3kZ6lXyxkNDwQsJcMS1JbE9XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9+uSNYqGOKDOs/AdJQpiIH3kqx8E1gaQrnETghBYXMk=;
	b=ZmqT8RV+rN2k0yVD1ezA3Lp6OaujqGj9ge7ypJJOQiUhVYUDQCwvX/8TG/2+Rjx3pbOO
	 lP+pKx33krUqYfNgKkuf3h81jYp0PQufydQO545gmFRekRnbQSpa1Lu3kdAQWy34U/qzD
	 icOtqoy8+1w4czA6xcz9Eo3XlCawZ/Yk3M7f18B4xcFur47veK0+mboqvoKvmSEAYKGaZ
	 NXpROrZqiOZr6uK7r+Hfvv9Kvofb/7rbsgVATn2eujbTI1AAx0ZdwBFPAPFF3PBlyRoQ4
	 NiG4TOTStqh1RlqqsuS+PFB4Aldm9A9UKjlPtnvtFL4iHxcrI3enN2W+v0jPJWeGlaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwoWk3q6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C84606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 06:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwoWk3q6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042ED1F0092B;
	Tue,  8 Dec 2026 06:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712671;
	bh=9+uSNYqGOKDOs/AdJQpiIH3kqx8E1gaQrnETghBYXMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TwoWk3q6Z1V1uh0VJzKgvVEsJrHR76DMCz/hwvSSTVJhTXD7914WgqXHut5w18EDV
	 ihR57RBqpmDprMKdnQdmiiuL1seaQtBIks//U3fWabJNIooo5dhEHinnKJkb5AMoJv
	 bVB18/4XrjxcV0NcQ4u0RJjw551prlXYPgUg4S1+6RCTg4Ca4UmsCATfumBiA0EMqj
	 oBTydfAg3ZR8l1IMeHB5dRJJSFI1fVjEavnIt5hLrGJw7jiLKDvoBMD8R9miQVJh/n
	 U3Aph9Vm5BPOHNndk80OBlSkGgfOZ4U2/g48zziJ73IZ0SNpDBYljiPFE9LavE4VPL
	 qD+ofQMkIk72A==
Message-ID: <sashiko-outbox-255888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261208-b4-cs7542-nand-v12-3-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
 <20261208-b4-cs7542-nand-v12-3-b28d2a8032e0@gmail.com>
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
Date: Tue, 08 Dec 2026 06:51:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mtd: rawnand: cs752x_nand: missing cond_resched() in PIO
  polling loops
--

commit 485bcc4a81a9199dda96fc974ac172c16e0dcaa3
Author: Fil Dunsky <filipp.dunsky@gmail.com>

mtd: rawnand: Add Cortina CS7542 controller support

This commit adds a raw NAND controller driver for the Cortina CS7542
supporting programmed I/O, software ECC, and 256-byte hardware Hamming
ECC.

> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 0000000000000..e82e254818e9f
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c

[ ... ]

> +static int cs752x_nand_pio(struct cs752x_nand_host *h,
> +			   const struct cs752x_nand_op *p, u8 *buf,
> +			   unsigned int len, bool write)
> +{

[ ... ]

> +	/* The PIO transfer has one budget, independent of the NAND R/B wait. */
> +	deadline =3D ktime_get_ns() + CS75XX_PIO_TIMEOUT_MS * (u64)NSEC_PER_MSE=
C;
> +	for (i =3D 0; i < max(len, 1U); i +=3D step) {
> +		u64 now =3D ktime_get_ns();
> +
> +		if (now >=3D deadline) {
> +			ret =3D -ETIMEDOUT;
> +			goto out;
> +		}
> +		if (write && len)
> +			fl_writel(h, FLASH_NF_DATA, get_unaligned_le32(buf + i));
> +		fl_writel(h, FLASH_FLASH_ACCESS_START,
> +			  FLASH_START_REGREQ | FLASH_START_CMD(write ? FLASH_WT : FLASH_RD));
> +		/* Poll without sleeping and measure the remaining wall-clock time. */
> +		ret =3D readl_poll_timeout(h->iobase_fl + FLASH_FLASH_ACCESS_START,
> +					 value, !(value & FLASH_START_REGREQ), 0,
> +					 DIV_ROUND_UP_ULL(deadline - now, NSEC_PER_USEC));
> +		if (ret)
> +			goto out;
> +		if (!write && len)
> +			buf[i] =3D fl_readl(h, FLASH_NF_DATA) >> ((i % 4) * 8);
> +	}
> +	ret =3D p->wait_ready ? cs752x_nand_wait_ready(h, p->waitrdy_timeout_ms=
) : 0;

[Severity: Medium]
Can cs752x_nand_pio() and cs752x_nand_words() cause long scheduling
stalls on multi-page reads or stalled PIO cycles?

Both loops pass sleep_us =3D 0 to readl_poll_timeout(), which busy-spins
without sleeping or calling cond_resched().  During a large read
(mtdchar_read() -> mtd_read() -> nand_do_read_ops()), the NAND core
reads pages back-to-back across up to KMALLOC_MAX_SIZE bytes without
calling cond_resched().

Under CONFIG_PREEMPT_NONE, might_resched() is a no-op, and
check_flash_ctrl_status(), wait_reg(), and the post-transfer
cs752x_nand_wait_ready() normally succeed on the first poll without
sleeping.  A multi-page read can thus monopolize the CPU for seconds.

Unlike cs752x_nand_words(), cs752x_nand_pio() does not cap each poll to
CS75XX_PIO_WORD_TIMEOUT_US and passes the remaining 100 ms budget to
readl_poll_timeout().  A stalled cycle therefore spins unpreemptibly for
up to 100 ms under both CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY.

Calling cond_resched() between sub-operations or pages and capping the
per-iteration poll timeout in cs752x_nand_pio() would avoid these
stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-cs7542-=
nand-v12-0-b28d2a8032e0@gmail.com?part=3D3
