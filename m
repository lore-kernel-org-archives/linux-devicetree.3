Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619062;
	b=v0gGsHpRiDhwCAC+zr4BQdjs8AWEKGN/YVVSa1+aXF1bm9UbxMJt+H631JI+1AWCjbmv
	 58iS+vtg44QlPVLYpWyT//f3eSR1Cng/zA2QIbA9VuvSfdM//ITflja/qU3rM5A78DF9g
	 +2e8Rxzea7gxC094HZRxS6ZWuSKMosl9DxZL5G3/6Q1ntHI4s26KfDqMSzJQw4Ct0NU7x
	 wmVSqfr/tULsQmHLakBEATBd2XpZZPAsmAdyyxZVp63FlPrgnCZa3Z3hQ+lur1BVP52tJ
	 fnQzqCqCE3GdfsmreVVQw+7N7rNSkKX8s9gb20Ax1f6eaDR7theJaU9exE+K0I65giQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
	b=fA4+zjJ48Rv9cy5duMqne/S+aj4Bi4WS+8uC4YNP0vaVgaGZp7wQqztHGrWWQoyUyLdB
	 RBywNkIZhsBL32hfPgOFhaWgx7x3z6LMw6j7sPpxg7yf3fJtr9+lIfXGNkVsI/peVMBdC
	 6InTS8IkVbRJBmtSnztVoG792xQqqrEjSUHl55AQZ15ue+Aur97gyTRhb0iflLLmoY8M5
	 g4fcUNDiu94OBTOSVAMU6qRxMsTx3jDfJCDcUqBhpPNh94Inrdga0BxBTLjoEPeabE0zn
	 rwBTPTcTdGCwGIpWg/sgIZ4n9KP7a7unKsXG2p3MZBmCdPuYm1A76GlR002qapih1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fbX1/8H6";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C42C606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C42C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbX1/8H6
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5a104417eso55791015ad.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619061; x=1799223861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
        b=fbX1/8H66Uzhm3XjlxN8gfCcjNLdAa/s1xgKeahlJuV3ZZzEyTG56TveTxeXajXpma
         UCzZTP44RJv+yMkmELCO4gDk2MfZPJGJ5cdvuvE7l+QeQSprn4t5r9LXSFaoFRmIebFf
         B7P6NaNpA+WFoZsKLnXT8UoYrRkLzUDjURmLVwI+ukg6RoTtwUyx80+7QxkRWdjKK7I1
         gBVc99ROX4S/MepNm+JPIuHpcZwziybmJA2NESrculWiSP94yEd8AsdvxeURSSp0ZM3U
         GZAjatYAOhFGdDhMCzx/LasLMsnNLN44SRFSuv+Oq8CdN21b1qz/ZuCsPIcu0cbh1RGm
         eCWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619061; x=1799223861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
        b=0KOQdEU8+boWW1N9ud6P6F8g+za1sVjQgRdJu489sxYEcaCBZuKAJ44mz3MLuusR/N
         Sw4MKC/481+zRbVJJz1eISjyuHKAuqsherl2H//fhESgA1ezUu6o2LlPU+z1C9PRwwNx
         TnvS9twJrQt1IOyftHa3A/YB+x8vc9ucgV5F10tsX/ifaH53JmHqpxsuCs6g8pyiEZxl
         uSNG7bXO/PSXwAfXRfmNegj/sDzoz3nH8Mnzq1TqxKt72C9B9YU8KF7sB2/SnakTdJsg
         mbvom9IvnQqt15IhFD/WR1wyseGJgqDcj7txIAQYOiLSFcMeNR8k6tSp2p6EF2fFCeld
         wyDQ==
X-Forwarded-Encrypted: i=1; AL+hErED3OcVZl1pmro8XxZdNzbMF5AvvWxWUQAgFYLQWtCba9Cyd/pv4HiaTJ9VgeKxDH9nRxkurLmHUxTc@vger.kernel.org
X-Gm-Message-State: AB4q+uEhhViycS4lfIjuvTit7q928w6m0mr38+19EsHVBWOCKpT5f8n2
	hAyb27hMAzHhSXqjxg4Ky2GpyjDgtL7CZZs7APTjfmx95wbyb78ECcfs
