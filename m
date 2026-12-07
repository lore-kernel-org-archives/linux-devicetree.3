Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667443;
	b=zJx+fWtyhhtjOGc+K4blUAICG/dtGcv+nwpqMMTNsXmdKzlcC9Wdz/9X7NdOutZ58gNH
	 UaH5sYnHSeBH+reynilYThf8w9MssWPKsSSI/FhH14v3PKN03cwNFp0qtmd2gKElkPAAm
	 uyeCqjT+dlvEbOsZ9rPkzmoj4PprO7JlCRKlVa7HOdKetWSE335O53HYaXwx9qc2lJfDd
	 LCV767zxFoF7+wnasNwF8tPOFFxlXzTjAjUg49pn8PNVS6wTbLQ6Q1rwZ5DCFLu389PsX
	 46YTqtlVoDqHxGKAiXlu559OuaFjotLGxJhmgT15Syi1qEl6trMR2VyuZ4L3zVbK5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667443;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
	b=NM0P3bgJa6eydBf25bu501S7ZYbdbBa+e4WYLSiCo+dU6YTJyTrrVrvckCVA9rB4mTDZ
	 icVAMKD9d9MlGhVHLeLu2CPyIEfP7jH26HtMfiUoTEzQHOi3C4NAl41NZClbmPi1/Bnn7
	 t0ftDdXBXxhcrk/dcOIC+T5ziUDxrOv18NxNHe1hyYHytUTmKLyAZd7RRj6hjfrTx6jvH
	 zLJ3ANAVvwm5pmnx6oyEikJ31NfwshrmgJtm7IkANaOUbAiyUNJF48DHMnlvF92IBDuuv
	 Ggc6+n9MTQlRjdAyfFGS2TEfWrNN8cf79z9x68p49ZtKlNblsHKb79u3p3uU6C/FmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnbEUbCF;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFB4606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFB4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnbEUbCF
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1947469b3a.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:17:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667442; x=1797272242;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
        b=2QVAJg7thbK/zK5IYN0zliEtCL1LohP/prhkyDKCQFaUmvz1EOAGkCkEQ0F3rS9y+Q
         SHdhBBKIwYj1OZYpsL94at7qaN+dqdWF4ilKn5Jp4EboiA5vn9g3QW8FWcp6BwV92if7
         Wj1EHAj+1tf3xUPM1mjI9z4KBUi1EEe0Bm/eKTqNLe+IyY331KeYFxRxxGirfaHWZNT5
         3wUN1A5G9uxv11VSD2uPKLRrHrUCCj+/sSwBLlCpBVYniN0fGQD4GsHoivK7zJVF46Ub
         JkZQ9eAIoI9Pb/+Dn9U/lUFowcuDe8Ee3YN2UyQrlQTbYYPzkJx4ppsQ7CB/DkU6LurX
         zMnQ==
X-Forwarded-Encrypted: i=1; AL+hErFQcLq1Q7RCAB9Z7nmuRjcEtlNHkfBUrS312R71v45ROuv3E2C0xkXYrjjQmMZHhwXswRpn2L0slHsl@vger.kernel.org
X-Gm-Message-State: AB4q+uH5DS/aCz50qw6IjWzheVE1DpnQykWJ4O86HVJwSatIMA3WYnPN
	1fAgPYv7QDswtnsyj0vCQ5B9YI2dTSh/bUTFWIkdoMbwYg6BMqOiFaNsQ65agQHohpBnvuM8qh6
	wq8ZRk1qYftcTu4SExgBphQWhfGEta6QxavZgoek8475pu1xLGRPBWAU9CR5Rrb5km0XTPK8eoX
	fjAaFOX0mCtqpy1C0+gj7o/jnOz/o9nzHjajqwVe1xkVYiMmdjdV3r7kHSWOB83F4bzJuCfTgl1
	zt38dSC///5mfLBdy4UMw==
X-Gm-Gg: AZFdTZd5nZpUgkDLljgLFvP0gWsPYsURJhPhZCWeh50Yf7c76ShANsD/g70yQZ0iNx8
	mrytvXOcBm7HwFh/2SpZ8qUxgl9+npS/ocCNdGK83rggymwRx5OsZr5LreahZR5lpaMp8LVoe0W
	4LM5X2Z2uIxnfdmdacqakbi3aCox380WKat1Txkb0HyMoOWroN12giKBx++phdjve7MKVBqxlZ/
	dxlZRGhDz8Y2UQDSluznEeURe6oT1BSJq9Ikuugm2QK3hkzTHaZJPpMphJMoXSrxmcysrclNZ2M
	oTcXrBlEPO1hkQo0Y7u8olOjbrY7jo33aO6dkedrawisk7msgFS2pn6WSJWOQaHjVzi3xE12ODn
	APXngLqCabHYHT8V0x/fnSxjnGNsbR16wIWfyjD86sPhLwiCGR0X+T9esGKUh3qU05rN6AiwEZB
	atO2G84Vuxx0m6hGkC7PnAOSph6cNYjkVPFbebQeNv
X-Received: by 2002:a17:90b:3850:b0:3b3:a9a4:a60e with SMTP id 98e67ed59e1d1-3b5e0604d38mr10950514a91.25.1796667442069;
        Mon, 07 Dec 2026 10:17:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd062f8sm157014a91.2.2026.12.07.10.17.21
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so2378676a12.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667440; x=1797272240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
        b=VnbEUbCFnpa+bIvuZguR7ihNRBbMhnWk15kltduvjUUAqwRvoWrvzyVKwZWuibQVaX
         Wq0Hpo+ckPzVwnI4uSIuSbxG/w62npUlizYeZXH2UDytQ7aKl3HISGPrvmcKdEJrPV/6
         GWTeiIEEjaJIsArj1uvHArRKzl60yrmIrN0/4=
X-Forwarded-Encrypted: i=1; AL+hErG8mPywTgQPIUhl9PbePoCKo4gHQnnjoUkTCIIpiCbAsa/YZhDlLTvPYL3C7X0K9gRzF8Yyt7lu50Mq@vger.kernel.org
X-Received: by 2002:a05:6a20:1105:b0:41a:c764:a42c with SMTP id adf61e73a8af0-41ac764a5dbmr171503637.34.1796667439703;
        Mon, 07 Dec 2026 10:17:19 -0800 (PST)
X-Received: by 2002:a05:6a20:1105:b0:41a:c764:a42c with SMTP id adf61e73a8af0-41ac764a5dbmr171460637.34.1796667439085;
        Mon, 07 Dec 2026 10:17:19 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm5604315a12.8.2026.12.07.10.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:18 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?iso-8859-2?b?TWF0b3W5IEj9Ymw=?= <hyblmatous@gmail.com>,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= <cleverline1mc@gmail.com>
Subject: Re: [PATCH 3/4] ARM: dts: broadcom: bcm2711: Add DMA to i2s
Date: Mon,  7 Dec 2026 10:17:16 -0800
Message-ID: <20261207181716.768889-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 27 Nov 2026 16:21:08 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, i2s gets its DMA channels from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave i2s no channels, although the
> binding requires them. The driver has no PIO fallback, so on BCM2711
> i2s fails to create its PCM and no sound card using it can register:
> 
>   bcm2835-i2s fe203000.i2s: Missing dma channel for stream: 0
> 
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ numbers.
> 
> Tested on a Raspberry Pi 4 B with simple-audio-card and a dummy S/PDIF
> codec: 48 kHz/S16 and 192 kHz/S32 stereo play without xruns.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
