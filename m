Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916597;
	b=vhi/NP630Gi6iQkWjMLjNUP3TXElyjmJzC/yaKS9Hz9VNIjdph2E5PVxHrSkZF+JomQF
	 qaPqLMGjB9PI/h61H2UHV8GVtRWNLUTKlimewi88HUogcIJgjlF5qVVOB853MUoqahNGa
	 e2368PVxv6eR+8hmJ4W19KRp8hkRaIgL8jBdhRXp3PhpeI0VKUPJlWsrxtQ6oCBlGAQZ1
	 LO2/urHuJe6UvJNCGOKKX44FHWwE71GYzWK9MaKb5lN290oJ6zs+yLkIkDSTCVRWzNf60
	 wfKOXs0Tm0Drzy2iw6oRA6WVjG4UBmSnmn+GtCha1UrxQq7dBZFMCvjlryqJMN2A/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
	b=HSqWWfxFdtc5TepVVLnlCu6NVZwRbpX29FpmhvGnnZqHKuiVtWsJ4B57kuesaTJ8UrXq
	 3o0NzS0wjZrfBHzghTinp5/U5N2uvyDpsOECyusc5bJZmGmn/Avqjbkz7wYmXmFyJvkxG
	 EzOkXS4hmyjbhjAqb+8gKPREUvJsRIL7j7qW3HiLUsvCUbm4xjvbKlSm0K+FYqyIxcCRN
	 6TXwucaICbGCJNrMYTsQ/K6TW4V11YHTqrWNiicUnZrHh0j2H0O7PiamM0rQsW6e9wKv8
	 KyBv2dV1RVQiAi18R4PJGgLxJGctPH4wKHEBX6Y6XJdqNuAi5kSRkPZ01b5gn6b0E/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3gpzun0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A95D606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A95D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3gpzun0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16279915e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916595; x=1797521395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=b3gpzun0krBfEqnlBy7+6tNkSrO0Zg5dBKNhSdrS6PmLT3UOR6Gaowxq8jfU6Pl0LG
         k3pD2CiwL2OKfnu9jTMEA5jEnDi7bZ6AbBPoltRDZTGYQDmTI8gsq8hu46DmGvoKWA57
         jscnGF9dgquHl2KfkwQUfQVYDk7S38Y3EpInOik23i+sIRsZD7cXTaMNi3rQx7AyLAg4
         XUMJAODaJ0t9GVlvxNjormc26lQrKZ4UTjsvcXW/NqEuYqCifaf0jmhPDnn4kSi3rJb8
         3Jv4tR1zj0tmmOa3sNz7QR63Xkq7jzJ5w/xw1nYcTuertuGjhYVEC7N0g/UzZnhKbHq+
         OH+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916595; x=1797521395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=AZYi/v3tLuUqshnZ4N5r6ZR+vC8XEue1YvhrEBHlhhWid27tiTZFuZBrysGoIJxxmT
         RgDfuhC+BaiVjZx4dip2ddfSZJL1J3VL58yXqNXsJex8AiI0llhqSiqDPmHic0XINWpP
         5g05pDGcOthNp2+lr8SBYiyc5TbAi6b9RWXI01x519hRR2/UiyYy/g9pp7X9LxJ2IJFv
         aEJUiWn9c31qvlX5aq+gLk0kjqb+f/HMgMcbc9wABq41VdDOgY1lULHu+C3wFUE6Pk6g
         5B50tK0P+0u82aVsKv61cLYzJ145pM9YkqcATj0mJaMp9YPlyyl5KslLlJV5vUIQhez6
         58XA==
X-Forwarded-Encrypted: i=1; AL+hErHPrcOm+iuRhT8wOhyuabfbEY/biEcI/LAjIeQO9elnBjjHdAWqDLIQMplx1SPVSEmD/s3QngBiRxD/@vger.kernel.org
X-Gm-Message-State: APuU4Z/7w+k03xUkT56pB2s9LXvbzDho4Q3pHBjPNPmiCMFPSI2EMmI3
	64tmGbI46Rn3Cvv/IWma7g8eN+rnzXWP1NV33B3+hzsrFTH/zjbbG6Jh
X-Gm-Gg: AZFdTZd7OKlXAdgyQfA6vB7Cn4nrOI7naMmK6m8dxn8ckizQJk7tptrXMqE0EoVe1JX
	+hEZZczFEydjOuQJ+wBsuOl1nJ7zNcjzy2tf8zkpRyHC3xHZRWBw+ldvqHtJ6qIIYCOk4/xiCyP
	t19RUc9M0dXTmVR2EZ4ukoi3ZgdK4WnMZShoisIKij2snDnvMsS13uc0DZhQkYQaXyisYq4DhHf
	vWxrISqufo4PgRo1shFfkUarB7LLyVzSArAmH1o1n9xyFUKF+yPuc6btHmSvZ3k1JZhnLq92dWX
	UED6/6bKsVbv75K/0J8IWpUuFJIHtRTHGTSWWTE/1x0VgmuogxVMNpn4BMVkvZ6ExT2/MrLYAn5
	Bhg7Hty1qCXyhAd7DdbMBJ16rbrI4aRHSJMAu2D9Ic4s/rzngPrwjcBqp8zxmsSLuunzkLI4jxC
	gYl+PGDZ2LHgX7M50MwIb+g6nzZ7y/AiczCylMGsg9ipndU5V/HyilG8oaUX+iYFwoZrMV4sTa3
	OZsobYa6qkPtFNyhU4DwnoN2CP56iWRZeOg1LCBJdNN1I0IQmu+OiHWaph5NxBgp3X/W/Jv3d/K
	ss1yj+ZzT94ps+IPkf4yHh9IdbctsSOdzQIn0fJWbQA5X4pewlFOcA==
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr120446075e9.26.1796916594904;
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 15:29:26 +0000
Message-ID: <20261210152926.355111-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1

