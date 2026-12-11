Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997529;
	b=VE9qQ+rBuUWyRsaT8d/g/5BalrTEnDn6pGQS+6EgxAH/Z/TJ4U80ahRc8Qx7wiU+u2ds
	 j4ettkqesyRd4m/M4yvVvw0yIRUMftjizWTaIRhoQxY9C1IHETqCiHgsTZIjjq26IgC4E
	 YYqA4ZG0VQlq0ZsRkFkozA9wl/CjPHO3bJ3i2J0hpVu3tU6Kuh/QfjlRpdRUetXM3FYKz
	 D81AdNiQMsZu+465asJm5cClKJqkDfmll1/7aePPKcUNR8idIM4mtpGD+aSI+cvWhYPcK
	 x95sdv3jNpbCqox4WDe4fvpJRpJnFJ504JNAJvmZqblzYu5b973Jrxfx9IyRBNJMfCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
	b=Dtibo+hIG+Kum4cFxiAQnpKDOBkPGcZRbmwVDreeCRIGYGOs8uA9M0UKZm+Spq3vAXaB
	 Ke5C7+qm3fBwpLN0RmBqcBMM7axfrKmmXQ2xE6ZRKudtE5GDEgBUkFpRuQe7cALKSQMNu
	 dYDjV0U5JGcM1xus42aUwsfN+X3v3LvZDSc/7gHMkaEu0XfXqF2xp/OV653BEdixsmcil
	 0y9GIx5OKdFazcyLp80Ix6qFfpJAPJJlona57N8ps5GozbnbOlNzmd4Hmda/Xk22yBRyU
	 4dsCWvA/KGdfG6VvXywP8h9Hukx+9vfA0x1W/pv397rjGjjA1vNg76OhUeBfguwSDDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4m5DQc+;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E7E606A685
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E7E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4m5DQc+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6874225e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997528; x=1797602328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=u4m5DQc+/LRemo/CHMyVqkwI0FGC9QRGEi/HvlRC76BrW2sAel2jSeu7Vtl/sSXswY
         UawRovrooWMoYIOcLxZM56IXFVvffMtCcJXk9Df9iopW1fOl3t6Jc65CuJlTbYEjQ1jq
         UidiTU/R/FMxzBCpbA/1cgQZJC/ueCd53q7GLwsli01J15QdtnJNQik5dGm35HrTiwd/
         bcWpUgUsC5NohzY82Q9fsuQGZGKKuUGEtUV7z6uTpNEBehuNaLnvpnASbnA6v+OoSy0v
         LBWyLkzqLUwUtVHGOYDm/u4Ar1oCZUcB2K0i3wAIt0MgYs9e7dgXJwORP62wh+sFACPg
         ki6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997528; x=1797602328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=0LWLJp5K7lEhFOecGqrBJqFNajy3tYa6zqaJ7qe+FldCbCJiORPDvNGYArsQsGzqKe
         AsKA1QFL2HP25eQTqt9zLLR2VL2KvHeEmFm4/qlIY/kJt7u1RdHbGas6SEBi0GIO/cRQ
         u6UVBGcGgRfx2Op25d4tAuJE2+94kAgSb6AAejve1+Qw3/0BQQqW5qkThOjibngey/Ec
         H3D079jAnoLVn/Kzj+cGySej5KRCRdqj7OG+zbBRoR7ECiM2xAs6BY/ZLxRnmQOZHTXu
         PwKOOwzjBdR4HDjxpIKnhHu9nvI2D4JXUAPimrjUxYmDpxZeeZKueqz+SBgSHnffZTKa
         c0iQ==
X-Forwarded-Encrypted: i=1; AL+hErFLknLz34kYztem7c8mf4OySiNGs5j42RQYNXb/sXnCTLJy6HixjpYPSSbAOVclUS1NIy8s9iItQ/rC@vger.kernel.org
X-Gm-Message-State: APuU4Z/hM9fiWTfpkjWRBdgcZylnUo2FXgV+hy3IuUJgty8aEI18YTGM
	e9F079mCkxJxIEBKbBnwr9XluorJtpqueuzunqTkHab/AuRp/LaIIHHR
X-Gm-Gg: AZFdTZeoOud5SV/SEdNFlM5M15r+WX+VjNgrO/Ajh8/U4jWmh91W2CRnI+IQPHNv/X8
	hYNDDR/zl2VkZ8JGqLoY8D0wnim+7tRAZ2nm5t9bj1Qs/WfuoL8Xn3lrbQflae9an1YNNz9zwtc
	2hpslrQKsbBcNI7Q3Fc/VXB1tlRfRM22aSJu0FqClrApoRETL38zPIPoifJLoeXUXwG33sS1Uec
	sl/u421sniZs9sKY9f9afYNUQ50stK+hJML4UvDe5btlFtib3CFGUIadehx7ZDOSUbfgUmCfu1b
	kr0PDmZYWhVVDRMFTstmZZJsfzxh/foC/rYVfJYMujDV8+vxx5WCnCV2ZY9i5wxfBUSw8Zt1bB1
	FnjUizhOo0ymhsQh3/P450kGTt7bfkvYFS3N7Uuz5PwzJLyTtlCpt3ZYrwsLgN2cy8+TFy9bvWf
	UenLGFYWOTHZocuMarfEemkTj2J23qLxvXpkLnqZ/Ij1n5Z6QQ00QwfuuP1wrHOtWIiBmqy4eEM
	DrLjRfplpZj5J5mhedSVaN4NTgF8Uq6j/hMCYvekUD61xQJzpoVJ3vqZ4cNinDmof1i9vlDNRwe
	8IQRIF0uw5PH8tiC7H+nknn6JpnkFS711pdeN0ZmP8vLJQLO3pY=
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr50061575e9.31.1796997527756;
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 4/9] ARM: dts: sigmastar: breadbee: Switch from "activity" led trigger to "cpu"
Date: Fri, 11 Dec 2026 14:58:32 +0100
Message-ID: <20261211135837.1216279-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The activity trigger exists but is not documented in the LED binding.
A patch was sent to document it but wasn't accepted.

The intention of the LED is to show if the system is busy or not
so the cpu trigger is good enough so switch to that to clean up
the warning.

Link: https://lore.kernel.org/all/20210923065500.2284347-4-daniel@0x0f.com/
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 71da10d9228f7..0f03f471a344c 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -35,7 +35,7 @@ leds {
 		compatible = "gpio-leds";
 		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "activity";
+			linux,default-trigger = "cpu";
 		};
 		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
-- 
2.53.0

