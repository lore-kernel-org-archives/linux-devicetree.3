Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807128;
	b=k0r0G2+NaoiHWYtWxexSAHaXUBPvuBY5Xg0iVOw+SMa0lSNGV7YHzJ4dbR1/JrCcpidJ
	 kUNInlWy2ZwdJApS7XoPf3J1UNVh8pScD6XtJFaj3NA15WEOA1OX9CEDszQZ4HEzoJr65
	 CjngX10MsEd5VfLtW2K0EyGSOvPniCa/jMN0JETgwtRbK2I7pLElzUsP6D17TXhMQ/RGO
	 SjWFbAXnN+h6LMzgk71I/GNBujypB4ZgfLa9SQvw++si3Cx5wNCzL0DO7u4i715eqmOmv
	 eeaKF62SQ+oM2LTtbVmZTqGB7zAPcUc8I0bjL0kw3fJ7EBaW0AkMvRDCBj0nDhc7P4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807128;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=TdfM877VJMqWVP/nwJWtm3Aq6pjqc2u4VtB+ho9YLf4=;
	b=D61akvNy2vgDwsn6sufAlFQbLe/qtT7e4wx4SvSTKM7i1SgaCCTa0yZOjH2eA4pXkpI+
	 eJaqGFLjexecyGOBJWWoEPdECdSLAyKGB6vXL0eak1V6Z4cTxZeZ+HXoKevMdfgvnUkPW
	 1eD4se36ildjBka6KN1pVcNRW5NHL8QVEOPe/c3bHz99yzjpkJQoViSXeyWPHGeggvSqX
	 TKMw4BLjVPIIVgy1Vd6nT7Zp7fV21Ow3dpd6GBdsGEBHf9yrfRDfjB6Mhj/CGsLf8H1nx
	 3ff8quRG4v7PSrMU4DNgojkmA4DwK9cfVKokQJvOu7JvcxJzKtAb6pGyNQmoAyR51BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0qRgm5fg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DC0606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0qRgm5fg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 647C51A19F6;
	Wed,  9 Dec 2026 09:05:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 309D9601DE;
	Wed,  9 Dec 2026 09:05:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5F6EC11ED07A9;
	Wed, 09 Dec 2026 10:05:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796807123; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=TdfM877VJMqWVP/nwJWtm3Aq6pjqc2u4VtB+ho9YLf4=;
	b=0qRgm5fgADjyfn3UE7u/5BlXwB4pI/W3c5CqAYsPRoQguMgfE6YLmYCWeH+it3Tn2iaNVP
	4ZlvJAgOqeZw6QGfqWuaOrnnZg36c5dWqYFUBGbpfTiHU2YUjFxdrbXq04eYmt+yCSSXwV
	eTO+NqsKoFMAAEPndJhV9RSfVIWydh9uFM3LuaSnNWX0oh1e7zTverQ7HXgg1BS8mfEX0A
	yOeuVQaqdBgJ86xmOQUn2k9pjjQRRz7v714hkH4EBhrDmotjv0O6jBmy/mES5YYEtPnjga
	qbxlG3yZ3eleuvrVh+4bBgWy261eb5yvc4DCSNE/dtOMhGnjxK/yH/KcxLhggQ==
Message-ID: <59ec1292e54ba52770d14b9efb8468be6fb0a206.camel@bootlin.com>
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham	
 <sgoutham@marvell.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, gregory.clement@bootlin.com, 
	maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, George Cherian	
 <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Date: Wed, 09 Dec 2026 10:05:16 +0100
