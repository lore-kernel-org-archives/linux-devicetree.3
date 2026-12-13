Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123153;
	b=q7Lw+Ygn/1/bGLDv1BYEscRysiRCzBKJteGyXULdqkzVgcKfvzRjE6/9agzzfXbQpoyE
	 kbDChDsi0ml2IzMU8CsroK/+W5Qvf2SJJCjh8FKatNHfvexWpAw0YaOehjglHTu20iMXM
	 Us32Y537AEs+DvxIlmK1SqGCBq+2ngOGC31JTMza3TWdfwAtW7Oan71oI0IBztJSfS/kw
	 BNXYLfvx7S2xER1lZZXdw5hP3Zcfxx6Q7JJWjsTcElswgxD3zA4gUHmbDr18ygKZ+OHL/
	 1u5Er2YS5elV6q0tXy1HBbf1eB8RsllTRiS78Vywkxl3ZpB11296PVnOWpMjv5LJhbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
	b=aJU18ZuaJMJt3sQJryEKnJfkg4xXMoo5qNZX8zfeqBKYbOKnaguop/J+qKwLxCTHxXd4
	 gqbLiC3aRBLpSI2BNxvUiDqjRrz7+cS8VyQXuP0g0vIn2IGliqozGwvf3KGBB1gUS/avz
	 H/0+6HOO8wI4oBKmlcKvt8erT/Qwmvrv/CgBo24sf+VMMW9VTrm//sXZS+vVYbEvUWkrA
	 egyxuHe+wQC3O7Q5BROK6iTR7kI1oA+iD5WBNx7zzvcIxTaqMK2cPAH/1potFFun/7VyE
	 JJXrW8r+8W14ookZ04RDiARce3OlaSeWcaNZ7366MH5lNNTpWfD2M0uH9WUah26E9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=F1BC7U37;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDA9606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 00:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=F1BC7U37
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so221669b3a.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 16:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123152; x=1797727952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=F1BC7U3791EyXQKMwAegEspqG8o+nIBluPSAh3U5Q7UoThV6MpNBFzmAfsyaQSlK3t
         yyjrVZRspDi1pjPcDuV5h48/9CBmDHYOeOaxGvLMXQ+pI2JnzHR90soJYn2zeQpmaA5f
         axe4rU7JsugoOLKVIcX5N5Bb0yEttOvHskGc9NY8S6wXWeF1YZwUF9/tZ1P3+xz4QwrI
         Ok2UTZmSJRKARtdSQp2N+SzHfaw72IYPTD4hpWM8OFwRNUW0Dx5zt8L14t6P+E+PchLP
         IcFzIZGL5LhhwXeeChJMSJrG51AWQZkkmvDmEnN3IxADMDdB0ZPfOxDKTRHBIsEQdXO5
         lUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123152; x=1797727952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=uKCJRXBKVEdqCbNRCPABgmOj25LiItpOOmoSmUz25yIm5MhDte9fWL/TMjR1ACe/4O
         Q9TU4ShZmqVJtubM/j9eP/7QCnGp5C6RaI7Xb4S8yI+Dni4OF8k/7fuo7T3FSpjmORbq
         19YcopWUIVmp6PoftOm3R+ypH3mYExCfAUTyus9lij7Dg+ZNDLVznroITKWQGvR1t0wp
         xgT4HcltVb2xt8wD2z6eqkEqqx3V/ScJin4hiF2XU5o9DqCCnvUXNmmjkdk5s0XfS064
         SwE8nMFWKSjv/wDkn5T95A+uFQdfOIrog7SlBIbonBBBHmvjcEI4BWS7g2+ngGp6bk2f
         bS+Q==
X-Forwarded-Encrypted: i=1; AL+hErGlnOrivC2So3s0YmeDO+jrPIVOGSJ+L91cI6dk92FiVWGLxZfIO3BTihB74kJ3VqWFq60Z97/DSTd4@vger.kernel.org
X-Gm-Message-State: AB4q+uFJGyHTc43wY8Mac7oGKTy8CivmSZ9+UXBMXitS9yJT2cTc2SkU
	dFq3C91W1hvc/KxRhoWFClhn8gjunKn+VxbaCPFff5XcNgYZLWXrGpm2z2Q52gs0YmMbL/fKvXo
	v0rkIxGQ=
