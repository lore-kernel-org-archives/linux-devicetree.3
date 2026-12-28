Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492688;
	b=3ncNKVTcxMwddSQq16ajvZJh8m1lq6yWPTfKxBaiGHtSRqNImRJvhzHLRuIdVCHlE5cq
	 8c9+9G0/IWwYDqnR9wuMoovkENeqZGst6svXHXr6/xy7haxMzFqFKiRUeN9eYHOoncVwl
	 PfWm8WuOz22LQV0EBjlpOf4cICd3w35/c+QAaN+YRpeLTf/LxpiIxEMiwp5zCvK7uAYdj
	 tXR0i2bTogfAqocUKY9uii8icLK8uq6B2LXmGqIyPKLKxk/HFYnIygsh8eq8YE2HgehYH
	 xjpBV1y170dRdAWXUbYZjKkO33VbesZNNbWQKh2ifijyxr50eGu3NGi4wpwnxGNZN3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
	b=YPTMCkkZSUcpBn0BB9Ha6/GTTAUTZNjO8iokdF0geBRv/7ddNErH+qJUeQGhg+/wZqmO
	 8Ta+zaY+UDS4QhTQqnFJXbsj1er6HfZNEXQbGqDOYs9Z7PFbn012ICo9btmK89XGGbgqP
	 5e0Fg4f/QdivdyH8qQ92D4UgfxUOUgs9h+1eo5Outl9ihvbVne9TW2mnHKR0l8IRa3szR
	 9JzvC6lBqMEFgA5vPUNasCW7SGbNol9YHBn95lNBV1rPBZWjbqhMJOeY+T+LXQVCpqOcJ
	 gtZBw/g0zjcWh4/M64b4j3dtnsOwJ1tUxv4mzrbEw4nhCCpt8cg8J6bLGsqn/Oqn0uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B07606A695
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 21:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B07606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so10430885e9.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492686; x=1799097486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=zWIfEIY2M1YWVXtU9KbcNgaK9sVIFvdzplNslv5NEykmUNHRKb3oU2yDkFzTar6BX+
         DDADZiOtxkLDfORurHFsVNpXxsAA/a7sFue76F7ycbcrNcZPylLHwOx9wFt74KIdEXp6
         ioOXFsEa9dMjei+b+3A/Gh4YbIjKBAKtRT0HMNNkl4GmxIykVNOfektgvlmAWKrhuhpQ
         tBXSSdE9RFXyIiXme0IFkBtgGzSPL1Yfsfu2NykdLvlx9HEI7Dnmk9I6YnbZ7c6Gx6bQ
         FSCt/SHXcSawrd5kJ23+K0KOxqyKD5uco3WM2WSVpWcSDr9ic+z92R/OQhgpgdSxNVVQ
         DV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492686; x=1799097486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=ibbUHKlBtcICMDWkv309pHQdNa/i5dHU35yEffoQPhDaqwIQplXxOEh3KUDkC7xCl2
         17eXbLiT2XEalAhtsiEQNuNkX2z9t7rEHc/ruxDqwH54r4KEcaoxe7jG85VmrjVVUyZ6
         Ce0sYOCl0TrbUzVaaaUXdMF/ZNy0N/boI4ewxvSoiHn1Vg8M2taQ3aBInSNxry0hpbN7
         dgtjNz/UVCNrlz3iOktkeLCq/r6O5+fw75hlAfawD+XzvFEUHVrR/qhXgVI4mAxdH0YI
         E5hcQauhQnJx2yc1D/f2pIvEETe5uqWLj2VPIPceuqcNnuAQwchOMmNfS+XdnIpQ3BwV
         asLg==
X-Forwarded-Encrypted: i=1; AL+hErHReb/Kyf09H9zmpqb+0cQPDma02sTMo/3nYNlf4RkFuTUMeg5HpFbDx6qIyKHFS8zIbImXMEC/EWZl@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Q/oxyszLiAJDtU3QHtp95TBN86LI1yUyVkXRFMv9rEULuMK3
	md/5yfmo/WLvC/QP3AvD9wZjwlqsJMsnuNLgFsxKCzpL3xrbkn9XUtHC
