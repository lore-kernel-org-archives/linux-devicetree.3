Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654879;
	b=e1H4O0O6FhJ66Je27XkuC0rJb3kEMwDUwNl9CD1eOI+2xhaa6EwzDRnCToK4pC7u8KZg
	 x/IM+dgIqNcWhrw1NcfJ6INCIGtmszEl/9Dc/xldCAu+zp0YdwbzBRXPA7JuuOxFt+DjZ
	 UnWgspEgYXOBTNe4oT/u2lTRHHB1qddxbn3dtWtFDs6ZWl61joEnCEaaxPNgWcvotFB6g
	 DUmW7PS9ZKd7Mq9ecPX964nSdYLfSd2nj+dV21q5mdHh2hGkays0i3BXF2VHJHLLqsCU4
	 2haJzYbag5oTxjWRyEUrf6zKuKBKTbUd9e8HkOEy9BhQuynFE62dsSeMEnta3LpHHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=t4MRifFGQuL8O/gKmQ4IbPni/K15oMhZ63Mwm2Lll5w=;
	b=rJ1T9OlSrjbTFWpLnCaTFzLP+J+vWRYm3qH5jYGf4xMlOuBiqBvf7n/WdgDMIp2uz6A2
	 /N7nIhcmkStWlbOlDbcSi8quW592Xmxz2ZTiEx5F7gYO7VtDsEHjnY9luWCiwQxQFvOwr
	 MIr/lOevUXz964D9EkQ9Gyz3caADS/rrGNH4yb6GI8kzy6pyTSmZSpSrkSEBIJW3ccCsn
	 yse1Y5/umYzkri97kZXXWZM5gl1of1DJHMEuI3cUJ4L0NhQJo7y0enVaTSVY/pcJD3BwR
	 0gQ4I0Hd8soPupQlXiUYuj1S/d/RwK0pP0iOAmHA5w/Mq+QUjCyQwANSpap50WBbAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Mf1ll3R5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89CA606A332
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89CA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Mf1ll3R5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so2035422f8f.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654877; x=1797259677; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4MRifFGQuL8O/gKmQ4IbPni/K15oMhZ63Mwm2Lll5w=;
        b=Mf1ll3R5kOgA6PymfcVS5FF6Y+vDawqdF1JN46Ek6b6XxdurZIQR4H5pMGkkVJRYEY
         lOjrpLjRDIpbW3pIDIxOmkYnZQ+d/BCxjDt2oEflwiUcDtIugX7MO/wqRhHxQKucEZpa
         m4z2I5Y5xMOMss26A5HpIQ8sP5wDlX/zxcXUUEs/+Kg4h8q3rb31lmgNxv9NqT3ztDTv
         meln2Pn029/WFhy8jlZl2/+8cLhX2CAwvAM0x5/xu+0/6bbkxIKNoI+v8/gp/v35PXLl
         Q4hQ7IF59Xp+emGiMw1qlGJ+hgF0GbGtM13Ul8OQ18ymySynG/ADiegZeyUZ2DySTvc4
         YVPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654877; x=1797259677;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t4MRifFGQuL8O/gKmQ4IbPni/K15oMhZ63Mwm2Lll5w=;
        b=U7r+TMZkFKz3AENxV+kteeZ/VgdMJanYLCgjamXQkLNvbyQbhiw8MaWL7pNTqmBjGz
         MkaxHdCFaRyCSFPLScuMSkPGe2CH3DRhQ/KCVn/tDieGK5d5auzJGcJA12sPQsgZqxc5
         3TTAme8yMsV/ui9IDBp3Tm8gh6qAeVIwLnDReIu18b6840IihqWISxHXcFVkXpRLJRBm
         wj2j7lbypQT/X/LY177TGAjn92oEpxaZvU+SgJGI5xGzf3hLY+Ru5fhWacuGIosTTEfX
         j7r7BdmPbnMb4ekYB5C2RyymZRHrSDr1RES3oO1X0FcITsO9sku+42XVfPJe1v+Na0W6
         Dh7g==
X-Forwarded-Encrypted: i=1; AL+hErHEGDXeFau1APagkO7AETLoBwo8bRG6wG0yWtuMIKAIGVpHTe8k7/UtfFwHXS1hftN37Pm3rUWV8Tie@vger.kernel.org
X-Gm-Message-State: AB4q+uENdgskAczxEU81Z05vQ6H78ktCy1+5EGGdempG1uJghxDld0dJ
	l7H7SowB2sdDzsbjZIboM4ewhoROlBZwqsMOkd+bOZjYWckJ5rEbEefnubc4gIs+Z8c=
