Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517360;
	b=rRgZDYClNPwgoUFbO7orKWKr239AlUlMRn9UeLKl3mNz8FM7lY6a6wV6oWrf2E03spsH
	 m/wGoOKH6WZwX09N408efXuUAkQVsF7s38dJJOARfadzC0oULMmEQd5c9dKYgBH3TduSB
	 QoF2CA6F/iNb5luPf8YfJ1rOvkuyRhSAAUnAUOJ5WX7Sq/NPJ+TCOp4JqEJuiAJ5trTpA
	 U0MziKlOBU7908mav8vWAjOHsXzj+qRZQdd0qh3dYLL3+CIDv6LlGwQiwI1mdZ8C81xRP
	 wJmqKZ1NRQJN507s8tV6Ykkh63Y1mP0nU/SswAqO46dwJzLz0W70UwioC6uNNNoVQUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517360;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=p0tUbwJdpwoJ9HwJzhEmyMxVgldotcSqInCPSIh30mA=;
	b=zC4ChzxpdZogEaBoxj6BDUNzXHLRRr75UBC3nSnIMndxBfDv3HUubytZGxOTSysOR6Uz
	 kzFxABTf17OWiddYspZ8P8k3KqLyVvbai3Dfq7lYntm3m8d1SE1DpqJuv52mp+/cK99IF
	 wGtNkW0vqSzuLVCI4mYDKN82n473cXvlaUug06DYBf/Qgp+Uz1PIGFs7Hi5d2t/zpXCjb
	 7hRVEpsHRiy98BHgqpstNFl+PDW7v1AOF46e1LqBYc/6VKkclurqYZTSluLoIozXTRNkn
	 ku0P2JKKlrSvFUSE16/Wfg3I9crVLJ2klYS9woqC+9wcZ8L8K51zKpkPhPnfQGLJfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Tmn3zzCp;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F046606A690
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F046606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Tmn3zzCp
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso569003a91.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:09:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517359; x=1799122159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0tUbwJdpwoJ9HwJzhEmyMxVgldotcSqInCPSIh30mA=;
        b=g4RVKqM8XfxygwPsu1d/0ffg/YNpbAucRt6YHf9UOneZBh8xxxLfRlOFdp0JD+EqJ/
         HjTB7Bp9wvsUbSC/B4GpcY0/C4Y6znZG3vMozOr+zLFKcUYczZQvgDRdff0PQlXkYFfP
         8c1Hib6KZnQioWTcE/7/zXTq2rjYFXZrP4nM3Yv/z27U5jTYY0dK4LePbvwz+rvI9jZ9
         1IlNJZv3yFzEdV9/ZcGdb26/5KYK+jJ6hBNh8pB0H+3mGwYoizeXy495iUWphrVZaE67
         /P06sv7De34Ic83YxHSdYFO5HsDT9NE+4QBTw737v7hk6YduCwPqO07xaaSankUZBnWV
         If8w==
X-Forwarded-Encrypted: i=1; AL+hErEGjgtr2PCQomuoeQjN0HLO089mq1ReKFDyc5IQStHMUzPfVeNFJm84HvggdKXG9IrNlaSiwK0vE2sN@vger.kernel.org
X-Gm-Message-State: AB4q+uGqapzTBm9w1DnnL/ws2f15yxGD/uR08NkGuhOau5H2ND8vSHuq
	+4fGTvtPt6XBVQw/roug8yxKGVXH3POkWM8dh7mWF2BsJ6Bb32oJw3sshpwg7HtppJlRBiNcLl4
	oGnfOo6I3e5F/JFIUrYjWPTOfAfFiQ2pdCnh629YnEOfiEzAdJEVZzMct6I7GlO4QrXBv0LnfuQ
	s8lmMiAf2GT2tUxXCD8iQ8Cph0DKi3zJ+8WdGRO9n/SQzqROzUIRab+ht/sbMu/onc1/Ovvrdw/
	/JyjIsddld8r1nFpVCYTw==