X-Gm-Gg: AZFdTZdl0CgSW8ZCCfo1UJQaqttE1zCgECXvCysU68VMfL+fLRKbbcUV8eENL5XzSnb
	f9Z9czDrOWgBvLASPU50tRXAOMtvi0HSbW1pO971gXSN5oWOw3S0WKpUSatQzB2NRsrf8u2sCpr
	jUoo4GMJjFFV19x5o32+uOIDih3RLrLDUlHpcclCxrVgHiO0F15dQdH9Gtl3eY7vI6LO8flcWM8
	5qGEfn7VYOu98FyDWIOtAwtfhkJQjvRfOcg/5oPf6FX4JnSgaYJUCqP8t8sbVfM3/tDKD6P13ms
	iEwNl/mHhdpIEHSLyBVX5MHDBTm5zNA2N1r/XSKT8WqaEC0LnLR/0YHxRKLWjAhJZWctFjkRtgu
	HwC2+2KSzX/4ib4VNnPN9rmZo+Bhk6G0Ox19gbJa3uiBTMAns8WxSWTCL0ppt2UFrXOj0Em24Jc
	QKn3KneZZ2YBM+2nI/BmbEaAKFvpamftiAa0y5KD7MSKq6MBUw3TJDDkYwMRgKs755rEP0hZ70T
	X2A69waFRB5cuAw29yjSTsIGSgmDR/dSqHw8UEg6+wgl7t4LGFpo1TwncxkKN+a93jILfMPL5Xp
	hekGDZ6W2UCKQR2sVpF20Tz0788aNaAtzss8r5C8+XmxXDM7RtXDq9CscTVlwDxDT1lhX1xXnPi
	8hejNLq7DK+sl1M6/CfIHjbJiqujE9GOz5nW5FhnzXxTCXuXHDz1bCw==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr336332745e9.27.1798492685986;
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm575783645e9.1.2026.12.28.13.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	sboyd@kernel.org,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	jbrunet@baylibre.com,
	p.zabel@pengutronix.de,
	junhui.liu@pigmoral.tech,
	andre.przywara@arm.com,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 28 Dec 2026 23:18:03 +0200
Message-ID: <20261228211803.467648-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220222937.3460442-5-alastair@d-silva.org>
References: <20261220222937.3460442-5-alastair@d-silva.org>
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

Hi Alastair,

I tried the series on an Orange Pi 4 Pro (8 GB, Rev B). The domains and
the clock tree work, but it's worth knowing that anything behind
MSI-Lite0 has to reference the domain, otherwise it stops working.
mbus-msi-lite0 is only turned on by the domain now, and it ends up gated
after boot.

With Jerome's DMA patch (dma0 node as posted, no power-domains) on top:

  0x020025e0 = 0x40000000
  dmatest: dma0chan0-copy0: summary 20 tests, 20 failures

Same kernel, with only bit 29 of that register set by hand first:

  dmatest: dma0chan0-copy0: summary 20 tests, 0 failures

And with this in the dma0 node instead:

  power-domains = <&msi_lite0>;

the domain comes up on its own and it's again 20 tests, 0 failures. So
the DMA node needs that line. I think the DMA binding also needs
power-domains added for it.

Ethernet is similar. With Jerome's v3 driver and a gmac0 node of my own,
opening the interface fails with "Failed to reset the dma". With
power-domains in that node it comes up and links at 1 Gbps. I don't get
any received packets on this linux-next build, also with
clk_ignore_unused, so that's something else that I haven't tracked down.

This is next-20261218 plus posted A733 patches. I haven't run it without
your series, but from the code mbus-msi-lite0 isn't critical there
either. I only tried memcpy on one DMA channel, nothing with SPI or the
crypto engine. SD card reads were fine.

For the series:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