In-Reply-To: <CABb+yY1Adib49jDF9on9FjH32LL6z0CdsUgXYmc5Dn0efMCWkA@mail.gmail.com>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
	 <20261203161314.150563-2-paul.cercueil@bootlin.com>
	 <CABb+yY1Adib49jDF9on9FjH32LL6z0CdsUgXYmc5Dn0efMCWkA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Jassi,

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 09:35 -0500, Jassi Brar a =C3=A9crit=
=C2=A0:
> On Thu, Dec 3, 2026 at 10:13=E2=80=AFAM Paul Cercueil <paul.cercueil@boot=
lin.com>
> wrote:
> >=20
> > From: George Cherian <gcherian@marvell.com>
> >=20
> > Add support for Message Handling Units on Marvell OcteonTx and OcteonTx=
2
> > platforms. The module uses mailbox controller interface to provide
> > communication between SCP and AP using SCMI protocol over a single
> > shared memory communication channel.
> >=20
> > Signed-off-by: George Cherian <gcherian@marvell.com>
> > Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> > ---
> >=20
> > v6:
> > =C2=A0- Probe using the marvell,octeontx-mhu string
> >=20
> > v5:
> > =C2=A0- Probe driver using the base compatible string
> >=20
> > v4:
> > =C2=A0- Use readq / writeq instead of ioread64 / iowrite64, which aren'=
t
> > =C2=A0=C2=A0 available on every arch.
> >=20
> > v3:
> > =C2=A0- Request an interrupt vector of exactly 3 interrupts
> > =C2=A0- Pass IRQF_NO_AUTOEN to devm_request_irq()
> > =C2=A0- Invert success condition of mrvl_mhu_last_tx_done()
> >=20
> > v2:
> > =C2=A0- Add Kconfig dependency on PCI
> > =C2=A0- Order includes properly
> > =C2=A0- Remove duplicated macros
> > =C2=A0- Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), i=
nstead
> > =C2=A0=C2=A0 of getting it from drvdata. Then we don't even need to set=
 drvdata.
> > =C2=A0- Use devm functions unconditionally. This fixes an issue where
> > =C2=A0=C2=A0 pci_free_irq_vectors() was called while IRQs were still in=
 place.
> > =C2=A0=C2=A0 It also allows to drop mrvl_mhu_remove().
> > =C2=A0- Use pcim_iomap_region() instead of pcim_request_region() +
> > =C2=A0=C2=A0 pcim_iomap().
> > =C2=A0- Enable IRQ in .startup(), disable it in .shutdown().
> > =C2=A0- ACK the IRQ after calling mbox_chan_received_data()
> > =C2=A0- Fix register used for polling TX done
> > =C2=A0- Clean up macros
> > ---
> > =C2=A0MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> > =C2=A0drivers/mailbox/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 11 ++
> > =C2=A0drivers/mailbox/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=
=A0 2 +
> > =C2=A0drivers/mailbox/marvell_mhu.c | 237 +++++++++++++++++++++++++++++=
+++++
> > =C2=A04 files changed, 251 insertions(+)
> > =C2=A0create mode 100644 drivers/mailbox/marvell_mhu.c
> >=20
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 8f6f98acc8fc..06c49bef8390 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -15830,6 +15830,7 @@ M:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Sujeet Baranwa=
l <sbaranwal@marvell.com>
> > =C2=A0M:=C2=A0=C2=A0=C2=A0=C2=A0 George Cherian <gcherian@marvell.com>
> > =C2=A0S:=C2=A0=C2=A0=C2=A0=C2=A0 Maintained
> > =C2=A0F:=C2=A0=C2=A0=C2=A0=C2=A0 Documentation/devicetree/bindings/mail=
box/marvell,mhu.yaml
> > +F:=C2=A0=C2=A0=C2=A0=C2=A0 drivers/mailbox/marvell_mhu.c
> >=20
> > =C2=A0MARVELL MV643XX ETHERNET DRIVER
> > =C2=A0M:=C2=A0=C2=A0=C2=A0=C2=A0 Sebastian Hesselbarth <sebastian.hesse=
lbarth@gmail.com>
> > diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> > index ab869769e278..62744399cdb8 100644
> > --- a/drivers/mailbox/Kconfig
> > +++ b/drivers/mailbox/Kconfig
> > @@ -195,6 +195,17 @@ config MAILBOX_TEST
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Test client to h=
elp with testing new Controller driver
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 implementations.
> >=20
> > +config MARVELL_MHU
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tristate "Marvell Message Handlin=
g Unit"
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 depends on (ARM64 || COMPILE_TEST=
) && 64BIT
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 depends on PCI && OF
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 help
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 This driver adds supp=
ort for Marvell MHU controller.
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 The MHU mailbox is us=
ed by SCMI for OcteonTX and OcteonTX2
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 to control various as=
pects of platform operation like cpufreq
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 or sensors. The contr=
oller supports single channel to SCP.
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Say Y here to build t=
his module. If unsure say N.
> > +
> > =C2=A0config POLARFIRE_SOC_MAILBOX
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tristate "PolarFire SoC (MPF=
S) Mailbox"
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 depends on HAS_IOMEM
> > diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
> > index 45dc59bb3e7f..83b26e7bbd27 100644
> > --- a/drivers/mailbox/Makefile
> > +++ b/drivers/mailbox/Makefile
> > @@ -49,6 +49,8 @@ obj-$(CONFIG_BCM_PDC_MBOX)=C2=A0=C2=A0=C2=A0 +=3D bcm=
-pdc-mailbox.o
> >=20
> > =C2=A0obj-$(CONFIG_BCM_FLEXRM_MBOX)=C2=A0 +=3D bcm-flexrm-mailbox.o
> >=20
> > +obj-$(CONFIG_MARVELL_MHU)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 +=3D marvell_m=
hu.o
> > +
> > =C2=A0obj-$(CONFIG_POLARFIRE_SOC_MAILBOX)=C2=A0=C2=A0=C2=A0 +=3D mailbo=
x-mpfs.o
> >=20
> > =C2=A0obj-$(CONFIG_MCHP_SBI_IPC_MBOX)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 +=3D mailbox-mchp=
-ipc-sbi.o
> > diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mh=
u.c
> > new file mode 100644
> > index 000000000000..0dbde3d7bd86
> > --- /dev/null
> > +++ b/drivers/mailbox/marvell_mhu.c
> > @@ -0,0 +1,237 @@
> > +// SPDX-License-Identifier: GPL-2.0-only
> > +/*
> > + * Marvell Message Handling Unit
> > + *
> > + * Copyright (c) 2023, 2026 Marvell
> > + */
> > +
> > +#define DRIVER_NAME=C2=A0=C2=A0=C2=A0 "marvell-mhu"
> > +
> > +#define pr_fmt(fmt)=C2=A0=C2=A0=C2=A0 DRIVER_NAME ": " fmt
> > +
> > +#include <linux/acpi.h>
> >=20
> is this really needed?

