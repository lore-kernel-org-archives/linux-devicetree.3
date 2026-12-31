Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704852;
	b=AybPnO6oEeKgfAXQusl1A204BgIpAMMFRUmBdCBFD5gc34hwv5CTCYXVGrmQH9GOnID/
	 ZvZ6JsnYRQZmUWS7wMyUR8PedC/yxje+nWHLHV8rZHXlQfhVv1X71PdH+BIsddk+z3pao
	 GrjjRBQnjAgOhMG0jBNVnnoI/6aoTD+g6Xquy/RBU9tqf7CsWBKABdKWzdt8dE1P/u2V1
	 pJ9e7oLJRRySOcACc/6JucPZA7QNWxyghEeVj/cLY4QlJcUMyUgnY2l9H8SMGL+2zEOIV
	 8PzyVR+IGQITVuWolz1856XscO68olcKsLMqM8L4Edb4bwQpzJ/NHNPmPuEZ+Tz7JSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
	b=k2mCLce/jVBROkvUFWBFWCkTgRBUarI0PAm9CC6Qc4q1PTIAPF4xZ+fplERRW5INlv0Y
	 bBgMmqJp4PiTVrD1KgqHuWDIxtIJiq1elA5r3iqeEuXZyp9iUItmzhhVMlEU4WirGH3Xo
	 ipaD7czg4/O9At5EEOM7oYW2rRFIZ47uCbQrm7MK+cMT9cEy2rG6zoWKgatqVXXj0H91V
	 G6UoNlXy7QojUOqRQ9PVHrNFqXvBx6QyNr+8ZCmD65jf0wMEDUgwPyXrOpZ7aLC7cWnwd
	 VJyhUwIayjxXKYNe8+dCOzuIa3Xm/0qG8ROKcLs/pLaRBZ1tO6LrMewysVc9L5Mr0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9076606A68F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9076606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso6745234a12.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704849; x=1799309649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=msyv5iNzL/PAKiAIZmQGSaCpnBVaASHqAAZAsfrZPRGetpaHZDdDK8uVYQMb9pDNhl
         dRpL2tB9+nkYmT9HfuTeZ0UIffvVXTfOL7GHORQ1RXs0BIeeKCwDtYh6Uso7NLzlR3Sp
         rSL30RD5XAZvrAXxCkiIFCYvo2OVvuGKRd65vA9fZIBB69mdvWzqTv4cH1lpEEl60/0t
         5seFUN0NJnUgj27vB/HsyRLzjAp5tEiAxZQA5YAVdxiDMg5jn+Z/2odZ9uCS+WBvRcSW
         b9hVFQybBy2aCEAfDBT/ujnbRqS+u/hKiKxZgcbbZpYEIUb6HDOmInTBPH/yXMLBzs5r
         AoyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704849; x=1799309649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=kUVr0xvVXNgNnpPAvTMgy3drSzuhwbszk7GWiLs5AoePzB4jjn+sygQy6Xei4TlDZG
         cbERCkmSolyUNvSV1vs50tpC2BN1hapXE1sKMXbOGNxwnulpfcq1ppOJiEZ5L5uWyUFA
         3sx9I+XDJBdXwjGp7YpV0cdXcE7YXLCQcrx3kY/wphFIbA/VxeyfIT3CalsOJws/NteH
         IU3LCGvrm8vANNLNmf1pV07A2w6bUe++2MM5Z4YcyWxlv46istji10eBi31LTMHjXp9J
         WJiTF9sWuZ6Q1lzIwVUw3gKsKPTmfJohFxN1kmbY2S9sq2Wc2S98MHOGI3NaNkP5TE3s
         Bw/g==
X-Forwarded-Encrypted: i=1; AL+hErG5tGSOUHxemQ5O9URJacBIom75UlVBxsJT8W29PBbWql1B0bzXLYQO8lh+Z/Sk92v9aeJee3oy7cz/@vger.kernel.org
X-Gm-Message-State: AB4q+uEpwpoVkuZY6ZczYO5p1gBVlHzMFX64cnsJ8LhzvJpc4jMjW3nf
	awLXOIAVDuRc5yQwDoANNhrEWgxrBTfSCXxCpOAn+VWZTHPc7Na07k98q1kAKq+gyx0=
X-Gm-Gg: AZFdTZfBPd2347JSpoMoIaG7j98NzEzpt/tz7hUDbCgZGeFCIfLqEVyeXWDlyF/BIxK
	VLRYQwJf7iRp32eEJI6FYp3/N5OsVT4jC5AXD8vL9MVu5PV5Alm1UIJ9ahl/G1Ot4+uIExjhvAT
	oJsCBPrlnn0lA4ojLVwLR45e03GQ2opH+YCCTES005dmVGXIak95nbl5A7OfqLRSA4I19v7GQXc
	CmnLZhVLoHwGIoTuDTUDe/aYksoxAQwz+w5qd4B7AITR65cljptNm/Souxzkm4q3E7A6RhWyszL
	/dYre77MGE7KvdWonnnAuA0D2rzt3CuYXq5f06nCsC/Lx+BZAUlRnx9h5EoaD2jRCxXkknlVLEE
	RZ3A4/I5QZr873kathb0WkDCyc0YZfSh9fE0ZBC5rE4Nh+q402mbvVL3zCG6mbbXCCEGwH21JGO
	Fw1YbM8HrOMMWnVwjv/y/zoEpYUKQGJtyEBVPrFLDgU1JQhi/Xf8TK7LYyqBLuRdlwmGe97bOgE
	qH2wrOAnYqVOPwyzLeD9F1MqFBANy7bzcFqGJVHiGJLR1M6D1/I7T54wyhDdFz0pMak4iX2w3il
	s8mY0Qzg6Bl20CD64O87Q2u7STtO5PcpynSgK3ygI6zCvNv4YgFgPqabJiaCyvC2NVGwrR8pord
	mj/yZ3DEMp2qROVKsOsfsmJx/wiA/vu7fEHipzbr9/xSiZF23ALQZEj5uSlJDhBRckVHNwSE=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id 4fb4d7f45d1cf-6d2ff8cab69mr14485428a12.20.1798704849365;
        Thu, 31 Dec 2026 00:14:09 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:08 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:00 +0100
Subject: [PATCH v3 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261231-px8618-v3-2-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1106;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TX7immCEvbwRovhLq8JdGFH9KVesF8Uz0Uq3jT5mXe4=;
 b=rQQmzgE1m6OaNwp02AUAddAmOebKZ55kL/CmsQAtUTh/yGVnL7YE9IrBd9lE9epfi4Fzt0r4o
 FrdoukQuoSKAb6eGvfrJy742cPGVJDuRkjD0gC15a+4VBe99GS5iGNw
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.98.0

