Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673113;
	b=hD72HohdvanF7QC0PxjtuUTyhjsat+8CoNyrat6YAv1fwGhhjTegcYqrv0P1eFaZGXra
	 6S2+MwBWzKV1aPwRKwXWbZf2Fkh8ftsFdNKm43wuAqvgrgR+xQHWZm9aWDrrWcoxwxiMm
	 C/Gnwtvlz7EQY5hmXGrXsC3y7tG+JgPMhRnac8bQKv/SZdp/X2C6aRyS+c8ZsHVYj8ZJy
	 LUmJa8S7ApPUqVXi6EOYPpbna+20iwKJ6zSdvg548ijXcDV7D8LQMeX7vD2smfGHtsrnU
	 Uwwe2ksfY7DayQY8/iy9Nd5LPj/MxXwdi81DHiikQjHYaoFrF4zJnQaGugcSk5BqaHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673113;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=67yYr05x/X5bn3MvO6YfLbHCZ2UMKxl0tXhY4iNr8hE=;
	b=x4HIykD7NrzOKFp9Z3HJzayU6BI61JOXcnGSmakW5wRYce/Iy6N+/rUh4+7NZfcEA4Wf
	 0+WgCPLp8ikz87uisI/KstXPrkzrRMT43JtfzZ5QZledQqe8CFp5GImBLiSp/WvGQbgUn
	 FGIqR+76ReIJ/dxUcyLyrdk8zWNkox38AJaeVgxuWEBm+XMkUcaE624iPm7xyt76HLL0Z
	 CWvgd5JWzJyIcun4+bu726LbWYsflixAmC/ZBXVxB5krxbyc/hYBzyi/EU8NUuTpI9JN5
	 VAiJeeIlRICRsKJAhue9Hb22nkPQytTlGATcyrakqkJ6b3hGWUPEJcV+7owztKaLE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8207606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8207606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1585317f8f.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:38:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673111; x=1798277911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67yYr05x/X5bn3MvO6YfLbHCZ2UMKxl0tXhY4iNr8hE=;
        b=aOJL9Dgd+onzOX5tjKDSF2zhWkZTkXy+Y0BzT5tSzSS+iLwU0YXgNN0K1H2Se9Bhte
         kXx/8/6j2PkU5AQy21E2dkQ5sxua61VatQqU33WJs7QoXfbZrZaZRAPHS8Q8myY3GzpR
         bnIBEfQB158pFLsqmOFRl1Oi1+7Z/B19BWJK3PGxRqIygAob6etPZw2fA+vfXcGdZXdA
         T8rF/v5xxgz+eD21+RLsjJwkfINdOe+8seR+uxwMMgO+g6PrfvpQ8B8x01awVDbDLYVq
         pT7la6M1zUKrbN57YvCBPSZtiNmlbt+qPIU41PL2Owts1vUrEUJJuUdrnNmwTLpRcZj2
         5Rog==
X-Forwarded-Encrypted: i=1; AL+hErERSEhJdg7IyVTfz9R8rAnLvyOE+P9MK0Uc8+HxjCv7EfPBrHvwkojHuk7MfIkv9eiRUgC0bwv0WHwZ@vger.kernel.org
X-Gm-Message-State: AB4q+uG+tGhbaR0mzaKSqbXwwSmkQFCqzTND0OulwLBuHavlU7MQk+mm
	ulAk8uQ7p0oxXu2JXfup5iHxpTpMF0OUQyxHzrmp5s4LNBm9NHW3BFm7
X-Gm-Gg: AZFdTZcIwtgoQ0xlRFCTCN58l3IWCzA8osOYakGOgkwRuZwmza6RzZPq32wtgS3ajDS
	4wGve5Ez6iQM/QWqUabDQcLLUBQ8pGUfgpuoct4tFQvAuF65tEPNSkKNzD6SQfvmkj264b+pbau
	7Ng9aS5jaPFqV+tXWfi8Dm1xKad4e5L9Z3cqs/b4xEVZg5fD356nhHYNlCTWjWTFZ5+BHTE8xqO
	odvVHHX1/B4tDlx3q2KJZFZAlnu5AN/53VTbbxoiwwK5RoPVB51SYwmcky1OSpWYkxtP9GDwRG8
	gysEI43qH8Jor5MxnqCGEJrChMw9UJ2Yi6Kg6u1DqsHglU1GWndaesTbnZZUaycGlTD5xzP4spT
	6Qdtfj/20TIYfkgmmxJfv1Am968XR2P1D4RGNktWApLLM4DnbP7zT7GycnADv3BeRqC3sd9aBT5
	1a1+Qc0d1NPFBv+F/iCoOeix/Yf/PKdHKQSTzs4akTGElDHoR87uBl+rq6P4GB2Oao4awP7xFNC
	uHrHyHUtpQH1pAx8Ij3e4WlrwIwNARO7k/cV4QGDSsyPfpqpeho+ucV6O6KKLyl5pLdZv+hgXJ4
	I56o5o698Hm55/1MtKNfUyCO+RdUgatD261T56CKF31fC8/ErzwlwMRjAPBDk8ue1B39YqyRVjU
	ZfKXLAzhGdivkFPAk9Ko48B0nua6lfphEcXMWLM5cQOHJ9qk=
X-Received: by 2002:a05:6000:25ca:b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4eef6adc635mr1423315f8f.22.1797673111213;
        Sat, 19 Dec 2026 01:38:31 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 3/3] arm64: dts: amlogic: t7: add the clock measurer bus clock
Date: Sat, 19 Dec 2026 09:38:27 +0000
Message-ID: <20261219093827.1038690-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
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

The clock measurer node has no clock, so its bus clock gate is turned
off at the end of boot. After that, every clock in
/sys/kernel/debug/meson-clk-msr reads 0 Hz.

Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..a44fdab1cd97 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
 			clock-measurer@48000 {
 				compatible = "amlogic,t7-clk-measure";
 				reg = <0x0 0x48000 0x0 0x1c>;
+				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
 			};
 
 			pwm_ab: pwm@58000 {
-- 
2.56.1

