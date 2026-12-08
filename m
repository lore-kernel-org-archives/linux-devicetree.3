Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736620;
	b=rv7SMfiZ5Xet28ejHJBDD1Yk8QMs4NTIfyMLpSYEsJXHeDi1av2cnAcnrZMuAzr8YSED
	 DlLBkb/5ogFzmpvbJM60gdaALkNctwxLph/PEENSDnzwLX8Sweeh57ZquzkNXIT30u8mW
	 C3Ula9GVB6aAaJlcRTar/WTfC2eVTSxYH67kz8SHLKfy1Z97t22BNni8fdPxETb3Ymbco
	 gkXdeJJo0OhLx3c3AUgX1amcEU/Dh1VF0AAv45qsqlrkp9lEmPxm8RZtNZ79Wi+zm1lkd
	 nthwLo2xrLoEs8xgbE2jAxPfCEX7RHji84E5GxRZQLYf7Yvgsfl5XvEUqY3683LQ0gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wUVkXK2nrRrDP6CzXaAbW5L39BgIyIdzJy4DsARzwdA=;
	b=nZPghoP7wwkmESO7WXLmmYsktgAwdX6YKOQ6+EmDxN1LemvqVWQpoyPKXhwsfDBZW4xI
	 22Uwshxucgo5ryTfRGWQTnbges3wLUcVarPQwAFMNu3gTypmfcnUGQ4wo+0b6GDRzoIOM
	 pwOf2IVnbUlJLMgWz2TDA96DOQrWwaQPNpGIarDLCdtOpfgFFeSJdiBhI3XQ60h2hL8Gl
	 4YqSKrAnzCmP4vHmCxM60DDBFgjw6HaNMMZSy5ZdVsnagLIixN+CYGPx9EQ3dSSzL7bIV
	 /z1CGxARMSbNUpfiWY+xbUclbAQsnBpO96hCK9uC9Wz6lPxe+vLg7e9JJRQUHZsKR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NJpQqL/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D06606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJpQqL/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3EF1F0092B;
	Tue,  8 Dec 2026 13:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736620;
	bh=wUVkXK2nrRrDP6CzXaAbW5L39BgIyIdzJy4DsARzwdA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJpQqL/zblhVLEO6yHRajh4kjZhqPz77e4VShiovBPyzDSTiFWJ4Rb3793iYz06F1
	 Np00ATlOU+i5ULqpZ7nBakZNimbAUbFazBEDm5JXj/c5TwozKM3dn57U35HaZqZiOr
	 ywLknGqU5f4MByfSKO3VcxbONnd9VCZHl0MXoSF1Z/bqgbag2dvKFf9lw3GB7eTwGL
	 l5JhVkYjrVzd7hwiOAjZzOuNthUVBdqrDjeY/rimDB0e6ySKERALIL+rU/b1nHafTh
	 zox8BDISqO9bUTHthkZG7pC7iAbJznMvMmYOQZxRsOeMuzzVPjId64gdxEVjcl9HHw
	 y5c06nptwJS6g==
Message-ID: <sashiko-outbox-256632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261208-b4-cs7542-nand-v13-3-d9af48960d05@gmail.com>
References: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
 <20261208-b4-cs7542-nand-v13-3-d9af48960d05@gmail.com>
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
Date: Tue, 08 Dec 2026 13:30:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mtd: rawnand: cs752x_nand_request() times out on
  cond_resched() delays
- [Medium] mtd: rawnand: cs752x_nand_probe() never programs shared flash
  type selector
- [Medium] mtd: rawnand: cs752x: missing erased-page check in
  hamming_correct()
--

commit 1b8a0fffdef4298dd16379b49db00d8e5646c944
Author: Fil Dunsky <filipp.dunsky@gmail.com>

mtd: rawnand: Add Cortina CS7542 controller support

This commit adds a raw NAND driver for the Cortina CS7542 flash controller
supporting programmed I/O, software ECC, and on-host 256-byte Hamming ECC.

> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 0000000000000..6700b282d70ca
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c
> @@ -0,0 +1,769 @@

[ ... ]

