Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397064;
	b=fEBNwH1RPdWDfd7A14A5/sbHabPVBrHoYurv5IpQi0WLmjoZMt4HojHc7UkmXAsDbCdw
	 PZ1H0xk58/xC8bYauA+T8pnkgHVKbwpT72RBcFSfykoKUguN7Ard7eXo2gfLfmq84q54/
	 CgdyuxdiPUWAri0OjAywbVF9UjpnhfUcrksjqpunM7HdrtpNrKnmNfu3SSKigdrAMjwm0
	 Uv7B+/tcW5TO0MquA7kcazW0zwCbYvTRK9uf5ebrZX4evwP0dje2zmeMM7llcAv+mEqmq
	 d3QSgjnzBA0XVHHTaeEhFPE9l55xHAJv3vbrnABjctU4QpSG2oG/QLKioKRYpFev5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
	b=pPf//ZhDrVkljeyuBR0dGqghVtnfbIyQfxtPCaRaCoyy9TDV1q6Ft/tlYm5jTqDNXnlY
	 M9q5LWkHM1Uf/hp5B7ipMse4Gljd/eXtzLHIvDjSoe2KwDTLM3aKQ35OuIIZhMEw02qSm
	 blHkDCNuoSUrWI6Ca1bAtFL3yGc0jy5d0CHOXEcQYUO80s2+CxA5k6/jTvkVmNY/wFXW5
	 +BJrCENBAFXpRBkdDbG6zaZWahVTprQx/WIrFGctIbh42Bg9VrF6plq0WX9QJ5CuuTBKT
	 t/f1SffRUsP8A0mFUZg/t7RwYcCTpPOjrMnCbHCYw3zGpWRuTo2etdXyi7UX/qmtA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kF4ztq2V;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F78606A696
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F78606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kF4ztq2V
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50933bdf4bso214407466b.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397063; x=1797001863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=kF4ztq2VeXjnGBSbCTIVaH0q0nBPiMp9zV/AaqF5VlM/J45++QX7sNsi1l7dSY+2cf
         Bb9huVwsMk0rsiGNT4LwjZJ/aZ3/bH+P+H8Iqjwllvqxsu3SavWnHl+2LXY8FvQfKWoB
         6oLRLC4ZSpHmXGHgIvWdIvUHplkL93Eok9eJmmjPsxqTDW8DDfUAenFf/ZiBRfN//Nfg
         5/Z0GNb1TARIJmtuXMzUXmjxvY5nfz1WCgxr+itxOpcLAchr8IiWyCNBDhf4T+e2CZDT
         f1STRFGlK1wMXWV6uHaJ/m6tV+UsZvtGUjXEVsxIUWQKM6NxFgLzIi6jbUF0MBM23Y9u
         6RlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397063; x=1797001863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=ZU9+2AhEC/ygf3Qm+RHfvnh4/ur/H+Jy3QF0p2531bGn8Tujg+s+rX4eTni2dRr6zT
         JpkWm6mqmfxBM/A9kmZVJnfoAXI/tnnH/Lqu/cKd4MrnIzOPIUOnzTFQ96V/BQ0Owv+M
         yGlL2YEFGjHDqtoRG7PvKAFx+t0N1BX2r7O7554IMkQ2dSxyZtLIDQnaKeqUtL8Jg1MW
         RM8kfla97i/1alM6TqvIzHq45B1KVA06jxFvZyyz9UKwsRQhxirGLfGIa558koS9YKMv
         DnDJrZBe2rJEQa9jq1jwHgTuhGHM3hEw0jJkMMebh54M3rw/g0H4byl9aC6IR7m8plKg
         VD3w==
X-Forwarded-Encrypted: i=1; AL+hErGoumg0okClYduih0IV0oPeQrfhQHtyeX6ee4q+TcyRTUw+6QSC8dy3YUnb9SVGJobVav23NbBQpPGf@vger.kernel.org
X-Gm-Message-State: APuU4Z+tBVZRRtMmNt+84cs1inTzgoYOtMbk6l0Ut8nPX+x+aiQV6cwL
	20DO5SB2/6CJw8l+FfmnYgVbJ1LftsbzxMlFG7YYwF5xOtYS61z9tpUy
X-Gm-Gg: AZFdTZdcPmQYo+iCVsepdjHwHoHm6aiSi6strCd1tWk5rAQ6BLVuKIpDf4e/PQPiGpj
	gYA/JvhsBp/1eCa6WbqHVl2EHxM7Y5GhnYreyp/yXTgi+xtYaNn2wEwXUP6jdrS2YIY7TNrrjRy
	OPA5apf48KTpsJ1JS9d4eZcy99LE5VvAItvsLWfslrseaAKt/Bc5vKbEGZyaAjjQBh8HgRhYXDs
	gZKIuePkm/mLHh1VFw+ft1mghG+T9NmwT0Fsh4Hn4hWaCVN5+U/nonTaHST3BkvaxHipxKnfanB
	SF/7XJ4FaayuyWSrsNAqRsSHtXwZ3o9TdgoU3R8PAaOi6h9SvErm8VAtxVJd7vBTtxUeFUJJKiD
	aX/42Q/gfysbQiDi6em6f8WkNANbfuhfuPZcNQChP21cUEUCBqIzcJUw3Uf/ii+2fG6+oH54y+x
	7JCmMcygKnrlKIHNaFtxxGWcB8LU3rLRpDlrDALOFnsi0b9o3JmfYTqZI/Uo6oS0JqR/JQzTUaE
	/u/F2Jed1D6O1aIPenOFcqTYYdhOxNkLqkVQhmRylS7irxPpAoVUNHNJpuQm/fpCXh65J33aZ9Z
	1Oe1SbEyGBlkXsqhLTiDUyky91mlDsf+OrrjEO72+uFYvvr6
X-Received: by 2002:a17:907:1b21:b0:c51:b2d:acf4 with SMTP id a640c23a62f3a-c5262242d7cmr179529266b.14.1796397062627;
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm129047866b.2.2026.12.04.07.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Fri,  4 Dec 2026 16:10:50 +0100
Message-ID: <20261204151052.393800-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

Add timer/watchdog block, reboot via its soft reset bit, the MDIO
controller and the first SYSTEMPORT (WAN).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c..e1d20799b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -152,6 +152,19 @@ nandcs: nand@0 {
 			};
 		};
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
@@ -161,4 +174,28 @@ uart0: serial@12000 {
 			status = "disabled";
 		};
 	};
+
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&twd>;
+		offset = <0x8c>;
+		mask = <0x1>;
+	};
+
+	sysport0: ethernet@80400000 {
+		compatible = "brcm,bcm47622-systemport";
+		reg = <0x80400000 0x10000>;
+		interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "rx", "tx";
+		status = "disabled";
+	};
+
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
 };
-- 
2.56.1