X-Gm-Gg: AZFdTZdsg2/tULSx0Xazqnpu/ZQUVx87mNv2jIwKdubFQ0knKHDGRAGUrCJI3UDj3uI
	Sk6ZPUIibxVpQW/vgzDd+u/i6QB2iLN41k/VayMv5C3YR2F/hIq4Zj4ged2GhbhssI40x6W03lF
	QuAISR2Q513ycN6MmbA7lgSZ3lIaNpAvBLuWDBxCSvqnbeERfllSJgyxKJcEl/brh/Z6/BplQdW
	hJ3b/HxDGnVNY/n6UTFzaTeQbeKkGfwMsDZqUr9i9jVfQ/egEPPnREv+q0OnputG3APqwSRgTgE
	r46bbok2U0f9DwX+kZzUVPq0pWL0kp+VlOJYDgG4+zTmwj1kjFJMc3vlgoscx7QilUHeN2csHiz
	L40OTRT2mI7Yy76YDB7LL63npQlxkZYyGRLb+vvajvx94NWT4fbB2Y6m4Bk+pljmQv3RVky036L
	82yM+UPZAaFuL6VkkHiXq+rk8nNuGgCS69mQIhIFM9WGaGw8Btf/Wzx5xb1u9/67OFHdOOsXgF1
	C+4wJI4wEQSu5VZByJKgtJ1E5LM0zBkhxUvvFquzSIeKOaeMHTjtCIaJm8r+Mw/VQXFT+ehytIj
	RYbPMzhocLp6LRutIvR/z3ltoL3yWWf5O3tVQl5RmHVgj7DeI2ZqdHtTJfxLm1sQoQYrpF0xwK3
	MWelh0mwaToB4JeOn+F4KxA==
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id d9443c01a7336-2f77225aca7mr149012945ad.33.1798619060794;
        Wed, 30 Dec 2026 00:24:20 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:20 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 01/12] dt-bindings: iio: accel: bosch,bmi088: fix interrupt trigger type
Date: Wed, 30 Dec 2026 16:23:22 +0800
Message-ID: <20261230082334.1664618-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer sets the interrupt pin polarity via the LVL
bit in INT1_IO_CONF and INT2_IO_CONF.  An active-high output produces a
rising edge on the host side and an active-low output produces a
falling edge, so the interrupt is edge-triggered; the Bosch
BST-MIS-AN006 application note also recommends edge-triggered
interrupts on the host MCU.

The binding described the interrupts as level-triggered and used
IRQ_TYPE_LEVEL_LOW in the example, which does not match the hardware
behavior.  Update the interrupt description and example to
edge-triggered interrupts, and document that without interrupt-names
the first interrupt is assumed to be INT1 and the second INT2.  There
are no in-tree users of this binding.

Fixes: 14aae60174db ("dt-bindings: iio: accel: Add bmi088 accelerometer bindings")
Link: https://www.bosch-sensortec.com/media/boschsensortec/downloads/application_notes_1/bst-mis-an006.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/accel/bosch,bmi088.yaml        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
index 3cb82576d758..13f6e3a08073 100644
--- a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
@@ -32,8 +32,11 @@ properties:
     minItems: 1
     maxItems: 2
     description: |
-      Type should be either IRQ_TYPE_LEVEL_HIGH or IRQ_TYPE_LEVEL_LOW.
+      Should be configured with type IRQ_TYPE_EDGE_RISING or
+      IRQ_TYPE_EDGE_FALLING.
       Two configurable interrupt lines exist.
+      Without interrupt-names, the first interrupt is assumed to be INT1
+      and the second (if present) INT2.
 
   interrupt-names:
     description: Specify which interrupt line is in use.
@@ -64,7 +67,7 @@ examples:
         reg = <1>;
         spi-max-frequency = <10000000>;
         interrupt-parent = <&gpio6>;
-        interrupts = <19 IRQ_TYPE_LEVEL_LOW>;
+        interrupts = <19 IRQ_TYPE_EDGE_RISING>;
         interrupt-names = "INT2";
       };
     };
-- 
2.56.1

