Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667435;
	b=c4twR9WC0HXIc3aQECbWhSA0HYtqPkkYeohfFgqkze8hLciQgiFqMz9f9ywZUGy7W2kA
	 OEyNPIGeIzt7AlAzkB7lhXWOrHhd0clWLYQQ8IGXE7tw2a+dmYZ4i+zjMyg4zgBb6z4yk
	 cjPyCm2nEVsECOjfaju/BznSu6xJCAzWiRzqMFIZzoWWZZf90QGOlDDgeDM59cNLooOxr
	 A56px4JO2Vesu9SzqFvx1SqbNn0FC10lon7mzGCHta7KI3pm1dxe1eqST/xVMHXSPc3vF
	 hEWfrQeyfNFw9QZEisKp1SobJqytBjX2s2RMwlEXV7EkNpOfISVvgk5Ih993GXIcIXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667435;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
	b=UFabeMwFPb/u04gLXRMWdwoOoP9ULQTA/SqFsqlFBfd5l/bqxy1SsMqWAroaYY3SjY4q
	 X/OftE0nnCUWKwtsJcb/nCphJy9KYfJt3aDTYiUDdFqCj53xyOdvYujHT+9dbN/d9/hwG
	 SWLjjOof/gQy5IocIrX2yUrin7ffU2tHOyUTtyBot2ncJSxW43Po8afke8me0xsy81dXw
	 Ux0E8wdIDBARti4NhmPUB1yVIGWhbjSSMOe4kwinHCCF/+f2ASWNRh4Va/Yebe/bKP+pZ
	 0+Rpmn7Id7W57wlYhtP1F9V2RQzUW8UT7lA/+ToKaQwh+pE2fd6GhtQRrk0zLxfg2LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnScB3EF;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40A0606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40A0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VnScB3EF
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso77964a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:17:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667434; x=1797272234;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
        b=cPfcqHzvOWoVyiEgc5VduHfJNVZv2NybcynM/76hz2ujUUsMkPWKxE+65Ku2IuSilh
         835haSfx9TrSa7Scb/l1aKD+r5ZC9Hz427r/Ckhi5Uw4ZyJGUe3jICGudaE0hnaH5q1p
         jG9A6RGmVyDWBQn2o2vJFr2181TTZmDzAWTtijLA8LYMm4PEMSuc1AjMQEodDP0hCz7W
         Lvbbx3aVHYByjhTeTa5zl3JftOuaxCl4KdU8HACHdEwlLFaYWMZwry/ph2iCsAEyo52z
         tb/quOK8eHOqwMFQ1oDKTV6D69a5uQ58CcNsJUjTD9BCNcrnP0qRsHakf11P8vqackMM
         M+9w==
X-Forwarded-Encrypted: i=1; AL+hErEcMm6eI/iKyGmqB596G7tZp7jBWzS3HlfPQ4b8VYZb31Q3BMfcvmX9+rVBQkOiZWvoCATB0Wxtw1Pr@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ZFdjka8X9jjdpvX0BMC6TtllQqsVvwfKRmVyk6g2QNW4kyek
	xPbe/rTmXM5HZBwuMJb5ES8ltYOqwTL7+F2cIBqB0TZjTbhoJxBsyKr7yis7GWGZEWCFUU1FKKB
	nFNJ1pGReyRvEjszebeiydCD8vBC6c/IWJ5+ycELB6gx8dI+RoDB411sYWUt4hBrgXLIyHAIrVZ
	x9eXwOK6D4/LnqRhk7OXVMJYm89GO/3OltqOYfwSykfVWtZu2ZHbw3sPZySvtLlosIer6pMI0iL
	Z43oyDFWc983U9TyfqwYA==
X-Gm-Gg: AZFdTZeGwLk+5coH494GcLUHglrJwlJeFiZ+lOeBjBeGXxPCGHSSNCkxIwdZyUz1AHl
	WvrG87ImTRkyBOz5b+uxrTPVMBLbSMo2CRjaqAGc4EUmDSTzyXVmns7AY3uOTl85SqiEGpteZ11
	bQf4ce2KqgPKa8m0eRi5HWnGhwfltFAmxQGjGtu10YRPM9AetCSo16h+uu/BnqPcbDD6vgfONwL
	cPabB4Q7peeG1bDeAOZ35+k3GQUfAyL236DxJN9DLjeqlLXcPC5rcRVR2j+QbBNJDP1jntxaHuK
	m44HpAKsE5WaJv2SDJ3vbFMNx6DuI7s221GLB7EEv+A9OMionpRIjl8GQzjFt1Y4RysdBLirgY5
	soCDJrkGyRBcJVaAnX8e2K6EhNWzUA/gfB2eC4tRmTkSG5plErn9qcK5Fh0JFDNl697qIX8yMZA
	F9ein/441XAh6tq7/FCJWPwc729yIH1B8+axJTKc1T
X-Received: by 2002:a17:90a:e70f:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b84bd7e6c5mr195104a91.37.1796667433712;
        Mon, 07 Dec 2026 10:17:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e1bcdadsm17303a91.0.2026.12.07.10.17.13
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso117299a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667432; x=1797272232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
        b=VnScB3EFqOCjQPwPljCQVH4XKbScbiW/L2d1VugDb/CX8sfrkyeRKdR2tzoBV56rzY
         qZOznFAVnJcCEQdJCRC8fEGrxD62EvdL4PZftBcQ1H6CKCfLxcj5gTLldrrRyuvPenGA
         HEPcgHbdjMIw3k8/ptCEa8+uogjsl7pW/vamY=
X-Forwarded-Encrypted: i=1; AL+hErGRJNdqpItkYxA7Gkc1LU6cGJqtqFCIk8pNnxzoS9GHOdZ+KLZ9Qau5gd0xzBtTRk3oLezHCQfuNpMj@vger.kernel.org
X-Received: by 2002:a17:90b:1a81:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b84bd0d612mr186506a91.7.1796667431569;
        Mon, 07 Dec 2026 10:17:11 -0800 (PST)
X-Received: by 2002:a17:90b:1a81:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b84bd0d612mr186481a91.7.1796667431096;
        Mon, 07 Dec 2026 10:17:11 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd540d9sm350139a91.15.2026.12.07.10.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:10 -0800 (PST)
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
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
Date: Mon,  7 Dec 2026 10:17:08 -0800
Message-ID: <20261207181708.768789-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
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

On Fri, 27 Nov 2026 16:21:07 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 specific
> to bcm2835-common.dtsi") moved them together with the DMA controller.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> then added the BCM2711 DMA controller without any of its users, so on
> BCM2711 spi0 falls back to PIO and logs an error:
> 
>   spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration found - not using dma mode
> 
> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
> can address. Add the same dmas as on BCM2835/6/7.
> 
> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 Mbit/s
> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
