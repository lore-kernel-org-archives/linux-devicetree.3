Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925653;
	b=lKd+2lL2UuK41AxUqZyMpVMMsv6D6QvUks3QqcNpzlD7CpZqXNii/i1f4Lf1lW//PEB0
	 eMFThfBI0m7QqcSQPm9hBrZX6mWtOqWUe953rZlVByvPx7U0NVhjYUhxdjmo3LmhD9o4k
	 t4N9y990I0FYKpngQ7S2izZttFR+KNi98t77mZTR7NuZZ4gy3AIWRlmlIuB4nlsZO1ov/
	 JC1ZPNDCs8CogU1cts2wMhpDhoPJHQutx/Miagg8Mj6QkszXIr8vYLZHDC4EjlUF8kwHl
	 oRrG25b04+5IhuFoYPTwbgI74IQ0urT+zxoRDVV8bHUuJohumhwez4t0CEUDzknAEfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925653;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cvvsy7HEmqcuvKbjfs7fkJrN34nv/5W35c5sAfl1qqY=;
	b=riA3/IZnIo2OjGeqedpTSW/1Udu5oNmK+QVcFkYUp1biXqfHP4lUo/BzumSU7u/HWhdF
	 KOMwn1Fe0CPB90RdUTT80AtAVm5BNpcjO4IY7pAfXYeHlayB4ITsPeK2Q2f7fb8Isx6QK
	 ArEk1AhCn9lQDDMoJq3Ov22eFnOBQUE3kqOqIqusLFoSbyE8iJSWD5d7xFnqNMczI1CH5
	 Smmps3rsBfdQIX9SW6aMC5gnwr6iAh9nxZnsoJ3QND8/ZTJyUFe+RjXD2Okl+jhAzsZv/
	 F4ZA0ZUFdDIP66cEGdL3YQCpzCerDg7bGGGkWYbU/Q8rK+VJ6+OPvfwZQ1sAkDK2uOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IzifhE6E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nJ5aYxYE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCC2606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IzifhE6E;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nJ5aYxYE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796925651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cvvsy7HEmqcuvKbjfs7fkJrN34nv/5W35c5sAfl1qqY=;
	b=IzifhE6EeJNoNdBCDjilYCLqsSD644JedCpbb5GT/RT04S01FLA3LiUUTS5s97SNBiEx+Q
	LyHiN7vyxfrhxat4St2PglP0XorF0XuFajiqTS/Y6MTiZnRibUGpJ10GNEjw76xDeHoK/3
	N2vL21wkDpx7whnp5u2rd+pPAsP/W0E=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-YwHG78vROdCjPUHQ2oa69g-1; Thu, 10 Dec 2026 18:00:45 +0000
