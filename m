Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898771;
	b=HT47Z83xheV2O2fk6kqt0c+3Kukh46htJuFcExCpvY1fSMuSJ2MeyldfhCzXdJ2tXCi8
	 9yKo4k24xXKZdklsn5GrbfM5ciuXxKYNOFBP5Pt86ZbrQ5IcKZlzgEB0FQJWcq6NizFa0
	 skgx2RsQCZpGJZAJmNhJ8OEz0J9GqtrBUt32d/sAPkgwX47PLT1GbZjQMWfJiAedr98VI
	 UOQj9ie/baD1KK6tT/V1fp9FBxCSu5WOaxU0unifaw/NkBaKoVcAtyUlgE38E7e9QpPOn
	 GSAESxqsOR8ISdQriQXVACTnurfFCrhzQJH9cKKejENm7eXWwx3iKtJ7NFzsu0GgJdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
	b=1YV5Wq42NI7iSNKNKdIM2RMzUeQN0b4bEQJitdvxFA8N12t/vBlDGQgBZ8lXowp4tUrR
	 451shmLJQ6GZgwbHPkk1SKRM9oDjrk6yzobmRScCxdYhRDlw93IdvV97y0HiHcllvLXAJ
	 0q2jPqFyCrzmP35JQYXCxOp3VNoqb02LbYXTy66auLw+14gZFl4nB0SLo7UjTPFO34BSt
	 +Y9bPgNhE+NxSS1IyBQYMAdIORkLSnZ9s/Ygfa+S6frnfvLH9RBrUNX9JtVznMzar0vci
	 ql8LRmacn8HUrbbrLaVPZ12qPY8F0Og58WNwcVOms+cMKRY44UaqOnXBU2AeWfZfztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZVpxzKE;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486D8606A688
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486D8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZVpxzKE
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f776e574d7so92841375ad.2
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898771; x=1799503571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=sZVpxzKEVZPiIzfn3zCx/u7ZoPq+/+Ql7Ys1ePX3zNp0IJ2DbihRxqehauewFuSfGe
         qywAvC7iJ+5xPy0fn1xb8Ix3xTHlqlnEqfaXRUSxnBG4zJpzcZBuKjc/5NZOX08xvOR1
         SGiLyK2zP9jZ6LWQPYRd+8e2GTz/d4k5E1KHL65it8lVx5e8MnCIRJSZpWQACockkj+u
         WhKuYbw8i8DFlXZbnTYhaQu6f/ErE1ipOGfIydMITvXK/yJlxG8BwlsFU0N06c5HHBgW
         JiF3VJ2MoP7Tzgk8vl0GCQKwGlZXHmfDwIohFHBQ7kgUTnCSZBtZrMzQm3K6+dbf7iiM
         rlRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898771; x=1799503571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=f7dQUADfK01iaE79vcO60sGPnD5f84aSmUjePko0rOJ7NSj0+VL3qUwJ7PiGj4rNcl
         K32eYNDEk4zttCouQKVclDB2gZJObhMbY5YT9x5f4z1qm9PI5FM0qq2ywCCs/9ZSoqeQ
         sm2VGOA8oIclARyGJtbeAVqvI45zhJWk1Nt8fERp7BFwYai5lSGMrIw0rDj0B39ZKy0K
         mgrBCtK42pEtD9hO9qdeltNlxgAE+3HMKEjqWZO61K44eERJ0Ghz/ZUqtigx1cbm5S9c
         2b06zQGK11ZmxKH4eS3HB6Er2zmfF3QQqEz4U6rs/w6ufpo7OHW5+4oWmCOtZ5zNEWOd
         ZrcA==
X-Forwarded-Encrypted: i=1; AL+hErExywyPj7uS/CPcs489edWfOBs8cqiQyrjyyij2V8zrhA0uGQFujfwiGiTMTbupN74kjEgXEairVgsZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF2RqJV0+9zY1wVvTeceMvQY6l1jdMqNLx1tzZhhLiEr4Cj/tqu
	IRro8G5H7+ns9ZxqNpEUuzVur+UCSxUJh6uNgTU14Xwz5vNnZucYiOQA
X-Gm-Gg: AZFdTZeb837MMdGZYat5pSP6Qvgijg6HSxoLQb+hwae5Uvl+y+lxKRBTh59Ubmh0JNO
	OqsJjJ1uncOn6BG+7v9jzdixkwZu8spvbp3SE2y5JumMuYTTJbfH6eiuKT1EknDFkdeEVd8U4tF
	15vZ2MMINv/hea9D7HvjYpRizwY2l3mg+KFmKZZhbV+BiStMjaHAC0UWWrec3cY5Mwz7vI7An11
	RTiZcfZ4xvWvqNPbJ0htXNpDuRK3zB3lfpLV5oZgLVBE8/oU8wbxSD0S7avf3OuuIOUpF/AWPuD
	eC0gNEeGwPTwtrZzvgEcqFEkgppq1RtFkeWkajvLuYbQQcClQtd8RrPJC6XCodXWv9GMo21kbMd
	gDmettHVc8OYN59H4d2S5MRsv9eCeKbH6CLWhiiuGOs15yXhV+aWRwNq5zJAkioyvvX5J06Admt
	l5lxxtHWc/3DSrMUYrAy+l7PJJ8GrFlD71wabJZFO7jonJHFcd9cBVMZ2tuoYmJfnrRae2kXNse
	M8X0ZQaHgkpyRf9mZdl7DB55t8lRqm581tOKmFhQGWqaHND6aNxT7VZQDR+BBBIp00vyPqHFqku
	2envngpq3D4qBzUGpX4je3JQ84f5Zav/bfybJtF/mFjqQ2+HXVhHjt1LrbldD7ANzd2z7zxkpuA
	E73tqVpJp9eWGqXvB5g9XadaeavIFBUebkhzuUDwQZw+S7BSB
X-Received: by 2002:a17:903:1a4e:b0:2ed:146c:cbbb with SMTP id d9443c01a7336-2f77210dd0bmr291478655ad.17.1798898770585;
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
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
Subject: [PATCH v2 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Sat,  2 Jan 2027 22:04:02 +0800
Message-ID: <20270102140417.1204477-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