Probably not.

> > +#include <linux/device/devres.h>
> > +#include <linux/interrupt.h>
> > +#include <linux/io.h>
> > +#include <linux/mailbox_controller.h>
> > +#include <linux/pci.h>
> > +
> > +#define SCP_INDEX=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x0
> > +#define DEV_AP0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x2
> > +#define SCP_TO_AP_INTERRUPT=C2=A0=C2=A0=C2=A0 2
> > +#define INT_VECS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 3
> > +
> > +#define XCP_ADDR(offt, xcp_core, device_id) \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ((offt) | ((uint64_t)(xcp_core) <=
< 36) | ((uint64_t)(device_id) <<
> > 4))
> > +
> > +#define DEV_TO_XCP_MBOX_LINT(xcp_core, device_id)=C2=A0 \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 XCP_ADDR(0x000E1C00, xcp_core, de=
vice_id)
> > +
> Do you want to define 0x000E1C00 and other magic addresses ?

Sure.

> > +/* The transmit interrupt status register */
> > +#define AP0_TO_SCP_MBOX_LINT=C2=A0=C2=A0=C2=A0 DEV_TO_XCP_MBOX_LINT(SC=
P_INDEX, DEV_AP0)
> > +
> > +/*
> > + * Doorbell-Register: XCP(0..1)_DEV(0..7)_XCP_MBOX
> > + * Communication data from devices to XCP. When written, sets
> > + * XCP(0..1)_DEV(0..7)_XCP_MBOX.
> > + * PS: it doesn't matter what is written into this register,
> > + * Attempting to writing 'anything' would cause an interrupt
> > + * to the target!
> > + */
> > +#define DEV_TO_XCP_MBOX(xcp_core, device_id) \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 XCP_ADDR(0x000E1000, xcp_core, de=
vice_id)
> > +
> > +/* AP0-to-SCP doorbell */
> > +#define AP0_TO_SCP_MBOX=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 DEV_TO_XCP_MBOX(SCP_INDEX, DEV_AP0)
> > +
> > +/*=C2=A0 Register offset: Enable interrupt from SCP to AP */
> > +#define XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(xcp_core, device_id) \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 XCP_ADDR(0x000D1C40, xcp_core, de=
vice_id)
> > +
> > +#define SCP_TO_AP0_MBOX_RINT_ENA_W1S
> > XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(SCP_INDEX, DEV_AP0)
> > +
> > +/* Rx interrupt from SCP to Non-secure AP (linux kernel) */
> > +#define XCP_TO_DEV_MBOX_RINT(xcp_core, device_id) \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 XCP_ADDR(0x000D1C00, xcp_core, de=
vice_id)
> > +
> > +/* The receive interrupt status register */
> > +#define SCP_TO_AP0_MBOX_RINT=C2=A0 XCP_TO_DEV_MBOX_RINT(SCP_INDEX, DEV=
_AP0)
> > +
> > +struct mrvl_mhu {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* SCP link information */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 void __iomem *base; /* tx_reg, rx=
_reg */
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int irq;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mbox_controller ctrl;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mbox_chan chan;
> > +};
> >=20
> Please avoid arbitrary newlines here and elsewhere. Also make sure you
> run checkpatch

