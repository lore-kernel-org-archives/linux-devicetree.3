Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330977;
	b=ct2A88B59LEPT48/o0VlHtQV9Ad33qgeOdlVW4spiuwu7OOaeM0LCJFA/iqhdgFG8KDR
	 efT1CRF4RuinOhOCp2hN8QuJSElyuqKFn4cBO9YoDzVCtpA+AdWtKdERzDKWCjsRqZlC9
	 +Bfv0VkHCmcH9Chj+q6qNJu4eqi3Yo//25AIMwb0OM/Qtr31V3+sjhMkAIAxArFEthOCM
	 n7MdJwe5Qpi3XrEguT5508AGgGN3u5GnEIB6YpUVgRw808inAqEV1R1AFAURf1jZ402K0
	 FRK8gMEkkk9gmbTCuKOcf1/1ksBOSqm5kRM+UV3x4oI4lN2FKXzRpJjBHmz7YucpxLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330977;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
	b=B1mJJUjYnOulAJDXlPCb7jT1afF7Fo+779CivuOpM1vg4ZjdLVHLqPZXmy+W6sXhvz60
	 G3+LfcoeuwwWOqKMdOI1LoMbPPx0zDlBN8YIGQ8iI63+sYKQs1QMObDOsoQJUoi0PKtGL
	 xWwHoKSIrYNPMbAIfhKNnPieX4ckxzW83ZatenHYFKidq8BjgDuO70xZWrZfoyWttvhfP
	 bzY/i594ZEvdkerauI1AO5X3sGWQ9ryQgEI99oKhpR0JaSV6jI4if4547zOvhKjynJLY6
	 BWktm2KL+dxIOL9Y0vu+kBiFC2fpbS3SFsK7HC6FwJ32IzTPbRpOcujZeSPc+0pEukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4000A606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4000A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8689425e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:36:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330976; x=1797935776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=colUqUbcVOs9R+m/rlH5RRCB8YiXmbnslWQNhS/eKUDYC7ezxjw97hWBvAxTnX2iL1
         mQHNn3WJXkWbe9qI0i7nujOiUPGlt2IpgQWWUfFXEoxjNKUrPzLEgmO4sR3YvX4awu6y
         zHLqelKbaAqxJoXOGdVBe2GnS/Jsx4MblJ1I2EhaOoZ+Qf+fqGXhF48/5pI/7vaL8cKJ
         wjYCmV63mVfsRFOQaYRNThgXiC7sIlzZgeJwO34/vyWTYap0CisQTMStHMexYi7fP5Ae
         AHzWNqcWeEQUmFDIfXD7A9nhxGmTtVTFi0btkJXiSSpsWTyN6jTrCukGuKlZUpBnSrOG
         ERpg==
X-Forwarded-Encrypted: i=1; AL+hErGmEdJURo647KVGFL2nmsdC9aTnAWicfdTfpY4pIA/pJWEwUzqeO+AGoViSeT7PwM2tfSvoRWn2YgDS@vger.kernel.org
X-Gm-Message-State: APuU4Z/GDh3Xme1RZrX0A+axO6rr0tHoSpvN19g0stTTKKK8hln2ZND4
	d3L/18tJj07dOyfL9Kt3pbCOTNSE11ONFtUeOMfElUMAdkY9yVIRDP9w
X-Gm-Gg: AZFdTZcIlJWiuvzdj/LtNS7fKwwYNDFZHd0tDdmrLaOk78jNJ0b+KZufqw7LoQceGeu
	OSGCdij862lCwMRVJ2iCuRfqhtkocNSyE4UUNDUgIkjAgRb4RVLEmQcA/J21dW24Wvp3vEfHUoL
	ypRJMeDdmlk4xCGIW6xP9HLwD5gDvk6Av1/xB+4QEtVFkH2x2P0eUFpzXSVBBRtKx+eq75Fdiyj
	vzn/xmW2pEcomwGAo66OmJMfvbRAkWWr1nHaOe2v1AyAGYhaVOqKh+f4Ds5wksXKfi1JEkd6+g8
	7juq41zVmMPZbqa3rAHC7w19hFya8kWGdT7AUaqOg+NnD/L1IcrtKcgBJb+mfNcn34J3lhQBIDi
	m+ZQjGoTI7aE3AEDpgjOiJJfG+36um14H3blsNVl9QpIF1pInUzkH98DQWh9hi5ZQDE0k1yhUGA
	2Ktq1oEZA875g3yE3nTjoBM//OHH/Zp7kT4rPwX5lFk3kRNCYpjEJpJQamf91HrwgQh+JSt6gGv
	eFsodYlrD3uF9/mYrMYximHIa0U/lBrPcCUEx3QyW24IrPE9kMy9v3fXhGTTfJcgONqevzlHNw3
	2FMt9w5lO9GYB7LtMgqQPa7fHK6qQPPkCLShNpiBd0pJ9YARzNk+YYJ9esY6JMRAhjvc8xGOdB6
	BHkb1/MPTJx8Kt/++XooU/Glq
X-Received: by 2002:a05:600c:8b34:b0:4bd:7f88:421f with SMTP id 5b1f17b1804b1-4bd8b933cebmr36516855e9.1.1797330975555;
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Tue, 15 Dec 2026 10:36:09 +0000
Message-ID: <20261215103611.49320-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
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