X-Gm-Gg: AZFdTZcC5OLZtUY/99B/XsHj3xghrTZ5bt7oVzftUBWk2iXAIBGzvgV/sSLxngURX80
	qeL2FiZaW+MOdBydh4Ro4kP8IsXUGTv/LuVFwkZkfBs6Pwyq2CYj7ynKpa9K9STuwzjH8QXTyjQ
	Pyvyve7ppEZro1trXjLTQELviNNMvVYo19zybtXNTWf3itEx+zGd4XSCB+ZMrqdvldTncnOwdnh
	OE5PyU6meHQZLlQnlxqz27/Tpguh+B0i3P4Z9SaLTMiUs6/eKmMq9SLiTS1KyP44dPseCc+8Vo3
	Tg0iwRJMAQjs/UTMvsU5y89yI4lPzq6GRBR+k1uPIgYuvW3xjZ7mItsWOR7vJsIZvhibTa2PnPb
	XoTEAXt+3zVM5g/ipDrdE2lVWITCWAEYJbTZ4ZoQ0+2JCtSM4nijVe60+C0nHZ4AdWZlMcO21O/
	ziwAgONbVMeq4daZgMKXvWDN4Nqz84J03OWL5aQ/yzZoI6Foo6ZX2xmYS/1JcdCoTABwo3bH32W
	TE8UVwizjS7BjosoIqC8cOyeIouEfPAArMlmEn88Zyg+xSTKD0NiWXV4fyv0X8gfFXIrs6lfVOe
	/xNUH9QA2/0YoybAbIMatSRPcTnjhpgJ5c1FP1rzGIca+caPFAWTNYx0tjMPLox8HdF38lU9Ata
	mRF8/7iKeuKoEZucpDRLA9YFciV0LiEmObFY=
X-Received: by 2002:a17:90b:5186:b0:3ac:bc3d:6fe8 with SMTP id 98e67ed59e1d1-3b8e9fef551mr1610473a91.34.1797123151987;
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm6396373a91.2.2026.12.12.16.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Corey Minyard <corey@minyard.net>,
	Joel Stanley <joel@jms.id.au>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Sun, 13 Dec 2026 00:52:30 +0000
Message-ID: <20261213005230.3679794-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

On NPCM7xx, the three KCS channels occupy even 8-bit register offsets
from 0x0c (KCS1ST) through 0x40 (KCS3IE), with each channel spanning
0x12 bytes (0x0c..0x1d, 0x1e..0x2f, 0x30..0x41) right before the BIOS
POST code registers starting at 0x42.

Because lpc_kcs@7000 sets reg-io-width = <1> with a 0x40-byte reg
region, of_syscon_register() computes max_register = 0x3f. Every
regmap access to KCS3IE (0x40) in kcs_bmc_npcm7xx then fails with
-EIO, breaking channel 3 enable and quiesce.

Extend the lpc_kcs reg, ranges, and child kcs1..kcs3 reg sizes from
0x40 to 0x42 so KCS3IE falls within the syscon regmap range without
overlapping the BIOS POST code registers at 0x42.

Fixes: 77c72b33f0b3 ("ARM: dts: nuvoton: Add new device nodes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Resending unchanged: the original mail bounced from Gmail recipients
before SPF/DKIM/DMARC records were published for wkennington.com.
Link: https://lore.kernel.org/r/20261208184213.4102611-1-william@wkennington.com

 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index 83cd10b47..edd212272 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -293,16 +293,16 @@ apb {
 
 			lpc_kcs: lpc_kcs@7000 {
 				compatible = "nuvoton,npcm750-lpc-kcs", "simple-mfd", "syscon";
-				reg = <0x7000 0x40>;
+				reg = <0x7000 0x42>;
 				reg-io-width = <1>;
 
 				#address-cells = <1>;
 				#size-cells = <1>;
-				ranges = <0x0 0x7000 0x40>;
+				ranges = <0x0 0x7000 0x42>;
 
 				kcs1: kcs1@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <1>;
 					status = "disabled";
@@ -310,7 +310,7 @@ kcs1: kcs1@0 {
 
 				kcs2: kcs2@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <2>;
 					status = "disabled";
@@ -318,7 +318,7 @@ kcs2: kcs2@0 {
 
 				kcs3: kcs3@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <3>;
 					status = "disabled";

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

