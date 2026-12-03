Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335353;
	b=b8AksDrODj1w3sUbjER3ajHPa6aLRn0N8cfFZ4AfjkBVqH8ha1e9h6nCwsxPz/0AmCfK
	 6nRE9DNOR1j7ApZzn87xdLuBnxxTnuLcEEk14Eiq+SqS6o4fhF5bhie/96ujv78tho8jk
	 fxRcuM5zzBEtUd9wFRlxhKrVM9rb3VYaKidrQlATkKIEdotsCDNCZ9vWHP5saSqs5Gae3
	 qbhPLLffjmfEYqdLJCr+qUV8xZDoik0VNRyBEuaHRbaYaCVzCXMVCar791vPTUkVxgmOZ
	 gy9NpwB5aaF9zf/tjLarONMkjmmHmmxPQFP5WX48Iy/c2YwwyW2zgnxUGdgJ6st56+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=;
	b=wn66KU/3wF+9DMOzzlIoXAuU1lwd1CbBesNBbk1nCVyBbmxiwVRFvCacqYZ5IR3gFQrk
	 J6V6bWC6ggk0szU5oy9J8WhJYavoRlSbIaccLd2FnkSprm8JGo6fDTLKgfQZZzPhXzSWn
	 +33QcArisXFIwLsvO5gTpbjyRZVxz5Kwj+hdSv4UgfdfFddc4+6s6AwBoWEw/JlKPGSn0
	 e6/7IsXKbRpKnTTRO3akN50B5F4gDLS62lM+1adQ8IZNyjvf41Ef0M//cN0d0wuSfzUSO
	 UDKT0rm/NuFNU8hIFuJMvNmbJClqOap+UJNPOCXYwiKRiR4j6O5qkbOP7ql96d8IMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d1slMwOU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08CC606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 22:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d1slMwOU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so2574295e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335351; x=1796940151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=;
        b=d1slMwOU3wc7elLjwS+SeW6l6cRedsDnOWVxStMUTyvnJLhfYHvsVGsESUcw3KYJkY
         pg2MnSUDakpByaiU/J/SBuglvGz0Z8jnn6C9IC7N8oqzEifJUGBfVsYWeisHJJgbcLeq
         ffFeLck0WGrjuWnLk7BJV8v20IX88uqoWt2uPck7R2Llei7ZVNlv+C/ivS8i0pGaggkq
         uuS8JJIaNBcKdGxP+3JeogALNXecfekDwzT2YaVELYpwvUMm24t2IOUFvHcedixavw4o
         n0PQipE1bptgvjI3MnGNSqUAIBDsPUbXVPMi/V9cUdC6rUqOE2bi567QsNuLWF7o7Vhl
         HDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335351; x=1796940151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=;
        b=wPAe0RTqm/DSAhASG1gxY3lxLKRt7X/uYzObp3uLfHYyFYLA6valWBvicOnivmdtX1
         ArGF+lfjhBxPjuolhXy2VguoyJGj3jEbD03LnbYBKXef6GZsu+jTosD7fsz/Ht6kT8We
         vJ5vR9ZOEz/KrzEZK1TCAqS7oEOQd418LGTJsR0/PGkLaYUU1MkOh02zwzVwxX9aYZ40
         uV7Fx6fd+EXajQv5h3mPPGKGVpMPfMb2WrWDfhFwUZgpr9/o3RKfunHi/kBbUbdKEDGF
         mJ99XxQB4vp1UU4YhRKbexVYa4kLF4myfj9FwStvWrPFe4yH10gXPsjIDigIiV0Ripj7
         OhYQ==
X-Gm-Message-State: APuU4Z+bPmhmDd/mgCFwlJuIKuoc3WxUfmgKFh6gmBP5bI0CYf5tRyRi
	V3C01idikJp9mUvglLNdffmlpyClOJoODiAEK4VDttatg7Vf8wUao+ToSINk1H+hnYE=
X-Gm-Gg: AZFdTZeTd6VtNstsm7NYxef8s/XnM3lL/b7x+qw3DU93p+L4YY1XGFv3/diXFtGfu52
	x7zqawXbKA1JwBlEAiaboQnL7kfRVtQ0EF/ZzyQ2y8wx96Mc9Iv2XGoVG3vptpHku/WJXJkauOt
	Aduv0y6Cik7qmPWnFMxvzz8hX1r3yxyAnZdVkEY3+HasJPCVZh84mSmdNz7BHZLCtESAguyhAuP
	z62HE/n50j0Uk+k1oxa38eFYKhInx0sts8YFMa9Gnj1oPR5cVpQzGoYienyn45unY/Eu4Nj5Iw4
	qGeMBiUL2kkp1m96aj6uxJ+6Y73iPuAkNC9dgVA1jmmLUmGUSi3wG+gl0b327Xg/M4ozkNNw4EP
	4RlIhg5RTcA5yyXmBYV8alNX9PLXe1TsMwK9KZ2DV4ST1hj+4qcAcGYYMULoXzgazsXRgkC8aAm
	FwaPYqdZr3RsmjKOIl1tv0zBuF/xIoKHa31m3FZgDc+uNU7Ii/2y1y2dHwo0/VGmjEHFhUYX7LB
	DLFVnxFNvBzcAVgGH8LJbXSEjDQD0cEZ64RBj0hIzXOYrU+4LPk95/+YJkWSyWQ0q3mxGMWU0Wf
	21bUrJrftMWvBkUbkGhQT80w238Pzk9eGndIbw==
X-Received: by 2002:a05:600c:620f:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bbeb6ec2f5mr345195e9.2.1796335351171;
        Thu, 03 Dec 2026 14:02:31 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:30 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 22:02:25 +0000
Subject: [PATCH 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).

Override the interrupts property accordingly. This fixes interrupts on
the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
index 8f5b850b1774..dae336d5f820 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
@@ -587,5 +587,6 @@ &usb {
 };
 
 &npu {
+	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
 	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
 };

-- 
2.56.1

