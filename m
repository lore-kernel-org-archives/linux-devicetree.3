Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222544;
	b=wjWhLJ9x/iHNC6h2zkP9JQdXLkienhx99RAnebgyxNtV0bbAZzMiXp4yCIYyAzHS/iDz
	 ynYMWzD9H9AUN//cwwUnJmMm8mUlDMUDvIdTNawXYWYp1SWTb7hsEjF6hu7ppghORLIAK
	 2EO279R0vrS/+wuS1ddiC28oCPoIS5SRy5sCkX/TwpZZB15H7CmoY2Vy3cnzjPjksd/2p
	 Xc2of1JzMbm3eV+5PIfMZewVDjYU2clauDiEyaAcn8m5SCCS59UIqu/0GknEjFh1rISem
	 c9aZbMuPYxTfSO0ljejeRKURMzKaAqjCh084iBsL8+2/kXrx8lQWCNpJ4VWd2bMIQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
	b=LvQki6AlOYSm88TwY8vuExjcZBgi9iBlF0x3FGl5indYLc7OYxC5f1Dx1MuKMIznwSWY
	 nfYGtnbgk7wAucE8Q3Oi2WmOeq4N7m0wkXM8+rSj8Rsa+V9hK6RSDkC8tIKIo1dj6dJG/
	 4SESA3M6M63tflCXl8zUTltIkioSG+hORtQVFgiIR4+IyMJ/IKUOF1SnCTtsKmg5azlDu
	 sr78qvsWXZSvnextVXtrxbR1PgboBwLFxOmbClK3Gu1tOWv53wHZeyBNETvBApT/wM5SO
	 GLcSYcFHGees3F9uZVZaRVu16KyUaiZKbxVTx/2DWqBBPU+gc12pxNwc1/dvql8RmGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih7xOZRm;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65830606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65830606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih7xOZRm
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-cd697a57d7eso3807452a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222544; x=1796827344; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=Ih7xOZRmCUC6eus0cv4/sObILq6uc/DqnaDsM6hlR0HrOwHlMN8kYzlBKTcoeq0fPg
         WnPaWjDEFhhspLOxFfwk61Sl5fmMoNFzLdDFiKsmelJXPPahhCVHGuHXr+pT1rjVx9fj
         E7dCB+d8PtSrXxd3JsxIIJL1o5Z5a7CKiTYuBQ8R+WvWYy/ARI5TLjW50y6YgxuTWwhZ
         4Csrj1SWLkUAaFrVdGxhCCZmDBzlFri/2T3NbAt72J5E/VEWI+RXfUzIcuYXVLEXPv2A
         tJSqtoNDY+DqydY/qtZ7WmEIty+X7l4b/hkqGpw9Ttzwumql8SxE/4uTouJSYbBSdOnQ
         rqrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222544; x=1796827344;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=bAskaNQkmDu5m63TgEDkRNm527qqSTMuayJa7SCr9GPQoombXNajef2F1TYnFRfYdf
         JTCr4EKLG8fK1aVA4e3WZFX2SY/v0IbAXu+bujTCCSMRsarp6zMsVl9/V5KZLWK5qgyk
         2p/CryT97XR8YshhEz9SNAB5QuQbBvLUhEjAlO3s00yJFrUYqlJavXwTCHHUSe3vsI7K
         JNfCq1ag8mpRRPzOAqnMpePQWuFDF6K0O9wsyYpSISshxl35jULU7L99UgXbrt0YpBon
         bW0VAj65rVjuDnhadWxVQ7ZdjLsTyMWiD0mboRnjm2Z1N/s1QK2SbCQBHvchyA1kjlNt
         zs+Q==
X-Forwarded-Encrypted: i=1; AL+hErGfwKwlh+dBwy1VVKY4F39EIpLlKFYAi9sU7MGZIsT7lCnbZnxsDZM0EqhLUZsZkG6QUM7z5f46L6yI@vger.kernel.org
X-Gm-Message-State: APuU4Z8/65QQx2nEiLLs2lYB1K4PYAKpjg+0TfbOqkakWu3Al1XHBlua
	Q9jXTUwt8VoL45nb+Fr9TIl3wrBuOlvdfyea+iTZhsUVjUS77bQk4t8j
X-Gm-Gg: AZFdTZeodeHjOJJJQ0n/I6Je7VtoZ91HJQ52yXDyTsjGiE3jV0/5aJ9ti+3zh1ha3yJ
	4WBhur26PDwzqfRga9fuLk/FaHzFIJWLFaGgTa3NlCJN+vvOhy1PwxN8yQDEc6FwAzxR0TJia0o
	0ItOmN0rPnDjd6beezZ1ZYhF6biuVk14+Zasyuo3noVLTU+HqNMNX5uHdknpr86o5zgbnjazVns
	l9we0O/5ldXwn/jf51o9xdkgSPpEnIBI5b8iSOmNUncpLcHL1rDQuuTD5KpU9xE3X3QiKvw+vwn
	/eA8e12UinA9PLdy+ex6icNSY08LaNB0Bp/ZNZ8hi6KUi6PNxIDSnIR2pF6VUrnNwqojPgF7rdx
	ghRv4oX5SBw3nHfTwM02mGSfp7QqR/pwUEAPV2zMBol1ML0ZPdSDO3W4d4IjLp4HUFb8IQWkp2/
	hP+/eFSqbbyGIoaWz/4Zh7FmVl82j7RDx/TirMRZC4nMc9iZEg/wJx3WD8athLoF4tyQO1n58ZH
	s+W2UesG6MQYuxGVBbrIgc9RVtFHH0iSuvs3ZfmzGyoGEEQ2XDm83wUzUOoC3V20mWfj+0rGZAX
	WwSg37Okv3ZV9XiMIp7GupVzjNgtMItIFdYMXUQfW986U5FY2p9iJ2A/
X-Received: by 2002:a05:6a00:288c:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8c87c6712dcmr38317569b3a.28.1796222543628;
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm22699638b3a.4.2026.12.02.06.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Date: Wed, 02 Dec 2026 22:42:18 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
Message-ID: <954d28a9-094c-48a0-b97e-fff1777b6600@gmail.com>
In-Reply-To: <sashiko-outbox-239606@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
 <sashiko-outbox-239606@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:48:20 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	regmap_write_bits(rm, DPTX_ANA_TX_CTRL7, DPTX_ANA_BG_EN_RCAL,
> > +			  FIELD_PREP(DPTX_ANA_BG_EN_RCAL, 0));

[...]
> [Severity: Medium]
> Should k3_inno_dp_phy_init() (or k3_inno_dp_phy_calibrate()) re-enable
> DPTX_ANA_BG_EN_RCAL in DPTX_ANA_TX_CTRL7?  k3_inno_dp_phy_exit() clears
> it, and neither k3_inno_dp_phy_init() nor k3_inno_dp_phy_calibrate() sets
> it back, leaving the resistor-calibration reference disabled if the PHY is
> re-initialized after phy_exit().

So double checked the code, the write in k3_inno_dp_phy_exit() is not
needed, will drop it in v5.

Cody
