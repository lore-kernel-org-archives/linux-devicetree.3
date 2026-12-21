Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856714;
	b=gf2KBGAbJJ7riCcFq4tQ59tyHWAMXxND4u2qvDRZK9NuQxw6O9OTOiSqj42AQea/4ebK
	 dDUQ8mzc1wKMN3TiRwc/bTS6rdeW1oUxnQDcJEguNWoY12M8IEDJuVw0yOGxoKUgwrEOh
	 BCOatTIA2CVdjsP1pxzzOzzmW6i0Cmf+9HPxET5nWtYje9hwrrn1qHUGTSRnvNPjCqxzH
	 0zsc+Ew9dg6HBDJjQ07itoKAPuLAN9Ny7Fbh4KWgBAHCfokZss0+cJEr+y+wECDmma+2K
	 NApJv3b66LZEoCGPMkMIa6VHJnRLVXXoUYASiFLjCRK0c0aPlCcNtGO2/yM8Pw77DfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
	b=QUWrSNR9Q7hcU4OCiJtrDSpdcGqQwkw2B6ZrzjAaxz2F+NeXb8+z5K1GLiVVn3QMLruc
	 WFSmzuYTYqNUjAmSWmUsO8SSGOKtvTKEWPpzVbz83ikNdZh4NeFo0/1pCsxKU+atYwqAy
	 zxbyjpLL7Qf4tPvZA29RjgyK9SFiw8UeI8iEZ/Ql2wdu1Xysdz4kb4uUDeT2SQlDRyMZt
	 Z2bFKsrXV0H+O6ZiMLKOxt8eqkDcDAqrrboDqOxAqgWY0LhAzrPQdGnEZoMp4yJ+fQ06e
	 es+hrytr6celDawBq024YN6EiGltwxV0sepOsvAWtEsM8CGDgYa8+76a9t9DaGcBq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/4OfCXc";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E38606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E38606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/4OfCXc
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1618400b3a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856714; x=1798461514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
        b=v/4OfCXcmw1C2le6AbgtZHXIlySE5cEag43QxZO09Y2MQiy7z7SKWAPwz4wmu6WidG
         XXNpX/CwyXNjhBY2SojuuzwJ/RrEiQgv+dojwkYhdS6kvWHkITsWXbZUjYBvKI26huyt
         resgom8cXQnkgRqo4Ybn7rMlyksqjeQ5WeCmzI8lHsf0BUHXhJxn23qiZPyYzLB2L4bZ
         LKXnCfu8LL4+x+u0HP7RJPv0ChKfDboVbr6HS1teX/itM279QjKi78n/yneaXN7Hq7jc
         Rc27ffHmhgEeUthY783wecPUJEjgy0JXuz/4QjxLls7iYrWpUPjxqzXLQ9XyvfFqMpp7
         uf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856714; x=1798461514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
        b=Uvk+VZvZNcsi/sFREet43uC61kUoVRpx8dE2HbxCWXi+RLzgzUW8wumcevqbOZ15Sx
         lJChVJppnMNavBQtoIgIvShmuuGOcLd8EfsZcvqD0a4R2ZduD1fGsjbMGTxJJ4l0FeMc
         DRre2hurVi+cmGJXJKB6HfRMpByuOHeDxOMl0iC4lmJt0vY1O1t+cSB118TgZEzzPYyd
         cIzaKdQr7bYVmZ2iQ2pC+5zT6GV0wnJEw8p/t8byzVqwxVS2c97FJ8FSutOzU4eOwHEl
         uo7iPoBfUCykd59wAjNJF9Xj8QNtWsWJYDoJJjQOGjTTskBcoO7H+iL9gJtz7fxV5cW0
         Xp3Q==
X-Forwarded-Encrypted: i=1; AL+hErE5DfZ1gIM2kl5ppoUHfQs/+2XqXQS/UA3BBIxxuYCHbVnjRdixPMea9BxTr8GDWcclSUREm9Z3uTTb@vger.kernel.org
X-Gm-Message-State: AB4q+uFB6wNY6ZyFzuHW5bTYHbFOsxL+IJ0B1pSxjMojT8iL4uq/24H7
	kvftIhn7DjFfPOjP6EWWiC3B+nhvZ4tz46Ziuz82oZYeMI6JnLYuusl6
