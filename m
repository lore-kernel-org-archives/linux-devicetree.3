Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667456;
	b=Itzs21nUJxRUViZko3OnnnoPdGi6m8mfdRtsOkn6GGZJDZxTsHhbSgGw9cC0iFyEhLwX
	 Cj50e+e0KkjFGHb4C4LqAJgwazwhC2KipFvoulG0qbV6pxPoMCFzudHt26ixFgL3FSU3f
	 fkbw970hpSJO8z1onvUArEf1hXEqYfZoZnKXZtNIXHXD1/hoK10gCEnPRg22mK16hHnfM
	 l51SBL+8Z0cbMMr7E57kcqjlzdRyVagaRYKSR5q6MFY6tl1PSuKK0nnurQBqr4DNSLbbi
	 Am5xvp5M3wOdIwke3ogvb+DbpPC2aLP3USEeWIKTvkz5queUSUJ5R9/UuC51RKO9Wfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667456;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
	b=LoyCEfAkSqvzhL7pNkOzDWjteK/QmRimdfW44/w7satGyHzkPzDWeBPoGBMUn1/W808q
	 Ihetptha6yYPRolr7BQtEVNschcxv6FjVNmOskg+c8xWR0NQWp8pvg8qptY16RxUXiS0J
	 l+4Tfl/EcxpzJm7fWCsXqldfHzAURQlOa1pc6I7miArtcTNT/R81M34emvZWv0VIXnubW
	 0x2J3tyoUozcWr/ixkMLDa/6M4urlGO8XdYghnl/8Q/1fVtc3cTXFM2kcDw6cz9G+nJQG
	 gsY8/369ck894HuOqO1VXETmt3rweIlUzXhcqmUmApCS9AIoEz4K9rAC78w5akQJpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="U9iG5/D7";
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F6A606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U9iG5/D7
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38692f62b22so7531360eec.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:17:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667455; x=1797272255;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
        b=o9hz+BoXBkawvOwKt5yB1GBus238f1z+mZCJ0a9BPv0mAzvlMxxkzeJ/o0bQIMNDwA
         f+YztlflhnrcVe/4u6xLNEKCCq64Y/eBNnbAd62erRCtyIgNow+ZviivEBu6SmrnewXN
         PtgZR5gYF9jsIRNAl9hSrCRhuGMQQqNstZ42P3oW8m7m51gMFgjxswqhaLedeW2J72QK
         rZYTLNQzlrUpizR3zNh47HBXCldCiFn6IlWGNzysnkHtC/1/Q0dIdr7ZThKZojog6uYW
         fz7vyVWJql0uXidUni9upUiCJSjkFfpvVjmbov70r2XxZytolCsnacymQn7EATNIjKyV
         OCjw==
X-Forwarded-Encrypted: i=1; AL+hErGB9yOl9NnKqKYJXsDKJgD5w7nFR/mVgv2vanTU3rsOK+n2aOPRV/wfmDYZfRmCirjisYTy06FdxGWy@vger.kernel.org
X-Gm-Message-State: AB4q+uGzdTMH5u+f8Jn2MSAxgr3T2EdN9KCnbqRY6nMOegZ+SSH43b6i
	WWgO8W0SlzD66yUwje9BlG0NlUUoxu1VyybPzGHDMQ4nZw/vNkIFSy0upMc7MwBem061RbOLp+K
	QgasqX2IemO9ofq6U+bUU8+zy+TWzqeMyJdjCaKFKcV97rb3/P5n3zZwpU1sjXd29ZU1yFL0Gc9
	USxRhabwVzgxZFvLn0dBv9nuyo3bJqhfgmhZ8+1bb43OmAWxw1C7zATppwFZQENI7nrXOSSLrCU
	NnCNDLTJKJlaHoa0SWVxw==
X-Gm-Gg: AZFdTZcdtf9JMC8eMc+x4i9NY+1WSvSgfbpSghbVqpTfudQgSvrWXt3r06DkoTzLoJx
	xPnWrllNcme0+dBkBWspf1F2ABFJvaiq2CAtd1rJXnXWVHTgOL618eXv0bqRZByJRbvjgimYLeA
	TXaNMFdNg1bmVeev5rxovmScS+/YD8p0PzBBumQM5F3b4RYLCoG0DpRDP1gcFLSw0RCsA0IvA/d
	rbnml+iqkt+R08V973F2lm7FYoMwYmXW+tHoIm7KVMyrL1gnzi8vMyffH/Ls+HoqAieESwab6A1
	WPiI55Otl2z7hsknxh+1BXzUS4kVcoId2gDU0d7Hc5hmzzWLVvcgSj6vaqHvViJpu74ak17Hu4U
	HiiYhrzfST4Pw8jlOkeqmvF8PeZNvyyk/SkYDO201Y+04jFFBCx+4bGma2agF8gFjEpoluYHtEJ
	AwwQE5/z/mjkoaD5Yr/DIWXoEVB4IPgQSTu8/vueYF
X-Received: by 2002:a05:7301:9e48:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-387521d242dmr16341443eec.26.1796667454602;
        Mon, 07 Dec 2026 10:17:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875220a322sm1734002eec.26.2026.12.07.10.17.34
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso1058410b3a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667453; x=1797272253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
        b=U9iG5/D7nIsnN9IiG64xBHtUp+4+GPpT+Tw/pS0pKJXMpqGjgDWE4ZkC+VIOoBU/Na
         w4U6UFJ1zXQyFiR2bzuQUAQrEPsupukiSB2TBV4ywViHvaMHxc777N/ft/echeOIJIYz
         KkM4SEdlhrIObvx0HR04x/UqbGI3rLARPt3ps=
X-Forwarded-Encrypted: i=1; AL+hErFRO29Zd/6BC+ZzMI0wkKXNyF1zauyl0wPmItx39IfOVHA+rV+ArxyGJG55ANfG2mKOoNQcDvoH2N1U@vger.kernel.org
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr9464463a91.27.1796667452618;
        Mon, 07 Dec 2026 10:17:32 -0800 (PST)
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr9464435a91.27.1796667452156;
        Mon, 07 Dec 2026 10:17:32 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd12359sm144672a91.4.2026.12.07.10.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:31 -0800 (PST)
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
Subject: Re: [PATCH 4/4] ARM: dts: broadcom: bcm2711: Add DMA to sdhost
Date: Mon,  7 Dec 2026 10:17:29 -0800
Message-ID: <20261207181729.768983-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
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

On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave sdhost no channel, so a
> BCM2711 board that enables sdhost runs it in PIO mode:
> 
>   sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. Falling back to PIO
> 
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ number.
> 
> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
> transfers are untested.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
