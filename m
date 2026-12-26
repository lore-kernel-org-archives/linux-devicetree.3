Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274809;
	b=YJs+LxbC9cayhFWljgxAeMectY0/pF9rgsToO7GQjoNwqB0JuoFC1NrzAFyOeQ3JTP3b
	 J3VfHENaKUfB3XpKYFBuBgGSNFhM1Kf6R5WPyVvQfaGyA8r59utAJsRUhEwFKJgyD2mgL
	 A0JvhdxvnFhF+pvyN7gZityX/Lk0mY7SkQTa4368kVVypLRktzN585GNMi8vf4Zd45J9N
	 CoLI9QbKhwGImj+fV9Pe7EyhiyfR1Fe4iqDMkeQ4vYm5yBMGmA62Cdlp0vQ+fTdA7bNwk
	 kQ72LeNuTQRWEknFdAf4bqROig8cXSApd39DSet0HghWZRMJgolJoR1Y3Hb8a/sqeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
	b=eU0MmVOwa5pg2Fbj6e0TCKIE7eCtF59fmVTU2SriuvtI4JQiPPRCuL4FgYC7QyqPWYKo
	 Gx+SCrgbPILVN1P6DNIXMXFxQJ9R6V7tsCg+Qi9DBp/fKSASYI1OKaPQv9Ni9QLdzbEfj
	 8IA0eLYpf0ruUsU8RNrNc7yVLtfjckiohKICKa1YpN1kHGsXujZ+8hCkKt4KZLMOhV4Qh
	 5UA1zWRPoEjwsni7WMkDS+59bou6qE+IhkT0aikSesXpQUjBAwvjms3HmkE9qKjd8OPTG
	 JhfrqDJ4L6/6t5J571HybgHKFRWv7/Jaks18p3v3Nfv/Tln9Ht/fv1pxYUwzJ/p1/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ogev/C1k";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DD6606A338
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DD6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogev/C1k
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff4679153so3226208f8f.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274807; x=1798879607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=ogev/C1kQMraZCgON7fKg2El8VqYgwnHv6m23167thxMLy9ppJUTZ37QlqmScNOPXZ
         CE134+C0/ve/O+yGSE8SQ86Csc6NxNWQrevHO1OT6jsxC14DJPLLAzoIQWj6PprDg9/P
         kmHYBNWyL2zxLstlUmn78Dgro9w+OB81C6H+fKtsHR8d3EXm3pjJnn6fW/X2t7Fys1vv
         aUsQNnbNZ5QtDvkjz8corGfk33ZfS+8cYSs3cGuaJHBlpfqbFiuRybKcqEKKAFW21P3B
         OuvgSK/HWWZr27bmlMniwgbmsUKSTMlhYdBO82R4D9f5Ngi9Z/frQkxhYzy8ChBIJc8i
         SoSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274807; x=1798879607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=eeFzLRif1AQODiL+7R8jr+6PBX6Vzb9+i8lpvO+BZLr2UwqCArmtXEmIQA7TSjkckk
         nrxrvuKuTM1iY3r9amIbJlrM9Rw+rg9CIWuX7d9Ar/hqMSIVlvbtCeafimh17wS9SKQR
         KId0ntWC7sUclGfZ52Zqs1S/17Zqkgo9neBbPEM8xOkjV5mhPJWzuCDOC+JhifU0fUNY
         3t/bGrIQZJBdSse8SmXemedahCWSiEMfPFm2Ekl+6ToyOsSays/ijJBQyX8Yuv+qZEuI
         0YxicTcJ/BUopcJ/AyW83Ap+mafPX/4RJlFOUiKxz+CGxSa8tyqTzAyNallkR89pq8PF
         wV5Q==
X-Forwarded-Encrypted: i=1; AL+hErHZYWg3WqyREXjHHULDxA67cFHLa3c2eV8hSGNWnz4E6KiKm/gX2KD1ZUgqHv0y5mOyjC944vZibTV9@vger.kernel.org
X-Gm-Message-State: AB4q+uEIRNyKi668Fs87wuvsvCMp5JovwXTKTLiW6p+2fWF/y/mtpeh6
	hzxR22xAIloQ1ODSAaatWBEMbCQ4s38gloL9fvC33YHCNmxFdYwL9I5p
X-Gm-Gg: AZFdTZdXeJMjnU/eDfhP9VDm856/3+9qaHM+78jXEd8kKpzzs4MGacyfDlMwj/zyVtK
	k8DQDsgUVGigsLIm5UInTs2IjEkPdJSs7O0AkrWq2tk26pYCvLfj5ddsvVeNho72GKtztdVB2jZ
	XeIQkXdOuariIVrGzrvpPJZF0kv5EOoIe19xvfqVsUhiWs4skfgEdVMUsGRwk2MTRV6cgx6yw4z
	d/1JKpCtB/Kr1dRUUW0RoHevPgh8g8EbHIb2if5pPZ3rvB8dzIsSJJYp0DubzeIsIpC7gA5GeR0
	ES0jn3+Dyp1EZ8xPUvL8IepwpZcXw4b116Jkr1h+YkNwmm6gd8twao8nt+PfGboCVOjVhxstj78
	i5S2SDQ4g41kEQQFLP7Rz6JX+AWWUg4xkq2wdNb1IGF/NUukScoPINWZnyEFFI47OH3Qe7TXIrV
	6huhxQpXRkTIflUrMkzXg1PoQz7PIHFKFskVxmF1pFkU0DcjNoJBrISQvPYqkNQJEjf++arHtIm
	NhzmKXSby3BMUNj+fRtLrl7++kZNzv+9GlzgDE0dDyt7qzXrGL/0b1j+81wKLygYzNJpumWPl7k
	3p6bWmkrfR0wTn/ptez+rVS8tv3ccbUPgOSvXVH+IXc0nyxPGe/Rr+0/quKRUB1IynTrbNBt
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr24853879f8f.1.1798274807152;
        Sat, 26 Dec 2026 00:46:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:46 -0800 (PST)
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
Subject: [PATCH v3 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 26 Dec 2026 09:46:39 +0100
Message-ID: <20261226084639.784618-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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
0.85 V to 0.99 V for it, 0.95 V typical. The T113-S3 boards in mainline
use a fixed 0.88 V regulator. So each OPP asks for the typical 0.95 V,
but accepts the whole datasheet range.

Only the 1104 MHz OPP needs at least 0.9 V, the lowest voltage tested
at that frequency. The boards at 0.88 V stop at 1008 MHz.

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

