Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692265;
	b=SdXfe0+CpWwXGBBCZ0g/9VvM2Ecfu7lEn7mQGZsySTHGuBpl26NpHHyIXGF1A89UPhKD
	 q4VK1ga5nuerFzK9V0qkJKxnnqWIFJFS0ug+eSylWjrtGfav3he0aC9VccU7kgjQ6BeMy
	 CNkLh2RDjG65ZarV5dnraxKlf2s82XXxkOwvCKPimnFpty1tdk6qn8GKkLjFRFapM5TC5
	 woZ7mmTMxPwYfiQByxgpSh1+owa7M732O73kTjX1HsJnmNyv2C/11PkY7O4XUyZ4xi2pC
	 N6jY01qdwtE//ivJ3sfZvYWXi4HWkGpFBuUt5QYY83qguToR9VxdqCtbzzwO0HAm1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2uWJI77ENy3nTKtO9PAL50JeG4bvIzhhNfq154STVHI=;
	b=IB9dyz3UsZW4xod77Znp67LXukL+aymQHmOBIgAc5VhyxQMu844MCAvCYHCltnMjel1W
	 aj2oM5KVXPfNuLEG87b7rYxJEsS3dHWM9Sk3syMBYsmc7ptlMHPwHPJPrSVOSjyAQ4q4T
	 OipzWnrzyXpWLtCi3DzNg91aiZfua0Mc8ft7TlftL7zE2jrEgtDVk/eSaJt77IEtvMci9
	 1ffekpncCiwswnkp7qplOm+IYN+wdTrextoDppthmkKwSm2v5g7OXQC2CPWJk8FSDTUCy
	 c/mPyRyj4xsVvN1oSrCKGB1Am2DqYbDre0W/oqoqCZniy/Jb+Bhk++u+HaxEsC43eeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJonOwWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2A8606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJonOwWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 079EE1F000D9;
	Sat, 19 Dec 2026 14:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692264;
	bh=2uWJI77ENy3nTKtO9PAL50JeG4bvIzhhNfq154STVHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OJonOwWPr4tj0gPX52/Lht+BNoJ+0U67+QgQe3K/Rhn80LWQWvmVV5ZsuDpV/TmzF
	 +dlv2zkelU/BdVcvShDjJEqGzq2/TUGbVGYkgkDWDkigxM4ZNQl1O4SxmZTLmQ16gS
	 e6Red7JpZVqFdBFWVbgXv/s7eu7kXcJ35WJZmxdF3/f+p3IYjI4lONGy+hczTWIjZJ
	 CUnuV2mv4m+j/OkFcQJSO/QFuqjz103EoqaEnkOiEdLHoky3Ff1TBhwuuDXg8FPuz+
	 WdxmPrtsO1DO3srenHZhym5ToWLPTvcslQVKCvNelMQZfz9nb3loO6g4+Nfk/ogKIp
	 5v2IbsSvt9J4Q==
Message-ID: <sashiko-outbox-279555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 6/7] mtd: rawnand: Add Cortina CS7542 controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Arseniy
 Krasnov" <AVKrasnov@sberdevices.ru>, "Thomas Gleixner" <tglx@inhell4.tec.linutronix.de>, "David
 Woodhouse" <dwmw2@infradead.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Philipp
 Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261219-b4-cs7542-nand-v16-6-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
 <20261219-b4-cs7542-nand-v16-6-76c5fac6bae5@gmail.com>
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
Date: Sat, 19 Dec 2026 14:57:42 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mtd: rawnand: UAF of host and NAND buffers on unbind in
  cs752x_nand_remove()
- [Medium] mtd: rawnand: cs752x_nand_probe() ignores sibling NOR/SPI
  interfaces
- [Medium] mtd: rawnand: cs752x_nand_detach() before unregister aborts
  flushes
- [Medium] mtd: rawnand: cs752x_nand_pio() forces 8-bit PIO for aligned
  reads
- [Medium] mtd: rawnand: udelay(1) loop quantizes PIO and spins up to 10
  ms
- [Medium] mtd: rawnand: cs752x_nand_check_wiring() allows missing
  nand-rb
- [Low] mtd: rawnand: cs752x_nand_probe() mixes __free() with goto
  cleanup
--

commit 84f48382c94e07d789a886aa54d131320681a303
Author: Fil Dunsky <filipp.dunsky@gmail.com>

