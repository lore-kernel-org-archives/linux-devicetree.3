Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985482;
	b=Myt3/HG1DPOtpuOoTDtUBQ6ITKSTCZAJwN6c2FTcEurMH4vNgD2qzXUZ9HluP7OWKqPd
	 tFGdpZAl5Ft/LY10M5Iie3ASRrDom9jXCv7ECfNQ9uqbZ+6jw96nD5oZHuR3T4Lkf+zBR
	 BAeydybGbvNSGiG5uQRAy42pPcIvOlVlgly9L6Eusxkan138XzpZU56EPeWKFV5Qzt7es
	 NU+iCjWMEgcspOliGkRfJSgxTiZl1Ov1W772Aq1MvE0mR6zFjcLgTTkwO2Doth6gx8Rfp
	 Ois1i320JPL3d0Wbr6+NQRfJhdSZqj7AUYDEwPH7bxmkXYN2k3Ww5iaqOlDyHCvw7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8J3ROSrfuJ6ByOAtJMld+hMAq/LIr85e3E6xSPcz3eg=;
	b=Xg4gva3JCDdrhkzBLZOctSlE37pMiFRm1PL8BzJqqHyN+2fbA28vnOqSWYKDf/gq0mp4
	 GilGkOZh7y9w9RefKSazNZGy45LZKG4HTNJL4RMqZG7xWbsRFwFOmJBVD+ydCaw+qqc0J
	 hStkXdGXcJRRSzEXKPLdpAilerciCS2/GgofYAKrxeKHUdSi92rSRe0/YcbpmQewlkWe+
	 +scz/dGVoAc4YfNEod6UkgVsD0eEprPYmSPoq6dRwOYiw9wXecOP1xyVHJ+ODDaNDmzrJ
	 8L6n/wdxQmyHnaCjame0oFsaRPBpr+FxyQh2fd1kFZ3XcyFFzbloTAOKJlUhJUCXZaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyFeYXTA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BB4606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyFeYXTA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1507B1F0092B;
	Fri, 11 Dec 2026 10:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985482;
	bh=8J3ROSrfuJ6ByOAtJMld+hMAq/LIr85e3E6xSPcz3eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GyFeYXTAmotvjTxfD9YxODoCy4LuBnBwe58JA/7VpV2W318ltvXch3KchD6Tg+cmq
	 gNNOUYb2csCjDpbvmVtQDQP2nzqKeI+CVKBy8iZai6ZfHGY/NcqHOjvaH1DJz2GVbw
	 SZebScZQRBp9bs10Dyejk5U9A2msqqMdCDJjgT6Q+Z5+GTgCvmXqi4Iv8OuIVfvCeh
	 aQmYFQIkUbXNZAodFHHXtsmvweBQuJJl2XJgZOuipvpxOfmTM8hbCQd/7Dx7OA/kUY
	 NHZb/LcTn0IQeQo9244PmSFWPvPDiZZ4P96UnCBkeJi9GM0qtWzLLKU3zKKCuxVSU1
	 u8tL0TQd0r3og==
Message-ID: <sashiko-outbox-263115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/3] EDAC/cadence: Add Cadence DDR EDAC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261211-paul-v7-3-rc1-edac-v10-2-675d2252772a@bootlin.com>
References: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
 <20261211-paul-v7-3-rc1-edac-v10-2-675d2252772a@bootlin.com>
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
Date: Fri, 11 Dec 2026 10:38:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] EDAC/cadence: rmw() omits clearing mask before ORing ECC_XOR
  check bits
- [Medium] EDAC/cadence: missing .owner on ecc_error_fops causes UAF on
  module unload
- [Low] EDAC/cadence: setup_mc() looks up memory node by name instead of
  device_type
- [Low] EDAC/cadence: mc_err_handler() checks and acks non-EDAC
  interrupt bits
--

commit 6078d05eb2427ac0be31612f1897ca65a2f14ce3
Author: Paul Louvel <paul.louvel@bootlin.com>

EDAC/cadence: Add Cadence DDR EDAC driver

This commit adds an EDAC driver for the Cadence DDR memory controller
found on Renesas RZ/N1x SoCs, with interrupt-based error reporting and
debugfs error injection.

