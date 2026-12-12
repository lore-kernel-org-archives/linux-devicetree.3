Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058528;
	b=kLA0iTJniSbLwB0EjUX6rBSOvdqPoQILoKNJBNLZzdEr+BYCK8KX5d1aM3M2iRRo0ru0
	 ylo3c3gwJxqJSNmOfM6dAJTxJn8MoUPUz2TONsMk+BAaBXJ80FCdf91jgs67RbLIXHiCO
	 GxO/bqSx7DxrdYLPVCfw7RXjpYDlt+oo78cu6hXUY/M3V5wjVgup5sLkDVi2CY9ioLcHS
	 2RMFfb4WYGCpC2cR/YhlUfAMDUmLARs6IVwqgr/buHb9x/BJQ91cd4EBpclPuLky6u2PM
	 v80Yg7pAoL9SHHleRb0/pqSyA26vdSNiX1kAtwweqG/4+1itAn/Y0WwUNtJeviCQbYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R8HrjnanEWpnzICA7WllKrD+0aJLdHnMWlDZrZ+0Cx4=;
	b=Rxeuq1kY1tIskQVfh5u2fI4aFdnAiL/QkR1SrPlfoZITA9xKe2cgSggxH1v+iR6ZJ3Cv
	 0M5zonPzSByT9nLM8T94mHLVgWuaITgsBknnmYfUev+Oqo4Ow6dXsZceCyeoQda9fsbHD
	 pqOP2Y4uuougG8dVPJVTTt7IxupXCcSaMs+aek0l4RI0sHW6E3sMrdF7oVzDC5RUJf7h1
	 FfsYT6uCFBQGL3IZixwWv9Qxx9KKZiY13qzggSyG/ANhL6euFEMTqLN0tHdzRCqlxQGbv
	 jfpDViDd/xYaH4m140gzblq+Ykxjb/m0u3ui2dQjA09DpcOqH+3r8SZg1rMGfTRpgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWslQLUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC58606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWslQLUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37231F00936;
	Sat, 12 Dec 2026 06:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058528;
	bh=R8HrjnanEWpnzICA7WllKrD+0aJLdHnMWlDZrZ+0Cx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HWslQLUKTxIOuaKf3kT5LtOM47GnO1edy1PipNDcAzlarHnb8CZuFdkDa+V+9/e2E
	 NmDFOdMjImlglh3RJiRiiBJVXM+Evets3vKMWZEyNT7/DGNUYLnWu/RbCKy+8x+6Pq
	 ZRTDrz8ZlaHURYPoduO3mmEgfkIL+wNwVL1pwtWIpdbEw693NkS+xyMH9/Fsw6MIXU
	 fx8Did0nLqI+h7cTJna86Vo91NOeb+zWzKYOexLoC9URN9M5hbP2SP3goG7UPnKlJ7
	 hjnAQ52TsZrmwQHJSVBpumuvL0IjAThsvlTruCuYh12gDWEhuyHeC9/TX69PFxlTGv
	 JOQVK+n7HnXKA==
Message-ID: <sashiko-outbox-265141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
 <20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com>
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
Date: Sat, 12 Dec 2026 06:55:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mtd: rawnand: cs752x_nand_detach() fails to drain unlocked
  exec_op() paths
--

commit d8e266234143a36befc5207ae3dd4e785703e4d4
Author: Fil Dunsky <filipp.dunsky@gmail.com>

mtd: rawnand: Add Cortina CS7542 controller support

This commit adds a raw NAND controller driver for the Cortina CS7542
using programmed I/O, the NAND operation parser, and optional 256-byte
hardware Hamming ECC.

Link: https://lore.kernel.org/all/sashiko-outbox-256632@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-258556@kernel.org/

> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 0000000000000..682b7033a6846
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c

[ ... ]

> +static int cs752x_nand_exec_op(struct nand_chip *chip,
> +			       const struct nand_operation *op, bool check_only)
> +{
> +	struct cs752x_nand_host *h =3D to_host(chip);
> +	unsigned int i;
> +	int ret;
> +
> +	if (!check_only && READ_ONCE(h->detached))
> +		return -ENODEV;

[ ... ]

> +static void cs752x_nand_detach(struct cs752x_nand_host *h)
> +{
> +	/* Drain chip operations before devres releases the registers and clock=
s. */
> +	guard(mutex)(&h->controller.lock);
> +	WRITE_ONCE(h->detached, true);
> +	/* Discard a cached page so detached readers cannot hit in the cache. */
> +	nand_get_data_buf(&h->chip);
> +}

[Severity: Medium]
Can cs752x_nand_detach() return while a concurrent exec_op() is still
accessing h->iobase_fl?

cs752x_nand_detach() only locks h->controller.lock, while
cs752x_nand_exec_op() checks h->detached without holding a driver lock
across its MMIO polling.

Not all raw NAND callers hold controller.lock:
__macronix_30lfxg18ac_rw_otp() holds neither chip->lock nor
controller.lock, and nand_suspend() / nand_resume() hold only chip->lock.

CPU0                              CPU1
                                  mtdchar_read() (MTD_FILE_MODE_OTP_USER)
                                    __macronix_30lfxg18ac_rw_otp()
                                      cs752x_nand_exec_op()
                                        READ_ONCE(h->detached) =3D=3D false
                                        cs752x_nand_pio()
                                          cond_resched()
cs752x_nand_remove()
  cs752x_nand_detach()
    lock(&h->controller.lock)
    WRITE_ONCE(h->detached, true)
    unlock(&h->controller.lock)
  mtd_device_unregister()
  devres unmaps h->iobase_fl
    and disables AXI clock
                                          fl_readl()  <-- use-after-unmap

When /dev/mtdX is held open, mtd_device_unregister() returns without
waiting for active OTP I/O, allowing devres to unmap the registers and
disable the AXI clock while CPU1 is still polling.  This causes a
use-after-unmap fault or bus hang.

Serializing MMIO access in cs752x_nand_exec_op() and hamming_correct()
against cs752x_nand_detach() with a driver-owned lock would close both
paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-cs7542-=
nand-v15-0-178a2b9d060e@gmail.com?part=3D3
