Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813728;
	b=UlR6PCr0209X14ENP3SlE/ymKAZ8ocYRq6e0GSpGDPb1x+lZfTzQ2ShhfTW8ttqf0W5A
	 ofV8+hR5S3wBr0HD7YuDALjRCctoEsyYQtpbU75tFvle7HtV4XBYs/bUHDPvlLH5kXfEQ
	 IIfF6CHDozcv977zaC72qPajJ1Gj8Jr+JNodkY9Re2vJzo2q5+uu66wMqaCvAP8MyN4RX
	 Sw+Q0XXL3Ra5CbViEJ6TYUMtd45lVK96hlfyxC7LYibXWWGd1RBOqjdAFb7boBBETmxvA
	 QgXqBbbMCg4aGmjbx1u8W7MDK2XT5K/2jDmU51gIJbNUFuonYE6o1ZZLGkGOS0k9P1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3sLET6nGoKKCPfpTknwXuId2Xk0gJO672uJwI5fsQtc=;
	b=hAur66QzADclS+87sWBk8y58j5mnCSKWFo9nAGpF0xLbM7NqoyrSHfSPza1+6dp1/aYC
	 2f1bws7wswg3tZOGx6msIA22O1EBSBVg86DVgc84Cgkbk31kTAYD5t8QIg1bfOnqOlJCF
	 AkgcWvjoxHx0LvHnoHvLVENrT6BvgYA55ds4sojHLiJdYk0ZHJquafwVEyDU4pfS1efou
	 c7oQy6ZEeJN3RlFbWaAIoHUokhRFATx6yoJlGN7scGU2EYGHW/JtKiZSXjXJRZ7w/J0cK
	 MsBhpPONSZTvmgvQDOF13GSH2Mjeg9nEWPbaov70rMASf5bLHtSJKGW+ziKdxtIFrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxNPAULA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E176B606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxNPAULA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115341F00A10;
	Wed,  9 Dec 2026 10:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813727;
	bh=3sLET6nGoKKCPfpTknwXuId2Xk0gJO672uJwI5fsQtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GxNPAULA9inCOBq42q94Ohr/dLLMVig/V7eIPR3ZZ3Gh2uf2WnKTJIIizZFj7a7ZC
	 VykXApCtcCU4ba9aRc5TyH/o/+SdOslno64z+TtiWcBqn3GgvmwUs2BuDlu1koa7WG
	 FmRY3NlPJHf5+2RXyEUVfHpFtMx7czQEmFrxiuNQgVFqF7oKVJbs5kC6CgGlEPcWnm
	 55T8YG5tPzcQEcSGfdcXG51UO3mSKNaW9SIJXklLtN5KvpL17Og/HAKhVED6gPwa51
	 Sby7RoGKpUmj6QlAo0DySSOkkvOBUyRqn8xYUr533nkQuhAc1xnzdzyWzycFE6ccDP
	 8o16KrVY0QHlg==
Message-ID: <sashiko-outbox-258556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261209-b4-cs7542-nand-v14-3-4f422ea36109@gmail.com>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
 <20261209-b4-cs7542-nand-v14-3-4f422ea36109@gmail.com>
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
Date: Wed, 09 Dec 2026 10:55:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mtd: rawnand: cs752x: module text UAF via
  module_put(THIS_MODULE) in cs752x_nand_mtd_put()
- [Medium] mtd: rawnand: invalid __module_get(THIS_MODULE) in
  cs752x_nand_remove()
- [Low] mtd: rawnand: cs752x_nand_detach() mutates internal
  chip.pagecache.page
- [Low] mtd: rawnand: cs752x_nand_driver unnecessarily sets
  suppress_bind_attrs
--

commit 437ec783f3c63136d053f6478a10567e674d5e89
Author: Fil Dunsky <filipp.dunsky@gmail.com>

mtd: rawnand: Add Cortina CS7542 controller support

This commit adds a raw NAND controller driver for the Cortina CS7542 using
programmed I/O, bounded polling, and optional 256-byte hardware Hamming ECC.

Link: https://lore.kernel.org/all/sashiko-outbox-256632@kernel.org/

> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 0000000000000..37f3417875d0f
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c

[ ... ]