> diff --git a/drivers/edac/cadence_edac.c b/drivers/edac/cadence_edac.c
> new file mode 100644
> index 0000000000000..91092f7c32c60
> --- /dev/null
> +++ b/drivers/edac/cadence_edac.c
> @@ -0,0 +1,380 @@

[ ... ]

> +static irqreturn_t mc_err_handler(int irq, void *dev_id)
> +{
> +	struct mem_ctl_info *mci =3D dev_id;
> +	struct mc_priv *priv =3D mci->pvt_info;
> +	u32 status, err_addr, syndrome, reg;
> +
> +	status =3D readl(priv->io_base + ECC_INT_STAT);
> +	if (!status)
> +		return IRQ_NONE;

[ ... ]

> +	writel(status & ECC_INT_ACK_MASK, priv->io_base + ECC_INT_ACK);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Low]
Should mc_err_handler() check and acknowledge only ECC_INT_EDAC instead of
the full ECC_INT_STAT and ECC_INT_ACK_MASK?

mc_probe() unmasks only the four ECC_INT_EDAC bits, leaving the other 18
bits of ECC_INT_CTRL_MASK masked.  If a spurious interrupt arrives while a
masked non-EDAC status bit is set, checking !status returns IRQ_HANDLED
without handling any error, and writing status & ECC_INT_ACK_MASK clears
unrelated controller status bits that this driver does not own.

[ ... ]

> +static void rmw(struct mc_priv *priv, u32 reg, u32 mask, u32 val)
> +{
> +	u32 regval;
> +
> +	regval =3D readl(priv->io_base + reg);
> +	regval |=3D field_prep(mask, val);
> +	writel(regval, priv->io_base + reg);
> +}
> +
> +static ssize_t force_ecc_error(struct file *file, const char __user *dat=
a, size_t count,
> +			       loff_t *ppos)
> +{
> +	struct device *dev =3D file->private_data;
> +	struct mem_ctl_info *mci =3D to_mci(dev);
> +	struct mc_priv *priv =3D mci->pvt_info;
> +
> +	spin_lock(&priv->lock);
> +
> +	rmw(priv, ECC_XOR, ECC_XOR_CHECK_BITS, priv->xor_check_bits);
> +	rmw(priv, ECC_STAT, ECC_STAT_FWC, 1);

[Severity: Medium]
Does rmw() forget to clear the masked bits with regval &=3D ~mask before
ORing in field_prep(mask, val)?

field_prep() only shifts and masks val, so repeated debugfs injections
accumulate bits in ECC_XOR_CHECK_BITS instead of replacing them.
Injecting a second single-bit error on a different bit turns it into an
uncorrectable multi-bit error, and writing 0 can never clear latched bits.

[ ... ]

> +static const struct file_operations ecc_error_fops =3D {
> +	.open =3D simple_open,
> +	.write =3D force_ecc_error,
> +	.llseek =3D generic_file_llseek,
> +};

[Severity: Medium]
Can omitting .owner =3D THIS_MODULE on ecc_error_fops cause a use-after-free
on module unload?

EDAC_CADENCE is tristate, and without .owner set, opening the inject
debugfs file does not pin the module.  If cadence_edac is unloaded while
the file descriptor stays open, closing it calls full_proxy_release(),
which dereferences real_fops in freed module memory.

Setting .owner =3D THIS_MODULE (or using struct debugfs_short_fops) avoids
this.

[ ... ]

> +	np =3D of_find_node_by_name(NULL, "memory");
> +	if (!np)
> +		return dev_err_probe(&pdev->dev, -ENODEV, "unable to find memory node\=
n");

[Severity: Low]
Should setup_mc() use of_find_node_by_type(NULL, "memory") instead of
of_find_node_by_name()?

Device node names outside documented child nodes should not be treated as
Devicetree ABI.  Looking up by name fails with -ENODEV if a valid
device_type =3D "memory" node has another name, or picks the wrong node if
an unrelated node named memory appears earlier in the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-paul-v7-3-=
rc1-edac-v10-0-675d2252772a@bootlin.com?part=3D2
