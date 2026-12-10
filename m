Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903216;
	b=e9w0bYSWUZ5ywuw5gij2Kk90RK5q5c/9i0aSXRtiz14L07W2wLlUWI0UsnmSEvPRB4Rq
	 Yoort+7wd/StEcOTFYRwXqtYyXQ1v8EJsxEQbuzxODv9MAYP0Zm20rtOTKjouG0FVPQbF
	 TBBbeoQJ97Lri2Av1AS6AS5DfXLaGUJvpFKwXBYt7CEQqcCHvtLFBXfCLs+c3zTulqbN+
	 c9q5+JykKfzwRiR+Oeo7O59ed3MguQW6HymSGgrjJYn74b+1wmJNIWpafgQXB8gh0KJki
	 FSkVZ+dxB2QU7B++lfGGesar8cHWNTsvbrWKPQEtM/zjL4LIsX5SiDzS6pa48SQ585A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x11vTno1MiNq1K3QE1gKvWZEgrRYkTxMetzZ00jo6n0=;
	b=fVBy/nV+87P8zi0QiarAn+kAofWJfw1OFFO9fuT1LsWHe+lN/FtO8QblpCZpIYqxqUTH
	 E7Irc4lBcnk99m67otPdzxRE+DLACW5UfS9CkyvVf8Pv8e4UOeEN3QuMT/9ohVXcZnTnY
	 Au+bR4YAK1nJl/vsJ4dVgOvg/p0AsOdZKOEd6CtDSJlDbOcY8UOxcHQ1tZ+mPEH/lr1lV
	 kgdijAHrcmSzz2pl8YCr5B31nJ7T6Vsr7PgZmq1gaaKXzxZ4h17GauqDsmHORTa9UVGZ+
	 S4XRQVhy7TGsSJyLlB/HK2QUQyv2bR84oJKE0DVEP5bF7GAZbOVKzhtQN262bFNNe/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rv0T+GOd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840F0606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rv0T+GOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4ED1F00A11;
	Thu, 10 Dec 2026 11:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903216;
	bh=x11vTno1MiNq1K3QE1gKvWZEgrRYkTxMetzZ00jo6n0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rv0T+GOd9CBIwmTfeXUjUjQqdfi70V1oszTR5qlSF2UFK5tBjFMIC8iQBvZVBIlIv
	 aj/5TKseAssrIC2svHpEYns9grjXuGhm9iNNrhxQQ0M1TQvtIZO8pWJwc7/W5ANo/T
	 Kv68LXnjE0RHQsNqBfWW35xVfuNFMVjF8sKndKevSU7jRkskXcWILmW+IcKqGDUWfV
	 kd+OOvqcCONxOWx4IR/BJr5WxMaqf0Cbr3+y7yp9E3TlOWkQ96VSStIHMNK8vTgRwy
	 SSu4NEOSv8ldow5rtHATVysE7UI/Ie9mPxORNkSYSkPq7gJk/0DStAc8cfTKvh4D1f
	 KkN7KmHv3OcQQ==
Message-ID: <sashiko-outbox-260943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210112412.65012-2-paul.cercueil@bootlin.com>
References: <20261210112412.65012-1-paul.cercueil@bootlin.com>
 <20261210112412.65012-2-paul.cercueil@bootlin.com>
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
Date: Thu, 10 Dec 2026 11:46:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mailbox: marvell-mhu: stale RX status not cleared in
  mrvl_mhu_startup()
- [Low] mailbox: marvell-mhu: missing PCI_MSI Kconfig dependency
- [Low] mailbox: marvell-mhu: redundant pci_free_irq_vectors() devm
  action
--

commit 720609a2964eb7d3ae644b5b88527d32bd242aed
Author: George Cherian <gcherian@marvell.com>

mailbox: marvell-mhu: add Marvell MHU driver

This commit adds a PCI mailbox controller driver for the Marvell Message
Handling Unit on OcteonTx and OcteonTx2 platforms, providing a single
SCMI communication channel between the AP and SCP.

> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index ab869769e2789..1a3517b71e7ee 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -195,6 +195,17 @@ config MAILBOX_TEST
>  	  Test client to help with testing new Controller driver
>  	  implementations.
> =20
> +config MARVELL_MHU
> +	tristate "Marvell Message Handling Unit"
> +	depends on ARM64 || (COMPILE_TEST && 64BIT)
> +	depends on PCI && OF

[Severity: Low]
Should this depend on PCI_MSI instead of PCI?

mrvl_mhu_setup_irq() unconditionally requests 3 MSI-X vectors via
pci_alloc_irq_vectors() with PCI_IRQ_MSIX and no INTx fallback.  When
CONFIG_PCI=3Dy and CONFIG_PCI_MSI=3Dn, the driver still builds, but
pci_alloc_irq_vectors() always fails with -ENOSPC during probe.

> diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
> new file mode 100644
> index 0000000000000..bf1a7040bd307
> --- /dev/null
> +++ b/drivers/mailbox/marvell_mhu.c

[ ... ]

> +static int mrvl_mhu_startup(struct mbox_chan *chan)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	/* Enable interrupts only if there is client for data */
> +	writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT_ENA_W1S);
> +
> +	enable_irq(mhu->irq);
> +
> +	return 0;
> +}

[Severity: Medium]
Can a stale bit in SCP_TO_AP0_MBOX_RINT trigger a spurious RX interrupt
before the mailbox client finishes initializing?

mrvl_mhu_shutdown() leaves the hardware interrupt enabled and nothing
clears SCP_TO_AP0_MBOX_RINT before enable_irq().  A pending bit left from
firmware or a late reply after shutdown immediately fires
mrvl_mhu_rx_interrupt() during mbox_request_channel().

For SCMI, scmi_probe() calls scmi_channels_setup() before
scmi_xfer_info_init(), so an early RX callback reaches
scmi_xfer_lookup_unlocked() with info->tx_minfo.xfer_alloc_table still
NULL, causing a NULL pointer dereference in hardirq context.

Clearing SCP_TO_AP0_MBOX_RINT before enabling the interrupt avoids this.

[ ... ]

> +static void mrvl_mhu_free_irq_vector(void *pdev)
> +{
> +	pci_free_irq_vectors(pdev);
> +}
> +
> +static int mrvl_mhu_setup_irq(struct mrvl_mhu *mhu, struct pci_dev *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	int ret, nvec;
> +
> +	nvec =3D pci_alloc_irq_vectors(pdev, INT_VECS, INT_VECS, PCI_IRQ_MSIX);
> +	if (nvec < 0)
> +		return nvec;
> +
> +	ret =3D devm_add_action_or_reset(dev, mrvl_mhu_free_irq_vector, pdev);
> +	if (ret)
> +		return ret;

[Severity: Low]
Is mrvl_mhu_free_irq_vector() redundant and against the PCI managed API
contract?

mrvl_mhu_probe() uses pcim_enable_device(), so pci_alloc_irq_vectors()
already registers pcim_msi_release() via devres before devm_request_irq().
pci_free_irq_vectors() warns against calling it on pcim_enable_device()
devices, and dropping this action keeps the same teardown order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210112412.6501=
2-1-paul.cercueil@bootlin.com?part=3D2