> +static int cs752x_nand_mtd_get(struct mtd_info *mtd)
> +{
> +	struct cs752x_nand_host *h =3D to_host(mtd_to_nand(mtd));
> +
> +	/* MTD core drops its module reference before calling _put_device. */
> +	if (READ_ONCE(h->detached) || !try_module_get(THIS_MODULE))
> +		return -ENODEV;
> +	kref_get(&h->refs);
> +	return 0;
> +}
> +
> +static void cs752x_nand_mtd_put(struct mtd_info *mtd)
> +{
> +	cs752x_nand_put_host(to_host(mtd_to_nand(mtd)));
> +	module_put(THIS_MODULE);
> +}

[Severity: Medium]
Can module_put(THIS_MODULE) here cause a use-after-free of the module text?

When the platform device is removed while an MTD handle stays open, closing
the last handle drops master->owner in __put_mtd_device() and then drops the
final module reference from inside cs752x_nand_mtd_put():

CPU0                                CPU1
put_mtd_device()
  __put_mtd_device()
    module_put(master->owner)
    cs752x_nand_mtd_put()
      cs752x_nand_put_host()
      module_put(THIS_MODULE)
                                    delete_module()
                                      try_stop_module()
                                      mod->exit()
                                      free_module()
      <epilogue / return>  <-- use-after-free

Because no device remains bound to the driver, rmmod can unmap cs752x_nand.=
ko
before CPU0 finishes returning from cs752x_nand_mtd_put().  Fixing this
safely requires __put_mtd_device() in drivers/mtd/mtdcore.c to save
master->owner and call module_put() after master->_put_device() returns.

> +
> +static void cs752x_nand_detach(struct cs752x_nand_host *h)
> +{
> +	/* Drain chip operations before devres releases the registers and clock=
s. */
> +	guard(mutex)(&h->controller.lock);
> +	WRITE_ONCE(h->detached, true);
> +	h->chip.pagecache.page =3D -1;
> +}

[Severity: Low]
Should cs752x_nand_detach() avoid modifying chip.pagecache.page directly?

chip->pagecache is raw NAND core internal state that no other controller
driver touches.  Calling nand_get_data_buf(&h->chip) or adding a raw NAND
core helper would invalidate the page cache without reaching into nand_chip
internals.

[ ... ]

> +static void cs752x_nand_remove(struct platform_device *pdev)
> +{
> +	struct cs752x_nand_host *h =3D platform_get_drvdata(pdev);
> +	int err;
> +
> +	cs752x_nand_detach(h);
> +	err =3D mtd_device_unregister(nand_to_mtd(&h->chip));
> +	if (err) {
> +		/* A failed unregister can leave registered device objects visible. */
> +		kref_get(&h->refs);
> +		__module_get(THIS_MODULE);
> +		dev_err(h->dev, "cannot unregister detached NAND: %d\n", err);
> +	}
> +}

[Severity: Medium]
Is __module_get(THIS_MODULE) valid in cs752x_nand_remove()?

__module_get() requires the caller to already hold a live module reference,
which neither platform device removal nor module_exit() holds.  During rmmo=
d,
delete_module() has already zeroed the refcount and set MODULE_STATE_GOING
before calling mod->exit(), and calls free_module() unconditionally once
mod->exit() returns.

As a result, incrementing the refcount here cannot keep the module loaded,
leaving still-registered MTD callbacks pointing into freed module text while
kref_get(&h->refs) leaks the host object.

[ ... ]

> +static struct platform_driver cs752x_nand_driver =3D {
> +	.driver =3D {
> +		.name	=3D "cs752x_nand",
> +		.of_match_table =3D cs752x_nand_dt_ids,
> +		/* Keep the board's boot flash out of manual bind/unbind. */
> +		.suppress_bind_attrs =3D true,
> +	},

[Severity: Low]
As reported by Miquel Raynal on v7 [1], is .suppress_bind_attrs =3D true ne=
eded
here?

None of the other raw NAND platform drivers in drivers/mtd/nand/raw/ set th=
is
flag, and cs752x_nand_remove() now detaches active MTD users and
reference-counts the host.  Unless there is a CS7542-specific reason manual
bind/unbind remains unsafe, this flag can be dropped.

[1] https://lore.kernel.org/r/87mrqmk691.fsf@bootlin.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-cs7542-=
nand-v14-0-4f422ea36109@gmail.com?part=3D3
