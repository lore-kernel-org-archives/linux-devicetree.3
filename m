Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967121;
	b=yoNeJRLS/MM9l9H/bFCgSYhvoxiB+0+aQSlJA6e58W5HVeA6WuG5n62l9jRfRsrnn61j
	 4g4sbylw0usd4qwJl0FzYqJ/blcxTTTBXXsqhjckTeOi2f0exVu29bTnnqf3X7UdUtzuV
	 2fsaQ+COlcd3i4zgR7FlMKGDGV/GOCnuaJquZwjMsOGVPFLHu+LfCa31wGBQpazPUxdEj
	 Cng2ny3FiTr4f738BhnMqZXiMj4ZbeMWqmxATub2SAJiyWZXL72MYMaujkQJ93aWSJFHY
	 yYU5JJHArAXwA/t2Z/mV02Iq1lHsKZrDg5RZEHA2OhXjyQ3kmZpAyYK57vd4D49plMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
	b=uY8Qvpnf7BD1V1TDaMtoDhFztjPcyQl2iPAad1EGIMuHBtdsbETGkD0GzOwWE/NLvMH7
	 sziOi+hF8l0vvmu0w9fyrxprgRh3aVJCB50njd8J++KguZRh8RmdDYOpE3iGpBPuTABwd
	 KPrIZJJcGH8qKWKhAXRPiecYs7GZ8bEOjsTGpIF/3srPZqqgyvg+qUELJvdCxZY/EMUUl
	 jBilaVZESO8ohUsRXX5Jeoc2L8TGJNQQC/Xi+NyeqK4N9GT5P+aoIkHnIB8tt0TgQOOnH
	 Pu1r6Z/+ldvKchcgRuGPQWe8oHWXUgO6/SHlM21FdMaeIaePOxqvPh54Ad6y31F2yng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It4LBm5X;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337A7606A6A0
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337A7606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It4LBm5X
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso889885f8f.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967120; x=1798571920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=It4LBm5X6d6IJTA/5KDaPQ1FOxc9Gn2eicsaq3RFBttjjWPluf/HeJNBZqe5Y4mF+Z
         kd2IAu9GneI2rim5ujnXeaFxdwO9w+a71ooa9mG6hcY35iK6fD/zSeFqB8yDNMEbF24Z
         uW4LosFdvVOHrBx4fnTw7kCGt35U/mml76LLMjh+iQFz9KygrwiEzMK5WHEgwN8U/X3e
         Sa6ifVqvAqqT068jBAxtuMzTmvAvpZljH+1eB9f8/C6cgQVGDUOSQ6QIRSRV4i7ko3Vm
         58AnhS5t3n4+nV19JPOYitTJXyTcF4l7DuREXGqMG4wMfrpVPi3bV/7LgdVeWvC+PJje
         ydZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967120; x=1798571920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=1Oh9S6hreOhBAwUptOhDPSgPzrBR1k32wCYDSkIAHIQ1mRdBlhjrK+tW1lXm3Ow0dz
         o/jzyeC92R4pH5a9pdqdiJHgQsfHUKJyFuw80H3dm5CESxFPcOYTTrpcK2ATicr/JMJa
         lqtZ1QNO7sPhwrtdcLv2LaPYmUa2kqHAw90dtLW7OvluXZwOV6ye7snu1RCdu9ut10tN
         RKqcAXP+Udc/i8wBmzjtpog1KXtXYvy8ONA59OD5YssBp3VsjfJWBK5OVMLknsJAa+NT
         MqVuyAy+cukfcOQ9lpUwh0fkmZfS6Gfsvyv7SOY0Cv+YHyhpGcf/OrgoNab2Tx2wNUGU
         cGjw==
X-Forwarded-Encrypted: i=1; AL+hErGtSrXsH32khDhfsAU9ELredQU7N4XHM0/y03UM3dTCbFqIl1KIePRqQV2sG4wtkLTwu8KyF+yM4bsh@vger.kernel.org
X-Gm-Message-State: AB4q+uHA2nVah5YLTRJmqoUrkp2P3HLYJRQMB/Q18dDxW97WLg+Csq6Z
	TJUc65FmjU0zeS0LczBadnS0erbelI7i8xd/dhVSSyWSsLbRzzcYE85U
X-Gm-Gg: AZFdTZdzyRGzSpbhHJZ0TlATgeCebdoJXQmwirdcgw3IlxlO/4ROrKwYL8k4U81R3Rc
	t/KgyjXEZEFfCtPnAI67Bed1iWuSqegQBTMiR2Jca6cW/ntA0SbUMXUqiifJ7zGlbbStOLhdH1B
	7xYnkukQeQBrN2cjnsOiGYVEY/WpZCedS/k9z3fVtt+GXkeQL7gojcFABIfjeOILZ32i/zzHDjy
	xHY3J2zAI+F2533pXXA6DHXZtEtre0yFsOkbBEPq11uwjxlOC57HMOX+AWLWYDzhKCNZ29s+k3/
	iPzg8bXZIJA+zOdN72Xk4bw4qACzLv9f/hroQCAF0fbtPOytSuEMHkOETTeUKCM+EYg07b293wa
	LEuka6hrcMynM9MOzYVbnX/mUfZ0x6fEGCHNRygV0312afbSn7bwQgS7/4kOIZNB+z6u14pbQk4
	/4+sXzSczG8wnd8rDFQP30PyOgtCZnJlF2mBhNjgBXcmM3mEmOvePdFAbqRUnj41ZXd3M7T4mRM
	J43PisfAMN8ZxUqb5YGPC20fbmqLlDVzd30eClozU4LuudIsiTQfDZNCINBY4sqiNazBszt/dxs
	/bzO6gZ/x5KUnhUJ5DcHZE2X/VOk7jX/rDam5TnN4FPtHbuTz18zwdWj4CjSAL1EPOfn7nIITT5
	F3s8bfl2agv8eBtrBbffPTMzmtaaZL0+zxRlAetGy0AvzBlOUJoqQIrVMQDRzBgGJ9Vae07wGEv
	C3Z7OCCfod2Jz5Wbd4Ln6QG2V/cNFGSwP7KlMAGdfeJJu+1lYckObI
X-Received: by 2002:a05:6000:22c4:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4f00deeee64mr5942986f8f.37.1797967119518;
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v2 4/6] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Tue, 22 Dec 2026 20:17:07 +0100
Message-ID: <20261222191825.1086039-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..d3ac8a6e3493 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248 {
+				reg = <0x248 0x2>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

