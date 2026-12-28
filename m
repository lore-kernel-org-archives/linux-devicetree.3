Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463147;
	b=mURw73kQunTB+5sVzk88UjN6DxR04h/WLRZrZDWM5srW4v87cnHu4PLJzMv5GoVMtVaf
	 ugj0X6JHw9/s1NZJ+TQaOADHpdVwjCp/+S9dmi1wKnmYSAMaxdiEYDKU5ecCiv/XmH4MQ
	 8OCq9Ee+TqOinbiBs4EmA6TmEpgQsM7NXKAjOOI14IbTQZa+EWmnYog6KXp6yK6BcoBHJ
	 BChtxYCE8gBAKhDNUjIY4yf8ILBLTIgZNKpb46aj9RMkNXPgXpVWZEI6EYWrV1r5Gy1SG
	 k+uS0nnb3ZUj5/ShY+JV+sUvhuUNUk2i0eNFsOUKbyEJpY2y7jtxlojCIuLE3AYQ4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463147;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QwewsdetElTJaozHWinOtAxl4A3fHwacLSSt8rgwVmo=;
	b=h+yO5fx0XBhLdc1x5tBG6nhDfe98JHA8HpwXbkg6FTIhtjC/Q9lV13nymByFfxuV6Ucm
	 2Kh8jf7NGQvefvIexYFnGwfvC8vGZf5bwRb3QVxVaOY611KJ67oGYWl567gwUGiUii6hP
	 qCwx74rmPvhrA+NF8p8UMvONBPGH9M7sCuJ6GkVSBVgytechPZMpcyMXhvCXfFJIuPPLr
	 7zJHv+Zi0P+jqq4HTvzSzhYx+jz+AFCkmO6VzBMOMaC6IdTbfT60awI3CudgEOMmpHaBw
	 kyvhlgpsRR7uUrytziNIxXwDFJ0C4Scg3drysxLdGt68/ILDd4APr1O75vuS/88HoIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=4jQEye+N;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EACD606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EACD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=4jQEye+N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=QwewsdetElTJaozHWinOtAxl4A3fHwacLSSt8rgwVmo=; t=1798463147; x=1799672747; 
	b=4jQEye+NQO3O05jvdZLX5PPjeN+/I8dTWRHiMcjLEYzzxDxnGBWbNOsFwPBtwvzvNCLRJ9P6dM4
	zs97RBmbK7zqtJ52GYQcre//yzG3/sOXus+71AAsS7NIm5y26Yc2M9VJnYkQeBpkApqwrA/+ST7iO
	MBH8S9IhBrOLC+zinyKxbZCY5Qmbgmt2TudifTIvwuBFTIVfDW61UQea70jIg9EIwfxTLb7b/oQP6
	UOMuDf5f/+LvVKgXTUS483dVmp7GN7NeSAZIX8ETPk7CP03QreSKM/vViNzTUZHk+N/l9CZM4mZb9
	aqY/upovWmpwGjYCLD3LHULY27RnkR/ibr0Q==;
Date: Mon, 28 Dec 2026 14:05:38 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Kevin
 Hilman <khilman@baylibre.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Subject: Re: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
Message-ID: <20261228140538.5ef6d93d@kemnade.info>
In-Reply-To: <sashiko-outbox-290328@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290328@kernel.org>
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

On Mon, 28 Dec 2026 11:43:17 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] ARM: OMAP2+: HAVE_SHARED_GPIOS breaks Exynos regulator fwnode
>   GPIO lookups
> - [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS triggers can_sleep WARN_ON in
>   tlv320aic3x
> - [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS defers shared-GPIO consumers
>   without proxy
> --
> 
> commit 62b3746a5f8fad842636c0a7bbc81b9f2a70b24a
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> ARM: OMAP2+: enable shared gpios
> 
> This commit selects HAVE_SHARED_GPIOS for ARCH_OMAP4 so that OMAP4
> platforms can use the shared GPIO infrastructure for a shared reset pin.
> 
> > diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
> > index 79f8afe3a6bfa..c137e5e8f9caf 100644
> > --- a/arch/arm/mach-omap2/Kconfig
> > +++ b/arch/arm/mach-omap2/Kconfig
> > @@ -35,6 +35,7 @@ config ARCH_OMAP4
> >  	select ARM_GIC
> >  	select HAVE_ARM_SCU if SMP
> >  	select HAVE_ARM_TWD if SMP
> > +	select HAVE_SHARED_GPIOS
> >  	select OMAP_INTERCONNECT
> >  	select OMAP_INTERCONNECT_BARRIER
> >  	select PL310_ERRATA_588369 if CACHE_L2X0  
> 
> [Severity: High]
> Can selecting HAVE_SHARED_GPIOS break Exynos regulator GPIO lookups in
> multi_v7_defconfig builds?
> 
That is more itchier than I thought. Probably better to stick
CONFIG_RESET_GPIO to not create such mess. That perfectly works
for me, but does not honor the gpiolib-quirks for broken devicetrees out
there. Probably that needs to be fixed. My idea would be to solve that
issue separately and accept one non-working display for now. That is
still better that no working displays.

Regards,
Andreas
