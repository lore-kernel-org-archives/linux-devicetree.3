Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700226;
	b=nGyPmMkzkwG01JJ1sD25kBynM1UVIh1GTP1+BGas7mdVyk9plOjeaqLXQ4fju7M/u66H
	 TPVYeKxDzYRDW0ssR5bN2co8zSwAu3LnG6Bv7pPFUCNN58jSj+yTNjL4TBdHZwE97Y/V2
	 CiDSuWXaJkYtN95jU+HfStlJ+LIc/FPzpH4SPZVO1z2mk8w8UKHBl1n3ORSUW5O4rtYYN
	 fM/MK8hA4vpvA/Wj4dnCNb9UCHfphegRbh3bMN9pJWCGtWU/Lj0PspXbxig8iuw/olBQl
	 LdxlQDQVS2EfnYjB7m0As8931WAnviu1P3uROu71YuEdWLQyKiOauO9A2WaHUFhxHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
	b=CN3i2iMYcKo4/dhiidfzrh+BGzdPAr5Wkh1xsSXVjol4HpFYrvyf4IkDnAwz951VZ1dY
	 MMuNgE4xTZxel3LgcqfOMT+aTG5wRvm/ibW8m4CBlIqDfFP2D0spAPcJhhQNpNAuzwrkU
	 KlN2SqOuri4G9J+4uxzLG2C0XZYBAXs5QPfwPShTVkGRozSQe9mbf47BiaN7hl68ydjQ7
	 kZ70BCL1B5OUIPjNHcMgBvITkHqd7nroQT11o61I1tlK2qnPIS9XThG5a46h0mQ6IRBZT
	 yk3aYjKkRfwmPOcAW3L5BKPM0RF211eWx6dJfArhp4EjjaWi6CQ/AG72bKuEIdLPKPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT2jnDur;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64842606A33D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 17:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64842606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT2jnDur
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1843932f8f.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700225; x=1798305025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=RT2jnDursPkrsxfBVKOPnr/jMypd4AyeLZTkLInbXpYbLR7NX0lYRxxnUhdEwYuAHe
         GoBvT75cnxO+SLu/cv6Mtpr5+lPrUToykaXBJC6iR9qauejeN6La8Ah6u6X76VCaFB0m
         aibH1dy3lejLSoDH20kHUZMCYHvNLhzIf3whNxQPop0kLhpG7q3gnWrRMbUnjlZpcWHj
         YhlEBmlgtK00y2CKEXIrq+GaYVz5DLnLkeQ9jlLCW/uFPVRPaWL+1dAzqSiWs9d/4zcp
         D4a39GdbDy9Vy4UnWprPbdYSGWrVOkrl+ri4REepA29F/rEE/LvV552HVDJj3ZFm0U0n
         FCKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700225; x=1798305025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=tSTckPgFr9ZXk1X8jLE/OLasTeOM6vSopEUdNIKC8Nls2RtTHWin73p5+bWyuMOaYA
         la35JM1A7edVlg16Ud3b6besvyr2tjNHTx1t0tTn/nxV74PvS7VIfvRtT9sirt58R5tl
         keMvW09vcQbzm4d28yV0ujhqStO2mIE/+B6i2XGkLApA69jjFHvkl22zGFC4BMa7Q4Wz
         +hhQ5AuFbtMMrf2MIPzCHa8VtU7XfRJtCo4Ki6DNus35U8srfplPf+5vdji3TYP92auj
         SdA/KouEF5UFjB+2RMEamNQwK3llptRte8EF7ROeuzASlDSBtvBnlze55jzl+Ob1yCAS
         JKvg==
X-Forwarded-Encrypted: i=1; AL+hErHSzgd6W+hKhpAyvj3G8eZAHps7pCJo8tPTF1oKTkRfzyA33muy/PB9nqPClakailXL7dXem0kcnQl1@vger.kernel.org
X-Gm-Message-State: AB4q+uExcjIFyHMOlrA9VCOOnv6visJ7+/1kOvQ5Stgw0ZxnrRYK0RvZ
	+8C4B1VY/NWRtXSrXzRGXGVXhXqL9N3x1V+nuFsBmCDDWYdKR9BmdZWC
