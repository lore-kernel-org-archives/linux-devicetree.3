Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396206;
	b=t17Ew39Z/6lJXR9hRyDzFuZZkHEnQaLFdRUTWxifUBlNoiHIHM2oYoLlV2rbAS5SQtKI
	 s0XmAQNoVFl6YNnx/H4ag5FzamBjARkngITzqkRa4XXNKpkNPH3oYxfUSmMy6/Oqc0E9J
	 uM7Kl7bdCCmBlwuDLx8ARwlmBB5PivFNHCy27Sf7uswyMk/IGNlQp8RJh5GeHj196Tb1Q
	 1kww6x6bKXBFQ9f974ZFN/fOFuahVhzXc1l/2wt6ZTWUJVJFwlyNp/Yp63nai3yQAs0io
	 NK4cfRPtab7urfBdbEYeOCFYGaQitkmMlO4lcHTBxThrhm3iUhGxsXDIgJl7HawVsUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hUWTJHjFx0XnoOdG9cYQFcdhHp9hQ69lrRUHF6zAv6U=;
	b=JeWELjWYNfWDSyhvOLkHH5B4C+2lowbl63z4gpvsnQ5XSMAtVRDg8BZo+yXIpTXp7RDB
	 a4f1DdYgAR/FWWJbwezhjneCN1sd/tnrgizmF/ZwwvQ5X+4h1ynzcJz8zMhoucuiWxB3E
	 ssCvepiWnvhobM6IwgKR13XtEHJ9vVk2bPxNyfTAiTl9Sr0PEuJ79vmQycOXwPgVI2Piq
	 u82g285oFCUmVYXqPFavkwuD91yrrqkB5boHsGy1E3lwVP99JLt0MYREu8sYsWxM/UQW5
	 XADeJmwijyUsAxuNysqvQlh6NBuOxFczIRXbB/A6SGeg3Mn2/IlWLkbuXYFfRHDvwkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp4Maof1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3587606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp4Maof1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F401F000D9;
	Sun, 27 Dec 2026 18:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798396206;
	bh=hUWTJHjFx0XnoOdG9cYQFcdhHp9hQ69lrRUHF6zAv6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cp4Maof1RJYBMrv5rkg9S8yKe9L55kWwfbOt66esjVVAPX5HkUn7FxUHWFBK/X7iq
	 E6Vv8inPP/AZNlneZvJ+2A71uDYh45+04KA+cUicQNU787sIMAAAyWNnUAAUe1iYBA
	 T4g6gQUW2VWv5LY28ux1J0I3INVYdPPH3p5tWxLfmd3zJnQrLtPyEpt48GtqhcFg6c
	 a13XmYGxb6Tt2ScfG5xnIuOHGwFKPHCRs3M0t6Z2f5As681fzYjcuwn50SgteJwo/G
	 EX9joqwmauXKmgHcVmM9qJsvQxeSLFiaQo50aAolmt1z8Xv9q0eD9D7pz2z3dJ8Tr4
	 xdB2VbC+xeNlg==
Message-ID: <sashiko-outbox-289743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] bcma: add host driver for the BCM6362 integrated
 WLAN backplane
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Ferri" <alessio.ferri@mythread.it>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-bcm6362-wlan-v5-4-4c40ce5a2666@mythread.it>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
 <20261227-bcm6362-wlan-v5-4-4c40ce5a2666@mythread.it>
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
Date: Sun, 27 Dec 2026 18:30:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bcma: unaligned buffer access in bcm6362
  block_read()/block_write()
- [Medium] bcma: reversed byte order in bcm6362
  block_read()/block_write()
- [Medium] bcma: unconditional unregister in bcma_modexit() after init
  failure
--

commit ca24422b15127eb843fd088a2899ae835338069a
Author: Alessio Ferri <alessio.ferri@mythread.it>

bcma: add host driver for the BCM6362 integrated WLAN backplane

This commit adds a bcma SoC host driver for the Broadcom BCM6362
integrated WLAN backplane, handling power-on sequencing, big-endian
register and block I/O accessors, and wrapperless agent register
emulation.

> diff --git a/drivers/bcma/host_soc_bcm6362.c b/drivers/bcma/host_soc_bcm6=
362.c
> new file mode 100644
> index 0000000000000..e8400cb624484
> --- /dev/null
> +++ b/drivers/bcma/host_soc_bcm6362.c

[ ... ]

