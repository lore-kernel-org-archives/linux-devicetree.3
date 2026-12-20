Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777650;
	b=3jB2mVr13nk8sASxpSqmIuDQHkHJJJGVAt9RiOLyYbZBMXnqrh/z54CqYMKwymsNeWdc
	 oseFfeDUjmFUFXM59+Y9RBRDTE35tf+BtZKjXd/y4QqOYUQALujWINX8DC0nasbJxQa/x
	 o+WE2xcHjglRs9ESFG++I4FFtoQsNF1wRZ9TFNvvOzTyMQgjy5a4SUvHqNqoPiTB1f/nA
	 JhgLALQwrfmpxgFTBlSN8qBCef226gGna5cgmxgeZWB0keG1h2yUnC8EfUEjk5Zg4KL9h
	 qaOvRdF7chi+zS8A3aMuWPdIG6lbYD5lv7KAL+Y55xNyz2Wo7JLmzgi2zqliJtUoleA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
	b=qoApvk5OEb+eWxpsK+8FMZWTWoQWgae2rNH39ZxBl+T287pdRNaZLQDuopYHgRMt7qBv
	 A1Gsj690Pyb+w552nfXXAsQ1QRjNcFYlkRyO8pZ/oBdKfUGDrxftkoXSKdFsQqDWjQ7RD
	 fm7eRQ/bA+dxTkYxI+Kb5cGhwjUhNccintWHxDeKauFuKbjRB1KM4zUXMwjIUsy3QQXJT
	 wOP8TkDtwJR+bmNhXqaXrfCMp6jkb17OpI7HGpy8bB85BEETWMXsOH7iMnytXUHI3SiyM
	 enMllOmj5xAiL/X327HVCbU2NWQHtwK4NF6chsEMvTb2w0qgALCwibqLhF59LAfbBug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mG8cr3aE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCD8606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 14:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mG8cr3aE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26514025e9.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 06:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777648; x=1798382448; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=mG8cr3aEtYnDzU3Bu+RZXA6AX65/h1bXKtID58j5IRLHK7v7Ehs2NZ7kHMjKBBVcPU
         kmTKLaJMXT2dvFbSDR2dqO5YR3G6tZFNwDfnj+ExI2kj4ycQx535JMBOFko5PgdIFrX9
         CGMcNHnvKStyRX7+nmSz3QSXEjYJmX+tMr126/75pyraOn9VcOF+DASVCxOucKPe+1sK
         DZT88c53J3MzPL9YgYB6FFIsIims65qLb23KtrIetolEv3gIcnivndulQ9YEIK2H6eZx
         t19fZqGfvP2NLEWYr/qEkp4cUSnszaIxp6Aj/dwfefZuKMhF2FGklaIRnGDMdGiiJ0Jf
         VEcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777648; x=1798382448;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=XWMafsDuh6EBpphiHWBtbBd0NoEmnHdwtlcEJdRNKO0dMojGYOWpofAIonZevsPflK
         LaDdaSwoa6jEDm4NPlG/XJ1pgMVkFiAO2/8F9130LC1ykT5XKm3P93s/A4Ih8quvG8oa
         LqHDovT/x/lrBaOwl92S6TtMzNHqjf3eULzvTOUn5Hgn0ivyRYchXzWZi9UAj44sRHJW
         bd775QnBwEyfB1Z0nUgNz23iQk2Krr6JT0PnwPqKSIOxYlLTAx97dtGNaf1o9tWyCe4f
         UPFkX550f7T/9cKNKSumh06R0e+1laApwIc6LXOuN696yngF3b7vadINRcAiJCOOrmn9
         9mUA==
X-Forwarded-Encrypted: i=1; AL+hErGxVO1t9geAwVw4Majzp/63Bmm4InkF6zK2r3nKJWWcys74iJzyX6Jtn3e+7UOAmcyMnqD2zlZUu9vv@vger.kernel.org
X-Gm-Message-State: AB4q+uGLE85w6WKXcZDvdH921vD8BBPYny/C6yyqp1zNQK0lEzZrH65M
	vf56b3aGmckg3tea/ZqKBPMonqFTz896jnnroi7pxoxV5tSyja3sb1ZaButB3bHiQ9kmeT6ggMN
	FfGk5
X-Gm-Gg: AZFdTZfCvFvU/dV2vZ+P3JNxtFGCsLr63z0ME351UvJ3lMRN7EnrUBB6M+YL25qBRcX
	+klyCEQUVUAghAzOaEQHjSNMDjSjZUo6ojlh3XjhdNa/XsY4z1I8t1jMZL3ZOf57kgpHPAkJJPn
	KJGcrZnpZET44CoNDiVU5voX3dXY402ESswfIS+ag/SYlrNPbom7/pTu4MjVnj5JsIYnDZ4vqKJ
	jJznD8kCbtyEitRDk2QwPY8eqia14ZBhokZCCM/cbMWBkdVwgdYeShr/WQsMd0doONN+t7z7H4G
	jV/tnfFPplV3CKkxnErtwG+Gv4n+m5QabU+isQvxEOWbTRbA8L0YcdPoYhcC4w6dPim1Rfk/+Ne
	lM3q1bJL/DYYiOr7vQ/qPzvVlIrLgTchwDwjKKnShMaEoF9YcUOddt+gsCyRh/gM76cN440O9KF
	UqZWV56G40YZNrXNDWEwkDcOCzGbGdg8MPrzDSKA8yJYL0oP9V2LSkapXY2L2IXZlmM+rXYxII+
	zEqp1ETvzr1KKcR6lEDrYSDxmFFAceCMV0xTVdYR/WLL9i7KmGVCknXJYHalnoOllB97sP9zcwd
	8J7FmlXfnG4PUt8aKjSL93gUZKpeVK7Ov2K0Ia7KZhIRUbsDL6yn2j74WxF1VdhnHR7wwQ==
X-Received: by 2002:a05:6000:22c9:b0:4ed:fd2c:fe06 with SMTP id ffacd0b85a97d-4eef34a08famr7472361f8f.6.1797777647905;
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm11053772f8f.57.2026.12.20.06.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: msingh2127@gmail.com, Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>
Cc: Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
In-Reply-To: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
Date: Sun, 20 Dec 2026 15:40:46 +0100
Message-ID: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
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

On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org> wrote:

> The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> (0x200). Both the demodulator core and the external ADC clock use
> this register on S4.
>
> Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> clock table omits both clock paths and the demodulator bus gate while
> preserving the IDs of the remaining clocks.
>
> These two patches apply independently of the other SC2 series.
>
> Testing: Booted next-20261217 with the combined SC2 and thermal patches
> on a Jio JMSC200A (S905X4) into Debian 13.
> eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> list contained neither demodulator nor ADC external clocks.
>
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.

Being that close I suspect the ip are actually the same ip, just not
documented or implemented in the AML SDK. If it is not necessary, I'd
prefer to not add another match for this.

Jian, could you comment on this please ?

>
> ---
> Mayank Raut (2):
>       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock controllers
>       clk: meson: s4: Add SC2 support
>
>  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
>  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
>  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++++++++++
>  drivers/clk/meson/s4-pll.c                         |   4 +
>  4 files changed, 253 insertions(+), 2 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-sc2-clk-c3c16df667f7
>
> Best regards,
> --  
> Mayank Raut <msingh2127@gmail.com>
>
>
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome
