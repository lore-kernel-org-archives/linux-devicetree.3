Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654127;
	b=oGiF/+f0kmzyYxep9SF7h/DJb5YVL69Zcgn4X8052TXA9GqDa3UkT4cKw7uCwI7No8GG
	 7x5YoKYF0hxnIymc++Lshlgtsfo3zJ9+NMCZWdaBFTmcyskp+gwnMiO6RM4I+yVxAn0vK
	 J1EJJnAX6Z+oDjrkwx8tTFwarRBlwQ+JJNqMsl5CivovROLRtb9KOghqfk4fR1Y0ndQbJ
	 6atBMcSC6yPc7Y0M+90NVrJIkRfQLwAfOtpvIPGmHStmhk2wn8KbYFGjI3cD5HsG82H1b
	 CLufqXGqZivrpNSUFSsb62qMDuMDWoeovSevv/qDS4BqcgGA3Zy3y+QqPH57Van3oCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=;
	b=WTWpkbO21gVVKt5J97pET+dJ7NF/1By0lT/CEaWBzxtCF5AKje3JEtdMdR4bdU3Kq9ol
	 YlihMlzLWiTiLCLhvTK885DYvd7DL6ruNRZ6rHPQn/pcFwiGRG9P/Ch3Wc7k0p1qk3v0X
	 wAjWcnV+E2Dm5SohntAji3sjemwqUAWOflIs3i6ALQjf1/mc61uCgUfayMj0EVAGeemDV
	 4RMwYajkvJEHdy6KciwTKHsJ+FZNmrBCjs92P6MAtz4Hij4PGy/oTGM5OTpDZNw+zuj6t
	 ejMaUFjhgZXAcEA7hkZGOZgJwlr7KYR7oqnvUqX3XIEpYsUX+IMlfUE35wri5W/9fmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRgp0CHB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6D4606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRgp0CHB
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4d37b7b345cso1866630fac.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796654125; cv=none;
        d=google.com; s=arc-20260327;
        b=hGGzLSYt1vuvf70xbzrU7K3raqsUdJxvPxtjE1s0Cob8Y8Z457j+6Mi9Qa9SmbcYvw
         0xBq147WdTa+NTIOL4MQ0toAZzN4qoSrbXIKbYmMug8nvkk6QAS+HWbedSNFhBXO1KCk
         xqo4cAO9TChQqECy0UIKpcTb1G2GTyEnuB2xKfvrtn4ezqwYhto3XQVloNDATTmFnpWj
         8N4Q+SY5hHnHKWXhn3684whwL00RYzoL9kY9uluUHoVDeXZp/HQ5ex4BNkKzLriHrvtg
         TJ9Am4wsJYIjNKz7QK8PYEAU9q7OZMHfbv8fTntd5HS0lL866bFSRW03bLq1B8X9HYu4
         JuUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=;
        fh=cLjFOdhA6wpeoYEp6nAQyLI8zYLX0ffsT4XWoz5edbI=;
        b=dpud5vROfYD2KDeD1Bt1jW4p5glbAdROdILzwFmUnR7avR5ihsXYgv4YuxxkxrL/dI
         xmOqUPc0vr+lDmSOib6Xv8KcXGvilEKly2RKXzd5x3nwS3c08yKljBWmm21w5BIfnlAO
         2RkRs4e6+xc69UhfXapFrisXNi6S1s+cRSWeno1AZs6MOK0BhJ6uYvz3JGCuCl3TxcGL
         WcGyStPmVqlh/KoK5g3OEGZFPdv+WOWWADSViFOb3yvE55N6Q+A2KFiOTq2tZzKJb8Eo
         eUi5y36qxYmoO1geopF08xmP5sd59PgsmxH4t8sBrfvHTtRF/Ptnb9HaSHGaGQSrZj/w
         fFXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654125; x=1797258925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=;
        b=sRgp0CHBtMeqiwUfyiKXVdRR3WWGXG4aCudzecCXjTDCmHxJqDasG01flwQiFQmbn/
         JF9lWasXKOnIna2/BmJPjpjV1ayWncmWrJnaTaAR+V4OpvNRWMD/DcO7oiZFBwHQwsKR
         TMaBiuKm46vBeVTuQ+fottW5SKlfZ4ikWMzP0+NCtd8hMohlb5PmsZ3brKS8Jts0V0ly
         8i9SQsPUmWPNpeiZneyP1abc3gZg5Z3G2PqlQw7cv093fsVoyTIGG8YgllG74hUKFa+h
         UUaAKq/IeLYXCna5SzSClktUhQI4FUVS5lPaKcuqKx7q6fvKXJbriYAXQn0nC5Qa4bwf
         9Hcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654125; x=1797258925;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFCHA0GI+hxIgg5XlxS7mqnhVsPMo6ReWb/Yhhdw7Qc=;
        b=VQV1bgywOTwdcHq3DELE/KGr/IeR6X8orVcmfd8BcwPzPXNlzvtjXgmJxakBCqMVFN
         N06vcKPMqTcwkJOn6PO6gQmnrj5eXVBjf+YjtH6eEeVyqx4P3Q8i55nRMQXQKFl6vr9B
         hKw1FYcog+b7KAV88nHG6OstfktcJp1RXmW3aFt8mOtD0vPdEtDnCcKmprQiSrmU4WO3
         BP0SLIfw4j2+fuUMsp6MVROy2RrSIY1KVwbuToWLETs+qCm6oG1NFcvTV2xVEvIFe+JC
         ALqBTLXKHIa7pVgJFS6jqQmiC4knkIFb0hbmpKvgTr9QVLce9t+ZwZVK36097BuS5qO7
         5VHg==
X-Forwarded-Encrypted: i=1; AL+hErFDbgAxRELCRuh6eb7bVtBtZp6L69O/mZqKcOordne/C/ngkoLYRpBklrV4FYyFQzYEYiFeVF1MiRDa@vger.kernel.org
X-Gm-Message-State: AB4q+uGg4S5C3zo1rjFPMeBbEL8p3gjxJAVp/VM7WB+3k4XpagLfRHED
	QMxeHSfAHdCUs+ipDdEQ+jIW14x16RBMPIf1ICk3zxVK9RuKHp+XJ1hMm00hK3t+OBavDas45lr
	g1GP4gxu+R7eOPQlKdAqesEm/Qkz+pQd0rZAia7dLWQ==
X-Gm-Gg: AZFdTZfzPNk7tSkahQcOC8eEFpMsEViO5gaX++cd5K9VJyqc/S8Vo3RhH5jt7NxQxGh
	cWv6nMim0ajkk8oy+pN9HRH5G+MyqlbBmWWqwW0F4eg6pnzMTyygAU7NP+uVeOgZrBD1QE4xxrj
	Yzequ/xqG8IbhuoC2AidvG989U6/cGAmYJTS1rjX2gd2uX//F6qrsSJO9L/X8vqbYnn3nugMWZL
	GpnxJ7H0xwrghLcIen1xmztRY7wnMLpMMFbNOOIEKhiASTK/Tl2NIVsnBfQvkmHW3Etls6Y4Sr4
	uJvYqXorfJ84jG/Omru2KCdpDYCvjDDtgJ7QU33d6v89DCKG0lM2teAd9/wMaSO7xp8a7ZlXsao
	EGkWK2D4suG63aYoFLO7RnpALU6gRFj3POpn91b07i6tPYeKUEPh2ZXMHP0MUt5/G2ca8vnlH
X-Received: by 2002:a05:6871:3843:b0:4bc:b598:a664 with SMTP id
 586e51a60fabf-4e3d12221aamr8617455fac.1.1796654125196; Mon, 07 Dec 2026
 06:35:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203161314.150563-1-paul.cercueil@bootlin.com> <20261203161314.150563-2-paul.cercueil@bootlin.com>
In-Reply-To: <20261203161314.150563-2-paul.cercueil@bootlin.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Mon, 7 Dec 2026 09:35:13 -0500
X-Gm-Features: Aa3M54rbZP8EU4SMbEPSBM7Ibl-s16kc3QTNuyUyFfdmQMT0oFkz-Zvb930S6qI
Message-ID: <CABb+yY1Adib49jDF9on9FjH32LL6z0CdsUgXYmc5Dn0efMCWkA@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, gregory.clement@bootlin.com, 
	maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:13=E2=80=AFAM Paul Cercueil <paul.cercueil@bootli=
