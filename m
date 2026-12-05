Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442935;
	b=lyQtiLzMD1h+WHfBdlfeb2K1tnDryqiU7yUzbHtY/vB9D2E+xqwcMD2yF7Mnvwfp8J2e
	 a8nYKPWAeNIG1JdZ67TTbfv2DRGFmfcJCNnmnKXWJiLc4vB9woRVD7nrY3P5fpGrbWvs4
	 jGDEaHFwAKZNCTUYgHIuBVUoC3lCRJISoCvVkU2LtTnUtmRy/MbJRAvplVNck/+6+JgPp
	 fFWFxShwduF0MUq+dBxnDliWr5RGiJk6d0s7iFu9UIhm9jWRgRO8cjQwFJcsbq0b6AhtD
	 2Iu2NjgJPUAunBBB+BSKw0vrWTNFATH44MSsQd1j2eQbyoGR1Hq1jekFDgwAMPjtoWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442935;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
	b=qRZKiXcM1OTlrHKscWRBhh2ODaGxauXODQ03KCcBoCqlrukYrlMGIfXo6K+rGNKpMA7o
	 T4Epcwf/0a5zyxG4vkbJ+DaZCt6DLCkCh7jQDmHeJKBiikUAg+2StfLDB245UkFHvacuB
	 X1fbaYi+tXT+oBLEDop8x7oKVf0PU54STGA4jEKkAJNem9+WrbCLp66dfxAoAFYoN9GkM
	 XSbN72zPxEe/iBKB9TlDD9ypYFCdknRGeFowz8kyaNCo85uae2tgeBu/AOpXDqh9ngfTu
	 llC7ttcL6hr6IhX0PnXA3O51v4AZpTEc/fnqK/GiERjyEFCeKIKwTBHLBHPdjA3msug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WiU9+7NT;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9443E606A680
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 03:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9443E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WiU9+7NT
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8dfd7870927so52829b3a.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 19:55:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442934; x=1797047734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
        b=DgzlhJyPlv29TLBggdO+FuGfMO5l6srn9uAeo7Vvg4KOLCDUFeczJoflHhtfYM9Oke
         z8+iVdWHIHYatdoYACFDXq/nsHkVkied9v5nyhVNymuwsGkMi1vKBPDfIhCfeaZapMgW
         gInplHTUisPJyyD8sKLvBWuSyVI8qtlrYX62H6wGUkMefL9tpDos3Nh8FPRPPpNNlkK1
         hZYovmzieXaxWgQqC5ygP6ct67KO8zy0TjjgH0U2PVjIMy6S1Hf8FIN0ApiFyW/7vys0
         k4KXQLj8jzfJVerdILaBNxjIttD49KHfQhVz7sT2CfxkClRim1mKYXOdNwmGsktcd7R+
         cxbw==
X-Forwarded-Encrypted: i=1; AL+hErGtklQULZhugVE+AlwDJUA4Wgb6izrSYUbT0KAYM/SzYyvmlwr+u6ADYW94JQ2KxJ77HZBIIMiD0lXW@vger.kernel.org
X-Gm-Message-State: AB4q+uFJFJqBp6cOAoUVoqZ0iG1H3dPMQrqN+Z1aOjea4CvBWKJMT63E
	y0/en22CSuqUC77tH/+OahjsCpVDyqK5kFLVe6K4p42PnulFXqS9E3v2gkkZE90iYMOODQoWKAs
	72SrSDLyoepoYoOMTQLIMC3Ou5wt0vxLBmGobaXtOokxGZgcH3MTYVTvjuVvQdtynLZXKcK9GRP
	U12yJyPnKUnvfsu3DQVY1XzuP8uExvBQDt+IZj192Zmh9pFnHJs2xPCk/J3l3RYtfLBIvPRDcZF
	fq6B2Ws2Pq4v8GzlLx4zQ==
X-Gm-Gg: AZFdTZfE2eT7zSBy/ysNJjPQ78z2eVbxg6NULIIa095wcknwKwPA9luA+z1Ye70w7Fj
	xQ50+jKw9l92/HrQPrOXwy/ZzhnBBGACg+fD0/uzBWUMHI/wZWKhd1ERjfjw+ZvGPfKv2QaWxya
	GDeBOTKrTj87uJZ5/47tzvGslD3gIWpufk42Nb64DRxeongPwq1t1yaq+DDIlvzI37rDzg9SIKP
	KISq5OcH6NrByooHab6PjF9bt5DM9762xK/F5yissEOXwHTP/DtBxkkX909LElq9pPK6tD+JexE
	fjuZoHVkEGIcWlI6m6s1AenSSQxlBaQyQgEUMXzcqI0THnwESz5A9opQ/88Lf4gmGHwAWn6cvBt
	eXt3jUuOF+wejGl1jgb++QAdzkA1mYwMi73tdDY5WmUADf2vAePcCxENleha45gLoibgoch7hSq
	xe8PvP7YPU9rjYGYRTOP+hwGZsum4mKruS9zxhLwSp
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1aec:3a43 with SMTP id 98e67ed59e1d1-3b5e06628e7mr3362729a91.25.1796442933657;
        Fri, 04 Dec 2026 19:55:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc36822sm2779939a91.6.2026.12.04.19.55.33
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:55:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso125258585a.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 19:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796442932; x=1797047732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
        b=WiU9+7NTmi6IlJGZ5FTyIxMRyOleAihxNyqj5t49E6I6OjytRkWPpDb2LV7m6vNS68
         xo9xc9+qAimBoIyca//aAVhQmCm9Y0V7Na0tr5k1MM5IFsJ1v58gapMEIcWUbnZXHpXl
         8pZdyd/3tk50dJ2EfGZtIrSdOkPkBzdcmtt2Q=
X-Forwarded-Encrypted: i=1; AL+hErFYUOYyDDwuVe+EtcbhDRAAsI4xMarKS5+GUMVEgeJxhw20rNZEAPKNoCQejRz2lbdrsz84pOZIplB7@vger.kernel.org
X-Received: by 2002:a05:620a:2a02:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94a82f250d5mr659593485a.71.1796442932265;
        Fri, 04 Dec 2026 19:55:32 -0800 (PST)
X-Received: by 2002:a05:620a:2a02:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94a82f250d5mr659591085a.71.1796442931890;
        Fri, 04 Dec 2026 19:55:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cbb6sm394593885a.7.2026.12.04.19.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:55:31 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1
Date: Fri,  4 Dec 2026 19:55:29 -0800
Message-ID: <20261205035529.415407-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202100006.157858-3-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com> <20261202100006.157858-3-kudzo51@gmail.com>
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

On Wed,  2 Dec 2026 11:00:06 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> The TP-Link Archer AX6000 v1 is a router based on the BCM4908, with 1 GiB
> of RAM and 128 MiB of NAND. Describe its buttons, its USB ports, the four
> LAN sockets on the SoC's switch, and the bootloader and firmware
> partitions of its NAND.
> 
> The case numbers these LAN sockets in the opposite order to the switch
> ports: socket 1 is port 3.
> 
> Port 7 of the switch is left out: the crossbar can connect it to the
> SerDes, which leads to the 2.5G WAN PHY, or to the RGMII pins of the
> BCM53134S, and bcm_sf2 cannot route the SerDes yet.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