I did run checkpatch, and it had no complaints.

When you say "here" you mean the newlines inside the "mrvl_mhu" struct?

> > +
> > +static irqreturn_t mrvl_mhu_rx_interrupt(int irq, void *p)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mrvl_mhu *mhu =3D p;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u64 val;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Read interrupt status register=
 */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 val =3D readq_relaxed(mhu->base +=
 SCP_TO_AP0_MBOX_RINT);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (val) {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 /* Poke mbox */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 mbox_chan_received_data(&mhu->chan, (void *)&val);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 /* Clear the interrupt */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return IRQ_HANDLED;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return IRQ_NONE;
> > +}
> >=20
> =C2=A0How about=C2=A0 if (!val) return IRQ_NONE=C2=A0 style?

Sure.

> > +
> > +static int mrvl_mhu_send_data(struct mbox_chan *chan, void *data)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const u64 doorbell =3D 0xff;=C2=
=A0 /* Arbitrary value, SCP requires a value
> > */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mrvl_mhu *mhu =3D chan->co=
n_priv;
> >=20
> Inverted xmas tree please. and maybe define the dummy value.

Ok.

> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* signal SCP */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 writeq(doorbell, mhu->base + AP0_=
TO_SCP_MBOX);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> > +}
> > +
> > +static bool mrvl_mhu_last_tx_done(struct mbox_chan *chan)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mrvl_mhu *mhu =3D chan->co=
n_priv;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u64 status;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 status =3D readq(mhu->base + AP0_=
TO_SCP_MBOX_LINT);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return status =3D=3D 0;
> > +}
> > +
> > +static int mrvl_mhu_startup(struct mbox_chan *chan)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mrvl_mhu *mhu =3D chan->co=
n_priv;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Enable interrupts only if ther=
e is client for data */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 writeq_relaxed(1ul, mhu->base + S=
CP_TO_AP0_MBOX_RINT_ENA_W1S);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 enable_irq(mhu->irq);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> > +}
> > +
> > +static void mrvl_mhu_shutdown(struct mbox_chan *chan)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mrvl_mhu *mhu =3D chan->co=
n_priv;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Could be using SCP_TO_AP0_MBOX=
_RINT_DIS_W1S if we knew where it
> > was */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 disable_irq(mhu->irq);
> > +}
> > +
> > +/* Define operations related to mbox */
> > +static const struct mbox_chan_ops mrvl_mhu_chan_ops =3D {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .startup =3D mrvl_mhu_startup,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .shutdown =3D mrvl_mhu_shutdown,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .send_data =3D mrvl_mhu_send_data=
,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .last_tx_done =3D mrvl_mhu_last_t=
x_done,
> > +};
> > +
> > +static void mrvl_mhu_free_irq_vector(void *pdev)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_free_irq_vectors(pdev);
> > +}
> > +
> > +static int mrvl_mhu_setup_irq(struct mrvl_mhu *mhu, struct pci_dev *pd=
ev)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct device *dev =3D &pdev->dev=
;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int ret, nvec;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nvec =3D pci_alloc_irq_vectors(pd=
ev, INT_VECS, INT_VECS,
> > PCI_IRQ_MSIX);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (nvec < 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return nvec;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D devm_add_action_or_reset(=
dev, mrvl_mhu_free_irq_vector, pdev);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return ret;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mhu->irq =3D pci_irq_vector(pdev,=
 SCP_TO_AP_INTERRUPT);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (mhu->irq < 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return mhu->irq;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return devm_request_irq(dev, mhu-=
>irq, mrvl_mhu_rx_interrupt,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 IRQF_NO_AUTOEN, "mvl-mhu", mhu);
> > +}
> > +
> Not sure but don't you need pci_set_master(pdev) somewhere?

The driver works without it. But it sounds like it would be a good idea, ye=
s.

> > +static const struct of_device_id mrvl_mhu_dt_ids[] =3D {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 { .compatible =3D "marvell,octeon=
tx-mhu" },
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 { },
> > +};
> > +MODULE_DEVICE_TABLE(of, mrvl_mhu_dt_ids);
> > +
> > +#define PCI_DEVICE_ID_CAVIUM_OCTEON_MHU=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 0xa067
> > +static const struct pci_device_id mrvl_mhu_ids[] =3D {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 { PCI_VDEVICE(CAVIUM, PCI_DEVICE_=
ID_CAVIUM_OCTEON_MHU) },
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 { 0 },
> > +};
> > +MODULE_DEVICE_TABLE(pci, mrvl_mhu_ids);
> > +
> > +static int mrvl_mhu_probe(struct pci_dev *pdev, const struct pci_devic=
e_id
> > *id)
> > +{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct device *dev =3D &pdev->dev=
;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct mrvl_mhu *mhu;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int ret;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Only support PCI devices with =
a corresponding OF node. */
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!dev->of_node)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return -ENODEV;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!of_match_node(mrvl_mhu_dt_id=
s, dev->of_node))
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return -EINVAL;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mhu =3D devm_kzalloc(dev, sizeof(=
*mhu), GFP_KERNEL);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!mhu)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return -ENOMEM;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mhu->chan =3D (struct mbox_chan) =
{
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .con_priv =3D mhu,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 };
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mhu->ctrl =3D (struct mbox_contro=
ller){
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .chans =3D &mhu->chan,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .num_chans =3D 1,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .txdone_poll =3D true,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .txpoll_period =3D 100,
> >=20
> 100ms poll period really?

mailbox-sti.c does this too :)

