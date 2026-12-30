Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604820;
	b=Rca2Rgln/UqqZzhAjwRXAK9WWNxgi28803zW6knoSuJKiEXVfQdDYaFnQBxJbRDxBijy
	 H/rLb9y765Dnib7Suq94w5asS+QyyKrsmQ3I8o6b5PpY2FeBJ+cgC6t/Ah65iYsuPz4DH
	 o7DSy6ZKsSGdM9SuKwJ7toUpV/IvfDAgL70QTVrwKms77BUoXQUDQtvOzhBPbjVUtSDwc
	 Qb9JFcXZ+MLaAzOX+tqlqZvLgIFKk5HzONdLNNxMcPTBaXT8xXuaJJVNn0LWQcTo1Gvzb
	 iIwQkDGh6EQAArhhfXezQUIlMLvrMJMLgtl1EbhgVyCh5T8PvLqyt7lwFmB0eV/5M5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
	b=S7sn1Yn3vF5piCMuCLwBhsQaHkiQ0Y/1x+B0jT6HxJraZqtgzoWvM2LPuHNt4UF1xDkq
	 EW/YUD5MaFf7hhYS1ckMMYL7UbWEodo6Ac29pWdYYK/DqxQpGhx/d2+u6gUJn7ihzL4Hf
	 EvQI7+s0XOcb+jLC7Vf1QLos7niaD06PcWhFdJCKCFKLr0acdidwFulGZNPiNnITLFomO
	 lJcMxFdHLyguWDmIYFWI7pgsLgWbaRkwB0Hk0H7lO2SDO7b/ywXNezGQS7D1BXCv2D8Wq
	 xgtOr72u6OLurUeO2mbD833iYxKwNahSjgi/U6d5cffk7h9nP7iIfLtp4quCqKTTdVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARs6u7Vr;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D490606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D490606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARs6u7Vr
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1666543a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604819; x=1799209619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=ARs6u7VrXNi/h+f1iqgLMv8Y9EUktlUaQ89kmnjmNICZIWyEgWNZEpJOgIKOXeqc+E
         nrr8Or/I9QjIT4HsMvdcqIXqc/2O1desIGzo1Vqsmup4mAp5Kqqlg+WR/QEsThtaPH/R
         A5tvpzxCmF2GHtj9naT/eutspCRG8WQMaVzO28QT4g/D4tok4VZEAv8azjG1387kNwP/
         AiX1L3Q1/3wigGJ2QgeR+sKBm2qovrWGmOztzlT+g2pwhmZCqsnfmlP9BVS/lB1iBTbb
         C8T/EdBcefvTiAoO7vxY8rj6F1kwXKpz0KccGqL+4XhW29JSsd5qqRzhoKGI4o/vXdAh
         Xu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604819; x=1799209619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=qfeBtOXXFXnrw8lWRghKO66vNt46yeH8fRZRpObvQKgDYE1qeqj/blj/8TWvubKPSs
         zACKTK+0kSnuXijNx0NczBThkw/YPj+lyKNDaSsYXxND4ZKbb0fsVbMtrG1xi1LExqR0
         TEJPZgGqsjPC9VY0KoYXMALJJ2+rYj4o/BtFm81PprEpqFf+P06z9WsIl7Gc/hRL2x08
         FosZXt/kk44HmYWocXTv3Bi6P6GNQKPSvsXz8ylpwxFrIZzdPKBW+bFAz6yTisABpFZw
         E2vUcbzTbIhXNQzg7h5EkDxWHRPTWjA90bbtqP4rBSTAZtiHYxwYoCG1wHcsraDFM8SX
         d+/A==
X-Forwarded-Encrypted: i=1; AL+hErGxEAizvIAu/cVZ6Jen/5RtTlUUqoR3bcJLy0CrlvSjCzYeNXbe9JewWH1UvVCooedQNCYUFOxjmMe8@vger.kernel.org
X-Gm-Message-State: AB4q+uF7bD6hs7ixI7KUzrcrn6BU9mBLReyJHDxiRbrDSp2zzbP8f10I
	DDxYenA6dKoov3nL1uSNWdO1edAXyQXk7RB8sXNvaYoQe3LwMpsKAd2Y
X-Gm-Gg: AZFdTZeOj9837Q4hZUpxx0R3kfQywx6pRFKF06P3gSMyv+nUfDNb+VVfQ3c603Fj+eq
	lQ0sQ5tU9x/7W2od0Kyi6YCAhaUGmN/lgBvTDg3YsQmPaQccMYiDqT0RKBKX/CCmfTynWKgziqN
	z+K0QHpQike5h8JWLjk+U9U/HKF0MuXG9eNC89pNVU0ChS0DRqIZF2ZAPK8UzX27qVKXo9gbEQD
	6UeGXWhJuD6fbhfMT9IZ8Tt0Au7GTkbEMmfj7jy27n0Rg3fAPBE1oreNGhtREtb9fAvjsd42zDg
	Bd1D5Y9p5+5LbfajERD9OwftFyXpanDW54bkTUTwz3TSHmdzvNENe63dxbX5/VhcBUY5sUZja0x
	z1YKWQ4pTWzqJnX9g/PxXAdGAx+Z21juIewYh7IHdM2m15g6OZG7Ut/tKrS9HfvLl8JJ6rTW715
	Le1xxbYFVvG59Ob+eWaP+e+G5NdXSNZ6CDrinx3JQuQk6AZDUBHqJqnbWZxCJdZWjd/Yt6ejdVN
	z7VNb9moC2gTjW5xU+T7+1YjtJZQUybF5EqlGbSFaTppMOyUjVkXYVyLcvN0Tq9DE0TK+rundFS
	rICzZau8mgExHINy6cklZVYar+GX7xe0SmALNFevII9fBOqdjmB36/w+zhQ6abxcXoITydcvsv+
	Ba02UeatQOboYh0YzmKB0y3efZ/pPFpT2suOhbNUad/uPEolUqDT2X7Dh2WlsblvRe5YA6lT3MO
	/ULqTzj3nQJqYd
X-Received: by 2002:a17:90b:4c81:b0:3bc:787b:30bb with SMTP id 98e67ed59e1d1-3bc787b3225mr7588803a91.42.1798604819450;
        Tue, 29 Dec 2026 20:26:59 -0800 (PST)
Received: from localhost.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm57114051a91.10.2026.12.29.20.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:26:59 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
Date: Wed, 30 Dec 2026 12:26:33 +0800
Message-Id: <20261230042634.107495-2-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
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

The BMI423 shares the same power supplies and interrupt pin configuration
as the BMI323. However, the two devices have different register layouts and
are not register-compatible.

Add a separate compatible string for the BMI423.

Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
index 7bf8294a8f2e..468c4880313d 100644
--- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
+++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
@@ -17,7 +17,9 @@ description:
 
 properties:
   compatible:
-    const: bosch,bmi323
+    enum:
+      - bosch,bmi323
+      - bosch,bmi423
 
   reg:
     maxItems: 1
-- 
2.34.1