X-Gm-Gg: AZFdTZdXMfhUtmg9FeqIEqD+RlaciofjkPIGrPwB/Zzr0XQKsoIjWnJ9prasatGzJAl
	YRBuefqXxSiVTTHmwW9qk2+Pea43gZ+4vsSVnmAiJKotZb+rA+XMLlblJU9GOxtGai7OikGymUw
	icQiH2EZA89+YGvyv1KANtLqnZVMqPT8kIHkFmLY9AqTouA61+hB6VBZjl7OqhqA4ijMpSaNKK8
	RX/hsNs+sTZ2VI4igNyxqgBpXZ8qSN1umKIfAgyOqyYn9ZY2ysE/fcQdXmCJ8UIxLJ3Zc5noy1X
	sPwMTHq7oa9Z/hiDqpVyuVxUr2m2Q6nix1jVpWlXVZaywDvm8soaVkm1NPQ/HJTcAAtEHPAlc5S
	bachusllcJX67fxY+h7E1NWBucirN6VSQK08t5DPukT01XPWtwUw1Ufw1ALpyolWRcPJIH91Dae
	IJlE4jwbm/433pF6x52YnRiqR3gkMz55Hi1wXceBkq9YlNcLrAr1AjZiA+/4j2OzeGrbAizCmFy
	rccKpQ0pu9j4IFOGYWt8UnYeMlfePEKKBklfbRF6nvew2170LOaAz84ca5iw29hChvUoVu0CCot
	FA0Hl9IQkQubRi2ZoWZms68XCWc5CW8YDc+9jPeRpBoakB/KuMK9vMZ5EQkyQH7LEuL+3A9kxQh
	uB2n7VBA=
X-Received: by 2002:a17:90b:53cb:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3b9b69312famr4804199a91.32.1797856713370;
        Mon, 21 Dec 2026 04:38:33 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:58e4:e0cb:40b2:55a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm3744392a91.0.2026.12.21.04.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:38:32 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com,
	wenjia.zhang@oss.qualcomm.com
Cc: andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neeraj.soni@oss.qualcomm.com,
	robh@kernel.org,
	sophon@radxa.com
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Mon, 21 Dec 2026 21:38:19 +0900
Message-ID: <20261221123819.304339-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
References: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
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

On 18-12-2026 12:22, Kuldeep Singh wrote:
> I don't think I have a setup with spi-nor booting combination and having
> sdhc_1 also enabled. Will it be possible to repro the issue so that we
> can fix in firmware also if needed?

The issue is reproducible every time; it also occurs on 7.4-rc7 with the
same test build as before (your v13 1/6-4/6, sdhc_ice enabled,
BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y).

Setup: booting from SPI NOR, OS on a microSD card, sdhc_1 enabled in
the DT, no eMMC module installed.

> Also, can you please share TZ.XF version for your TZ bins?
> strings tz.mbn | grep TZ.XF

TZ version: TZ.XF.5.11-00751-2.

> If yours device is non-secure, then we can have engineering tz.mbn also
> for more details.

The XBL log shows "Secure Boot: Off" and
"OEM ID @ 0x00786138 = 0x00000000", so I think I can test an
engineering tz.mbn if you can share one.

The Radxa UEFI has an "ICE" setting (default: Disabled).
Enabling it does not change anything here: the test build still resets,
and with the LibreELEC DTB the crypto nodes in /proc/device-tree stay
disabled.

Note: these TZ SMC failures appear on every boot in this log:
  tz_armv8_smc_call failed, TzStatus = 0xFFFFFFFE,  SmcId = 0x32000403
  Scm command failed to get RPMB provisioning State, Status: 0x00000007
  tz_armv8_smc_call failed, TzStatus = 0xFFFFFFFE,  SmcId = 0x32000109
  ActivateTzEmbeddedSecureImage Failed
(the last two lines appear twice)

Full serial log (UEFI ICE setting Enabled):
https://gist.github.com/ShigeakiAsai/95579791d0c88bfefe7cca9756ef4987

> For fetching TZ logs on device, I recently posted RFC series[1] which is
> not complete but I am going to post v2 very soon(by today or coming
> monday) and that can be used to dump the logs.

I will test the RFC v2 once it is posted and provide the TZ logs.

The problem was investigated with the help of Claude (AI).

Thanks
Shigeaki
