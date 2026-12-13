Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156288;
	b=nVweNPUpr+CGZ7pVeNPr/YD2HwSCt/6hxZrd8njAYNq50JYjp26IgGuW+wSsF0gHm9IF
	 mTYE/yEsQKxrjBnwygruYO7uZyjqm0ba7j/xobwSc5iBs5+z31UVqrNRmSZmWkOVEh9Wx
	 O8c8a0A+doSZLEsL3Y8OmhE1kpyPJR5p4SHfl8UOyXjRyJFOffzsw4YuZi6BqcJGK/1FL
	 RnnQcr14oUIDLEUlbfBympnKxlUtaK0LD7jQRWXR0/wzdbKztfV73IDYpFM0OBiQe49Fz
	 fHLmD31NCyLgTH/3DW9i+ciIl7dhChm5ccvwBS6jQ+RJ0ah2+9udcwKjyu4T76jhr0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156288;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
	b=j1lQFFt7hz/MObyQFoWBTXJ72ivEiRTFuXWVDodvK870jycPzlZrFTHl+vRABmwEmukg
	 pgCUELqH1zlTw9xzwhM/M5WQ0+mNQffX2KWpaxK63VVxEPENUmJEm9Z4JotuonxbeYUJJ
	 zzsqN/2YWc11pXRobDIsjW15isqvKsWBOER8NwupEze7V+lfICLSj1ksLVcuXcrtdn9HS
	 nrrRvo0wMoy4FdJVq620XtjNLHVl0A3luDD58AKiXwcO4lLZD2QnQl7I+ANeeevDefal4
	 Zf62Tos/UQoIfhwXW1hfA7xv9lp3bD+B+RzyI29bzCNIHiK2JPd53XN6xLPHYbDAwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BABB606AD16
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BABB606AD16
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so202335e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=IcaJg6U0ot4+tOGVJmiIha1SO2RyzAXLfQ+6b3JUtVBEF1zNgZzqGuBqQmmx7JcYHy
         780mhrfN5zqpUsobeGgOZk+VePZsycMcHBCtKR5rUJ5dLIKLLyNZXf+PoWJZJnHxPr4d
         3ch9/anxSOFZsp9QbHUdF/xsiy4Jo9kcJrWxaEzGzAwJsb58ruJ5IZannSe34RmJE79O
         CtGL0p1kmBZD3g5gU/eYoF7/6ViLQV1OIJIXKfiEOdQWcyMv7mNDMZ88yNmwFJe7QJkg
         Mu5jhxgIbFC+iSAJWqL3YpRG7caAp3R0LMwwEYTDntMPzCi4sj+D+WVZXQdvM4jyzP9n
         0vqg==
X-Forwarded-Encrypted: i=1; AL+hErHEYIWzfd8hndmvYOZMz0iySlikLvXC87OYAs4uarAU5abnVe3NqKJlkd1V2WHEMQ6zWfVsAVYBPQYF@vger.kernel.org
X-Gm-Message-State: APuU4Z9W1ZN4x1+YC3K52QDhr+TIryJhIN8MmCaswBQD2mbMP5fhvYUU
	7srbkzEGnpG9g41PwarPZg9+04zzBJIdpzWuDHnhGhyH+nCEGnh/OpIb
X-Gm-Gg: AZFdTZc91jiD0+kIQU40/+2cvRB8rtShevW0w8NmlU06mdYC+J4QbHAUGFbyl5PHf6N
	beW9UUuZIFApjLM/y4+5StAcj+85nqVL/EYK7fx/ct+0ptuy3pWzUhK4KumN+szbRvu+Hrx4ppd
	YZA+oUsICsofGTQYAu7UNunesAG/l8iL/3Ie7Q2DBlZl+WRcTLoBcpu9TbI6jmkCBwwLGpLH+Tw
	1J/SurMhHHb4C9GYRSMDPnJI6EHllCFX2Qu4XRiHn8mFi+qjvFxkJ184KzEChVz6hbluGBEqiyB
	oZmB65FfY8FwkFRpY6WrapMgI7MO9zw/9zRTQE7GtdH8jw8sPoxnYd8xEFVCCDC/0zTa0qvjQU5
	OlFZq1EeKTOGusZhtYJo5IoGNrhH94wp12f0iEdGUgisUQi+7XDYd7Cs5mCA3LSBhiHifDSrnuH
	6gY9ukF8z+TefsoCjYk1j9uvcyi0VAy5klW31BSBs02tmsN35ZyZWbiBBoKfjWnlj84T+TQ4uTh
	bZzb/y+cSNhvSU9xxuYLAEib3RGdbhwnHUrgwv15wd74DC8Gx+UTFaS4aNck56XqvVmci3K9BHs
	INX2Wa9jlq/N4U8Hf4b4tMh24KRFecpB9If6aI3uzSOylwgvlRAQxeo3m5rriWxxo00k/isp/Br
	X5Z45WmmSEeDX7yO72kDIrPRO
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

