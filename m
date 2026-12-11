Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995653;
	b=IMOuXfbrdDqQynsa6fgLYnbJXbgCmw//k4UEH5EEcuH+QE5m5XZljkNeDr3PaV8zfknN
	 BIdENNC1Z3gt9uUNtLoECltjNN1vIwC5AwTNscWALJaanxl1GU7P2TK+FC1q6DijTngxw
	 kvbGl91RW8OLv88QpxjbnRvKdLPMq6y3hvjUNSkId0GcS7LpvOqMNW/Y7YyQyup55307k
	 fpMu1Vhk6ND6hHhhf/InZY8zIhU0tpnR09wUvHqM6hnsxb3w/Wd68xvpPR0UwcLZWdNg/
	 LIc+Z31BGZGVENC/LYYKhKTd3Pnn7E/X1FwMGoSZ7lgq8YeSGLGMIQ6Pte58QO1EsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
	b=5qsfMsi5h3pMCTipUGD1TjvIXAU4CMgRUT92MUwHXAKUjn3qclpH23Zk5V73rVTOSECm
	 erzCiW+//vo8YU0KFzSdixQ+jS5sPnV2ak61R7EBaaKuVgdJeEEbilIrz8uPhfyHbpjuT
	 I5PLlCrXxjoBFRXgp3q6bnoP6jaQeaby9cj1ACtFCpxnvnuXdKUAsFWeeybs/0MaDJ4dv
	 /WogH8Ri4HvkRCT1Rgi7y5C7MMYpRHtFr0krBfyDTFKk1i7iU972IpRAtcExgAassntn/
	 aObQPWIOxal5XrbrG4sAvfpXv/FPAtw/cWTLHgrU6K/d6BbMi06YDhmu5rUXB9aBK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8P+cO44;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C89606A685
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C89606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8P+cO44
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso683993a12.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796995652; x=1797600452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=d8P+cO4428VMYLCnraEb0/iFDcznAjWTFp0xzQz5/Mk844csGxC36vN6TDUdr2sicg
         GCIViIB96W0mj6fFMLnpLeUgLQC/hMKsvdqrYc0P/8U62envoFq/v8ZzyrINZIVLdcBZ
         hZpVJcmgal/xlyaQl4P9ySLURsBkavv1gf+w8f6O1n+r/3+GFMXe3GZzvNgcmN0inJ9S
         /0PGojX+/Yq/QpC4GL/uqJjHWHmfk8z4PDuh5CH5BJZ4dxrLmGaOkJwi3nz1ao3TgSlJ
         2AY8BAiqWcfP2WZxPm5NbnJQE/SgKjBo1EwD9P6CuWBcESEoS+iemkRMxqCa5v+35kDv
         OGcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995652; x=1797600452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=WkYmV/zxSaTBVmHMSSEyjX1RhsmnBeMl6IbvYrzRtCaP71+zrDePXIHxjW/08fxNpB
         4ngJeXXlvJELaA4dWQF2TEvh4diktbj4ETtfB8VlmphKVUJnBukh6RCqq90+EIinR1YK
         W5Oo+KYqG0ppBOhW7MePPcFXP+a58W951F1qGcv0B9d8vko+eit5TH1QxG0WgGAEqOrh
         JOvIprzqN1A6Bko/ZxaZ7Xg6mlwdorS+cwbk2OP9ew0qexq2PkZ70PzTIpll39/HvLDK
         P4s4j3bSL7vre+rZnPw+7OzstXSEOnoPS47mdf8uf6mFuZoerL3h5+m41bYsu9EtiSP6
         vmww==
X-Forwarded-Encrypted: i=1; AL+hErGcaJtn2Wnp2hc+39y0bHYKC/Rz+X0/Qjl7GSG1ejmU69tPrzx8UUSYETxgknpbIPbhnC7ZywUTdmnQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFSv2NuN5gMDmBnQke8FxDKkN3uc9MeNxh+jDHD6+C15NnsPgyU
	TM6DEdgUxFpY1cgKNT+k6XNtqXjWxzha5vzYq65AvFXLFOXiUq+ovnxu
X-Gm-Gg: AZFdTZf6wqvlakGH2o2q9bD0ftdrorX3j0yAAWX8iN0fRbC0MM4XJ8oC0uQW7BCyq3w
	m86EguJqzW5UajCwfZV0WsXSQz02lTk5iusu78YiZAXEVPsjt+yWWKD56Hh+nWS2CsuTr48ZetW
	WKgTivMGgTskY/ehAahns0bFPkJuD3e9LiRJ/hMfDAy+ml2nG62Iwb3yOah5u7/sR1bWMqcBd94
	e+cuU9Xm3aFZqrvQvz1qK4uZqbX4MJPDp0wtGowOCMjtsS1+JqEdrl5VvhXTVCuLyEGYG3zXvF4
	PqLMgkBb7VU+AMyfL4qR6+Cj10yjhAb6Svdk1mELP6TErhEldO5NX0KK3xMWq39VM1d3EWZKV8e
	ZKLi+fh9r3ZNwmkFsmv7XHH+5hVq/vGxtydzoqpqtZ00tcfen8hf1dkmCsNBV1/rksd8ekHSNto
	/jwST+G0VCibqCQuNqPIXEkmkcLjhRYj4/K5soCfmg9RLwhVNzMTV131DdqfZ9R2MtLX/+uzh+Z
	g6iweYlpkLtqkoImZR1c1QEOinvWSadpwqQ2Wdns/gRysMxUdQmwbjSV0ZOUVPL0ktyigA3tTyL
	rV9O+R1IHjsmmkFdDO09VHuf3nTBOx0IN5bY/eoXz7nCT6u2hGuZCpQsAVhCcHWw2CPkEzovDqU
	nZcaZEnB0QN+dq9mZDThlKWKH8Y82
X-Received: by 2002:a17:90b:1847:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8ba6dafb6mr2099208a91.19.1796995652275;
        Fri, 11 Dec 2026 05:27:32 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3921910a91.1.2026.12.11.05.27.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:27:31 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 18:57:13 +0530
Message-ID: <20261211132721.18564-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
References: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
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

Hello Mr. Eyraud,

On Fri, 2026-12-11 at 13:56 +0100, Louis-Alexis Eyraud wrote:
> But since you've sent yours first, I took into account in v4 [1], that
> I've sent finally today, some of your mt8189.dtsi changes, so it would
> also simplify your series on top on my series and only have to deal
> with adding your board devicetree.

Thanks a lot, that makes it much simpler.
 I will now rebase my change on your v4 and drop the SPI and watchdog label patches from my series, so the v2 will only
have the Tarkin binding, the board dts and the hw prober changes.

> Out of curiosity, what is missing for PCIe so you've could not enabled
> it on your board?

I left it out because, I saw the whole SoC freeze when the PCIe controller was
built in and probed at boot, with both T-PHY v2 and v3. Later, when the controller was built as a
module and it loaded after boot, it worked fine and the Wi-Fi came up.
So it may not be a real problem, tarkin has a MT7925 on PCIe, So I will try it
on top of your v4 and report back, same for USB with your usb series. Thanks!

Thanks again,
Aryan
