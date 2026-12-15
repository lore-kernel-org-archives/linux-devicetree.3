Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374344;
	b=h3CeuoNW+k/8j29HdLrWXmb/paT4ZorMWkqvL64vdn3Qyp3GXa1wcqDhZJ98rWCpMnvM
	 TzibYplkXgax3DTAzbocO/ckxfkRaB5zRQAWyXG1cDz50JW8hJrWtYGGjOj/BcN0y31Ri
	 YB4OBqwC17mY1SOZ0+6x2ITcDqTbaRJgIfK63Y0c+Tfte7uifcZiDfWjD5Yx4JDp9Q71q
	 hrHRVXXapJwNDKblJwjSI7SulELzzpluGtBNFrph9z24ruJOkQ2TZc74snVcJco61PGo4
	 VJ2c8kc15nnuiO60BCwNOvC10rbJ71+QuycyhU+k5hTal6nLZQ6lsbAH5tM9JNWZiwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=kyRon2boJZztK7fD/ZTsfyZJa+VJlI+1q9S50U7O4KUbqYS8UQZKe1YhWB3n/azaMRq3
	 YP8ARJv041DAYLri9YicH7qYo8cIESZGg/R/YMuDscovMMqRvSXVKqOsI6Mzk0w/MGHpl
	 D4kWwYvR0+g3EChTDyw0df3w0u3mmR6QZviJSfRDk/zh0YPn06XGcsr0MGNf+hf5MrVWu
	 6Cqb15Cy4c4jMmdFwOSW4cwj8/OUF5M51qjkx5t+no5YOTr+66NuRNuG6TeOZ9qKoqBLu
	 Z0LsRGmktCACBQSm0DuYpvzt0mRTi+7B8fVchm2osgDrraZ9EklIiCjwAavLIxvtomQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFFsZZT;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8717606A331
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8717606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFFsZZT
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so11580425e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374342; x=1797979142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=tQFFsZZTY3aYr4/MkRqYKsYZzjI8pijOIiRNDe10bTI4ronTpm2aZc+xZVlupoPPOa
         fliMiJqzjrh9npoS8jxt1fZS3NIsrHaybNAqXXgWkmaGBjTYmR8g4tu3VUvYcka7hLCg
         Ey4WH5npZfFgMBeNdnHEd6Ipeh5TeCTRt+WyJ/KYj1r8PShX04/dKfshn52s+bqsOKv3
         8u2rDYRIcsnL7TjHfvot1grftweRWMN/8yAyRADE0rONX7JL2X13ZNKZCQb4Uu7zZr9/
         X5pbK2X/yqNAhdiTx1cD1fHC2mxQEn62oSySoI5DeSNVgY7oqo6xGHG+qpOFOI7tSjsi
         9G6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374342; x=1797979142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=YJiE+3yjoCHCbvQLmY5cAEa7WcJrU7KJaraq1xurfkTDc8vJ0Sj1ImOcI0JoxpY3CX
         Sj1PQD57cuvFHucWY7dIZ0GkdDTaMKy4ey4gmg1a9l21nWIIiIWpah1ZelKTTvyzJRQ2
         8aklS1TKFY+KG91MgO4DS2yUK+ExZOauno+BohKicG8krOgR3qwbUtI5GDQb8oiJLy5u
         gRzx/5luvs/H1HLLKLeEabmPtO7JKSeiNQ6LnsDbMODPX5wlKHVk0pOxIeRmPRPRFTwt
         ezmev7k1xeOZWtHlX4Zz/OWGkGMDJSSWabBDazE97JIom8oevWgfuAqcNQhn2IuFgEfH
         gZEw==
X-Forwarded-Encrypted: i=1; AL+hErH8haHNviW/OAwst+FYmr1sOozgaew8NAI+LB4jpZIFlX5fm3G1CM8Le9hsGPoEBW85qjQSFORM5+6v@vger.kernel.org
X-Gm-Message-State: AB4q+uGg3wcIuY/yXhNjLzmwnFH9HsdLtNVNx0YT1SPFEwlEKZpkIEUx
	uQ/TNFRknXw44rCNBSO0U/v3TLRTulz11jYjCqiSW5qMUIQWuy/sLO1i
X-Gm-Gg: AZFdTZf9FOSg1ivR0HhsokDZ7CGkIkXuvKCnSu+wkx4PuSJdSQG8YdwjmlLgYQIbt3h
	yvEB5uJ53+Gv6IjRGlzJMWRBaxBKYBJtOMOE2ZZOtt8nWNMftDtOSqwG+cfG4XgVCawm4nP6uIy
	Nn4bvs0dfr09lt80oCnG9YJgXLR35ta8vZY6OArW6YStrjReV9/oolx48DTZ4cPl663nb4TTcqL
	f4Gs1E9+4T91XwTayn0J23X7MegXW5x7TlnR6zXcWvLNoira025gVogRmKKKGUYBGhUpbBcNUgb
	QreGtW48SyBLNHWrYEGi1C0XruogOfxgEn6lpRXP0etMSqSJZX9ufkTHizSlFcQIL3JS5JRY5fs
	7SpC4++n2u9Z3rXjwzQWpk0jSTjZzVPwfY0Rs/Ru6zZVx1rHzOIEUZXGqeD9U7g1pIYP6DZYVXz
	CLtx+/xkPj3jEFZa7vVaLm7niR0NsvDw3wZ7bLviJvsm0LqnC8T5go8HSXC5Fi1JGrXb7v+ZAPv
	xRId6Uti3R5vHB7gzEhhgmCIz/sMMe8GpbFtEP8lnvMom3tYYEM2PB3yo4+JuRXUKlMALgHkZuR
	RuvMbOKAQVzDb+VFPTuJ09DJsvPfUaMiWXkz/LZopWtqAefV
X-Received: by 2002:a05:600c:1390:b0:4bd:8de7:2121 with SMTP id 5b1f17b1804b1-4bd936cbeb4mr6556085e9.30.1797374342281;
        Tue, 15 Dec 2026 14:39:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm83803215e9.11.2026.12.15.14.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Tue, 15 Dec 2026 23:38:55 +0100
Message-ID: <20261215223856.177803-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1

