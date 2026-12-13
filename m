Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156274;
	b=wAWEL6bwqoFOxVDt+qXYQuK4jVNJDDlAqwemTkcJa9eKjJbQHiFTBWBWjXazEFFRcXYl
	 O0EWwnjQILGyWTYMTiQJ7RCBXK2KNm6Da2cMyzLjsdzJCXAE4W+BJvR1AJUBO3s0Ik7HR
	 yGBkCUtVBQu3e73BXBerzy75qh3rcSrGtgFVlCRQu4zeSHh8f4rn8iE1TzJrvFoJ2zDDi
	 0j9PkBZRTPvun2VR63H0qgqO4/fhRoQdgexEc8whE5MP5RgVDTqMsKvpkCysXP/ONPrAl
	 3qFYeLI8fGeeJs49gNoCAPODU8rAR8hjCuTMN4Ud8fp8tGFD8jXarmyorJ1EVVUnzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156274;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
	b=SYKufd9WIc0DaSeJOSdDfrDKUgBltpyxPUOMVOLCOFhd/RiwAF2geKDSD4HcbgvkeBYG
	 D3/d0il32KkFauAGgB6rUCbE3CXpl2TKODC7Fdlrz4P30Y29PrB1TRMVr5myrxVMEUSL9
	 zYLOhT6zbRJ0KLx0CoR7sby3LTGrKxprLNlvjqDqETtbPXqCSZLSBWJr0luz+LnBUWxfr
	 7Y+ZO64x500dDv2vCLtCLghIKosxGPlG4LPJW/PgC7vqKVQToXBzP9tBKuXNJTJL1jkcl
	 MqBEvCQAt/t5Ii2HdGPn3T5fSmMViMWRKkSyllLspyY+JC5W8aWVAkrF2slLbmsqx2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A399F606A687
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A399F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16444675e9.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=MG/goYADyP2jx87aWZ21KNgTMGYNtC98Se1syo7wREFLhZ/aqw9EC62my/hG6eSgzc
         tFu3qHH9QphyG1tykru5TolvUzLNKcGZQFCnIAEzhVtNkWMbB9R/gp3dsZYgqxxxnV8a
         p+cOkgZMhGuMpl2bZYSOHJUTxlD1TLSyEwyliyXBFrUhbk+jh7cYL8oo59wvkt7GPKpL
         SXNWfnQ2jawgVzdJlbcMrmhCkZrrmjgLHJs9AE0e1y7pqx86kgWGqVaI35Ph64Qso7bk
         511Ey/d6FtGAa7t1HgqZyYS1og5vBG2sJAKitT6VsCWXXvYbikNJtanoiCGgPLfZjlgL
         O9tA==
X-Forwarded-Encrypted: i=1; AL+hErFRGC6jloaSx4DBdQp4UKh1J/nySAosaxtZxets5xDcLukFfcJzlXIAnJ6pUkvvYLKDWHTbhT+cenYW@vger.kernel.org
X-Gm-Message-State: APuU4Z9TPrqyI4M4Rr1D5W9+6kRg02qnEe4OnZO2iBUCNhXgMPpvWi4p
	DtzzIRlze3DYH1RFjRleRRW3JNKKw7Pkt+qjLtU0JRUPh9iyLVA3xdHi
X-Gm-Gg: AZFdTZcxw6YVtE+iNkkF0sfuN8htqWcByInm8H6AExYbT/BSqrg9mg6VRfvZXpmY9G1
	SFLL0tfeJtyKc29Vc4Pjnh8hGLU8yBU/4UzscqJSPrrxA8uN6ldWYvY88mJwrHjSp3j0u7ByNm/
	VsGyFs+qByL7+f+7mnoDaHOTKybH8LZZheHLOhjkcE1afIEbC/c3Ueipx3ckQ01S9NNdPlUAxrW
	O1TlTMYu9YyDUvGBvjCtLhAdbIjCHRZE9MkUwPvb5VCCNu+jjnaQHEN1MSn5JLSFOiwexxdveWO
	II8FqIrb86qO7TBqBxiEKdlW9N3bleVliBUD6BjW38f+vkYIw1PiAFhsE1+Ap6BJz8s7vzmGi9J
	2Ti7IefjlDjrIQRJWvgchy0o8ssWxkBDHDAzcCUwMIggdDbMbvFZY1v4Sz5tM1+MnpYPrVBeMcN
	2MCiyIq1QAI0nn7hscpFsYCKuYFgQcn6ZOguV647ADF1Vv+/1jvr5I/QH3yfmko4TR1pPnXcFV2
	TcOI67994WwhjnjiR/EU6hLC5lBGXgwyuuuHBUzxBhaIORwEolMYhtWJ5hLN//ArMfnsFx4b9a0
	0hbEH/1JNNcZqhkgCKXLewKrC2xb/gN4YNUUVjj/vc4v0gFMLgBKQOeyijfqlmCPz6KvTeIhz3z
	5MBWgnTuZcMqxp+GcfFFBLtLJi6Y7hwiEv4JuOWMEnmCz4A==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1