X-MC-Unique: YwHG78vROdCjPUHQ2oa69g-1
X-Mimecast-MFC-AGG-ID: YwHG78vROdCjPUHQ2oa69g_1796925643
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5bff2a0a112so184937e87.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:00:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925643; cv=none;
        d=google.com; s=arc-20260327;
        b=QG5G8EZAXJliVwVpx2KEBoXAXkbvMqTUJrBr44zM+h8ULaVwBd/NO9cc7qjxU2FID/
         sge9JStnnBaC7da1sh4PWuM24m6+XKhH1MPFvKUvkKHrCJlSDdoAbrogG/6EWJ8b8Tzi
         RGvcHcTVMOLrG+KzQtbTzIjz516EMoCj76Tt4ebt9//5C4UZN2DY1r7C7Q0jedhsO3uY
         E/rHta6+RLj42224ItZsATZD/4vVwlaoLFhEnkktLz+4ryDYJ3jAsbZHKc6ahtF16mws
         Y1MAbUMQSFU7Xgsy+UV3/IHr66UKkta4xa6K3acMRijZrlpfCbHGUbXT4UWzXa8zs2HI
         kZ3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cvvsy7HEmqcuvKbjfs7fkJrN34nv/5W35c5sAfl1qqY=;
        fh=lYAWt7C1LRrWHFVNPhzIovFgPSuN89Sd4Qqy+6pkN2k=;
        b=U1xLuaC0QWzgYNBHXMkRSoVzyhgqM6gTvAtwHKtGb1qGZUkd+aZKGU6FrMjD3RJi1b
         5Vs+SO4NPQjT8/+mUUrH7L7FPaTcdnpyFmkCBS1U0dS7JBI2VVDzaC9G1LeINp4d/bcP
         +5Vg5L2nXUC14gByO+JlW4VwTPGMmnmc7G1j104FbRPMT2iwI7LBGeXI/pElnEBPBE5H
         gCoHX0VGEggPjdsSo9INHdmRXq6wxsbxCArN/KSmS0h1L0JWuL7CI8DSgBaBuimy/m46
         RH4+9hIN1GaNfZY0NvnjFfDEZDpvLWdkbLQM0z+quzmoZ2zHNZepoqy9f5vuKCrUskPR
         4GzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796925643; x=1797530443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cvvsy7HEmqcuvKbjfs7fkJrN34nv/5W35c5sAfl1qqY=;
        b=nJ5aYxYEiJjIR/VaDnjfDeoCkQhvvLCy2Acr1cWWkfrvf6fC1b4BplNA/dyMEnSdL3
         Pc4kLG4wyD33zkmv3xzl+SGrSQJeNWIguCGY4hO/TS/SBmrViwtldROXzcfZxLMOP6eG
         eG9kXgK2ge+V9tQ0/JOZWL22NAVCmuzGWiR1BQCsH8J5xFDsSjmf2S/CC530ZaWXmZpU
         y3lBoRcwhpXp+F7y6JXt+HCqKGRSdOV2VH5xZbB8GWs6UF3bSwDOyQIW+FPjmgL8pNQE
         2p0fLl1Jj7OIBIEOzJFc9Xqss/KooLEHvVkUK8K/IdAHFT9YFL3zSTJI0J2fM3uUqO1N
         Xh+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925643; x=1797530443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cvvsy7HEmqcuvKbjfs7fkJrN34nv/5W35c5sAfl1qqY=;
        b=LyAN9wubrtMuuQChRAWIpe/JJcYf7ce4s0HSlBg6u4fYi+4JRVDem28h5EM9CXT1+t
         vSXudr5Gl24p8iZ+WfcBOc1eCrR5PgKC7BaFELmutitil+I75detBw7zRq5jpMCbOq4f
         FB9Bc7dAcf0tmbIp1Ag8In9kCVMvTtWpalERE23FcRo9ndZibrWl0U3/KB9s5A88HcMd
         /ng7aUxISdRUyf/rXzDOnb/qWPFxsxHgcaNKdGYTVIpnP6e+zMTGx4PyeeRMolE+zzvy
         SzDAvL+KFvdU2uNRXNDfLTjaJiWcWGkamvPBgwHHeFYlL1tDQn0uiHEv77Z5vpTP6LdU
         mnlQ==
X-Forwarded-Encrypted: i=1; AL+hErGKriO+NkNXsWh78pdu/qJv1ZeJp5fp8rNpIIUEUZrIvC6X8vBzBMZtC6KnAonljfdRnu+AU9goa+YW@vger.kernel.org
X-Gm-Message-State: AB4q+uGG53dPKmzvEW/2NqjXi6U1i0Rxzb8Ey4pebfqjY4MAbMT2gI6G
	Jtd8lBzp3u9Tc00FRdpEC7BDzWdJKAPclyHWKCRK8rRUWEQ6k9PurU3dNK3IUQ3QZSYLlmqdPzU
	3zW4mTRzporV+22fNEomcJ1tK9isIlG7xsxwJ7uAJnslB8Un1H6L59MPNjUvSto2yVLtHLHFrcD
	Siifs/JfunKSDj3ogi8vtvOcpB1hdMIQUm8E2e+A==
X-Gm-Gg: AZFdTZf+xuUBdWUiOhDxq8Vkv7rMTtZZqVxLCWG5RTV+oI4cEmgjHXsmN9pQD+oS8sg
	UTozZmzR+s8JfAN+5j4q5vFq8wy6anED+4M3e5ylxKwdEcBT66SHcHc1pvn8qIoRnQDGvu16aO/
	yptUupAlPXXC8qFFuIKo7XGlS8sAAaGEEcAZZNdRwb4WAjYrAREQd6OhYl
