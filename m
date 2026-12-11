Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016354;
	b=Thl9zUnnh4nr9MpwC8gsLxGgrvo5x9pOmQGTpDOe5VERI+LCoUR8r/C+qVYRwBhJnuIe
	 Gpcjf0IifErUQ09QJbwh2SuhWpzCGW08qJ4i8gm61amUov+zBRg+sthIoblUj6ldIhS3e
	 FQxivMRASxwVQHK6AUNxXMBmYXKRQ3EXLcLt/vZ1FPYXG0BVcgnuRFAA9TkurmDlT7x/W
	 ydhHN+uAGn+EExv+c0zYuPppYpmoeLX5B18u0w2oC6AItbN4MiLtkDLcHZ+JoV0huxVNj
	 xs8osOk0buItxYAFFUzNbwTf4sqbTLT7aORM/yHWMkKPzzD0cQQ2Sp1O2d+VwCkdMHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=;
	b=BBtfWwh1VyAmy8HXspRQbc7od+Ci8PBsEIBH9mcoKTg7az85nAZ0OylK9PU801fOybbp
	 h6rrKH4gM6UoJfWKaPzUGBSsdJmV+Ivve2WVZsQ+neHaLHOgegpCmoZp+PUQQIeKt32R5
	 dykeUykzT04+Km3BaZ+8MBoCHC/EG3ZXaMlERLL+5/ue+5e8g6k+jEFJuJxN18oL0Oxfb
	 5D7n/65622EhQfZOgMUpB2tEtHLFXyiH3icremRrDOjV9aUcEcJtUdtoGXyefOo03jQ67
	 /+kSXtTErcvgI5q0ZaNEmannDs6NkNOBZkN5DeZZZ3a5UOO71rBPIDtThvHJeUbkCGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IWmdp6Jr;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833AE606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IWmdp6Jr
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so713112a12.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016353; x=1797621153; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=;
        b=IWmdp6Jr0/GBUzNAHKbmbaQk118T01nnys9Z8bBVkN6t9i9tt8fQIYxvuw5AzborK3
         hdOi3ooRP0at2A7XPJZv3uOf5aVTYYGRGFkM4B/6CcG+7Pet2TdCHuzkddACy73LpZNQ
         ajaSSJaOf67kAfbqNtXVKoQCWQihjCSpuFkPvasjM101geT+JD1w7Utqa61B+gPQuknk
         EsxUru4VottlhSGeuz/dxh3pFOQrf1/RxQJc/KkVSZgP9M9d8KAQBADX+kj1nwrwfTkt
         4ced65XY4QpI8ujoslB0HGM2tf8WNqFcucNrWKJZBhWaxs47TfsiJyPbYnRYS+ySgC8K
         BM6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016353; x=1797621153;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=;
        b=iKgXh6ZrHqWbMCvrhC4U5Owy+TANWVQ2wjBwrvLSeJb8A7Wq5nwItIhwC98TBnAwJd
         QuRBd4G2f8V9GJMm3p/5MlOWfUngZnEY8jzUzD5Ge7VXJX9LcEv7DlAf293P/0aD7qAj
         ZiSL14G55XJo1LE123rTtsKUH4FUiDc4cUp5LPRajbLXvKl7ChTW1fT13NtJpvuvU2Ob
         dBd9M0IkBytSzM5LSGvn41hPO4qMmwpS1ss9iaOhbIQMGWE/jWAM0yvuMAYMKkTvMKS2
         NUFdiCO06Q/nJAzOq/MxRSfUx1ntWDE2234FCc6TNd8xE2FhaDKfWGJIAu+XmvWNp/TQ
         WSXg==
X-Gm-Message-State: APuU4Z8HSG0j9qEuoBjGpyAkwV/EKiad0E+6Z+bCg+yJ0rmRDhPgevgq
	Wt+gWkWPSKoHAcqWLFN14+r19dgCH2ey/TTogTCHSbZMifKaBjfl4QCOBjd1mVCy3tE=
X-Gm-Gg: AZFdTZc01Hufy5ARDZQpFxL0e2xSinVxCR41w8AymPG+g2dcQBm4rCfmBa2xC23IWun
	1GxLFdoUXLA1ALCM3wmjF3hVJnnzBhlauzINarouS5mlOlp8caJToSuGXQvyDWCmiKLfR2twZ32
	GklSRT2Yo1lYkpohXBUwrHBbD40j44g4/UWblcn6EjvIdmPxwxn2CAtI0T26yIL3SruUJ/cAh3J
	dZiS9/ZCTSv6cNY6WmYjJ5rG29IpKXRkSrhHfZz6sXy3n2p+2Irt8tQWSfg+om/cy43leyVCqBr
	nvaTY51jaXyG1F3xQCyW5wz0oulqB8hIfIgDJ1GRXfXoT5ymVeRrtGUSfUIzFDaZrTL9CtIF49B
	8Xaqktnn9hwHfr9CZsQ3c3Hc3B6hEqYxW/PnXnSA/OU7Cb68lqO5rA5UmsLXNUQJo0FbkNZFlhI
	s096J4r/zWQVd9SId247EasXfCRFKXJ/C9TuNxMdM+gGwGwe6IeLzHEFg3MPaLgCLP1DP+cfj5y
	0QrcIHsEmT8InLnDHyI2EFtAkEnXIqvRqUwJlhtnW5Ryg13aRkmZoMLOqVNDIJOPrDmSPIMT3Q3
	Hf7dD0yoQhNyQDqktbUxvr5LAkOoOaREIEPkDzkvUuFNOlI=
