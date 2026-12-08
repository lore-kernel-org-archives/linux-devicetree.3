Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740318;
	b=HqWFfBtT/hOg602WvtmVOnUEiGv8U198+75Ub497Gg0oTx0ed5XuK3B1hqtDOEz8/a9k
	 q+FXw556DNDn3jEk0G6DrjOTl3JiyxJFSXFDpN/s3xU3L+YTgLT73XZ3qCzOaR8h34zEe
	 DfEkpuLvLLR4scjOvqaJ7tq0+8++E25ZWKEWMBDWG9R0S9GHrNX0hdN3AkItTe50rEKoR
	 ajtTtp0lJbQL6uoVhbIITc5+/KPURE2PdiUzZd/nbBCh5NyN+Q2EqXIoTHrbyjsKAm3CF
	 M7HAhpmvVMix+eDOIXRmb3ZnM5/A43jvJsXd4Dkke86+tEg7XwV7c2Cqx94C2kgeUeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
	b=QfkgGIDqn3Q4JxmjTT/5HoFXSNvuT4PPUdxhqccrCGwPmlsjB6nkfDfkhS7ioA3jFoKl
	 qrGUqPbpLv0R9KjYXd+TLMvf8hGyxu0m7SWL+JexxkCbopB7CFmQWcaCgndOpg3/gFgDa
	 dozkwnOGpHfI9ckzg3J/oQMxeUGOV7nv3AzlnFhbNGlhvFYVIjbI8gN3F93K5OIgjfp5V
	 Vdp/Wa1QA7Qu83wFGMskHG4wwtaSmrdDOaKIW+Tx7ARn0uBeTOTo0pa2lW5oTwzcHdq73
	 kQKCM6CTZZGbif9GE0wtSr6YOiCwh2Tvg8jSKup1H+df/qLIK4s3X/ktpSfcpdfxMeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuB8c0Iw;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3970606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3970606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuB8c0Iw
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so3057745a91.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740317; x=1797345117; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=cuB8c0Iwzjeh2gY3S+vOKWUResMf272w2OR4M3p4PqYXyn8sLUZxFWAn87gr32P+in
         sCelNwFMXxlemyldYyTDBDiLV1UI5JFbo6QvkuOOn40RJ8uSkwpRJbF1iK/hW3Et9u7p
         cUfLAIR+6SqOU2Kjo4o+/tzJQLmhpXaFI8W350EOVH2HnZ4+lVp3u0OIaUSbzTFjZq6I
         /2LaGLYc1YB0tMtYNAE26GOWAkdNmuvc/0Z95JssRq4J8BlnGyZ1zpp53ye+16lGaxKL
         ea5BApYmBrmVObgwBZaK13xxn37035UKu6BTXXC7t5Nq+hKEXxVHtDFveITjWwnf6Tas
         Bn9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740317; x=1797345117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=rdChbd2pYAs9ixMTeGBDwAHUsyUVSOfMDhzCCzqMx0SCjv0g0LxMuQX6ByRTzxnUsA
         Z7u0EgV4Zi7MrBDJ2drRh3QTsbRGizSahRWUQdZ/fk2cOlMqthNTi8aQhcj3M57kqqRB
         yVTlbkLUyPksFfmdMYj9COdr8MlxyuvbsxaK6UyY11xvLLpbSMWkG5NdIj8yM3Xp+oGt
         6GnkZp9QtugAF3h8jTW07t30Uzch5q8quUeyMe8i3VyZfqiv+cYaInTwOw+KBaBG1uSz
         YZnr9GIGQJlpaVwUIjdfgQBgkLFl0QZkGBQMCCtDJYH3JfbMzxJ3rbAlpJzJoqk243sD
         7/eQ==
X-Forwarded-Encrypted: i=1; AL+hErHUuDPfDrD8QN+HBeLlZHz26rmXQkIeKDTKOpkTBGkyZff65sv37MId2hXuWFv1stJmb1r3lfNL/Rh8@vger.kernel.org
X-Gm-Message-State: AB4q+uFYRhqTuTZpsl7/q6M1Rni4G9GyxTz1we/ikCKGzTbp3f/vEX7/
	D+Ek+t3oPdI50kvVdW+luCHhtJU8CGodM7qFe6XByEjlIDS+yjcbSkSC
