Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740229;
	b=hn87r83wOcwIVc5MTNuIyFdxRKVqzw6xgR+BOJZuvBS6aGcY8usNBWGXt7rKIjDOaUnf
	 +bdzf8t0ml3PfUsH/DKX+zaj/7/VRBnjvLZ2B5U/TC0P45WfSiuYDKf4jHr/o6EbB3SmE
	 h7EmK0P29rmFWQKma08fYJSwLc2nbJB/TiKwe8Y0KtIS30vwb+bCtFtxoORTZqUOYO4qD
	 baT1cqezTJhomTGbbiXNRNcIEaCt0RZOu8mY4IElMtJD/onZKHCgAG2bx+lAFPehUdtfG
	 hlbkIUezK8+wuOjUKSHWi0LLBNWmiSxzJxY1whZX9beTvOfopMh6Izyap3perF/RJtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740229;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
	b=rnS1f5fxmyFhdRBajuPkYMnR14mRHi40pSm8oWpOKRTVKvX5ely5QqQuS9Kbc5pMjI+N
	 HiTvEK77c0cUrzXiC5SoCI/Pmmrxcy5+I3OuSzAZQnu0xqZprHpZdeFVOhBq0y+eaML2U
	 2dA3Rm8dt7GHk9AfrO5YcdZtYHm0r5kMkalbzCtkMIgMo4dvt4NVgIrERI8DoAsUFDLlI
	 Eby0eHm1MaYJfpVAmJDklpeZiOfG+v5K4VaRypo9baZ8vP9m0v3J234kiy2H6+UDy7MhJ
	 b2fIUiC9Th7yeAsKt7OLVmwvd+H25xJyfarI+VO6shJy+JdOB7Nm/IpU4Sz3q58UVvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EriDoicK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nsw2o2WB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C364606A33C
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C364606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EriDoicK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nsw2o2WB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796740227;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
	b=EriDoicKadNEjI1Uor+hpkwYON2g6Q8cIwlHOcdPycVgcPh8SSBrNvuWvYUfr/1q5tarD1
	32gpF9K5GLO9ficEMhHQnOVTbnntzwIc6SFYbheLuXDuPMgf4ENwVhFXaw+7oBHp5fg4/o
	couXSgFb/N08OfC1K+1YNFVxEBngAxM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-529-qoxxowSyOCGtRqAXc3kR1g-1; Tue, 8 Dec 2026 14:30:24 +0000
X-MC-Unique: qoxxowSyOCGtRqAXc3kR1g-1
X-Mimecast-MFC-AGG-ID: qoxxowSyOCGtRqAXc3kR1g_1796740223
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-49090fde23aso3531658f8f.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:30:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796740223; cv=none;
        d=google.com; s=arc-20260327;
        b=QYqg0qNd5hdiVL5rU+DfkaCZqSkLAE0A4KtINKMgPUrJOmT0zaMbgvDhzEhGmVM2Wc
         W60kqcr54K9kOLqIwDu0+txLBTbxFs8/o4VB4xYgeN+1VEpS5RL1f3Pgf1Uyn5aEeCoZ
         ss8m+jyC6qvx+G0bf1TNK9qUIkau9/O48zbnjpkulAtXreXSAePabt5nSGVmvn3nIqVG
         E6Qh4fjt1CrWVhqjU7Cql1ojWW2s/0pewGSuwJ24dOq+3c0FskSBE5meUAKllJ9oBX69
         tMIGmbeXLVIzrRCL9YpKdigX87nptvLj+xhZMMzVR0N3UzCOCHRAG/szgAXTYONOeXKE
         +jbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
        fh=utNmTVcABaTNPAzh2Gorj5Dc/B41gUiiZeXoQsTXV7U=;
        b=dpgp9cU1AkvxhC9WaL223NpzIDn0dBDgpzXO/M6M0rSTUsd7SzyJH0uWqjD6aAYoX3
         7gHFNqja/0G8VXeQTAqv3gf99dHNKOEehcFPD9nxptm7gKHUu6AeMxjejlmEffj2DyMY
         zhc4d+qQK4QoYDkAuNRmP9zEKt2JX5sQmcZEksKd7F8yX72BxKLK7A0E2S5rHpyqW7Gk
         sxGf7J9vFQeT1xcDOoBgdsKbu8NxaP9ke/iX7PO4loVmFEihjaN80bU4KKUKFKBcRmz0
         rJHGrokcOxjHcLKTsAXKvELrlqyKvMOK0z1DYnuuxo7q7E9qqFNob/8t6hbufpyl00wO
         tRBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796740223; x=1797345023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
        b=nsw2o2WBLADTcptVfMehCb/rzAwHjNqC/Lgz7OtECCntUDPRY0S3VxnZeSs8e3vf7/
         xCEhV0s9cPkZ6xGVKoD1anHusg92Nt7EE29p7a1PR4/M2iXAJlFDY8do4I9koziOSmXr
         DaxGg3CONknIEBugaoZMg2vPkp0N6b9cG9MSzr9ettE72pNG/CkMWN1VD3XkKMc22o0Q
         9xXVKGX8XCp8/mD/jJEZj4nQS2Xk0ucjcPAu66xOkCI6lgB2T/88o9mSS0FzlIphD29m
         rHDqXwKx6QSrbKe2vFOiYAKyUFk1KcXRxEv9oZN6oeach/yrywiiSNQipD3u36lwF2Ev
         6G1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740223; x=1797345023;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
        b=ILOaj1ueACfPvK/pdyanjLr9X+dUVxyRF5rXO8GB/ShoWlNnIQVI2nonVHIQmtrQ2T
         fNcQRCsgdPfeyZTNOFO3nBMVDBLO8+resMvuvL3VQDvvNWo/xUzIGqSOvfLWJoqPEcfl
         Ftpr2X/2jozwrm5jgUe00w7E14gtTL64iVEek46hcN9gWiO9adjqF3AdCI6XRBWgKx5m
         vKMRmsCHd9JE6iLGDskcJY9lJGKjrHqnm0v2XvPUtBmiW4XfuSuCBMgPhSHzNwVL/Uq3
         h/H/Ao84mCyKcQLA4EqkuoVONV+O7zTuFEwbAw2t1y+o3wEH0Lt7oqvo+WF/6Xuw2dyD
         wxNA==
