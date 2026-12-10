Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908107;
	b=iHTr322cAqWFbAHqM7kXpLd6nD184UUXoLWxTNeEXtIzYXjByZol2+GiCPAEdBiGzmt5
	 n8R2AtuPC75ugCYBeFfinp+vj5auWtyq1A26/TfaUfmtulknmj57HJbrzHXX6MjikbRLm
	 Cv93mVSdLAATnJoZxQH2cctrEYcdeRrXu8G7vMfdjx9ytI8lPX4TYNoDniAGSAa6qCo0g
	 Dh0TAxzKYmwZnsp7bjf++N9OGdtC1Sr3r3v5ODC8OHhWC2ytdec2S6UXUSaTKx9SZBSoE
	 QJS96Rl6Fe8ikHNqdDowFAuSUNTYtslUMsW0O5WlHMVXyrwHERdPTdO6dbt77f8+Stw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
	b=Igw50RC4+tLdioVj9TiWPEcspiyhRj78y8DBFsBXwOcUUdrV6WTc5SWojLbYZoH3scBv
	 fipUg6k1tD2YtHYs5/fbMn/N1fgkzEt3DURUoiF+AfEcpYC+uoBImCsKp73sSKWGV8AOk
	 dNWQ43isZQveRcanxEB3rqHrjdqcWr6jyzlb1aYff7kcn/kzkMZEpcefTrPAlR4kJpyUe
	 buGFIxYzE+Hqy6PUMscflvuQNEdAyrl3VjSKjno/XuZzL3W+yh8r6Qsr9pnvsaCp27oE1
	 pPfngguJIWBvGeAGeKgSenawR66PDQBOfi+eCDIoZAxiayu/oXeBTATGMNnv9BCR4Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DT56g5+B;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ED0606A339
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78ED0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DT56g5+B
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3897265e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908106; x=1797512906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=DT56g5+BqlxSp5R08u30a23JatqXa1pO/9OucAKl/WHd57cJmyBHekLqlRwYrJQQOH
         1yG+NMWDuS1chqtFNBQqDzjp3gJ5Q8hG0j4VeRXwYP5VJ4/Y8zPZksUjbnxX1GiltBjv
         G/kvO/RwjQ7Oh0b1K4vgN/THryW+0WmqLoK+c0HX6iJ9ov6zwUXYe8WXPfjy8monXM1P
         gN0N8VLzPEI0hCuLr5MBsUX/176Gxh7wfQVZJWTHJEbmMI5SS1axNHvF8yGnrSFbaE2H
         fGiG6pYu277zq+AswDBP+9CtMiF8KKUl7X+VSNgTHwSQvpBGW/kMmROYX68aKdIN5MSI
         0tYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908106; x=1797512906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=EftX5nVyvGUwtDuDeMTnZP7Db3l60oIa7OtNH5gAOFQx6AV9Eso0x75+7bNgg2RDV8
         78gW2enHilfwfmNb3Blj/gsjOXh+f9ywV1Q7zfF0jophujGlxwufp3EMmYG3JXjLlqpO
         Pwe3ZqPwDxceTgCeVc++U+wuuPTcGeaU6mUH7wVF9OhukJeyiReYeYYxhBW6zffXnDcp
         juJRL2i52WN3SO0GT4PlmoU+KfHmFz1ssNu4xnZRfmuV0IHRgEwrRvOaCA8pOSRRvQc6
         ZHBjr9nZcNXLbQw1hbXMiP9SGh/94dCemJLHpTQ5cRLFCCXW16ge8JVjau+LkYvECZd0
         Tfhw==
X-Forwarded-Encrypted: i=1; AL+hErE+6oABrbhsPxiiV5iRf9jS4gyvmn6kgn74tvnXCTPHCQcw4opiCXayqz1bEalRCkkZXgphZ5xd+7d8@vger.kernel.org
X-Gm-Message-State: APuU4Z9m6H4kq6bkkEQhHMELPlSKtKN8h9ufG2E9JCnN0zUkmZIOBpHH
	7ufv1xTYnXFkosQB+kKZ4PIJRpYOJvA/Zd0MmoaWzQim+NAeuMQA/Qbn
X-Gm-Gg: AZFdTZdOkjkR5T0EbSyF/djVMH78bWQWm9Tm+mtss45ZwZzsm4fp4nLPyIZSDHgwHfn
	e3S3djiA/yq5CXQf0zzBg1FAyIYmWRqPelH5kfAWX4VwfzImKdLtr6eTwNmnXm6/O00JvG4NLis
	jdy3lKgYd6QkwxXFL/I7TIVJ6kJxTSgbR7wJSmCgsfPzxitV3wNFM9K1SiFO76OVtY4uLuJfY4a
	zgw8mmtD/RAzSYRa5bMucVDkNKKzffnHVg9zcZ4WUFAs/47xAF3CTmAu5guQl0X8jWIYCb2b1Yf
	lLVfDu9anqddlowCEyIerwRBo7a9DTFoicnVEmbpWmkKJ0X2gPq6bW7OSIFFtV2F8sZTFk8q/9n
	Z4tjKAc0kpBCIL3VUsTJFM5ZlDzJvjgVTYJaFJ0/4kyrbeZ8JONW8x62ftRZUkDgWqGW7o8cmzo
	LuUDnPCOHVq2xwq0+aKEfbSvsEEVa/i/+/dD8v6np/2ITLDleTj5YRLjK3UvVVO4bXj8gcCv6an
	vfJ2pE5/G+Zq08O8M5ChED82EFUMik740r/x7/pOEEtVGzmWJdBecm0AGV0fmSbHb8+9//d2Zur
	mF+Ypf5Yy5Y6uZdU3jcz5XMhcoPySu9EYNDvg3O6y9WTFKOSFmY=
X-Received: by 2002:a05:600c:6d56:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bc0ecc7b1emr76082355e9.4.1796908105760;
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:20 +0100
Message-ID: <20261210130821.2029783-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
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

Add the compatible for the Luckfox Pico Mini A, the Pico Mini B
without the SPI NAND.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 2f72170516bc4..ab3781dab363b 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,9 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
-      - description: Luckfox Pico Mini B
+      - description: Luckfox Pico Mini A/B
         items:
-          - const: luckfox,pico-mini-b
+          - enum:
+              - luckfox,pico-mini-a
+              - luckfox,pico-mini-b
           - const: rockchip,rv1103
 
       - description: Lunzn FastRhino R66S / R68S
-- 
2.53.0

