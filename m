Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908618;
	b=cClo+MX/VEakIbXnACdAGMk1nxqtn4Akm23pbGeWgDUC8tfO+Z2UrxldrTZoIXZTVKnX
	 TXLBUctphX4OCXwcKgnEmp+8t2bnvK8LAjrsipY8ZzcF6/9ZL21THNiufdutwhwI9gjqQ
	 n6G3sdbDmZQB5dqCnuKZGnKZDsp6k0XU9wy31XZTGOO1cWxkcDWgU98txc97MAZs4bPD1
	 A4RCcGOFUt9QtlzEu6O7t4JsrQ9Xnn4SiwRGik1ioE8SMjgdjIS54w/I5suXbEUuX9RuI
	 W/BqvONcCwPytx4rW5FVmt4M8F0LliC7wQmcram4w4sG5Qmo6jE8un9AyYO5m+3ctUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908618;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MGGtCIcwN29BqX9av7BVsgb+twmzDEs7909JQ7nmmpc=;
	b=ipTmxu96bPG8/zyptiHRro3lmn1BPbTp5uC3ZYqGTePmCnlIrrrcsYQik9c0Zpwdjcrm
	 P9bdJ4Gx7olJhd6vXTPvt8Yp/7X+HwMw98Xfpri58TzfniAiZe2wEDXZqyiwvURt/q3MH
	 K7h+fVCbeu/GCvVl7aVjCgWaRtCBfB117MHYgMzNWXg9tFNoMzvQrCeYOEMgd+0+7u/lR
	 VJEo51NNJAB0F4VSVeAGQ5rgqckTT2sZaD4F8UdxcDNTnQw64Q4gh2ety5ub8mO9AmE6k
	 EEj52y/EawqIgz/kTpxKRe7+V79JK6lb2kUQHIxH4LUNE/NomNeXGi3rycz2+J3c0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Nfh2lgJx;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBD4606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Nfh2lgJx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=MGGtCIcwN29BqX9av7BVsgb+twmzDEs7909JQ7nmmpc=; t=1796908617; x=1798118217; 
	b=Nfh2lgJx4MfLC2sxHXCfUICAeX4Drmqo9gtZSEFHQCPeIogSwojFkTC54KV5x8UbRE39ibYqu0M
	2C0j04KPQ4U/GXd06FbJM54FGBrLZTs/jPe9dn44Zg61lu+F2iUTjbvsUwWoovZTBeAMGMpoxP34H
	9XGSRSfhbirnUdkhBwyGzOFUixzr45WaAggtHAr92EWq4K9iVLu0nF37o7A4hakSYIwraoSkgg0Ui
	h51439NbPt1qlth2aH7vuf+ULz+1yOfl7mhPKpu2l1Nj/rNTih6eCwgd7AmLpcvXii/878gps2rea
	k6XpUoK5wvTVL/YVKnqBhbPv12Lrby9laXoA==;
Date: Thu, 10 Dec 2026 14:16:51 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, imx@lists.linux.dev,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
Subject: Re: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
Message-ID: <20261210141651.0425ec7f@kemnade.info>
In-Reply-To: <sashiko-outbox-259679@kernel.org>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
	<20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
	<sashiko-outbox-259679@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 21:01:14 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: timer: fsl,imxgpt: mutually exclusive per/32k
>   breaks DT ABI
> --
> 
> commit 0f79b9b4644f56016fc1863eb440b09bfbd1bd8b
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> dt-bindings: timer: fsl,imxgpt: allow to use 32K clock input
> 
> This commit updates the i.MX GPT binding so the second clock entry can be
> named either "per" or "32k" instead of always being "per".
> 
> > diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > index 6d41fb1203793..df4e28c27f531 100644
> > --- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > +++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > @@ -53,14 +53,16 @@ properties:
> >      minItems: 2
> >      items:
> >        - description: SoC GPT ipg clock
> > -      - description: SoC GPT per clock
> > +      - description: SoC GPT per or 32k clock
> >        - description: SoC GPT osc per clock
> >  
> >    clock-names:
> >      minItems: 2
> >      items:
> >        - const: ipg
> > -      - const: per
> > +      - enum:
> > +          - per
> > +          - 32k
> >        - const: osc_per
> >  
> >  required:  
> 
> [Severity: Medium]
> Does replacing "const: per" with an enum of "per" or "32k" break DT ABI
> backwards compatibility?
> 
> mxc_timer_init_dt() in drivers/clocksource/timer-imx-gpt.c looks up
> "osc_per" and falls back strictly to "per", and _mxc_timer_init() aborts
> timer initialization when that lookup fails.  Any DTB that omits "per" in
> favor of "32k" will fail to initialize the GPT timer on existing kernels.
> 
> The peripheral clock and 32 kHz clock are also separate physical inputs
> wired to the timer block simultaneously, so making them mutually exclusive
> prevents describing both in DT and encodes clock-selection policy in the
> binding.

That is all a bit corner-case here. It is not describing the timer hardware.
But it is a property of the hardware that such an usage makes sense.

But what about doing the selection via kernel commandline. For doing it in
userspace it must be done too early.
That would also be an opt-in and do not need CPUIDLE_FLAG_OFF.

Do we need to specify the 32khz clock here at all? It is always there, and the
last one alive. Or do we need it here to have 32000 vs 32768 distinction?
A lot of other devices just assume this clock is there without
specifying it in devicetree.

Regards,
Andreas