X-Forwarded-Encrypted: i=1; AL+hErEFmAi/1CHr6EjlCHxspE+5PMyZd+Efp5MuhYs64kow1Uk0lZFRkKgQU6KgVZoKDuBx5qFuhu99Wnr+@vger.kernel.org
X-Gm-Message-State: APuU4Z/sj/e5VLfXtZM9LJpZpnqZHvucH3n1Y8fsjjjIFp2Y6fv9s7Bi
	vlpExNyZM7TNG8jFWnWGxBEvUc0ZOvhr8wP5PXeq/VEVU58ynrSjeQZ7dzKrdOrcxhCwS+BF6xQ
	+IYI7lUvFDP9uRGAQ86vXxCtcJwJ0R6DRcEQto40gzcu98LnwzbZm3iPEAVGTKJoPulEJHell6q
	ZT/rIDGe96DF8a5HdkiSFJBBLZKyk5WXnZ4Qq3Bw==
X-Gm-Gg: AZFdTZc+C7tvyOHtuNQkkIAbhSXNEct/U1yE0sDJQkCBEhS0tgtNpRLFganmkrGN7k/
	BejStmXRqHtU5eVDID/uuCn+PfX5qp4y4jhr2LMGewqJ0mLLTzNuez5rUjzhJzkfjoIMFzp+aX1
	n92xC0bWzNAirqrgDoBUnuaASPwczJ7rJT3li3wCCzR/+PFeEPYRJWIynzvTrGJ7hY2Xcqc5It4
	AI=
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr279811805e9.5.1796740222759;
        Tue, 08 Dec 2026 06:30:22 -0800 (PST)
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id
 5b1f17b1804b1-4bbeb879de4mr279811205e9.5.1796740222384; Tue, 08 Dec 2026
 06:30:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125233020.1380594-1-vitorhg20080@gmail.com>
 <20261125233020.1380594-5-vitorhg20080@gmail.com> <874icojjtu.ffs@fw13>