n.com> wrote:
>
> From: George Cherian <gcherian@marvell.com>
>
> Add support for Message Handling Units on Marvell OcteonTx and OcteonTx2
> platforms. The module uses mailbox controller interface to provide
> communication between SCP and AP using SCMI protocol over a single
> shared memory communication channel.
>
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
>
> v6:
>  - Probe using the marvell,octeontx-mhu string
>
> v5:
>  - Probe driver using the base compatible string
>
> v4:
>  - Use readq / writeq instead of ioread64 / iowrite64, which aren't
>    available on every arch.
>
> v3:
>  - Request an interrupt vector of exactly 3 interrupts
>  - Pass IRQF_NO_AUTOEN to devm_request_irq()
>  - Invert success condition of mrvl_mhu_last_tx_done()
>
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
> @@ -15830,6 +15830,7 @@ M:      Sujeet Baranwal <sbaranwal@marvell.com>
>  M:     George Cherian <gcherian@marvell.com>
>  S:     Maintained
>  F:     Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> +F:     drivers/mailbox/marvell_mhu.c
>
>  MARVELL MV643XX ETHERNET DRIVER
>  M:     Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index ab869769e278..62744399cdb8 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -195,6 +195,17 @@ config MAILBOX_TEST
>           Test client to help with testing new Controller driver
>           implementations.
>
> +config MARVELL_MHU
> +       tristate "Marvell Message Handling Unit"
> +       depends on (ARM64 || COMPILE_TEST) && 64BIT
> +       depends on PCI && OF
> +       help
> +         This driver adds support for Marvell MHU controller.
> +         The MHU mailbox is used by SCMI for OcteonTX and OcteonTX2
> +         to control various aspects of platform operation like cpufreq
> +         or sensors. The controller supports single channel to SCP.
> +         Say Y here to build this module. If unsure say N.
> +
>  config POLARFIRE_SOC_MAILBOX
>         tristate "PolarFire SoC (MPFS) Mailbox"
>         depends on HAS_IOMEM
> diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
> index 45dc59bb3e7f..83b26e7bbd27 100644
> --- a/drivers/mailbox/Makefile
> +++ b/drivers/mailbox/Makefile
> @@ -49,6 +49,8 @@ obj-$(CONFIG_BCM_PDC_MBOX)    +=3D bcm-pdc-mailbox.o
>
>  obj-$(CONFIG_BCM_FLEXRM_MBOX)  +=3D bcm-flexrm-mailbox.o
>
> +obj-$(CONFIG_MARVELL_MHU)      +=3D marvell_mhu.o
> +
>  obj-$(CONFIG_POLARFIRE_SOC_MAILBOX)    +=3D mailbox-mpfs.o
>
>  obj-$(CONFIG_MCHP_SBI_IPC_MBOX)                +=3D mailbox-mchp-ipc-sbi=
.o
> diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.=
c
> new file mode 100644
> index 000000000000..0dbde3d7bd86
> --- /dev/null
> +++ b/drivers/mailbox/marvell_mhu.c
> @@ -0,0 +1,237 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Marvell Message Handling Unit
> + *
> + * Copyright (c) 2023, 2026 Marvell
> + */
> +
> +#define DRIVER_NAME    "marvell-mhu"
> +
> +#define pr_fmt(fmt)    DRIVER_NAME ": " fmt
> +
> +#include <linux/acpi.h>
>
is this really needed?

> +#include <linux/device/devres.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/mailbox_controller.h>
> +#include <linux/pci.h>
> +
> +#define SCP_INDEX      0x0
> +#define DEV_AP0                0x2
> +#define SCP_TO_AP_INTERRUPT    2
> +#define INT_VECS       3
> +
> +#define XCP_ADDR(offt, xcp_core, device_id) \
> +       ((offt) | ((uint64_t)(xcp_core) << 36) | ((uint64_t)(device_id) <=
< 4))
> +
> +#define DEV_TO_XCP_MBOX_LINT(xcp_core, device_id)  \
> +       XCP_ADDR(0x000E1C00, xcp_core, device_id)
> +
Do you want to define 0x000E1C00 and other magic addresses ?