mtd: rawnand: Add Cortina CS7542 controller support

This commit adds a raw NAND controller driver for the Cortina Systems
CS7542 using programmed I/O, the NAND operation parser, and optional
256-byte hardware Hamming ECC.

Link: https://lore.kernel.org/all/sashiko-outbox-265141@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-256632@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-258556@kernel.org/

> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 0000000000000..8653f726973db
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c
> @@ -0,0 +1,1061 @@

[ ... ]

> +static int cs752x_nand_request(struct cs752x_nand_host *h, bool write,
> +			       const u8 *data, unsigned int *budget)
> +{
> +	unsigned int retries;
> +
> +	/* No register request is in flight when we let another task run. */
> +	cond_resched();
> +	if (!*budget)
> +		return -ETIMEDOUT;
> +
> +	retries =3D min(*budget, CS75XX_PIO_REQUEST_TIMEOUT_US);
> +	if (data)
> +		fl_writel(h, FLASH_NF_DATA, get_unaligned_le32(data));
> +	fl_writel(h, FLASH_FLASH_ACCESS_START,
> +		  FLASH_START_REGREQ | FLASH_START_CMD(write ? FLASH_WT : FLASH_RD));
> +
> +	/* Charge only explicit busy waits, excluding time off the CPU. */
> +	while (fl_readl(h, FLASH_FLASH_ACCESS_START) & FLASH_START_REGREQ) {
> +		if (!retries)
> +			return -ETIMEDOUT;
> +
> +		retries--;
> +		(*budget)--;
> +		udelay(1);
> +	}
> +	return 0;
> +}

[Severity: Medium]
Does calling udelay(1) on every incomplete poll quantize sub-microsecond
PIO transfers and risk a 10 ms non-yielding busy spin?

Because FLASH_NF_TIMING is fixed at the reset timings, the first readback
of FLASH_FLASH_ACCESS_START typically still sees FLASH_START_REGREQ set,
stretching each of the 528 to 4320 per-page transfers to at least 1 us.
In addition, cond_resched() is only called before starting the request,
so a stalled request spins in udelay(1) for up to 10 ms
(CS75XX_PIO_REQUEST_TIMEOUT_US) without yielding.  Spinning briefly with
cpu_relax() against a time deadline before backing off and yielding on
long waits would avoid both issues.

[ ... ]

> +	if (write && len && IS_ALIGNED(len, sizeof(u32)))
> +		step =3D sizeof(u32);
> +
> +	fl_writel(h, FLASH_NF_ACCESS,
> +		  (step =3D=3D sizeof(u32) ? NF_ACCESS_WIDTH32 : NF_ACCESS_WIDTH8) |
> +		  (h->cs ? NF_ACCESS_CE_ALT : 0));
> +
> +	for (i =3D 0; i < max(len, 1U); i +=3D step) {
> +		const u8 *data =3D write && len ? buf + i : NULL;
> +		u8 byte[sizeof(u32)];
> +
> +		if (data && step =3D=3D 1) {
> +			/* Supply the same byte on every lane of the data register. */
> +			memset(byte, *data, sizeof(byte));
> +			data =3D byte;
> +		}
> +
> +		ret =3D cs752x_nand_request(h, write, data, &budget);
> +		if (ret)
> +			goto out;
> +		if (!write && len)
> +			buf[i] =3D fl_readl(h, FLASH_NF_DATA) >> ((i % 4) * 8);
> +	}

[Severity: Medium]
Why is NF_ACCESS_WIDTH32 restricted to writes in cs752x_nand_pio()?

cs752x_nand_hwecc_op() already uses NF_ACCESS_WIDTH32 for PIO reads via
cs752x_nand_words(), and cs752x_nand_attach_chip() requires 4-byte
alignment for both writesize and oobsize.  Gating 32-bit transfers on
write forces software-ECC page reads, raw page reads, and OOB reads onto
8-bit PIO, quadrupling the number of register handshakes and udelay(1)
stalls (4320 requests instead of 1080 for a 4KB + 224B page).

[ ... ]