This is a cleaned-up version of Marvell's downstream driver so I used the s=
ame
value. I can use a higher polling frequency but that didn't seem needed.

Thanks for the review.

-Paul

> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .ops =3D &mrvl_mhu_chan_ops,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .dev =3D dev,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 };
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D pcim_enable_device(pdev);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return ret;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mhu->base =3D pcim_iomap_region(p=
dev, 0, DRIVER_NAME);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (IS_ERR(mhu->base))
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return PTR_ERR(mhu->base);
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Configure IRQ from SCP to AP *=
/
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D mrvl_mhu_setup_irq(mhu, p=
dev);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return ret;
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return devm_mbox_controller_regis=
ter(dev, &mhu->ctrl);
> > +}
> > +
> > +static struct pci_driver mrvl_mhu_driver =3D {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .name =3D DRIVER_NAME,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .id_table =3D mrvl_mhu_ids,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .probe =3D mrvl_mhu_probe,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .driver =3D {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .name =3D DRIVER_NAME,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 .of_match_table =3D mrvl_mhu_dt_ids,
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> > +};
> > +module_pci_driver(mrvl_mhu_driver);
> > +
> > +MODULE_LICENSE("GPL");
> > +MODULE_DESCRIPTION("Marvell Message Handling Unit");
> > +MODULE_AUTHOR("Sujeet Baranwal <sbaranwal@marvell.com>");
> > +MODULE_AUTHOR("George Cherian <gcherian@marvell.com>");
> > --
> > 2.47.3
> >=20