X-Gm-Gg: AZFdTZeT/rq6owygeT7Q/Y2PBN8y8yVq1VZB2Na65pY+ouAj9lOkNw3Q2Qtnzw6dxLZ
	zpYjhhNw+YFYh0p2+Rt06Zjxq8TVCjx2wW5LPKopUzBFoBdhDrAi018tmuqwkyZbNeySIu93nDz
	1QRGDpwJ0YmxFErEQAD0XKwJjQ+o+MP2hpSc+0KYkFwXAUtqE6elIN/nKvJtw2Ud+gCIou5DLK1
	KOUIa9IkYuvsQZOkShRfoRNmOEVH6XWVxdBUtmyoQ6IXxj68MBTtVyCDxq2vldef0F1J/QGQmJJ
	SiLYNJnzEmfaxNgQU9l5Jh0vNdf25odO6BUPoctmFIiTwRgd/nBSyuIFIJMLIlTxVjTgRoVRpmv
	qP8E4LMBL+5NMQNvzLIhBsV5eHFD4mKBVheHOP4akvBtno1vMH6Yp8y22FU86veOMB0gPpUMbvW
	GgCBilMP+r9+xGlwjG4KINNYCkqDmwtjvg4BSAHv9lRe3ALhef9XP4ZBabbvrmAFQCrpGs9TYTD
	7tUoXU5VRZNZYQ7dYxdiT7YIFpZ4+ugFqk+lv4AdNm+jjKrKh/Z3siU6zKXKP0L9Jrz3XHIcKAx
	+ft3lpaElIeUwQCATZHLK45GilUewmSxdGxEYXwX1ss+PqeLirbs1Bevr3f5hjKr+YGuPwSv
X-Received: by 2002:a05:6000:25c1:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4eee1ccc6femr3581875f8f.31.1797700224642;
        Sat, 19 Dec 2026 09:10:24 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 19 Dec 2026 18:10:15 +0100
Message-ID: <20261219171015.1332043-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

The T113-S3 dtsi has CPU cooling maps but no OPP table. So cpufreq
does not run, and the thermal zone has nothing to throttle.

Add an OPP table from 480 MHz to 1104 MHz.

The table stops at 1104 MHz:

- The datasheet gives no maximum CPU frequency.
- U-Boot already runs the CPU at 1008 MHz on all T113 boards.
- 1104 MHz is the highest frequency tested: 1 hour of load on
  both cores at a fixed 0.9 V, with no errors.
- 1200 MHz is not stable at 0.9 V: the same test gives data
  errors.

VDD-CORE also supplies the rest of the SoC. The datasheet gives
0.85 V to 0.99 V for it, 0.95 V typical. Boards in mainline use a
fixed 0.88 V or 0.9 V regulator. So each OPP asks for the typical
0.95 V, but accepts the whole datasheet range. Only the 1104 MHz OPP
needs at least 0.9 V, the lowest voltage tested at that frequency.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
index 3ca0897353bec..766c1b4557dd9 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
@@ -21,6 +21,7 @@ cpu0: cpu@0 {
 			reg = <0>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 
@@ -30,10 +31,46 @@ cpu1: cpu@1 {
 			reg = <1>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 	};
 
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-720000000 {
+			opp-hz = /bits/ 64 <720000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-912000000 {
+			opp-hz = /bits/ 64 <912000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1008000000 {
+			opp-hz = /bits/ 64 <1008000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1104000000 {
+			opp-hz = /bits/ 64 <1104000000>;
+			opp-microvolt = <950000 900000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+	};
+
 	gic: interrupt-controller@1c81000 {
 		compatible = "arm,gic-400";
 		reg = <0x03021000 0x1000>,
-- 
2.53.0

