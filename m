Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632964;
	b=iMv8aWaFFAVD26B4wbJXawHOXYS+EFR2DrO0g7Tt7H5V6UUK38tIQMfCGpZk+sDIrG7L
	 ZKg7LAOKB6H8VG/frq5T4kB2E7L6zRYKSqRmpouRqKDi6nmUKXuo6utIz67XvrAHEk1tE
	 FPGlNS7xczr2BYETdIVNMNJgZb0ZfD0/cIgYsGVr3zBDhLmx8dnQIm0D4An6Zq6+oivVE
	 GxEDkA1oL8cC45KxFN+fRFdTU3dwxliXQhXwvjLdd9DFEjizcjwdnsaKSvS1CndpLiYN2
	 CAAJiM+RkDkpDxDdqfd83c/kRKlSqA0YxGqItdWFvqbBF8csK2I/0FHHhZ02GY2jQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KjHwICYCt5rYm37/4+vEOyBye0elm3YcMWXT/gTcoMI=;
	b=o4ihXubYK0tQhELC8LXgYuNt6HX8vEnhsk5tmsClKwlUx9DfIoi/6C5mNw8weQnOo5Pw
	 eRSFF/yMNE5Y3PMdwiPSf/tdAP2AxnaY4KTueHrz4HD9KrsTw+obwBF1ZAbSxY7f7vsag
	 ZNh0XC/x5DSvUTkaHcWrYlcB+Ja+r8nvbqcHCI8CNCTHYq72iNjlM4jcbA+8mOhb7BmBz
	 tfVzKjvq3toJpEVYDyCvyOWH3cyJZu6Qyr2C74HRjEmGRncQ4YSe/QlXw52eQeCvCB397
	 fAFie2WESMQYdQ+fKKrhPlbiuw/OYwJaefmKa3d8muBxI3RcylIlRt25IqBJQRLcfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yd04F+mJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6241606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yd04F+mJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555221F00936;
	Mon,  7 Dec 2026 08:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632963;
	bh=KjHwICYCt5rYm37/4+vEOyBye0elm3YcMWXT/gTcoMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yd04F+mJUOp2coBDZsDurH2G3+FLXa8vFfzROOE+le4VdKcAONlVrbczNmrN2jQUm
	 x5rjymxRCGjzqxiEpnexZKuMizHpR+VMlazLFr20V2HYqWFiIolOvz7XGoNsYiGgeS
	 5Po+cra4QZKvjmyCZGLhzZUES6UGgCGbJzOysuLHdfjPC5N0nB8RiruK3VndHNPlPT
	 M8J01esmTK+9sPfn4SKph4PL23WdVh+V8FLRNVjIotU/26XNfJzrQdesWjvuVeM4lj
	 9Y+ib4ALhx0/oCsrni2nIt5ggX1bkHn7aarn47Z965mWvPf42IHojQfv+elW4xXdvd
	 HfwG9++fmG5jg==
Message-ID: <sashiko-outbox-253603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261207-b4-cs7542-nand-v10-3-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
 <20261207-b4-cs7542-nand-v10-3-cf1eeb051708@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:42:43 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mtd: rawnand: cs752x_nand_attach_chip() disables subpage writes
  for HW ECC
--

commit 817d0ce02eb41dd06dd34b947af46e9832997566
Author: Fil Dunsky <filipp.dunsky@gmail.com>

mtd: rawnand: Add Cortina CS7542 controller support

This commit adds a raw NAND controller driver for the Cortina CS7542
using programmed I/O, software ECC, and on-host 256-byte Hamming ECC.

> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs=
752x_nand.c
> new file mode 100644
> index 0000000000000..1c0f0c565e530
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c
> @@ -0,0 +1,763 @@

[ ... ]

> +static int cs752x_nand_attach_chip(struct nand_chip *chip)
> +{

[ ... ]

> +	ecc_total =3D mtd->writesize / 256 * 3;
> +	/* The standard Hamming layout reserves the last 24 or 48 OOB bytes. */
> +	if (ecc_total > (mtd->oobsize =3D=3D 64 ? 24 : 48))
> +		return -EINVAL;
> +	chip->options |=3D NAND_NO_SUBPAGE_WRITE;
> +	chip->ecc.placement =3D NAND_ECC_PLACEMENT_OOB;

[Severity: Low]
As reported by Miquel Raynal on v7 [1], does cs752x_nand_attach_chip()
still need to set NAND_NO_SUBPAGE_WRITE for on-host Hamming ECC?
Disabling subpage writes prevents SLC subpage features such as compact
UBI EC/VID header placement in the primary ECC mode.

In cs752x_nand_hwecc_op() and fill_hamming_oob_data(), software reads
each 256-byte step from FLASH_NF_ECC_GEN0 + 4 * i into chip->oob_poi
and writes it to FLASH_NF_DATA via cs752x_nand_words().

Since hardware does not auto-insert ECC into the OOB stream, could a
custom ecc.write_subpage callback mask untouched subpage ECC bytes to
0xff instead?  If a hardware quirk or Almond+ compatibility constraint
prevents subpage writes, it would help to document that here.

[1] https://lore.kernel.org/r/87mrqmk691.fsf@bootlin.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-cs7542-=
nand-v10-0-cf1eeb051708@gmail.com?part=3D3