X-Gm-Gg: AZFdTZf3oxum43hf0ZIJorStPOR33Qrw/KpP0xOAfbVApH0EdHXTFiknHHlrurftWgp
	dIm7LexUNxL0vTzC6BfjiL27T1SefBhY94GglCMZtg3Gssv7mXw5IUBBJVxWgkw+pw9gj1+wYP6
	yaT8ne/OCMlx7Pvk2UnzUvJPgA7pK0annYBMyxN08eJodPxA2CM2hIju5Hm9E8zmJzRNJ0YKMBk
	BCXyK3WWat8+Ck5WfrsqDb3msrJb/rjOYXNKwE7cikWqOZyO8G+M4DkgMQLbaqCPUXpVPGoOvrG
	uo6wE+Cf+KrIKM/xhShj6pHUzaojbgp39CUxYJqvrqs7Uti4CZeZHpc3DPblJFgfP1OQOCA81Nl
	L+xtOz3Nfh02cCOj+cyNnXihcZfzyuGnkl/8PV25vK72ggkiJUyH23NYfGu74fuBQ/GBbUSAtbj
	H71k4Z9Cw7QZSazdN3t0dZT3AxacmbkGkbyMoKvDxhtC09UOUd
X-Received: by 2002:a17:90b:58cc:b0:3bb:fd77:b9f5 with SMTP id 98e67ed59e1d1-3bbfd77bea4mr13448325a91.18.1798517358540;
        Mon, 28 Dec 2026 20:09:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc60b81e4esm7223676a91.3.2026.12.28.20.09.18
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:09:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso3637516a12.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517357; x=1799122157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0tUbwJdpwoJ9HwJzhEmyMxVgldotcSqInCPSIh30mA=;
        b=Tmn3zzCp3caU2Zm5ecVhhxZSUHsxKXjcBVTX2B29dI5cVZbroIWwy1wnUBCe66j2et
         6H5GoW6BbjJnKD81ebyUE8S4rFmqxQnJtiadL5vVAZRuY12t/3foDSoNoN/k3MvJn6jD
         al2Wg3M1jXL/kNMyjfN0N9hglFJYe6/f3vGvA=
X-Forwarded-Encrypted: i=1; AL+hErG4yB0kvjRLXrQ44fr2DRVhckCr6B3unqltEvoYOAIiIKlhmrICSzFs7IPFGe/osl6bwTJqQjR5gOJd@vger.kernel.org
X-Received: by 2002:a05:6a20:94cb:b0:42e:5291:1273 with SMTP id adf61e73a8af0-430ddd0a516mr20266246637.69.1798517356853;
        Mon, 28 Dec 2026 20:09:16 -0800 (PST)
X-Received: by 2002:a05:6a20:94cb:b0:42e:5291:1273 with SMTP id adf61e73a8af0-430ddd0a516mr20266226637.69.1798517356347;
        Mon, 28 Dec 2026 20:09:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm4583974a12.28.2026.12.28.20.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:09:15 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com
Subject: Re: [PATCH] arm64: dts: broadcom: rpi-5: Hog the USB VBUS pins
Date: Mon, 28 Dec 2026 20:09:14 -0800
Message-ID: <20261229040914.3481431-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220162034.15512-1-cheng-yang.chou@linux.dev>
References: <20261220162034.15512-1-cheng-yang.chou@linux.dev>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Mon, 21 Dec 2026 00:19:57 +0800, Cheng-Yang Chou <cheng-yang.chou@linux.dev> wrote:
> The vbus1 pins, GPIO42 and GPIO43, are used by both RP1 USB host
> controllers, but only rp1_usb0 claims them. When the dwc3 driver is
> unbound from rp1_usb0, the pins are released and every root hub port
> of rp1_usb1 reports an over-current condition. That disconnects the
> devices on those ports until rp1_usb0 is bound again.
> 
> Let the pin controller hold the pins instead, so that they stay set up
> when either controller is unbound.
> 
> Fixes: 70bab1937e39 ("arm64: dts: broadcom: Enable USB devicetree entries for Rpi5")
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian
