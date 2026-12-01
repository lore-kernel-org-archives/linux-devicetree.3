Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131189;
	b=iX65Dmnr3ax2+1Zhr9OsgoVwlfLd27nxJDGLK+1qRyHVyd24WqxuUF4OlHWaJ0Bht3LT
	 xARuieqAnr4x85Kc/T4bjogSqk66RDBaIJsXQxDsYjUCqXn2ndVUbYp+ENNo0zAE7lXaj
	 WCILn6SwGfrz9JTVkeq/9gIfkR5GuQNJ2rh2AA5mDdNn7XuszxjIjE5nws6nWqzrVrPoU
	 CSFdeAvg4DZTZTRY96mspV2n+GCrw9rU9L4tkOdXzuFy+lZb6Jp7otewKSjHfENbGZsQQ
	 VRrTZyAYJqzRVIWbCwnko5l9lmVTIEL/oSiTH9ABqZ0ILm791RnxSieFoSnch6yYrAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
	b=r8BU/AZ1X4m0vNfu4OomMZTwfxY7mp8n18zyWstUhdDzf4kmQ8LnzaKsDCYB0FnCGqbO
	 +gH3NiDUFGkEvwJOC8rR5IrnjdT7mxipT2DM8lyNRsjwg3wfKheiAkXvzvtOGRt0zlA5I
	 cBQKw4+Gu/TUyqf20RmM7DX1VivnDX37hvxK38q5Jy8h8L1ucJwFWZ3hIVqu2KAxlLgqh
	 4DF6ZfgsQTj0ICmd/bhlFVBgU7WR940dy5hcgvhuDa0HjwBtpIQMQViNGQVFpGKfK+1+Q
	 WtL482henxGz/kvUWsSnSoh+mp33yC7eedI8FSYUAFawPhnSBiXlmkGA+hixRflz+6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="E/Fb1TnG";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7D4606A337
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E/Fb1TnG
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51373ae637so886926366b.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131187; x=1796735987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=E/Fb1TnG8qMQsZ3RRM/PPyB9i5hD0DDmLChpSKyRPzI33lLXPbsgz0wleiGk7gABUa
         8bJCEdc+JiaOBTNb1V1kH9BXAu6c4KQqv7KsC2N0ctbZfiWVQ94KRIidVgtqNXQ9qXgn
         7l2W+conRqadtlTtT1CwnNYYyXCiW1yAvxN43xUxr2kR7omyILT0FV4kXRzeLImcYlLC
         FU/zKm9LkyMJ5M8eTjlO+n6JTmn1AIhFSrHQgwNG7FyxgTeA9DJuQ/7BVMxPu2iVFbA/
         C6jaC/KKb7U1K4RGow1W/mRJZ29JfDn7okrVn4LZf6PbpJ/VO6r65sJcicygZdMVR738
         yd5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131187; x=1796735987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=HjCXJgKCjJqwKLdmldq0FZlWaumlTy/syENYeaECT5cmCsAiwQlJ+ssv/9Fxs5x9eu
         KednWXucmKaADdH/9+F8g4XW++pm1Ts2s+xMfwBpkLqtODMxcq66qsSTRQO4Q0buhCD5
         V6t+wpzrxdbjd91d2hC19isldEhEgbqtLDrqqcKJ90AFSx+YjMaRCyTQP8EQnzY/fXze
         GiRPn9ZOE5MfTZ9u55OpEIRX+c45AK/xcQfqZLl4fDmJwdy5833CAJuCMaenHxTkBmJR
         wSAL8ENZD7EC5cOiEq9pM6YfpNrU7EL3UnURL+bzBbwemvuzvhB1TCpZdB2ns7MkSDXq
         zXpA==
X-Forwarded-Encrypted: i=1; AL+hErF0JyeAPJH4NBR93Sxj8BeFw2E2l8WyJ+Glx+v86z5JAgAZbMMavQApe3E71ymHP8KPzaHevnph4faE@vger.kernel.org
X-Gm-Message-State: APuU4Z+td+FTZ5kn1gB+upV1CaK7oFGQslfGEyGe8+69Ir/p/XbzMywg
	6FAulAMTx1eG+pxla3kBN74cx3Bpcdv1gKmKtFNOcXSOyD+s5i2nlLaZtIXQCKTdzb4=
X-Gm-Gg: AZFdTZcvW2hlfLqIc2ogM7/TB8vAcrzhjeLN7ktaP5irXGReMcDTb5rhxJMKIV2ST90
	CCEf3kpQDw0mPjtkSk6ynYA8K/NskiEbkCe51KLLFeRD+KVG0KwU3+1VAIVooVkUV9JdjnfLcig
	fGQKKDoJP8gzUP/U+2UD2shNvI2221avq2qHgPcyem8sQXzdpxb+zGp0b/7+bQEdaeAThCEUR91
	t03nPqpZP0qmElOiibxeWvnBAaek0XPCHb6qRKGdD/L+DU09U9ypuq+q6sCV+JvW86/VcZqgfUg
	r7FH3cmU8dWvfEEKTsiBYrXpB9Fn5qW80tA0Zllm5xewJcINQqrr2mj8mr2Ln9UWVAFdw4KAfHw
	e+UOsKLTtFZtnliJPouUGOTYn6Zu9XeXqRkoES4Q9MX4VbPPmRo5a4s1AjOVGoUs4pJ4+4mGgze
	nbQ+h95Bv5xf75ijtYAShvjjldeUuPYT79vStmiwPWuBJ0eztPOwlcAOyUyaKHEgD/46wB7fcAx
	T67ondNx+RuZ4lFbhCcJMEwXf8W+38dTeXI0DpoFoM/94GVeEhjChPqACkT/MoTYKzAR6KgL+kZ
	hP8GIgZTX+KIXtDXqdLuQWZuN4tAimhPIwB4rIZI/2Tet/BKEOvNlcaZ6UVjusyG7/AgrvctMjl
	+xiRW4IMysjX5tqoaIi552D/2mDsBZqBzgUPbP7A=
X-Received: by 2002:a17:906:2445:b0:c51:257b:6c3e with SMTP id a640c23a62f3a-c513a84d6dbmr2365707766b.10.1796131187585;
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:45 +0000
Subject: [PATCH 1/4] arm64: dts: exynos: gs101: raise critical trips
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-1-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C.

The acpm-tmu driver programs the hot trip into the TMU as the
temperature at which the hardware throttles the CPUs, so a loaded
cluster is expected to reach 100 °C and to exceed it briefly. On Pixel 6
with all eight cores loaded under step_wise, the big cluster zone
reaches 101-102 °C within 22 s in four of four test runs (two boots,
sampled every 100 ms, load stopped at 101 °C), leaving only 3 K of
margin before emergency shutdown.

Raise the critical trips to 115 °C, matching the temperature of the
final trip of these zones in the vendor kernel's gs101.dtsi.

Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index 5ca8360ee97e..b81c332e6c42 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -46,7 +46,7 @@ little_hot: little-hot {
 				};
 
 				little_critical: little-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -86,7 +86,7 @@ mid_hot: mid-hot {
 				};
 
 				mid_critical: mid-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -126,7 +126,7 @@ big_hot: big-hot {
 				};
 
 				big_critical: big-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};

-- 
2.56.1.839.g22a8290db9-goog

