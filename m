Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097684;
	b=021KIXvf/IyQxnPu3cZyegY7dlH+3FZxpypE/RlPr6Dp/QtOg6WiI8tqbRcFViehYDt4
	 cb9h2d2aAwcBOafX0JgUDfyavlaL1T1MZ5S2qVOMKOq2ZLnVdIx/lN5tXWvUSL7ofmVPp
	 gNCr9k4pOJv4cJGhPAsUf2e6G4ti3Azk0i4wduOUehWb8a/CC/+LYbOYrD9f1SmVQadRp
	 FeuA+JwTR286nzX7wJJbm4WaMqNvik5SN/6FnfTWeJOq71FlXqht66E16JfCumrgFi4Fp
	 sjC9JUSgVgiWdxhh4/I7c7CV9NFYzfVu9wZ4IFDjP2UEmElljM1mXDJPWsVuSdicsoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
	b=njUlR8oC2/IkEHSph+puWhPplvjrB01GkZT8fI9Hy+2wqvDOob+6APY0r2b9D0p6DvDo
	 3TLhhC15cTsZhIguy0lvHvZ3UAS0e7kPm7riG3YYZodMjtNwBhCMKHOGmBIkml5UlFWlF
	 zDbtH5Eimb1Zcogm/tQp6aoG74kRr8OFzo4EaD3lx/6avoOvvX+Zo5mIyS0UtXM7D6z1C
	 0jgPjc4f9dqqAyDAM3+8fw8NWjHr02G+dmusiGXzvMY7na+zmxuHzCjm4V4T+DxKiCFHC
	 O3BUD533Cc46inyer+RZ7aMRxG2rsIpVpw8u4BNHbyb+fDEoopl896wYMWd6Gj28dtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D48606A326
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D48606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso5176675eec.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=DMY8xOhQY1AnztBtLBzU4t92Jit2qSnNBCMPsmRxB3qjiYuK6wKdtICIxu0GmAkTlu
         +YZmAbbTOtDWHTULe8wwF/TjZJ3tukzQSRc1YhuQACYPbWiDIzgloikK2IJmaZABhSvt
         ih2ppGzUg2FVBm8+mXOc7f6cBUXu/LGV8PTxjApoeJdOlXjfUr7Kt4p2F8utdE+KxIjF
         HqNX/q6HMx/Igh4AVRew+6FnpBvUK/oVpplzWtKwlE3OaFch/ezVS/ILXtcFI1Rw1q7f
         EP54BqhIv1id9DbB69My3eO4fShow2Wb79CQErajcZYzh97NDObhvQT89Fpg5H5YN+Bk
         NwAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=uVjvlskNhiTPCEpvd0gz1fz2/TguEWkc7hIlDs4EobBRyYonWCG6nKtD4oDK2W+Ofb
         +DH6TNagoPKphs1Mw9U/ojunT4TIgmHE/rpUvacZ3rHx07Z2mVnSud04fRDA8/h+Fmhy
         6LViGxDBmUBjw0oLfr632cP/F0B2HGl3mcOHJM3hMPBR+XO6mKUeVBGjDUlKDwnAxslC
         CHtGGvTqCJ5qm2B64VFhpFRW4FkOQJpS8bL2hux2GsX3rpYDsnva8K5yYB4QKGTgzAJz
         WJgkm5pM+hc0DGMwrl38utcfRhHwCJReR6V7fVq7MKqPxRyde1dGTWpQ9GQUB/giNpJd
         59lQ==
X-Forwarded-Encrypted: i=1; AL+hErHBBhwAtre2PEbFTilLgvWaAHn7VkRIfvgc4fiNT2uGCC51+pfpyGJnnp1DtHOw/g6YYk+525/lqviW@vger.kernel.org
X-Gm-Message-State: AB4q+uF8OIxxRTarZlvgwguRxBHoiDm8VEaEOcRrBV7xKaa5csT1YL5j
	/balCpg1cvub6J2M68i8f72pCw+b0bnPDiNZNgjk3YEWL+oNeDRdZctK
X-Gm-Gg: AZFdTZdPy+mTJo+DY3wCXgr5k4Sno/dQw62H2zCIZNlr0Z8et5EAw0zyd2FMPNaK7yN
	QCrIWeEYGcdSCb5/G0LTQ8j0sd29I6iit2NA3nJ1A22Yb+mjbm8NS5voQb3TKAfAE2FZtHkvsy6
	8pQXzf81BWnt1N6PwR71eMxA1K8WTnH6JJyFrCFfo+RTCTZjVnX4bpAaui9HWN+Tjy3C32q0o1b
	WrjG5MGIf+1EhgOon5GAVKFAxXTbDmRwF7qXcgugvi9fyGtm0t1K3VjiRS0enMYipoOzYf/i76r
	+ZSITplVSPHnEsVXKHvYlu/3VSv7/2UAN74Y/acV8TLfD0lvFQkaSDkfjxYMzZBuLXr6K1lpKWR
	rgP/yzvRNGoRMmgn5OR0TFyyMJQqNBX1zPzN8mPLjfXbq+Di/LQ2vd4wa6RzWO4BTIYWL52/ot0
	qbWfWoLFPH2pje0Tr0Hl4EYmShlIJ+MHbg8CeDV9y4ERaW3HSSwxGCp0s0BBJqlow+EzW3AmUKN
	VTVux2EmM/UWU+j8eH8rI/ah2BryB8NsXHjgcAPunRvK+SXSQov0l0VrQI7ik8HszpBbkPLrBYB
	CL3feX54S1R2Y9ztSBsH8zNqWh7p7H9/obbROhHFujpWJTw0lKEyQR1g6Hkh0dSfe8Ah3WUfDci
	JLWI8HAtG5lGFil59PBVIU3+COW6EM0rzSdL7CwVLhk5BHQ9qBVHzJElnskqJH9iGkbLZVokIey
	KazP7nZ52HUk4=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0

