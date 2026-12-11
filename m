Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977115;
	b=Zqfvjyxk7++Xfi3sICjSZJwpy5B3A4s/KhVVz+YBn56shqOfN+4LQfIF3jHxke+6+ViH
	 KLE+Eq6GOTEBx1xsNvjtLYqeWy+Me1lNNwbAGM3H2UG8YUdQvi/oCXm25mmdIlRY3+h4E
	 Z7vOF+jIwb1H5qk+gDWUQwOjjeygLnc4xwXru9b+WkJ+R41pqCFi7Vi/1k80qasDnyaRk
	 djAW6L2uHO5LcuOliEJ9s6orNsaT5zdODWGFfDxCKs0NPH27++c5zdWR6n1AovrkzCZfm
	 9x2wHT/7qmi+6tYAsC9PcPD3ID3ZrtfUs3dYudJ2mJy+iCWU0F17fp5sFnvJH3gC++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
	b=r7D7Ig1BKHsg1bZ05adnsU6xG6r6I+PjVwka+0arNJYzfG9/bzY1xJdNZPJt1r+aSbnn
	 zjr7LeBcVlFzd5jGdzIkTQWnMJ42GzaM8lMBRLTEC4J78sq6q+6+mcXCavIPKJin3byEA
	 2JZkHyopelPbOXjfwY8O/2uc0GRgfTOSrUIKrHKyLBJAgj1XvO8f6XFXNIswe6m0yV0Th
	 Zb73hBf/6eK5qoRYuwLVKtIkAnVd134tcxIZgZo4UWCUr8FhTg4PJ2qEV//aqHV1fGnkF
	 E+LSc5LCRYBRyclHouIMkH3+t838vS562s2xxSktMIK4qPES+7tMgE8q3EPz0GBRrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fLglqadE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55709606A32E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55709606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fLglqadE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso6665745e9.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796977113; x=1797581913; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
        b=fLglqadE/Fq6TLJBNJixs+IR5QkEIaADg/WOW9uvg+dvtGUINrgvNWo0p06PhasCL7
         9fm37zu1fcj23/T/VQmVyGIMRNbGDgkheFLui+E9tEf/9Nl6nVZAN4ABLLh3qWA45LRX
         3rme0GXVOYcrIz6oFHJTJaLj5NEt5pbuh6ZzzBlC+91gyxeEyL96NtmF18FAwKVaGQfo
         UyrXVG7V4mHRO+SJzK4f6c/qpjQybqNA+0B2lBi2khxaMoXXYDNiQfBVpKbpNmmbHSNi
         uVaQr9bHTyNS/ukg3Mq43qzfGP0llERnDPnKS8ujkdEn2O4JshxSJ6gpgUG2HbABgNsl
         Je5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977113; x=1797581913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
        b=tkz1+3xYv6SFYdksq7krpruooNbJIyA5tju6aRxFxVhoA+YNqC/giyTs3ND/ZmuYyR
         lBXEAmWK9ZWyGWFzFrMxosTlNf1m5UfeQZs5l5Z3uUAf23I+pt313AAwljOGN4cb+OAl
         jCytXW3N+iN5uVTOJRgwAnCCricNwZxe7YlYmBnO3+Dag2d8TwEtNPWF8ujdPQKtBdl9
         luYaEz7FW6DuMVbp0SsrOX7TG8wxi5+iaC/CMGMpymP/N/DJt5TnzNGf6W1zN2sywFwZ
         7TO/M9+iX1mxyYATC+x9vpoaIGL+rlMkaRVgfoblwG65DXLbFyLFFNbpxsTlstSLiHcw
         FsVg==
X-Forwarded-Encrypted: i=1; AL+hErHrKmbLNlJTGrBiyhozmJcZx+hO+cZA1aLyGAwTWK+rr3vXR7S2NH9wHQxgqtNBjO0Ho25OsH1JHG2D@vger.kernel.org
X-Gm-Message-State: APuU4Z+gUBOwnk1Ptz2f3O7dWLAdM341CCbA2ujmxzl03LKZvtOGrAjb
	tXkR8NHwH85CkAuNzU2HitQ8ex5nukwAs+tW5JAHnCWo233EDmfHUNL+mm95hrPodAo=
X-Gm-Gg: AZFdTZeMfdyOKicPfpoc4OA8dCZSzjLSgHh+bG3LldYd/gLOUrU0aosL7mivspIwnpR
	0MBmGBYhyG9IOlhtV38tfeJdYmrnFW3e9L4jjkbBcCMIEHeaxfLeziGrlLjUhHuxb6h0vQXhbW4
	MuplOlnSGyIz4nLPkskj4Jl6U5z5smcs2PN0faYGLthwIjtDVbUT5q3kfuxN80ChpF+0zJcMq92
	yUwgBNJCr0lLwyX1EUhOLWnxnPCfLmfxdKy8itlXaOWq1xf8gQjqEdrfkG6/F7MZ4Etkgqn/Eh7
	vvY4wMxZ79x18TFoQszoNZUR2d+wqo/Slp6Ll6uaqf4XhiN/0jkjgJAOn+h1O0feaV//xPSk+gr
	/UNh844tRZUnMxUCkP/x6G/FGLsJkoFUQmVHnuqp7MVHzLnLq3l3BroM7TB9CvDQED11+1MyjwH
	gou7QNAbpUl3K08YYqsHdLp0zf8q9vfQE2XcKv0tOUNEDU8visRMNR9jgaNFYw6EcIDISFle3Vy
	/0xnLxIPHGDBUC7VlQv2PYCUN8+GxwvVLH4FTVGBQ0f7TPQpE0D/vp01LYYJ9X6aBYcThp9IMlC
	kRLVvNzQie0LAupsvyzkB8w8yrjFW8JU5t9gWVTpAeWAfvyNMjz3jQ7ddpL58glC1WF/5DhszGM
	uiI45JMSdT/M6qB8HBKbT1f4rzFo4IPJzsh7f2WrqtyuG3yQB4a33uKDYjg==
X-Received: by 2002:a05:600c:8b0e:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc2bf9eeb5mr13237765e9.4.1796977112643;
        Fri, 11 Dec 2026 00:18:32 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm35286815e9.5.2026.12.11.00.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:32 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:31 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B pclk
Message-ID: <axuxwt35ZKRKJM_R@macbook.tail959722.ts.net>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
 <sashiko-outbox-262834@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-262834@kernel.org>

On Fri, Dec 11, 2026 at 08:01:32 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: amlogic: s7: split uart_b pclk update breaks
>   bisectability
> --
> 
> commit 3cfb46a062e33ea06ba24375b62bcbf0141fcbf4
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: use the real UART B pclk
> 
> This commit updates the uart_b node in the Amlogic S7 devicetree to use
> CLKID_SYS_UART_B from clkc_periphs as its pclk instead of the xtal
> placeholder.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index d692b77acd325..80ab60c0eca11 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> 
> [ ... ]
> 
> > @@ -217,7 +218,7 @@ uart_b: serial@7a000 {
> >  					     "amlogic,meson-s4-uart";
> >  				reg = <0x0 0x7a000 0x0 0x18>;
> >  				interrupts = <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
> > -				clocks = <&xtal>, <&xtal>, <&xtal>;
> > +				clocks = <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
> >  				clock-names = "xtal", "pclk", "baud";
> >  				status = "disabled";
> >  			};
> 
> [Severity: Medium]
> Does splitting this update from commit "arm64: dts: amlogic: s7: add the
> peripherals clock controller" break bisectability on S7 boards?

It does not.

--
Carlo Caione
