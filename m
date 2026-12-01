Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=RTLBAIwj1otyOVzhrjIa7w75WM7oCRd4ykhf4yxI4tWqkDejDftI2WLj3nSOy3EiHhrD
	 fsvuTItT6sWYmG4G6dfbx91ug+TQ/f7JCMA9nQsV94MI22MvY8qWhHIsIJrPW/iy7ZEqD
	 Bqgq/bVn6zIbs30d3gCouJ/i6GjJymEzK7j1JNjnSIY877vtgr+LyZVRMquoiSg7b6+OU
	 szZhN84fM0/w7T2EwYuVMZqCbT9z+IebliEz6Js+LYSmaz6M2Zb9/6l5jVpO3xQsjDnsU
	 ZKYFpsqyv2ZbzBo3raZpudWEQ9/Ssan2dfSFByePx+qw1no7XfNbSXbARqnUkWkXvIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
	b=Jai75u0oH+1mfjpgW1mO0nVUY7ROcgJuslZu0IW9LxDijsznDimwqH7sm8pSICBEui2F
	 D5vxr71Ro8az7hbeQEEcEYrBBl63QcuSw9y4lDf8ylLOd7P6LgQhFgizAnocp83OTHts/
	 wOQTGd4KxSNZ0wVONHQas+h4+joi9PqSEa0Cg8TOncyhqoUlYO9D1qG3DxjwSNCOFm9SV
	 NLM4kwIXbs5MlwLv45Hnw/bXoeKcN2+TdMvPSJnRvkoZLG3w/DnPCtEyzWlfuM4PoGrTc
	 aaiwr7GBs7KwLtwNHXF0ZpkjaoukefuLlKVAzbshKXh/EsTfN1hx0hWeELaSTCaAKOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823F0606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823F0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so93087595e9.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114379; x=1796719179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=hOr181q44NTknAfZGb/jOxQxIqj4tmvE8j2P+bRlrGMs13tRA0/5Ge65q+7hmsGwAf
         CQhxHBxyEc3SL1hMKXEL5wAwj2lfMs/CXrDrwf1sQgYaeg0Vuz4wNTAiK3DYhlWFtBCa
         EPUUYPnN9C28Rk51rChhqvGKlhId5pF71hZSXf59Nwe8B5lIJGBd5ZJae1deDWxWOoAV
         EyxXPQxT7nSBFuvPUrH4gXYvZTUtSRhmogE/iX+0I6fydc5XXKRnpyPYwL9o3LaIBDMc
         SSn19//WUD7ZJPfOHdDJX7bG1FgjBigHUtrgB/d8Agm5tJrn4w1ymhm2XKYaKzPt4kLO
         NoeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114379; x=1796719179;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=PiQWlFuhId2W82a+Tqaov/w0dFKIjxPuV4bEHRrAStaBO547mN1kCITpj86aqqG9iR
         DeZbYCSYovzpBhR9rkruGEPRM5Bz+yg8njCof/XSmh0u70T50mB0Xk3O4AdPp/UpOeNz
         OxIo/1XMDzMAnx9xzkptDVzTMtI4iXNvsm4eVJArGV87l5JCj+jt3k6qCVGsGCrCkfeB
         eCJVYcFGT92+1rC+GRFNzU36Vxlwi9iuy3o0uhwMTB7TzAmCVfQ4tSSownLmp8shxZ0s
         YNhHiBt+VfZO8YvkbsYlLS6xekxNPY3hYApXNweOiJDRL4Ca4c1IygZM+E36U6Xzb8jV
         mGcA==
X-Forwarded-Encrypted: i=1; AL+hErE/9Fd3/aUClsI+TbrRxiieS5xYSoTGF0gZw96c8L6TF9QKXHrsQLBzUkwQUgjY4UnxC9Cs9c05TtMt@vger.kernel.org
X-Gm-Message-State: APuU4Z/RuDZfolJtjT3JVhdCRwhlXbZFWL3X4zqwweblO8+t1uS1JeYi
	JZMLWP4zGwpY4YjCfZGC6VsHjsuKcRK8vv1wy193Iw5SgJElhEBx7PDxALD1XSLbnis=
X-Gm-Gg: AZFdTZdVuUaJmtMZJrJOnuHwB4nRnc37NLWGf5WBlH/tYK6XbQHDZSsr0tmQmXlKACu
	qCzcIlXavbg+m8nNaFR/inNZGRNELaBgn0tkoCYggkg9wSEIW3bSxNaLoyYepbHUC7mNO+M5Zt5
	sJzQLG9F14ys09giwnUueVhvxGowQhEIY9V6mIWnSJOIAN3/mITVjYDVx4hHeSops26yQzOyBrA
	7vEIMQSdi94iitt2/u26/oNLBS6ndBzv/7czHHAC58lZXaxYDYE3W/Fd45ybdfIEGefa5QwQWMZ
	E7e9gw+86yEqI+qKVYGFvCONfmKWf9SNvlzVuxAEs2EROHiucgalYlylLBMW+EsVywCMdt08KSP
	ibwY2ABeMfUKjvgQeCdWykdc3R7yVbpfXyLRYy9b5i7Kd9FCkVvFitTFm543nDtXYmBdWojrREo
	rp5KZC8BETTn2bLrKCcBMK1JtMFaoTUEDgcUdblMI4f6liFM/IJIuj66XFFvdX/LejhKCAJZgI9
	AoWogPwqMnTHSJSdUa0oYjVsTmUh6KgjkDqj7NebgT9z2EZkvJWOdd3FUtAecpflrbuN5lTcCMj
	z/6+6U15fZ56V57lasyArF4qtaoq2M3dbT/bmYLY5JXjLsKeqXQoBAVMlbofJnXzaqr/fGfBzGy
	w/D+6yr8v7VDKuAJ9eO1mn3i7+J0DtcRrpTwWLn0mZyc8BSvIGYZ+aoK0x7HkXzO0wpJD7pbMRQ
	QPY2BZQMEdqtYpF5q0MdDfWZwwhSiN57OCrfO83rRpLc1BNMdOgqt1WiinfLRK32Qo/JI=
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr689370745e9.16.1796114378751;
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960109315e9.1.2026.12.01.00.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 01 Dec 2026 09:39:00 +0100
Message-ID: <20261201083900.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261119-cyclic-shoplift-fde1709c7180@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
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

On Thu, Nov 19, 2026 at 06:01:25PM +0000, Conor Dooley wrote:
> Is this not missing several clocks and supplies?
> Datasheet I found online had multiple of both.

Hi Conor,

On the Orange Pi Zero I tested on, power and reset are already on the
parent mmc1 node (vmmc-supply and mmc-pwrseq-simple in
sun8i-h2-plus-orangepi-zero.dts) so the card can enumerate over SDIO,
the 24 MHz reference is an onboard crystal, and LPCLK uses the internal
RC oscillator.

I wasn't sure how SDIO bindings usually handle this — is it enough to
mention the parent MMC/pwrseq setup in the description (like
silabs,wfx.yaml does), or should the chip's supplies and clocks still be
described as optional properties on the child node?

Thanks,
Arthur