X-Received: by 2002:a05:6512:1114:b0:5bf:f87e:3d25 with SMTP id 2adb3069b0e04-5c50546cca2mr11960e87.2.1796925643066;
        Thu, 10 Dec 2026 10:00:43 -0800 (PST)
X-Received: by 2002:a05:6512:1114:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c50546cca2mr11914e87.2.1796925640980; Thu, 10 Dec 2026
 10:00:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:00:29 +0100
X-Gm-Features: Aa3M54p9jS5okchyxNXwvH01ywMdTKY4NZ2QlQ5-2Q7HClaF1TNU8H-GeNU2mJs
Message-ID: <CALE0LRv4YnST=TTzXAe8T4UEpr_byEAuQnhKE75cLPKN2wPYaA@mail.gmail.com>
Subject: Re: [PATCH v2 3/7] irqchip: Add NXP S32N79 MRU MSI controller driver
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Many thanks for your patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> On S32N79, a hardware erratum prevents the MSI writes of the integrated
> NETC endpoints from being translated by the GIC ITS. Add a driver that
> uses the Message Receive Unit (MRU) blocks as the MSI controller for
> these endpoints instead.
>
> The MRU instances are the child nodes of the controller node and form
> one MSI parent domain. Each vector is the first mailbox of a channel of
> its own, because the channels sit in separate 64 KiB pages and the IOMMU
> can then keep PCI functions from writing to each other's mailboxes. The
> channels are handed out channel index first, so consecutive vectors land
> on different MRUs and do not share an SPI.
>
> The channel interrupts of an MRU are ORed into one SPI, which a chained
> handler demultiplexes. Per-vector affinity uses the interrupt
> redirection for demultiplexed interrupts.
>
> iommu_dma_prepare_msi() is not exported, so the driver can only be built
> in.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Gave the series a read-through and didn't spot any issues, but leaving
the formal review to the irqchip maintainers. Tested on S32N79-RDB with
ENETC =E2=80=94 MRU MSI controller probes successfully and network traffic =
flows
with interrupts delivered through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  drivers/irqchip/Kconfig       |  21 ++
>  drivers/irqchip/Makefile      |   1 +
>  drivers/irqchip/irq-mru-msi.c | 484 ++++++++++++++++++++++++++++++++++++=
++++++
>  3 files changed, 506 insertions(+)
>
> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 136bab41f801..b80243d09791 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -852,4 +852,25 @@ config IRQCHIP_XILINX_SMMU_CSR
>           ZynqMP-class platforms where a vendor CSR block mediates SMMU
>           interrupts.
>
> +config NXP_MRU_MSI
> +       bool "NXP S32N79 MRU MSI controller"
> +       depends on ARCH_S32 || COMPILE_TEST
> +       depends on OF && PCI_MSI
> +       default ARCH_S32
> +       select GENERIC_IRQ_EFFECTIVE_AFF_MASK if SMP
> +       select IRQ_DOMAIN_HIERARCHY
> +       select IRQ_MSI_IOMMU
> +       select IRQ_MSI_LIB
> +       help
> +         Support for the Message Receive Unit (MRU) block of the NXP S32=
N79
> +         used as an MSI and MSI-X controller. The mailboxes of the MRU
> +         instances are the targets of the MSI writes of PCI devices, and
> +         the channel interrupts are forwarded to the GIC as SPIs.
> +
> +         The integrated NETC endpoints of the S32N79 need it, because
> +         their MSI writes do not reach the GIC ITS.
> +
> +         This driver cannot be built as a module because the IOMMU MSI
> +         mapping helper it calls is not exported.
> +
>  endmenu
> diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
> index 16a5fd126c9a..379781d3e2b3 100644
> --- a/drivers/irqchip/Makefile
> +++ b/drivers/irqchip/Makefile
> @@ -136,3 +136,4 @@ obj-$(CONFIG_MCHP_EIC)                      +=3D irq-=
mchp-eic.o
>  obj-$(CONFIG_SOPHGO_SG2042_MSI)                +=3D irq-sg2042-msi.o
>  obj-$(CONFIG_SUNPLUS_SP7021_INTC)      +=3D irq-sp7021-intc.o
>  obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)  +=3D irq-xilinx-smmu-csr.o
> +obj-$(CONFIG_NXP_MRU_MSI)              +=3D irq-mru-msi.o
> diff --git a/drivers/irqchip/irq-mru-msi.c b/drivers/irqchip/irq-mru-msi.=
c
> new file mode 100644
> index 000000000000..94498caabdb9
> --- /dev/null
> +++ b/drivers/irqchip/irq-mru-msi.c
> @@ -0,0 +1,484 @@
> +// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
> +/*
> + * Copyright 2025-2026 NXP
> + *
> + * A set of Message Receive Units (MRUs) used as one MSI controller. Eac=
h MRU
> + * has three channels, and the first mailbox of every channel is an MSI =
vector.
> + * A write to that mailbox sets its status bit and raises the channel
> + * interrupt. The channel interrupts of an MRU are ORed into a single SP=
I,
> + * which a chained handler demultiplexes.
> + *
> + * The mailboxes of a channel sit in one 64 KiB page, so the IOMMU canno=
t keep
> + * a device from writing to the other mailboxes of a channel it may writ=
e to.
> + * Every vector therefore gets a channel of its own.
> + *
> + * The channels of all the MRUs are numbered channel index first. With f=
our
> + * MRUs:
> + *
> + *                ----------------||---------------||-----------------
> + * hwirq          | 0 | 1 | 2 | 3 || 4 | 5 | 6 | 7 || 8 | 9 | 10 | 11 |
> + *                ----------------||---------------||-----------------
> + * MRU index        0   1   2   3 || 0   1   2   3 || 0   1    2    3
> + * Channel index    0   0   0   0 || 1   1   1   1 || 2   2    2    2
> + *
> + * The vectors are handed out lowest free hwirq first, so consecutive ve=
ctors
> + * land on different MRUs and therefore on different SPIs. The redirecti=
on
> + * only moves the vector handler to a CPU in its affinity mask: the SPI =
is
> + * still taken and demultiplexed on the CPU it is routed to. Spreading t=
he
> + * vectors over the SPIs keeps that work from piling up on a single CPU.
> + */
> +
> +#include <linux/bitmap.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/cpumask.h>
> +#include <linux/device.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/iommu.h>
> +#include <linux/irq.h>
> +#include <linux/irqchip/chained_irq.h>
> +#include <linux/irqchip/irq-msi-lib.h>
> +#include <linux/irqdesc.h>
> +#include <linux/irqdomain.h>
> +#include <linux/lockdep.h>
> +#include <linux/msi.h>
> +#include <linux/numa.h>
> +#include <linux/of.h>
> +#include <linux/of_address.h>
> +#include <linux/of_irq.h>
> +#include <linux/platform_device.h>
> +#include <linux/sizes.h>
> +#include <linux/spinlock.h>
> +
> +#define MRU_NUM_CHANS          3
> +
> +/* Each channel has a 16 byte block of control registers in the first pa=
ge. */
> +#define MRU_CH_CFG0(ch)                ((ch) * 0x10)
> +#define MRU_CH_MBSTAT(ch)      ((ch) * 0x10 + 0x8)
> +
> +#define MRU_CFG0_CHE           BIT(0)
> +#define MRU_CFG0_CHR           BIT(1)
> +#define MRU_CFG0_IE            BIT(2)
> +#define MRU_CFG0_MBE0          BIT(16)
> +
> +#define MRU_MBSTAT_MBS0                BIT(16)
> +
> +/* The mailboxes of channel n start at the page n + 1. */
> +#define MRU_PAGE_SIZE          SZ_64K
> +#define MRU_CH_MB(ch)          (((ch) + 1) * MRU_PAGE_SIZE)
> +
> +/* The region ends after the mailbox page of the last channel. */
> +#define MRU_REGION_SIZE                MRU_CH_MB(MRU_NUM_CHANS)
> +
> +struct mru_msi;
> +
> +struct mru_frame {
> +       struct mru_msi          *msi;
> +       void __iomem            *base;
> +       phys_addr_t             phys;
> +       unsigned int            index;
> +       int                     irq;
> +       /* Protects @cfg0 and the CFG0 registers */
> +       raw_spinlock_t          lock;
> +       u32                     cfg0[MRU_NUM_CHANS];
> +};
> +
> +struct mru_msi {
> +       struct irq_domain       *domain;
> +       struct device           *dev;
> +       unsigned long           *used;
> +       unsigned int            nvectors;
> +       unsigned int            nframes;
> +       struct mru_frame        frames[] __counted_by(nframes);
> +};
> +
> +/* The hwirq numbering shown at the top of the file. */
> +static struct mru_frame *mru_hwirq_frame(struct mru_msi *msi,
> +                                        irq_hw_number_t hwirq)
> +{
> +       return &msi->frames[hwirq % msi->nframes];
> +}
> +
> +static unsigned int mru_hwirq_chan(const struct mru_msi *msi,
> +                                  irq_hw_number_t hwirq)
> +{
> +       return hwirq / msi->nframes;
> +}
> +
> +static irq_hw_number_t mru_hwirq(const struct mru_frame *frame,
> +                                unsigned int chan)
> +{
> +       return chan * frame->msi->nframes + frame->index;
> +}
> +
> +static phys_addr_t mru_mailbox_phys(struct mru_msi *msi,
> +                                   irq_hw_number_t hwirq)
> +{
> +       struct mru_frame *frame =3D mru_hwirq_frame(msi, hwirq);
> +
> +       return frame->phys + MRU_CH_MB(mru_hwirq_chan(msi, hwirq));
> +}
> +
> +static void mru_msi_clear(struct mru_frame *frame, unsigned int chan)
> +{
> +       writel(MRU_MBSTAT_MBS0, frame->base + MRU_CH_MBSTAT(chan));
> +}
> +
> +static void mru_msi_update_cfg0(struct mru_msi *msi, irq_hw_number_t hwi=
rq,
> +                               u32 clear, u32 set)
> +{
> +       struct mru_frame *frame =3D mru_hwirq_frame(msi, hwirq);
> +       unsigned int chan =3D mru_hwirq_chan(msi, hwirq);
> +       u32 cfg0;
> +
> +       guard(raw_spinlock_irqsave)(&frame->lock);
> +
> +       cfg0 =3D (frame->cfg0[chan] & ~clear) | set;
> +       WRITE_ONCE(frame->cfg0[chan], cfg0);
> +       writel(cfg0, frame->base + MRU_CH_CFG0(chan));
> +}
> +
> +/*
> + * Every vector has a channel of its own, so the interrupt enable of the
> + * channel masks the vector. Unlike the mailbox enable, it does not stop=
 the
> + * status update: a message that comes in while the vector is masked sta=
ys
> + * pending and raises the interrupt when the vector is unmasked.
> + */
> +static void mru_msi_mask(struct irq_data *d)
> +{
> +       mru_msi_update_cfg0(irq_data_get_irq_chip_data(d), d->hwirq,
> +                           MRU_CFG0_IE, 0);
> +}
> +
> +static void mru_msi_unmask(struct irq_data *d)
> +{
> +       mru_msi_update_cfg0(irq_data_get_irq_chip_data(d), d->hwirq,
> +                           0, MRU_CFG0_IE);
> +}
> +
> +static void mru_msi_ack(struct irq_data *d)
> +{
> +       struct mru_msi *msi =3D irq_data_get_irq_chip_data(d);
> +
> +       mru_msi_clear(mru_hwirq_frame(msi, d->hwirq),
> +                     mru_hwirq_chan(msi, d->hwirq));
> +}
> +
> +#ifdef CONFIG_SMP
> +/*
> + * The ack is done by irq_pre_redirect(), before the handler can move to
> + * another CPU.
> + */
> +static void mru_msi_noop(struct irq_data *d) { }
> +#endif
> +
> +static void mru_msi_compose_msg(struct irq_data *d, struct msi_msg *msg)
> +{
> +       struct mru_msi *msi =3D irq_data_get_irq_chip_data(d);
> +
> +       msi_msg_set_addr(irq_data_get_msi_desc(d), msg,
> +                        mru_mailbox_phys(msi, d->hwirq));
> +       msg->data =3D 0;
> +}
> +
> +static const struct irq_chip mru_msi_parent_chip =3D {
> +       .name                   =3D "MRU",
> +       .irq_mask               =3D mru_msi_mask,
> +       .irq_unmask             =3D mru_msi_unmask,
> +       .irq_compose_msi_msg    =3D mru_msi_compose_msg,
> +#ifdef CONFIG_SMP
> +       .irq_pre_redirect       =3D mru_msi_ack,
> +       .irq_set_affinity       =3D irq_chip_redirect_set_affinity,
> +#else
> +       .irq_ack                =3D mru_msi_ack,
> +#endif
> +};
> +
> +static int mru_msi_domain_alloc(struct irq_domain *domain, unsigned int =
virq,
> +                               unsigned int nr_irqs, void *args)
> +{
> +       struct mru_msi *msi =3D domain->host_data;
> +       msi_alloc_info_t *info =3D args;
> +       unsigned int hwirq;
> +       int ret;
> +
> +       lockdep_assert_held(&domain->root->mutex);
> +
> +       if (WARN_ON_ONCE(nr_irqs !=3D 1))
> +               return -EINVAL;
> +
> +       hwirq =3D find_first_zero_bit(msi->used, msi->nvectors);
> +       if (hwirq >=3D msi->nvectors)
> +               return -ENOSPC;
> +
> +       ret =3D iommu_dma_prepare_msi(info->desc, mru_mailbox_phys(msi, h=
wirq));
> +       if (ret)
> +               return ret;
> +
> +       __set_bit(hwirq, msi->used);
> +
> +       /* The mailbox stores messages from now on, the vector stays mask=
ed. */
> +       mru_msi_update_cfg0(msi, hwirq, 0, MRU_CFG0_MBE0);
> +
> +       irq_domain_set_info(domain, virq, hwirq, &mru_msi_parent_chip, ms=
i,
> +                           handle_edge_irq, NULL, NULL);
> +
> +       return 0;
> +}
> +
> +static void mru_msi_domain_free(struct irq_domain *domain, unsigned int =
virq,
> +                               unsigned int nr_irqs)
> +{
> +       struct irq_data *d =3D irq_domain_get_irq_data(domain, virq);
> +       struct mru_msi *msi =3D domain->host_data;
> +
> +       lockdep_assert_held(&domain->root->mutex);
> +
> +       /*
> +        * Stop storing messages, and drop one that came in before the
> +        * shutdown, so that the next user of the channel does not see it=
.
> +        */
> +       mru_msi_update_cfg0(msi, d->hwirq, MRU_CFG0_MBE0 | MRU_CFG0_IE, 0=
);
> +       mru_msi_clear(mru_hwirq_frame(msi, d->hwirq),
> +                     mru_hwirq_chan(msi, d->hwirq));
> +       __clear_bit(d->hwirq, msi->used);
> +}
> +
> +static const struct irq_domain_ops mru_msi_domain_ops =3D {
> +       .select =3D msi_lib_irq_domain_select,
> +       .alloc  =3D mru_msi_domain_alloc,
> +       .free   =3D mru_msi_domain_free,
> +};
> +
> +static bool mru_msi_init_dev_msi_info(struct device *dev,
> +                                     struct irq_domain *domain,
> +                                     struct irq_domain *real_parent,
> +                                     struct msi_domain_info *info)
> +{
> +       if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
> +               return false;
> +
> +       /*
> +        * A message is redirected to the target CPU, which must be set b=
efore
> +        * the unmask.
> +        */
> +       info->chip->flags |=3D IRQCHIP_AFFINITY_PRE_STARTUP;
> +
> +#ifdef CONFIG_SMP
> +       info->chip->irq_ack =3D mru_msi_noop;
> +       info->chip->irq_pre_redirect =3D irq_chip_pre_redirect_parent;
> +#else
> +       info->chip->irq_ack =3D irq_chip_ack_parent;
> +#endif
> +
> +       return true;
> +}
> +
> +#define MRU_MSI_FLAGS_REQUIRED (MSI_FLAG_USE_DEF_DOM_OPS |     \
> +                                MSI_FLAG_USE_DEF_CHIP_OPS |    \
> +                                MSI_FLAG_PCI_MSI_MASK_PARENT)
> +
> +#define MRU_MSI_FLAGS_SUPPORTED        (MSI_GENERIC_FLAGS_MASK |       \
> +                                MSI_FLAG_PCI_MSIX)
> +
> +static const struct msi_parent_ops mru_msi_parent_ops =3D {
> +       .required_flags         =3D MRU_MSI_FLAGS_REQUIRED,
> +       .supported_flags        =3D MRU_MSI_FLAGS_SUPPORTED,
> +       .bus_select_token       =3D DOMAIN_BUS_NEXUS,
> +       .bus_select_mask        =3D MATCH_PCI_MSI,
> +       .prefix                 =3D "MRU-",
> +       .init_dev_msi_info      =3D mru_msi_init_dev_msi_info,
> +};
> +
> +static void mru_msi_handler(struct irq_desc *desc)
> +{
> +       struct mru_frame *frame =3D irq_desc_get_handler_data(desc);
> +       struct irq_chip *chip =3D irq_desc_get_chip(desc);
> +       struct mru_msi *msi =3D frame->msi;
> +       bool pending =3D false;
> +       unsigned int chan;
> +
> +       chained_irq_enter(chip, desc);
> +
> +       for (chan =3D 0; chan < MRU_NUM_CHANS; chan++) {
> +               u32 stat =3D readl(frame->base + MRU_CH_MBSTAT(chan));
> +
> +               /*
> +                * IE is set only while a vector is unmasked. A masked ve=
ctor
> +                * keeps its message until it is unmasked, and a channel
> +                * without a vector has IE and MBE0 clear.
> +                */
> +               if (!(stat & MRU_MBSTAT_MBS0) ||
> +                   !(READ_ONCE(frame->cfg0[chan]) & MRU_CFG0_IE))
> +                       continue;
> +
> +               pending =3D true;
> +               generic_handle_demux_domain_irq(msi->domain,
> +                                               mru_hwirq(frame, chan));
> +       }
> +
> +       /*
> +        * The status clears are posted writes. Read back so that they re=
ach
> +        * the MRU before the SPI is deactivated, otherwise the SPI is ta=
ken
> +        * again.
> +        */
> +       if (pending)
> +               readl(frame->base + MRU_CH_MBSTAT(0));
> +
> +       chained_irq_exit(chip, desc);
> +}
> +
> +static void mru_msi_clk_disable(void *clk)
> +{
> +       clk_disable_unprepare(clk);
> +}
> +
> +static int mru_msi_init_frame(struct mru_msi *msi, struct mru_frame *fra=
me,
> +                             struct device_node *np)
> +{
> +       struct device *dev =3D msi->dev;
> +       void __iomem *base;
> +       struct resource res;
> +       unsigned int chan;
> +       struct clk *clk;
> +       int ret;
> +
> +       frame->irq =3D of_irq_get(np, 0);
> +       if (frame->irq <=3D 0)
> +               return dev_err_probe(dev, frame->irq ?: -ENXIO,
> +                                    "%pOF: cannot get the interrupt\n", =
np);
> +
> +       ret =3D of_address_to_resource(np, 0, &res);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "%pOF: no register space\n=
", np);
> +
> +       if (resource_size(&res) < MRU_REGION_SIZE)
> +               return dev_err_probe(dev, -EINVAL, "%pOF: register space =
too small\n", np);
> +
> +       base =3D devm_ioremap_resource(dev, &res);
> +       if (IS_ERR(base))
> +               return PTR_ERR(base);
> +
> +       clk =3D devm_get_clk_from_child(dev, np, "ipg");
> +       if (IS_ERR(clk))
> +               return dev_err_probe(dev, PTR_ERR(clk), "%pOF: cannot get=
 the clock\n", np);
> +
> +       ret =3D clk_prepare_enable(clk);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "%pOF: cannot enable the c=
lock\n", np);
> +
> +       ret =3D devm_add_action_or_reset(dev, mru_msi_clk_disable, clk);
> +       if (ret)
> +               return ret;
> +
> +       frame->msi =3D msi;
> +       frame->base =3D base;
> +       frame->phys =3D res.start;
> +       raw_spin_lock_init(&frame->lock);
> +
> +       /*
> +        * Reset the channels, in case they were left enabled.
> +        *
> +        * CHE has to be set by a write of its own, and has to stay set, =
because
> +        * the other channel registers, the status included, are locked w=
hile it
> +        * is clear. The mailboxes stay disabled and the interrupts maske=
d until
> +        * the channels get a vector.
> +        */
> +       for (chan =3D 0; chan < MRU_NUM_CHANS; chan++) {
> +               writel(MRU_CFG0_CHR, base + MRU_CH_CFG0(chan));
> +               frame->cfg0[chan] =3D MRU_CFG0_CHE;
> +               writel(frame->cfg0[chan], base + MRU_CH_CFG0(chan));
> +       }
> +
> +       return 0;
> +}
> +
> +static int mru_msi_create_domain(struct mru_msi *msi)
> +{
> +       struct irq_domain_info info =3D {
> +               .fwnode         =3D dev_fwnode(msi->dev),
> +               .size           =3D msi->nvectors,
> +               .ops            =3D &mru_msi_domain_ops,
> +               .host_data      =3D msi,
> +       };
> +
> +       msi->domain =3D msi_create_parent_irq_domain(&info, &mru_msi_pare=
nt_ops);
> +       if (!msi->domain)
> +               return dev_err_probe(msi->dev, -ENOMEM,
> +                                    "failed to create the MSI parent dom=
ain\n");
> +
> +       return 0;
> +}
> +
> +static int mru_msi_probe(struct platform_device *pdev)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       unsigned int nframes, i =3D 0;
> +       struct mru_msi *msi;
> +       int ret;
> +
> +       nframes =3D of_get_available_child_count(dev->of_node);
> +       if (!nframes)
> +               return dev_err_probe(dev, -ENODEV, "no MRU instance\n");
> +
> +       msi =3D devm_kzalloc_flex(dev, *msi, frames, nframes);
> +       if (!msi)
> +               return -ENOMEM;
> +
> +       msi->dev =3D dev;
> +       msi->nframes =3D nframes;
> +       msi->nvectors =3D nframes * MRU_NUM_CHANS;
> +
> +       msi->used =3D devm_bitmap_zalloc(dev, msi->nvectors, GFP_KERNEL);
> +       if (!msi->used)
> +               return -ENOMEM;
> +
> +       for_each_available_child_of_node_scoped(dev->of_node, child) {
> +               msi->frames[i].index =3D i;
> +               ret =3D mru_msi_init_frame(msi, &msi->frames[i], child);
> +               if (ret)
> +                       return ret;
> +
> +               i++;
> +       }
> +
> +       ret =3D mru_msi_create_domain(msi);
> +       if (ret)
> +               return ret;
> +
> +       /* The handlers use the domain, so they are installed last. */
> +       for (i =3D 0; i < nframes; i++) {
> +               struct mru_frame *frame =3D &msi->frames[i];
> +               unsigned int cpu;
> +
> +               irq_set_chained_handler_and_data(frame->irq, mru_msi_hand=
ler,
> +                                                frame);
> +
> +               if (IS_ENABLED(CONFIG_SMP)) {
> +                       cpu =3D cpumask_local_spread(i, NUMA_NO_NODE);
> +                       ret =3D irq_set_affinity(frame->irq, cpumask_of(c=
pu));
> +                       if (ret)
> +                               dev_warn(dev, "MRU%u: cannot set the SPI =
affinity: %d\n",
> +                                        i, ret);
> +               }
> +       }
> +
> +       return 0;
> +}
> +
> +static const struct of_device_id mru_msi_of_match[] =3D {
> +       { .compatible =3D "nxp,s32n79-mru-msi" },
> +       { }
> +};
> +
> +static struct platform_driver mru_msi_driver =3D {
> +       .probe  =3D mru_msi_probe,
> +       .driver =3D {
> +               .name                   =3D "nxp-mru-msi",
> +               .of_match_table         =3D mru_msi_of_match,
> +               /* The MSI parent domain cannot be removed once it is in =
use. */
> +               .suppress_bind_attrs    =3D true,
> +       },
> +};
> +builtin_platform_driver(mru_msi_driver);
>
> --
> 2.43.0
>
>