In-Reply-To: <874icojjtu.ffs@fw13>
From: Jesse Taube <jtaubepe@redhat.com>
Date: Tue, 8 Dec 2026 09:30:09 -0500
X-Gm-Features: Aa3M54qS__LqYpuQ080vflZemKkevoHtemAOiHTTRdSZTyBOHD6FuQyVMxNl5xU
Message-ID: <CADRr4bfg4gx8RvhAzXwKf1bnO7cz=2Rh2gRsghFSc5-V+SvUHw@mail.gmail.com>
Subject: Re: [PATCH RFC 04/19] irqchip: Add Espressif ESP32-P4 CLIC support
To: Thomas Gleixner <tglx@kernel.org>
Cc: =?UTF-8?Q?V=C3=ADtor_Hugo_Silva?= <vitorhg20080@gmail.com>, 
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:31=E2=80=AFAM Thomas Gleixner <tglx@kernel.org> wr=
ote:
>
> On Wed, Nov 25 2026 at 23:30, V=C3=ADtor Hugo Silva wrote:
> > Register a hierarchical IRQ domain for the ESP32-P4 CLIC. Handle
> > per-CPU software and timer interrupts and support active-high level
> > triggering on the 32 external interrupt inputs.
>
> This tells _what_ the patch is doing, which can be seen from the
> code. It should tell something about the chip and potential oddities to
> look for.
>
> > Tested on the Waveshare ESP32-P4-Module-DEV-KIT hardware.
> > Verified that the CLIC handled local timer interrupts from the
> > CLINT and external interrupts routed through the interrupt matrix.
>
> We assume that this tested when you submit new code. Nobody cares which
> board you used and what you verified.
>
> Also this is mumbling about an interrupt matrix, but I can't find even
> the word matrix anywhere in the code.
>
> > AI assisted with driver development, validation and testing.
>
> Put that below the '---' seperator
>
> > --- /dev/null
> > +++ b/drivers/irqchip/irq-esp32p4-clic.c
> > @@ -0,0 +1,178 @@
> > +// SPDX-License-Identifier: GPL-2.0-only
> > +/*
> > + * Espressif ESP32-P4 Core-Local Interrupt Controller
> > + *
> > + * Author: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>
> > + * ESP32-P4 Technical Reference Manual, section 2.9.2 (CLIC)
> > + * https://documentation.espressif.com/esp32-p4_technical_reference_ma=
nual_en.pdf

As far as I can tell the ESP32-P4 CLIC is the same as the RISC-V CLIC
it would be better to add this as a platform agnostic driver.
The RISC-V CLIC is here https://github.com/riscv/riscv-fast-interrupt
By using the CSRs instead of the CLINT and adding a generic RISC-V CLIC
the only platform-specific driver needed would be the UART.
The rest could easily be tested individually with QEMU.

Thanks,
Jesse Taube

>
> This link is stale by the time the patches hit mainline.
>
> > +static struct irq_domain *esp32p4_clic_domain __ro_after_init;
>
> What's this pointer for? It's assigned in probe() and nothing uses it.
>
> > +static int esp32p4_clic_domain_alloc(struct irq_domain *domain,
> > +                                  unsigned int virq, unsigned int nr_i=
rqs,
> > +                                  void *arg)
>
> You have 100 characters. Get rid of the line breaks as far as possible.
>
> > +static void esp32p4_clic_handle_irq(struct pt_regs *regs)
> > +{
> > +     unsigned long hwirq =3D regs->cause & ~CAUSE_IRQ_FLAG;
> > +
> > +     if (generic_handle_domain_irq(esp32p4_clic_domain, hwirq))
> > +             pr_warn_ratelimited("ESP32-P4 CLIC: unhandled IRQ %lu\n",=
 hwirq);
>
> The interrupt is not handled because it is not mapped. So the pr_warn()
> is fine, but shouldn't you mask it as it might come back forever if unmas=
ked.
>
> > +static int __init esp32p4_clic_init(struct device_node *node,
> > +                                 struct device_node *parent)
> > +{
> > +     struct irq_domain *domain;
> > +     void __iomem *base;
> > +     unsigned int hwirq;
> > +     int ret;
> > +
> > +     base =3D of_iomap(node, 0);
> > +     if (!base)
> > +             return -ENOMEM;
> > +
> > +     domain =3D irq_domain_create_hierarchy(NULL, 0, CLIC_NR_IRQS,
> > +                                          of_fwnode_handle(node),
> > +                                          &esp32p4_clic_domain_ops, ba=
se);
> > +     if (!domain) {
> > +             ret =3D -ENOMEM;
> > +             goto err_unmap;
> > +     }
> > +
> > +     ret =3D set_handle_irq(esp32p4_clic_handle_irq);
> > +     if (ret)
> > +             goto err_remove_domain;
> > +
> > +     esp32p4_clic_init_irq(base, IRQ_M_SOFT);
> > +     esp32p4_clic_init_irq(base, IRQ_M_TIMER);
> > +     for (hwirq =3D CLIC_FIRST_EXT_IRQ; hwirq < CLIC_NR_IRQS; hwirq++)
>
>   for (unsigned int hwirq ....)
>
> > +             esp32p4_clic_init_irq(base, hwirq);
> > +
>
> Thanks,
>
>         tglx
>
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
>