X-Received: by 2002:a05:6a21:3b8d:b0:3e2:13e9:fbdf with SMTP id adf61e73a8af0-41f31f871b1mr3867733637.35.1797016352534;
        Fri, 11 Dec 2026 11:12:32 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce195c5bf22sm2175373a12.9.2026.12.11.11.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:12:32 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
Date: Fri, 11 Dec 2026 11:12:23 -0800
Subject: [PATCH] arm64: dts: rockchip: fix vdd_cpu_b suspend voltage
 selector on rk3399-firefly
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
X-B4-Tracking: v=1; b=H4sIABdLHGsC/yXMQQqDMBCF4avIrDuQSVrBXkW6aDJjHRWVpIoi3
 r1pu/zgvf+AJFElwb04IMqqSacxgy4FhPY5vgSVs8EaW5Ilwtg7V1XYaJRm2HFlxjAv6JGNZXP
 z5K5UQr7PeaDbL10//k6L7yS8vz04zw8nUFnnfAAAAA==
X-Change-ID: 20261211-rk3399-firefly-vdd-cpu-b-d02d05b13416
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Kever Yang <kever.yang@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1945; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=90RAaU3ulYoaPBWoRGj5lLatqnqKvBLIsl5z3nnYgxc=;
 b=kA0DAAgBWTcYmtP7xmUByyZiAGscSx/IX2oLo0IM6KBnqognyCKywwFygvGJCDtu/7Af4XWrI
 IkCMwQAAQgAHRYhBHuHRg4Wkn+p9b/xDFk3GJrT+8ZlBQJrHEsfAAoJEFk3GJrT+8ZlLmgP/3dI
 f21o0p9YA78Qsjz1FaeEy/0EnxxMN/7pdRPcdIefa/U6wDCpvISWl0APyzD3SqCqTwA6WkXyeaX
 wXiKsAPnnmy+REIYaQ2dHrz6EuNvN4alvcba1zf7tcmADlvA4UDssjogxV17eCzK+iLSv0VI5+0
 Yd+C43cKc9311mLomrSQyc3ad7SgQXWy8ITWBBJrDsOXlbJUqpjcI0TtP7u3H+Nucb7HZvI9x1d
 zAG5zds5QP4NtKC+2rGm9M1X/ZSFHKBOCBJVOqqlA+Fe6NMAvC6OmSqmKJE+nbvTgRHiHohjnIg
 8Hjk8dGByUZl0oBMY/F+UaZBjywElOVsRRW5cHAv2panKDW1wFfwuJ2Qs3Ma0lqrO5fycHe8JcO
 U4WRRCwBRGSKubAheuHvafpn/0teyDx2DF4zORCi/NPt2c+OXdAAjxto3Skps8ihS6WAQBe3egg
 SgXaXR2GfUdzmNPo9F950hlgJYnzvI8KXwltONNDZzPoDD0tVK/59o0IQVFKeej9Pw52RpERLrD
 IDp0QmnaYY6Zwutt+5ZMerQ/o8U5IcOkZgW7S0aFL9vJ/WknymyiDYD7/seHnKP2r0hMxn0kM2a
 VGmui/RAvQjUxG+IPGlxELKCdBsnH0o/xWULTxUzkM03kD3ur1IMzEWWw3e07dHhJIr7RMyq87l
 Jp5i0
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

The SYR827 that supplies the big cluster (vdd_cpu_b) has two voltage
registers, VSEL0 and VSEL1, and its VSEL pin selects which one sets the
output.  On the Firefly-RK3399, that pin (GPIO1_C2, vsel1_pin) is low
while the board runs, so the output comes from VSEL0.

fcs,suspend-voltage-selector = <0> makes the fan53555 driver use VSEL0
for suspend and write the run-time voltage to VSEL1, which has no
effect.  vdd_cpu_b stays at its boot voltage while cpufreq raises the
A72 clock, and the board hangs right after the regulator probes:

  fan53555-regulator 0-0040: FAN53555 Option[8] Rev[1] Detected!

Use <1>, as vdd_gpu does on this board and vdd_cpu_b does on every
other RK3399 board with this regulator.  With it, vdd_cpu_b follows
cpufreq: 825 mV idle, and 1.2 V with the A72s at 1.8 GHz under load.

Tested on a Firefly-RK3399 with mainline U-Boot v2026.10 and Linux
v7.3.8.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64b234..54967d881cf7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -519,7 +519,7 @@ regulator-state-mem {
 	vdd_cpu_b: regulator@40 {
 		compatible = "silergy,syr827";
 		reg = <0x40>;
-		fcs,suspend-voltage-selector = <0>;
+		fcs,suspend-voltage-selector = <1>;
 		regulator-name = "vdd_cpu_b";
 		regulator-min-microvolt = <712500>;
 		regulator-max-microvolt = <1500000>;

---
base-commit: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
change-id: 20261211-rk3399-firefly-vdd-cpu-b-d02d05b13416

Best regards,
--  
Kevin Hilman <khilman@baylibre.com>