> +#ifdef CONFIG_BCMA_BLOCKIO
> +/* Buffers are kept in bus byte order, so copy them without swapping. */
> +static void bcma_host_soc_bcm6362_block_read(struct bcma_device *core,
> +					     void *buffer, size_t count,
> +					     u16 offset, u8 reg_width)
> +{
> +	void __iomem *addr =3D core->io_addr + offset;
> +
> +	switch (reg_width) {

[ ... ]

> +	case sizeof(u16): {
> +		__be16 *buf =3D buffer;
> +
> +		WARN_ON(count & 1);
> +		while (count) {
> +			*buf =3D (__force __be16)__raw_readw(addr);
> +			buf++;
> +			count -=3D 2;
> +		}
> +		break;
> +	}
> +	case sizeof(u32): {
> +		__be32 *buf =3D buffer;
> +
> +		WARN_ON(count & 3);
> +		while (count) {
> +			*buf =3D (__force __be32)__raw_readl(addr);
> +			buf++;
> +			count -=3D 4;
> +		}
> +		break;
> +	}

[Severity: Medium]
Can casting buffer directly to __be16 * or __be32 * and dereferencing it
cause unaligned accesses on MIPS?

In b43 PIO mode, pio_rx_frame() calls skb_reserve(skb, 2) and passes
skb->data + padding to b43_block_read() with sizeof(u32), which is only
2-byte aligned when padding is 0.

On 32-bit MIPS, unaligned 16-bit and 32-bit accesses trap into do_ade()
on every word, causing software emulation overhead or a kernel crash
under UNALIGNED_ACTION_SIGNAL.  bcma_host_soc_bcm6362_block_write() has
the same issue on TX skb buffers.

[ ... ]

> +static void bcma_host_soc_bcm6362_block_write(struct bcma_device *core,
> +					      const void *buffer, size_t count,
> +					      u16 offset, u8 reg_width)
> +{
> +	void __iomem *addr =3D core->io_addr + offset;
> +
> +	switch (reg_width) {

[ ... ]

> +	case sizeof(u16): {
> +		const __be16 *buf =3D buffer;
> +
> +		WARN_ON(count & 1);
> +		while (count) {
> +			__raw_writew((__force u16)*buf, addr);
> +			buf++;
> +			count -=3D 2;
> +		}
> +		break;
> +	}
> +	case sizeof(u32): {
> +		const __be32 *buf =3D buffer;
> +
> +		WARN_ON(count & 3);
> +		while (count) {
> +			__raw_writel((__force u32)*buf, addr);
> +			buf++;
> +			count -=3D 4;
> +		}
> +		break;
> +	}

[Severity: Medium]
Does copying words unswapped with __raw_writew()/__raw_writel() reverse
the byte order expected by b43 PIO?

The 802.11 PIO FIFO registers map stream byte 0 to bits 0..7, which are
the least significant bits of the big-endian register word.  Writing a
byte stream unswapped places byte 0 in bits 24..31, corrupting TX frames
and dropping 1-3 byte tails in tx_write_4byte_queue().

Symmetrically, bcma_host_soc_bcm6362_block_read() reverses RX words so
pio_rx_frame() reads rxhdr->frame_len as 0 and drops every frame.

Using get_unaligned_le16()/get_unaligned_le32() with
iowrite16be()/iowrite32be() (and ioread16be()/ioread32be() with
put_unaligned_le16()/put_unaligned_le32() on read) would fix both the
byte order and the unaligned accesses.

[ ... ]

> diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
> index 72f045e6ed513..4ccc9fb98f616 100644
> --- a/drivers/bcma/main.c
> +++ b/drivers/bcma/main.c
> @@ -682,6 +682,11 @@ static int __init bcma_modinit(void)
>  		pr_err("SoC host initialization failed\n");
>  		err =3D 0;
>  	}
> +	err =3D bcma_host_soc_bcm6362_register_driver();
> +	if (err) {
> +		pr_err("BCM6362 WLAN host initialization failed\n");
> +		err =3D 0;
> +	}
>  #ifdef CONFIG_BCMA_HOST_PCI
>  	err =3D bcma_host_pci_init();
>  	if (err) {
> @@ -699,6 +704,7 @@ static void __exit bcma_modexit(void)
>  #ifdef CONFIG_BCMA_HOST_PCI
>  	bcma_host_pci_exit();
>  #endif
> +	bcma_host_soc_bcm6362_unregister_driver();
>  	bcma_host_soc_unregister_driver();
>  	bus_unregister(&bcma_bus_type);
>  }

[Severity: Medium]
If bcma_host_soc_bcm6362_register_driver() fails in bcma_modinit(), won't
bcma_modexit() still call bcma_host_soc_bcm6362_unregister_driver() on
module unload?

Because bcma_modinit() resets err =3D 0 without recording the failure,
bcma_host_soc_bcm6362_driver.driver.p remains NULL and
driver_unregister() will trigger WARN(1, "Unexpected driver unregister!\n").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-bcm6362-wl=
an-v5-0-4c40ce5a2666@mythread.it?part=3D4
