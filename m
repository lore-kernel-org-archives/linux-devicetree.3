Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016826;
	b=MiwCIpp93ejkcYo0vvv2dtrqj0KQ13uSHZWTjDcj7grsK+FjbvKCJBHfOTodCHnPjWT1
	 /ibk93gizn7v15J/hCwNI7HuQYE6txsA5BIgX8rLZ3OFfV79gNCrYUj6r9XZRPEJLOeZ7
	 JFSZoOQF8WcpbA3Oc0iAlp/EPOtfVyGZnii5AU57XWasma5KZ4inGp/gt+RQBVv1PFCKR
	 exwkUuJjRCnYO+Fv+1Ed2LgEtvs404uh473/5/E5hTRULsIv/3x+Pee0TANV6+ggjxYen
	 XFNL+jjP2YJkNcCiiYIsVgPH+IP+rxTXYsen54aBH8lYgrUf/+7Mo4nTrrWPVASo3sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
	b=JJ2WNxbikWaKEIju4jhJWgfh5s78JBoFVo2H7fwJ91VNAJrcu2Bmgc/xcYOF8Y+XM/XR
	 ADGZm9Ok/ZRc57bJrOjnti60fwQFPXN52gpwli8Y07NqRNPiIPiV/SOvb3snjRNLnCYN5
	 LRVpGICjFlmJfzJrx74qAafLQPq5hDivHDraC2wCthOoHq5wgnzhKrum/zE0678Gua31u
	 43jC6YJ+i3/sSyYBR36KCb16xWEZ3IdzHsO/ozn3e4yF8SXu/rSj6gNqwc2f2b0eqHcB/
	 NKc+Wx69vhMdEAt/vTjqjWMfyjJkSOJOeXfpafl/P7KqWqdFcpAMixAxIztTHgxjlPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XXpNoSOL;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921C9606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 921C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XXpNoSOL
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso633580b3a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016825; x=1797621625; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=XXpNoSOL7yXExosCD75elqI3kwF5FQU6mRakkcRGpwyH1sy6kgbXXVc44FWEcjeUsb
         DPLh+G2Xx6b7/yt2UeDPo+NeCryerc9/z8WhrOPTe84/C9d4Ub8nGluaWmzgKa0pC545
         aPErbdJFr32z81ucbblJeSXBfoFNvkh+WTAgJA/mob5C98Y5b+gyPnTJtjlv4LQJyF/2
         z1QsunnnBq9lEpCGzeJBjVxuNRyjZLl9cV4sJ1PY12e8JPtE82VcX2rk09TC62kd0lFT
         hcQ5iSH/INFgfDsdpCAHIvTqbE3YLFu4dkGc32hVplqCGaETYVhis1gt2S6x2FM0caC6
         fQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016825; x=1797621625;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=BfoEYgDcF90013B0c4qrXChtGbZvEyet61lzhPYWjRwcRyuG0WXPzVTOvUoadh+ds3
         H/Y9EktukTqCMnuJFYsRI5JFi9byF/yBL6M/WyaCmvj4AIipYyKSx/5T5bydtvojsQ0k
         9hgE6wFakVR2TOHHquoIqn+s8kjy+rvYIy0RtX9qR1vnoB9yqhFTmvgsLyq5qrv8ka0F
         QY7GkRUed1m8dsiyqXYAZ7ZBgzwsdrmpof2dPgN6nXETIvDPFW4/200OSuWTxOao5SA6
         NH6ibd7BK+2EkAgg9yBY0Nb/H2P+OFfLlyp0gCtOmZOj6IJK2RNV8dZb56wlaEEThVT3
         I8uw==
X-Forwarded-Encrypted: i=1; AL+hErGb3S5xDZSecJWKRUtaWA9O32sUlVKmh3u2wXVOUYoN4BIsoULPg9x77NvcgT3d28fsm414zP7XX/SK@vger.kernel.org
X-Gm-Message-State: AB4q+uGdN46jmEyvK5y0+bZ7i+ffFSmZumhtB7d8pB3wh0TTTYx1xdYD
	gFZGPaUgGaq9ltaw4NZby348mKbO6GeOkuSWT5AwsktvVLAC/m/k6vgm8oZF8UDRYyk=
X-Gm-Gg: AZFdTZfDKX4jlHBmNWBwhfUABcYKaOmyaJSTfhHvz4KgWsRNRTr3pu5VklD+Vy0141J
	Y+uX8fk2Pf+ojoucwg/kaaUKHCH6w0oldsQUKvBXxh8Q/BkH2a1vHnqkcpSIEEsnP4J2eAr/lKG
	R1b3B/cx+Rc01fYMPnPA+qA9dO97neCPE6sCFcBK+hqFKaBiPlrcsiIdiosa7w6idUH93dVkftN
	9Xa0bgmnC9Rbs6hXg6tHc1cXzgQ1PE2WX/iDKney8Rp/CqRusy4ZQiaE2Kf4rxEmW/kGdP9bRy9
	Kqc2etNvGh8vamNtMEIA6JEaucxrnvTHTL4PPWASjAo7NP02Xfd2w/n5A0REii6vAf3pAov7rxF
	krGmhmz2uVB2r8mqAbDlzHm8rF6DXiiJlur+KxHA0VRFd2Da/MJQb35TYucaNqsLgwMZO1WNEji
	iFsIb+4fUdD7CJ71OGbis8oxpajao6nm/oBtU2ho/NcXR715sgOq3PJxMfq9MnsHumdDNbUXtzr
	LGOC2OyFJH28uiIGouLrDxrTD8sGfpck/vC8/wnl2BqtsaBXAjHV4tmkcnDsDxT+WtkXSfCzwyl
	SGLvT8rx7tE+vFMgiPFJ7VvU8LdnQuFnPO3FbA5OZxkK2Ks=
X-Received: by 2002:a05:6a00:17a7:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e93ccaea07mr203397b3a.9.1797016825044;
        Fri, 11 Dec 2026 11:20:25 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f1f781bbsm2432774b3a.29.2026.12.11.11.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:20:24 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 0/4] rtc: Add StarFive JH7110 RTC support
In-Reply-To: <20261109154501.63762-1-oo.hehir@gmail.com>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 11:20:24 -0800
Message-ID: <7h4icjmxon.fsf@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, 09 Nov 2026, Owen O'Hehir <oo.hehir@gmail.com> wrote:
> The JH7110 has an RTC in its always-on domain that mainline does not
> support. This series adds a binding, a driver, a MAINTAINERS entry and
> the SoC DT node.

[...]

> Known behaviour: the RTC loses about the length of a reboot across a
> warm reboot; the counter appears to stop during reset. After the
> StarFive vendor kernel the first boot found an invalid time.

FWIW, I see the invalid time too on a VisionFive 2 v1.2A after a cold
power-on (hwclock: RTC_RD_TIME: Invalid argument), so it doesn't seem
specific to the vendor kernel having run before.

Otherwise, on top of riscv for-next (v7.4-rc4-26) the RTC probes,
setting it from the system time reads back the same, it advances at
the expected rate over a few seconds, and a wakealarm can be set and
cleared.

Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A

Kevin