> +/* The transmit interrupt status register */
> +#define AP0_TO_SCP_MBOX_LINT    DEV_TO_XCP_MBOX_LINT(SCP_INDEX, DEV_AP0)
> +
> +/*
> + * Doorbell-Register: XCP(0..1)_DEV(0..7)_XCP_MBOX
> + * Communication data from devices to XCP. When written, sets
> + * XCP(0..1)_DEV(0..7)_XCP_MBOX.
> + * PS: it doesn't matter what is written into this register,
> + * Attempting to writing 'anything' would cause an interrupt
> + * to the target!
> + */
> +#define DEV_TO_XCP_MBOX(xcp_core, device_id) \
> +       XCP_ADDR(0x000E1000, xcp_core, device_id)
> +
> +/* AP0-to-SCP doorbell */
> +#define AP0_TO_SCP_MBOX         DEV_TO_XCP_MBOX(SCP_INDEX, DEV_AP0)
> +
> +/*  Register offset: Enable interrupt from SCP to AP */
> +#define XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(xcp_core, device_id) \
> +       XCP_ADDR(0x000D1C40, xcp_core, device_id)
> +
> +#define SCP_TO_AP0_MBOX_RINT_ENA_W1S XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(SC=
P_INDEX, DEV_AP0)
> +
> +/* Rx interrupt from SCP to Non-secure AP (linux kernel) */
> +#define XCP_TO_DEV_MBOX_RINT(xcp_core, device_id) \
> +       XCP_ADDR(0x000D1C00, xcp_core, device_id)
> +
> +/* The receive interrupt status register */
> +#define SCP_TO_AP0_MBOX_RINT  XCP_TO_DEV_MBOX_RINT(SCP_INDEX, DEV_AP0)
> +
> +struct mrvl_mhu {
> +       /* SCP link information */
> +       void __iomem *base; /* tx_reg, rx_reg */
> +
> +       int irq;
> +
> +       struct mbox_controller ctrl;
> +       struct mbox_chan chan;
> +};
>
Please avoid arbitrary newlines here and elsewhere. Also make sure you
run checkpatch

> +
> +static irqreturn_t mrvl_mhu_rx_interrupt(int irq, void *p)
> +{
> +       struct mrvl_mhu *mhu =3D p;
> +       u64 val;
> +
> +       /* Read interrupt status register */
> +       val =3D readq_relaxed(mhu->base + SCP_TO_AP0_MBOX_RINT);
> +       if (val) {
> +               /* Poke mbox */
> +               mbox_chan_received_data(&mhu->chan, (void *)&val);
> +
> +               /* Clear the interrupt */
> +               writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
> +
> +               return IRQ_HANDLED;
> +       }
> +
> +       return IRQ_NONE;
> +}
>
 How about  if (!val) return IRQ_NONE  style?

> +
> +static int mrvl_mhu_send_data(struct mbox_chan *chan, void *data)
> +{
> +       const u64 doorbell =3D 0xff;  /* Arbitrary value, SCP requires a =
value */
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
>
Inverted xmas tree please. and maybe define the dummy value.

> +
> +       /* signal SCP */
> +       writeq(doorbell, mhu->base + AP0_TO_SCP_MBOX);
> +
> +       return 0;
> +}
> +
> +static bool mrvl_mhu_last_tx_done(struct mbox_chan *chan)
> +{
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
> +       u64 status;
> +
> +       status =3D readq(mhu->base + AP0_TO_SCP_MBOX_LINT);
> +
> +       return status =3D=3D 0;
> +}
> +
> +static int mrvl_mhu_startup(struct mbox_chan *chan)
> +{
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +       /* Enable interrupts only if there is client for data */
> +       writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT_ENA_W1S);
> +
> +       enable_irq(mhu->irq);
> +
> +       return 0;
> +}
> +
> +static void mrvl_mhu_shutdown(struct mbox_chan *chan)
> +{
> +       struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +       /* Could be using SCP_TO_AP0_MBOX_RINT_DIS_W1S if we knew where i=
t was */
> +       disable_irq(mhu->irq);
> +}
> +
> +/* Define operations related to mbox */
> +static const struct mbox_chan_ops mrvl_mhu_chan_ops =3D {
> +       .startup =3D mrvl_mhu_startup,
> +       .shutdown =3D mrvl_mhu_shutdown,
> +       .send_data =3D mrvl_mhu_send_data,
> +       .last_tx_done =3D mrvl_mhu_last_tx_done,
> +};
> +
> +static void mrvl_mhu_free_irq_vector(void *pdev)
> +{
> +       pci_free_irq_vectors(pdev);
> +}
> +
> +static int mrvl_mhu_setup_irq(struct mrvl_mhu *mhu, struct pci_dev *pdev=
)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       int ret, nvec;
> +
> +       nvec =3D pci_alloc_irq_vectors(pdev, INT_VECS, INT_VECS, PCI_IRQ_=
MSIX);
> +       if (nvec < 0)
> +               return nvec;
> +
> +       ret =3D devm_add_action_or_reset(dev, mrvl_mhu_free_irq_vector, p=
dev);
> +       if (ret)
> +               return ret;
> +
> +       mhu->irq =3D pci_irq_vector(pdev, SCP_TO_AP_INTERRUPT);
> +       if (mhu->irq < 0)
> +               return mhu->irq;
> +
> +       return devm_request_irq(dev, mhu->irq, mrvl_mhu_rx_interrupt,
> +                               IRQF_NO_AUTOEN, "mvl-mhu", mhu);
> +}
> +
Not sure but don't you need pci_set_master(pdev) somewhere?

