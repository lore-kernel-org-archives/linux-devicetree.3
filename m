Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156270;
	b=M+s3pw5Ydtr6k9epv/ezy9ddghbe1w0TCULqme7Ea7xnAg44Kl3Ks97ezPilbVr6gyXi
	 WnOxgMj+a3F8FlFN/bFXESOhpLE7sPj3YyNRLiebl745KZHs/Z+zOdJ08Q9UV1AfkiGp1
	 peC+MF+zeEroQ0YvAgpnsIiH/HsuUM8tWUmdPI5b9YW9sOikeEHMBAuZ0va0TZnY8QHdq
	 A97w6Qo+8gevaW7aBESRXZ0M9kdR0quahGJ6Uc7CiXiIIsfYufxqK+a3Puc4zvEOq0v63
	 w6RkO84Zgbf1teLxZmCS0IQP9wL1wxWG/KypxchIM9VzlH07+8eFeszixCtKA03vRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
	b=whbGcVeW+5tZi6c406d5uSyCd14OrLH2l48IU34jy3RgJHufWlHyFqG6TFmf7tVHXJW8
	 fzan0pi3Lbs4RfCGg5HLTyuV8Uce2hnrBm4T4SS+dMp63bixe/SQO+CD3yG56Hh11F7lv
	 OGjGNA+k7UEn70EEdWi14iE32QXSrVyXQGq40UTAd+X9z0bLqBR+K3q/WxV3ISSpnriU9
	 uT1YyYUolstQTUvgjzyN+dD3SWbxO5xRqCzPbfXWz7UoG12TMEdlWghfVVHeG5leCvTkB
	 7j8IsV5gJrxEwHaFZUx5kRrmZJdEeuxDLibhZhT7qhuzmPWMZU16XqKdIlvIr8oTnIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A31606A6B3
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A31606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so13595175e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=mrLUF9o4rWcR+rA1DKgYb5TdzPGeaG+nQ04kBJwkfLo45uFy1Agcq2RmQQEtDYyOye
         uu96dADHB3R3PnMyTw2gJK6xDKe0I41aj5YYVuRRV7E6aixP2T/frKniEfwU1VH93GVC
         qT/DL00OPNg6QSTcgY/Vr9BMozzfucOwUJ1a52Iuzaxcol+X8qyDsmJzsCPpvK5lbily
         OQexiZZEGSU44sIZRcZDw69U5Si8VKeRRzkOFzSZ7DBM+21lTP/bSDuZBwuYFuAD4n7t
         I0bsycTINH6593z/Jf6EPWiCiPe4zQftbOU2nQx2Ql+Qb+IIehUBJE9KtqFsIc9jb+Pz
         gjfA==
X-Forwarded-Encrypted: i=1; AL+hErHTBJMRHZ4oKt50bWjUWgdKFs3SCHNIEl9uEYUniJh8oFT0nBW6RvgJ+ao038qqn/f2hVoYQtzQYHyF@vger.kernel.org
X-Gm-Message-State: APuU4Z8edEE//rRVQoJ8IuU7HthZC8++BPnRaVRiwU2k0cmLLAKe/4oj
	pCz+ZABlNA+s39DKfF909sppkRDTbMIMFSpymUlPVuHLQnXTwsmOFwgw
X-Gm-Gg: AZFdTZc7clvRzV1XGi4fFNqW1KVWOWzdghJpfdIWEC9pCxqDoIAcXMjxCo+mhDFFNYx
	j4+4pSGQPuUjBydsifipBeP8GSAzS0ZZ31/6D8UjPw9MSpsBWG+uTJYjbBHaKXJYQcFrA0UADuu
	XHJPpQeQrGCn8uHlv7JvgS8S9owht/BW2jmisOz4l23b+HY8VjxecRAyy9RKkcfkzC1UiN22Bpq
	oxPnRE3dKXhvznnYGhBvV8tUUjKnoIaSsffalnA6Aauk6lYDgIHD9JZNzpi8j77eJq60WarRHT6
	pzx/jX/CmwrMSrpXMxIBE7BQg60xUoOKrV4ZDup6QZkQtVPBkkYUYjXR4nmZCUHCDrizIu/7JCW
	GuE74Qfh/3SKjbxQSr7JNjcdMuXOf4YkO15FECt91p/1yLULGMagucR6YsDwyD+fNP13sZMe7gG
	iWuno3R8+s2sn/t9tmyvUdU4PadQ5zw6diYDHNaV8fq10I/bPoiMIi2kitKfRjP55juvyYc3/EJ
	Xmo93qz3zoG1hdpmjTW0OrhtMIF9ztYlTAqCnnso7Qxpx2nwp+vUbE1mD4Q6B9WmZhsiFTqePld
	X05KeNNE1S+JS9dkm6SZG4GgkBG74JomVdz16We1fddGI1uT7A6I43k3jlAkUbSyVytYJU7MJZU
	y8GoNKDMdxHozdNoMVeyyazo/
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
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
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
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

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

