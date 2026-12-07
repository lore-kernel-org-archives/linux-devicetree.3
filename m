Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615263;
	b=eVvfalaraVjRZ86UF4tXr5wyHWgurW0Dja9TC55xuSSH6PVu7Ek5pGthUaCGb6r0a/jF
	 5wBZaDInMfqRzGfga5e/WTiKC2TK9MBQRUlCcJuYdenddlGHXHfyfmyn5DYNbJyyvRFPz
	 30ZHljDXjQukn40ov0NlpHSzqGmaurmZmPrItKvzgF0wQJNFm/W4csybmnQcWyy7VdJ98
	 baYmGfO53tzboAvRvgmH4AH77pEjo07Xzu/NDUpmHTwhtd7CSq5Iucf+xmqIB1pd7MiJ/
	 OW42BqHOeKGVnA47ud5mDwEROGJ8SoP2ZjLY49rEfUipXU1kmj8uMvEIiznoze/RBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615263;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KyQQtUkcF8QLjqCHBFTj+xdN+9aCAj/KZmF0+U5Epxk=;
	b=41FmwSfHm2ofcbNjAzhED04xLmgmBPMK3h3F0/Jxgd4zSt1kcQACZBESupDJk8BeOpVX
	 LCLxZkJt+cYJ1equ85Irq9h/uhFbY8HJh2PdNkAoH/jcv5lDziHI1ko/5vIVURWCVc/E6
	 RwUjL7UBhISQabs3ibARPxPUea18h05uuUK/lQoY0FdJFx7nxU5V30GJURDIl+dWoq31v
	 UVflSqxtCV4U58dxbXWMl9YWVLl1eyEjZkpzJvqAsEmRZbcdeFBpo/oODz4rsl+loRKFI
	 bmyXGmPFJcjaxAyPPEdzD777Ix8h6zpToIB/2bAuW6PYLU2EBzV8V5wAjg9KL2NOUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSAgdSGm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8661606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSAgdSGm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8523B1F0093B;
	Mon,  7 Dec 2026 03:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796615262;
	bh=KyQQtUkcF8QLjqCHBFTj+xdN+9aCAj/KZmF0+U5Epxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nSAgdSGmLi88VCKKet+nQNnVKFcSeSegfh9TZUTkK8p3dxUG0uo02NWNaF6t+s9mh
	 eK1dN4qX/guWWjfm0hxSTWRliDQZqozITURb0g6JeLIQzfvBZaLIIfaRajpXp87p3+
	 CkLZjAEoTkJ343QGqUkmjizAfsgrOIZ8TBuDEgA3xr2jtJC/gMRn3nd3qQk3nEEeOh
	 GJ1pEuqDZ3bS/JhGKg0a7LhNeOvUcAplwdAOeBz4228fcCb4BCG5ebYvXQ3c31VCqh
	 CJOIEtyiYJjbAOFO3Kg4FMJKlxsFtNuqfa0Ft20wm1PHFnjhunAze9+vWurK5SPUau
	 4Pi1g0r9ekKEQ==
Date: Mon, 7 Dec 2026 04:47:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Message-ID: <20261207-peach-penguin-of-triumph-0afcbf@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
 <20261203161314.150563-2-paul.cercueil@bootlin.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203161314.150563-2-paul.cercueil@bootlin.com>

On Thu, Dec 03, 2026 at 05:13:14PM +0100, Paul Cercueil wrote:
> v2:
>  - Add Kconfig dependency on PCI
>  - Order includes properly
>  - Remove duplicated macros
>  - Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), instead
>    of getting it from drvdata. Then we don't even need to set drvdata.
>  - Use devm functions unconditionally. This fixes an issue where
>    pci_free_irq_vectors() was called while IRQs were still in place.
>    It also allows to drop mrvl_mhu_remove().
>  - Use pcim_iomap_region() instead of pcim_request_region() +
>    pcim_iomap().
>  - Enable IRQ in .startup(), disable it in .shutdown().
>  - ACK the IRQ after calling mbox_chan_received_data()
>  - Fix register used for polling TX done
>  - Clean up macros
> ---
>  MAINTAINERS                   |   1 +
>  drivers/mailbox/Kconfig       |  11 ++
>  drivers/mailbox/Makefile      |   2 +
>  drivers/mailbox/marvell_mhu.c | 237 ++++++++++++++++++++++++++++++++++
>  4 files changed, 251 insertions(+)
>  create mode 100644 drivers/mailbox/marvell_mhu.c
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 8f6f98acc8fc..06c49bef8390 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15830,6 +15830,7 @@ M:	Sujeet Baranwal <sbaranwal@marvell.com>
>  M:	George Cherian <gcherian@marvell.com>
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> +F:	drivers/mailbox/marvell_mhu.c

You nominated other people as maintainers, so please get their Acks on
this that they have capacity/time to maintain the driver.

>  
>  MARVELL MV643XX ETHERNET DRIVER
>  M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index ab869769e278..62744399cdb8 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -195,6 +195,17 @@ config MAILBOX_TEST
>  	  Test client to help with testing new Controller driver
>  	  implementations.
>  
> +config MARVELL_MHU
> +	tristate "Marvell Message Handling Unit"
> +	depends on (ARM64 || COMPILE_TEST) && 64BIT

ARM64 || (COMPILE_TEST && 64BIT)

The other way is confusing... but what exactly is needed here from
64-bit for compile test?


Best regards,
Krzysztof

