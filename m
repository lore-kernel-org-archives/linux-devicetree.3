Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990882;
	b=RIB7hRw1TvyGgXm1VdJaJkY0DcSXKofjbv31fAniaabB9V40RVMGmIcctCjQUvfCNdZn
	 nXZVf8oFztL3qaGr5wrkBqteyqHY3xutb5c/SEntZZgn79thoMuL1KfX7FapyGQSETScH
	 0CL9tkD3McHbQ0cZR29xSsQt6pN34zKVgvINtgwmdmFV+mqFw9BDNVj3+z5UOmGeOteL1
	 4D4p4C6wwt8HpNIjsfuSC3/70RF1bCuPGafd3BckakBeB7q9eK0W212ZiI5zQ14hhUyJd
	 6Z4mNLSGjrkoADYCl9RokzABJVmKBRjjjmumPRiRseOtipagJhHNy3Eb8sZRjeLdoRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jUwjPLU/6EMvOn6uloeIMW1XlWzghzdjEUYN4P970FU=;
	b=JkT7YiWEKLY7a/2SPDzcPapskuN14YsvQTiVibiFbXdkgXd9JBbz7DsLc4r4LGfVy4ma
	 YirFyjsZHKR1+J0381GKSmHOfa2IPEnyRLi6v1tXg172+YTG2Y9Vcd/GiWz2wWGkGQNSe
	 WtLekKH2paKVMNxIDSo/eGojZn9bpzSHR9WMkDSayawmreyzmM8jFiQAch6e96tfvFlAH
	 T0d4jllbbjPg6axk2ykxwxoteOCxQQ+uA6YeiDRlNoYaVteTYsOXOymu5Tj3tETm9DANu
	 cEkqnnZN7njM7oxAhCHP7c4oMNn0H+MittT7tKWvnjlGct55Z5KFP6ix5CGXTFVhk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EG2xmset;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8921606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EG2xmset
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233511F0092B;
	Fri, 11 Dec 2026 12:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990882;
	bh=jUwjPLU/6EMvOn6uloeIMW1XlWzghzdjEUYN4P970FU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EG2xmsetUMPPnjxiPnaNjuxhIkd3C6NsZhBU8tgcFHnD6mrb43UGnwQTiKVBELb0r
	 t8ZrOvmNb864mrYj3pPstMHbRCmljAh46YVVZ83iBBkwN+rMqSy7TNNFWQAh9nSZl6
	 QN3kIFA7LvIkSvRGViMycCwmdLF5nBCS5Z+acelrReHpIzFQqQE9lqlT7xfdfv+rHc
	 PK7863fhS1s93qdLoQ7YOpq2MB5Kw18PDCP+A51+3SYGq5fW5YAWjUsWM+ChKuW0jV
	 B+AdPim2wSiZcdMo27O3p8q5dmFXQcfkLJIEMpVH2OMSCpr4e6M0bYhc9rIh2HcjdP
	 HYfrAS35+LrqA==
Message-ID: <sashiko-outbox-263340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211114750.102115-2-paul.cercueil@bootlin.com>
References: <20261211114750.102115-1-paul.cercueil@bootlin.com>
 <20261211114750.102115-2-paul.cercueil@bootlin.com>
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
Date: Fri, 11 Dec 2026 12:07:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mailbox: marvell-mhu: missing posted-write flush before
  enable_irq()
- [Low] mailbox: marvell-mhu: dead OF/driver metadata on struct
  pci_driver
--

commit 440f182d00b783a2eac9721c6614f5ac7801a663
Author: George Cherian <gcherian@marvell.com>

mailbox: marvell-mhu: add Marvell MHU driver

This commit adds a PCI mailbox controller driver for the Message Handling
Unit on Marvell OcteonTx and OcteonTx2 platforms, providing a single channel
to the SCP for SCMI communication over shared memory.

> diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
> new file mode 100644
> index 0000000000000..bbf1353238089
> --- /dev/null
> +++ b/drivers/mailbox/marvell_mhu.c
> @@ -0,0 +1,230 @@

[ ... ]

> +static int mrvl_mhu_startup(struct mbox_chan *chan)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	/* Clear any pending interrupt */
> +	writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
> +
> +	/* Enable interrupts only if there is client for data */
> +	writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT_ENA_W1S);
> +
> +	enable_irq(mhu->irq);
> +
> +	return 0;
> +}
> +
> +static void mrvl_mhu_shutdown(struct mbox_chan *chan)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	/* Could be using SCP_TO_AP0_MBOX_RINT_DIS_W1S if we knew where it was =
*/
> +	disable_irq(mhu->irq);
> +}

[Severity: Medium]
Can enable_irq() retrigger the interrupt before the posted write to
SCP_TO_AP0_MBOX_RINT reaches the MHU?

mrvl_mhu_shutdown() leaves hardware interrupts enabled and relies on lazy
disable_irq(), so an SCP interrupt arriving while shut down sets
SCP_TO_AP0_MBOX_RINT and latches IRQS_PENDING.  On arm64, writeq_relaxed()
to PCI BAR 0 is a posted write with no ordering against the GIC-ITS write in
enable_irq():

CPU0                              CPU1
mrvl_mhu_startup()
  writeq_relaxed(1ul, ...RINT)    (posted write still in flight)
  writeq_relaxed(1ul, ...ENA_W1S)
  enable_irq(mhu->irq)
    check_irq_resend() -> GIC-ITS
                                  mrvl_mhu_rx_interrupt()
                                    readq_relaxed(...RINT) !=3D 0
                                    mbox_chan_received_data()  <-- spurious

The newly bound SCMI client then receives a spurious callback and passes a
stale shared-memory header to scmi_rx_callback().  Reading back
SCP_TO_AP0_MBOX_RINT with readq() before enable_irq() would flush the posted
clear at the device first.

[ ... ]

> +static const struct of_device_id mrvl_mhu_dt_ids[] =3D {
> +	{ .compatible =3D "pci177d,a067" },
> +	{ },
> +};
> +MODULE_DEVICE_TABLE(of, mrvl_mhu_dt_ids);

[ ... ]

> +static struct pci_driver mrvl_mhu_driver =3D {
> +	.name =3D DRIVER_NAME,
> +	.id_table =3D mrvl_mhu_ids,
> +	.probe =3D mrvl_mhu_probe,
> +	.driver =3D {
> +		.name =3D DRIVER_NAME,
> +		.of_match_table =3D mrvl_mhu_dt_ids,
> +	},
> +};

[Severity: Low]
Are the .driver fields and MODULE_DEVICE_TABLE(of, ...) needed on this
pci_driver?

__pci_register_driver() unconditionally overwrites drv->driver.name with
drv->name, and pci_bus_match() matches strictly via PCI IDs while
mrvl_mhu_probe() calls of_match_node(mrvl_mhu_dt_ids, dev->of_node)
directly.  PCI uevents and sysfs modalias also emit only pci: modaliases, so
MODULE_DEVICE_TABLE(of, mrvl_mhu_dt_ids) exports an unused alias.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211114750.1021=
15-1-paul.cercueil@bootlin.com?part=3D2