> +static int cs752x_nand_check_wiring(struct device_node *controller,
> +				    struct device_node *flash)
> +{
> +	u32 rb;
> +
> +	if (of_property_present(flash, "rb-gpios") ||
> +	    of_property_present(flash, "wp-gpios"))
> +		return -EOPNOTSUPP;
> +
> +	/* The status register samples a single native R/B input. */
> +	if (of_property_present(flash, "nand-rb") &&
> +	    (of_property_count_u32_elems(flash, "nand-rb") !=3D 1 ||
> +	     of_property_read_u32(flash, "nand-rb", &rb) || rb))
> +		return -EINVAL;

[Severity: Medium]
Should cs752x_nand_check_wiring() reject device trees that omit nand-rb?

In the cortina,cs7542-flash binding, nand-rb is optional and omitting both
nand-rb and rb-gpios means no R/B pin is wired.  However,
cs752x_nand_wait_ready() unconditionally polls FLASH_STATUS BIT(26), so on
a board without a wired R/B pin waits will either return prematurely if
the line reads high or time out if it reads low.  Either require
nand-rb =3D <0> here or add a software status-polling fallback when nand-rb
is absent.

[ ... ]

> +static int cs752x_nand_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	struct device_node *controller __free(device_node) =3D
> +		of_get_available_child_by_name(dev->of_node, "nand-controller");
> +	if (!controller)
> +		return -ENODEV;

[Severity: Medium]
Can cs752x_nand_probe() break boards that enable sibling NOR or SPI flash
under cortina,cs7542-flash?

The cortina,cs7542-flash binding allows nand-controller, nor-controller@0,
and spi to be enabled together and requires serializing access to the
shared registers and FLASH_TYPE selector.  This driver binds directly to
"cortina,cs7542-flash", claims the shared regs window and exclusive AXI
clock rate, and leaves FLASH_TYPE in NAND mode without checking for
enabled sibling interfaces.  Either reject device trees that also enable
nor-controller@0 or spi, or move shared resource ownership into a parent
controller driver.

[ ... ]

> +cleanup:
> +	nand_cleanup(chip);
> +	return err;
> +}

[Severity: Low]
This isn't a bug, but cs752x_nand_probe() mixes __free(device_node) with
goto-based error unwinding.  Cleanup API conventions prefer using either
scope-based cleanup or goto unwinding consistently within a function.

> +static void cs752x_nand_remove(struct platform_device *pdev)
> +{
> +	struct cs752x_nand_host *h =3D platform_get_drvdata(pdev);
> +	struct nand_chip *chip =3D &h->chip;
> +
> +	cs752x_nand_detach(h);
> +	WARN_ON(mtd_device_unregister(nand_to_mtd(chip)));

[Severity: Medium]
Does calling cs752x_nand_detach() before mtd_device_unregister() abort
teardown flushes and drop dirty cached data?

Once h->detached is set, cs752x_nand_exec_op() rejects all I/O with
-ENODEV.  During mtd_device_unregister(), removal notifiers such as
mtdblock_release() call write_cached_data() to flush dirty cached
eraseblocks and then free cache_data without checking the error, silently
losing dirty data on unbind.

Also, because cs752x_nand_detach() drops controller.lock before
mtd_device_unregister() and is not re-run afterwards, a concurrent caller
entering nand_get_device() during unregister can still hold
controller.lock when nand_cleanup() runs.  Calling mtd_device_unregister()
before detaching and draining the controller would avoid both problems.

> +	nand_cleanup(chip);
> +}

[Severity: High]
Can unbinding the driver while /dev/mtdX is open cause a use-after-free of
h and the NAND buffers?

mtd_device_unregister() -> del_mtd_device() returns 0 even when an open
handle keeps mtd->refcnt > 0, deferring mtd_device_release() until the
handle is closed.  Because cs752x_nand_driver leaves sysfs unbind enabled
(suppress_bind_attrs is not set) and h is allocated with
devm_kzalloc_obj(), cs752x_nand_remove() runs nand_cleanup(chip) and
returns to devres_release_all(), freeing h (with the embedded mtd_info,
nand_chip, and mutexes) and the ECC buffers.  Any later I/O or close() on
the open /dev/mtdX descriptor then dereferences freed memory.

Setting suppress_bind_attrs =3D true on cs752x_nand_driver.driver, or tying
a non-devm host allocation and nand_cleanup() lifetime to a kref via
mtd->_get_device and mtd->_put_device, would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-cs7542-=
nand-v16-0-76c5fac6bae5@gmail.com?part=3D6