> +static const struct of_device_id mrvl_mhu_dt_ids[] =3D {
> +       { .compatible =3D "marvell,octeontx-mhu" },
> +       { },
> +};
> +MODULE_DEVICE_TABLE(of, mrvl_mhu_dt_ids);
> +
> +#define PCI_DEVICE_ID_CAVIUM_OCTEON_MHU        0xa067
> +static const struct pci_device_id mrvl_mhu_ids[] =3D {
> +       { PCI_VDEVICE(CAVIUM, PCI_DEVICE_ID_CAVIUM_OCTEON_MHU) },
> +       { 0 },
> +};
> +MODULE_DEVICE_TABLE(pci, mrvl_mhu_ids);
> +
> +static int mrvl_mhu_probe(struct pci_dev *pdev, const struct pci_device_=
id *id)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct mrvl_mhu *mhu;
> +       int ret;
> +
> +       /* Only support PCI devices with a corresponding OF node. */
> +       if (!dev->of_node)
> +               return -ENODEV;
> +       if (!of_match_node(mrvl_mhu_dt_ids, dev->of_node))
> +               return -EINVAL;
> +
> +       mhu =3D devm_kzalloc(dev, sizeof(*mhu), GFP_KERNEL);
> +       if (!mhu)
> +               return -ENOMEM;
> +
> +       mhu->chan =3D (struct mbox_chan) {
> +               .con_priv =3D mhu,
> +       };
> +
> +       mhu->ctrl =3D (struct mbox_controller){
> +               .chans =3D &mhu->chan,
> +               .num_chans =3D 1,
> +               .txdone_poll =3D true,
> +               .txpoll_period =3D 100,
>
100ms poll period really?

> +               .ops =3D &mrvl_mhu_chan_ops,
> +               .dev =3D dev,
> +       };
> +
> +       ret =3D pcim_enable_device(pdev);
> +       if (ret)
> +               return ret;
> +
> +       mhu->base =3D pcim_iomap_region(pdev, 0, DRIVER_NAME);
> +       if (IS_ERR(mhu->base))
> +               return PTR_ERR(mhu->base);
> +
> +       /* Configure IRQ from SCP to AP */
> +       ret =3D mrvl_mhu_setup_irq(mhu, pdev);
> +       if (ret)
> +               return ret;
> +
> +       return devm_mbox_controller_register(dev, &mhu->ctrl);
> +}
> +
> +static struct pci_driver mrvl_mhu_driver =3D {
> +       .name =3D DRIVER_NAME,
> +       .id_table =3D mrvl_mhu_ids,
> +       .probe =3D mrvl_mhu_probe,
> +       .driver =3D {
> +               .name =3D DRIVER_NAME,
> +               .of_match_table =3D mrvl_mhu_dt_ids,
> +       },
> +};
> +module_pci_driver(mrvl_mhu_driver);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("Marvell Message Handling Unit");
> +MODULE_AUTHOR("Sujeet Baranwal <sbaranwal@marvell.com>");
> +MODULE_AUTHOR("George Cherian <gcherian@marvell.com>");
> --
> 2.47.3
>