X-Gm-Gg: AZFdTZf0hGDBdRjO/CutcfxdjnF0Blroh/4EthhrQQn4UJzqaHaTU64O6kPLHRO8nPn
	DLUNdlP9W3IvaUAb0rdDU+4nXpZRYK4z5FAY6j+0A1iRTevf35HXhvmyZkvVrJdz4nQ4boq7rc8
	Q/9oxGDxDI6Y7TKRRG2lGH+bNVCu6gaZFWGAepSWfnJsLB0nqVIn1v0vanHBwVEXhAr6WwIveLM
	yCfjsYXw07+GurDtinn1nbAklyxU55Mc0Mhm+XerHq/oqXFRgKvloyjZXlPacJU76G0bsPjENeS
	DMHz+8kYQKY+OK9a04d9K8MaZ3N9bhoZT6ielaH3OJ76V4JcnVJn9gqZ1PodoWZ+s9KO6jzxNWP
	cGfZdG03N3Ux7B3KC1kELPMbQzl1lK/1GBx8KIeSPnerlms7gzmJtJAie/zgz/vg+vtK0p51xiZ
	+bB2zT+cAU3P6NmkvCcSdkv/1sOQtfciebxHy0CEALeP8S4zUzQY29Rgda/GVp70vfVhfNqC8WJ
	d4CL3Ryj0I+TUIxLR4pthZkZ24TeGxJ6LvP+dr4kQSTVNJgrxPafaihTsLEj77pp18FM7teCx9J
	EPtPblohfov0FiEG4fsnTki2FT2ElnlczVJZmrHi9Ri4N29hWpsgxfGfCUTpzOYv/OPus0OEqVg
	RfQZJruDO6ADLKminte2oPfpH+viQpV9H
X-Received: by 2002:a17:90b:580c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b5e067ebe3mr11079334a91.36.1796740316812;
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-64-96.dynamic-ip.hinet.net. [1.164.64.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm4752667a91.11.2026.12.08.06.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Date: Tue, 8 Dec 2026 22:31:49 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Stefan Wahren <wahrenst@gmx.net>, 
	Saenz Julienne <nsaenz@kernel.org>, Andrea della Porta <andrea.porta@suse.com>, 
	Phil Elwell <phil@raspberrypi.com>, Jonathan Bell <jonathan@raspberrypi.com>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>
Subject: Re: [PATCH 0/4] Add Raspberry Pi's RP1 ADC
Message-ID: <20261208222326.Gc84b@cchengyang.duckdns.org>
References: <20250925000416.2408457-1-svarbanov@suse.de>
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
In-Reply-To: <20250925000416.2408457-1-svarbanov@suse.de>

Hi Stanimir,

On Thu, Sep 25, 2025 at 03:04:12AM +0300, Stanimir Varbanov wrote:
> Hello,
> 
> The following patch-set is adding support for RP1 ADC driver,
> and enable it for RPi5.
> 
> Comments are welcome!
> 
> regards,
> ~Stan

Are you still working on a v2 of this series? If not, would you mind
if I picked it up? I happen to have a RPi 5, and have a v2 that
addresses Guenter's and Conor's comments on v1 and rebases these them,
and I would keep you as the author of the patches.

The v2 also adds a MAINTAINERS entry for the driver and the binding,
with both of us as maintainers. Is that OK with you? If you would
rather not be listed, that's fine too, thanks.

Cheers,
Cheng-Yang
   
> 
> Stanimir Varbanov (4):
>   dt-bindings: Add Raspberry Pi's RP1 ADC
>   hwmon: adc: rp1: Add Raspberry Pi's RP1 ADC driver
>   arm64: dts: rp1: Add Raspberry Pi's RP1 ADC DT node
>   arm64: dts: broadcom: Enable RP1 ADC for RPi5
> 
>  .../bindings/hwmon/raspberrypi,rp1-adc.yaml   |  46 +++
>  .../dts/broadcom/bcm2712-rpi-5-b-ovl-rp1.dts  |   8 +
>  .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     |   5 +
>  arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   7 +
>  drivers/hwmon/Kconfig                         |  10 +
>  drivers/hwmon/Makefile                        |   1 +
>  drivers/hwmon/rp1-adc.c                       | 301 ++++++++++++++++++
>  7 files changed, 378 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
>  create mode 100644 drivers/hwmon/rp1-adc.c
> 
> -- 
> 2.47.0
> 