> +static int cs752x_nand_request(struct cs752x_nand_host *h, bool write,
> +			       const u8 *data, u64 deadline)
> +{
> +	u64 now, timeout;
> +	u32 value;
> +
> +	/* Yield before touching the data or start registers. */
> +	cond_resched();
> +	now =3D ktime_get_ns();
> +	if (now >=3D deadline)
> +		return -ETIMEDOUT;
> +
> +	timeout =3D min_t(u64, DIV_ROUND_UP_ULL(deadline - now, NSEC_PER_USEC),
> +			CS75XX_PIO_WORD_TIMEOUT_US);
> +	if (data)
> +		fl_writel(h, FLASH_NF_DATA, get_unaligned_le32(data));
> +	fl_writel(h, FLASH_FLASH_ACCESS_START,
> +		  FLASH_START_REGREQ | FLASH_START_CMD(write ? FLASH_WT : FLASH_RD));
> +	return readl_poll_timeout(h->iobase_fl + FLASH_FLASH_ACCESS_START,
> +				 value, !(value & FLASH_START_REGREQ), 0, timeout);
> +}

[Severity: Medium]
Can cond_resched() cause cs752x_nand_request() to fail with -ETIMEDOUT under
CPU contention?

cs752x_nand_hwecc_op() and cs752x_nand_pio() set one 100 ms wall-clock
deadline across up to thousands of iterations (e.g. 4,224 byte reads for a
4 KiB page plus OOB).  Time spent descheduled after cond_resched() consumes
that budget or starves the per-request poll timeout on healthy hardware.

On a page write, returning -ETIMEDOUT resets the controller FSM mid-transfe=
r,
which can cause UBI/UBIFS to mark healthy eraseblocks bad or remount
read-only.  Since CS75XX_PIO_WORD_TIMEOUT_US already bounds each hardware
stall, should the deadline exclude time spent yielded in cond_resched()?

[ ... ]

> +static int hamming_correct(struct cs752x_nand_host *h, u8 *buf, int page)
> +{

[ ... ]

> +		case ECC_UNCORRECTABLE:
> +			mtd->ecc_stats.failed++;
> +			dev_dbg(h->dev, "page %d step %d: uncorrectable\n", page, step);
> +			break;

[Severity: Medium]
Should hamming_correct() check for an erased page here with
nand_check_erased_ecc_chunk()?

fill_hamming_oob_data() writes raw hardware ECC bytes without inversion, and
cs752x_nand_attach_chip() notes that ECC for erased steps is not all 0xff.
If the hardware generates non-0xff parity for all-0xff data, a single bitfl=
ip
in an erased page triggers ECC_UNCORRECTABLE (-EBADMSG) instead of correcti=
on.

That leaves the flipped bit in the caller buffer and breaks UBI empty-PEB
detection and UBIFS scanning.  Calling nand_check_erased_ecc_chunk() here
handles erased pages with single-bit flips safely.

[ ... ]

> +static int cs752x_nand_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	reset =3D devm_reset_control_get_optional_shared_deasserted(dev, NULL);
> +	if (IS_ERR(reset))
> +		return dev_err_probe(dev, PTR_ERR(reset), "flash reset\n");
> +
> +	h->iobase_fl =3D devm_platform_ioremap_resource_byname(pdev, "regs");
> +	if (IS_ERR(h->iobase_fl))
> +		return PTR_ERR(h->iobase_fl);
> +
> +	cs752x_nand_reset_fsm(h);
> +	err =3D check_flash_ctrl_status(h);
> +	if (err)
> +		return err;
> +
> +	/* Use the controller's default asynchronous bus timing. */
> +	fl_writel(h, FLASH_NF_TIMING, CS75XX_NAND_RESET_TIMING);

[Severity: Medium]
Does cs752x_nand_probe() (or cs752x_nand_attach_chip()) need to configure t=
he
shared flash type selector register?

The DT binding in commit "dt-bindings: mtd: Describe the Cortina CS7542 fla=
sh
controller" states that the NAND, parallel NOR, and serial flash interfaces
share a flash type selector owned by this controller, yet the driver never
reads or programs it after deasserting the shared reset.

If the controller leaves reset or the bootloader configured for NOR, serial
flash, or a different NAND geometry, nand_scan() or later PIO and hardware
Hamming ECC transfers could fail or operate in a mismatched mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-cs7542-=
nand-v13-0-d9af48960d05@gmail.com?part=3D3