X-Gm-Gg: AZFdTZcgaCWOuhJ6lBd/O4duC4Slc4dL0ub9VA00UK2nhQQfW5cLlWOJ9/QNkpZWim0
	//suRgsvDlvEG9ra9IlVJ6newAZuOhFqddYPBh9ofBM04zSpocBZqya6SeGk0bJUmAgJ23UbUCw
	IoX3ofG8oikhIDPjaXDbfdCVK6wyNhUhm1slZlxgFcIUEorLio+aND4zNVgPeVqExyTBHH/S2DP
	B2OwjNZwTv/yk8lnrtydX4F4rl+QiU6NK+xBdu1CU7FaWgty61gv6xxFoBnqjijsZD+28JwLqlv
	Ez65CT1DDTFVhlgFg5wZ5i+6CnZNUUTvWLBs6xueoHftv61X8D6SzTu+jg9ahyIOsPizP4zf49v
	ZlUbkH0kFJGjI38/saEB+Vp4LpLBOE5SB6szrypKMU6HlD6+2dkt5kNBMtYSPglUxR+vmJlTamd
	2ufKqn4UUVnizeW8v4iRH66Y57PUq4UzvDKz3GKqkWcB4MxSEmvR/nzKP8ilkiidnI62pD4NuZ/
	bCMDXz+ig9DfEEYIst/UGlXVLzWQQcFipo5P2bYhD5EeNPmt5WuuzaW1eGTvVH1/37VzMxgeyQi
	khRHTr/7sW7B0A8tqVlJ6mjf88s=
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4d1e8611ec9mr22200217f8f.16.1796654876988;
        Mon, 07 Dec 2026 06:47:56 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a604csm19671490f8f.4.2026.12.07.06.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:47:56 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 15:51:59 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: cleverline1mc@gmail.com, Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Florian Fanelli <f.fainelli@gmail.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?utf-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
Message-ID: <axbID6J0CGYS3urz@apocalypse>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
 <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net>

Hi Kryštof, Stefan,

On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
> > From: Kryštof Černý <cleverline1mc@gmail.com>
> > 
> > On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
> > where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 specific
> > to bcm2835-common.dtsi") moved them together with the DMA controller.
> > Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> > then added the BCM2711 DMA controller without any of its users, so on
> > BCM2711 spi0 falls back to PIO and logs an error:
> > 
> >    spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration found - not using dma mode
> > 
> > The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
> > /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
> > can address. Add the same dmas as on BCM2835/6/7.
> Andrea della Porta is working on 40 bit DMA support [1], so I doubt this
> paragraph is correct from hardware perspective.

I think this is correct, we have two buses on BCM2711. SPI is on the legacy
bus (/soc) where you can only use legacy DMA. Other high speed peripherals
are on AXI4 bus (/scb) and can therefore uses DMA40.
Since this patch is only concerned with the SPI, everything is fine.

> > On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 Mbit/s
> > with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
> > 
> > Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> I don't think this is a bugfix.
> 
> Full DMA support wasn't intended by this commit:
> "This adds minimal support for the new Raspberry Pi 4 without the fancy
> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]

Agreed, fixes tag shoudl be dropped, this patch is just addressing a performance
bottleneck, not a functional one.

> 
> In general I think this change okay, even there is no 40 bit DMA support in
> Mainline yet.

Correct, this patch has nothing to do with DMA40, so:

Acked-by: Andrea della Porta <andrea.porta@suse.com>

Thanks,
Andrea


> 
> Thanks
> 
> [1] - https://lore.kernel.org/linux-arm-kernel/20261127122236.4976-1-andrea.porta@suse.com/
> [2] - https://lore.kernel.org/linux-arm-kernel/1570375708-26965-9-git-send-email-wahrenst@gmx.net/
> 
> > Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> > ---
> >   arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
> >   1 file changed, 2 insertions(+)
> > 
> > diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> > index 5e3b4bb39396..8ebf52b20c66 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> > +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> > @@ -1154,6 +1154,8 @@ &sdhost {
> >   &spi {
> >   	interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
> > +	dmas = <&dma 6>, <&dma 7>;
> > +	dma-names = "tx", "rx";
> >   };
> >   &spi1 {
> > 
> 
