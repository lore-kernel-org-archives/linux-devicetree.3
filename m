Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189498;
	b=wTENzXbpYgartbQbv3s02Sq7KfIxOY+t9rc3st+nxLglBGXIEGR7mCjH4NrOg1/CpKrx
	 FZObwKEvp8xkYDkYSVqujnvLo1KWvkMjz0epbnVluXIjgBbX187wPg7CRmi5MfV1lVZj5
	 7bXJwKM85V+o5cbxaJE3SKXziux9S2NKj2XgL76rSCn2mX5vgwl4RkGJQdfp8yqk55rAg
	 00XI3nmxIwbEBRCYt7ek6v08yz4UhSVil1w3We8JmSLAeGIteoAmPXijkyyYEv7iPd+i1
	 RBNFADEeWM8vfUADJsSZqFj4NEMm5C/E8Tf/0b7TeyYy6lVuEzIjIsleGxBwXnGq8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gsaAFBd3c7pwPnoRLxp6tHydOmsWOR7hhvgMMQXhxbM=;
	b=bbhulBhRg8t82y8I1rtax4dKwZ+oILXyqS97VD2BZPOT1/SEMbitnouHuNLUfKHo+D6e
	 tv+qma9A9hM899DlX8UCLb5X1HKDSCo3nwfT33qV1jWAzb/tik8XGdGa6bFR0Cfjq6XNH
	 rOAshXMtxTJmM+oek/orGicPsIxztbWdOWHzaVMHSj35XGeHSNmL+IqCFhlF9bvmeCoPe
	 PYuyOHS/3Y00eQFb+TLKUu/SoYBffDtkzAbwZKSqX8oSqITOjFnzuUpHP+7fb0SwkcRN8
	 /plOHmfMQIADGIkxtzCCKTe6LCAn3a75UdKbe2ltPUpxcHIZY/InoUXKFhF7xLxmgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUnv0OL4;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032B0606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUnv0OL4
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-389c0b3ede3so190620eec.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189497; x=1797794297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsaAFBd3c7pwPnoRLxp6tHydOmsWOR7hhvgMMQXhxbM=;
        b=TUnv0OL4nx4HRmt1untpEz0KB49dAjUTQWBuv+we7KbVpF1dzw4i24dbX6twk3N972
         6kXSWEQHlOGXAT4orchTs2eVR6oUWno+3EOJbcHzm8ycatv+YY1+O3r7gtEwDf31NNTH
         Koh6CDMYjcPmYN6k6n/97eZRrGhFmALRPXlmrjCykF4nCvTS30Sn+wIFuWRwDPuMy52d
         kOll7fd0OCE0R5Bk78efH0zqaYyeDceMHH5QXG4LIlVe8ZGj5sNRXFMvb3rITZOFNPUX
         qMkiXWt2mRRzjqtwKeGRQ6xBhxrweOrV74UDDnYTYwaMvUKDqj/sDQWZW7bK4qucdjhl
         Z/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189497; x=1797794297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gsaAFBd3c7pwPnoRLxp6tHydOmsWOR7hhvgMMQXhxbM=;
        b=HmxLg82YwJCCw0vmwPAzC6hcbDtg7BubwgbdkntsXvQZZw10g8urGniD+oqvIhDjL0
         D9iwWsjOsJ1lojwlf/fbLnNC5Tl3hYaSKjnAZns5CuCTq9qAaiWDawetg/xwR9fwBEQ3
         qT/EDwz6bRCX3RNbS05J+yNGbHVgBzr7y+xcZlRusC4OvM4HhQjQ7FeePdNPvyQz5Si/
         NEBfwnymHoJEaMZsnKjV2CLJecANKgcVuiOVmnpLzKzByITe8JOI3rtOYj4YJFaGrU/p
         Ciddqm5NJgv3kojXTFFgRsHGFa09kF4OLWrp72DLf85A1LDzeYO+C72hULmhYk/VuoZD
         6gqQ==
X-Gm-Message-State: AB4q+uH/bs1bBiymLGXd1grbUWdFSIbvWRjNqT6wT491M7/qJAcs4Mfw
	axRBSl4YnATC+CtwM83MPgXqwCcnNvZruiUSSzHIKOZ5JMbPzPmdjOra
X-Gm-Gg: AZFdTZetHW0JVqczzvETScMHPUlx+fpOz0J97ZChLlrvOKQDb1BMD0xPLvzpR7kY46K
	ODM9XIwvDLjVhuDZ2/ypOa4KU2YsNhFrRk7446KycZgF++2JN35lPoXtIhGWd/uEAc22uQ/vmwH
	2ayTlsfe8w7yW9iDm1CR7k8EyncnEMl0whJDcrHFLa7gClwDl/VXide5hihIdymE0bEdmpWI/cp
	nGYWm/GU/Drp2ry1oRYsGX6tze26vzPuU9w7b4veK3NgoQ1oSJPaL7LXi3i3Ab5nH3mZ60ANfFZ
	iECwxIe9RZoLaTTW7qnHxVsiMpNe4+shl80TmxOAlMppUL97mjp5U5Jf9ECP0/2xCTwWuNW05jO
	s5f67hO1Pe7bIbZftR18CBq/z9ejVD/FxChwEm+VNi+isEro6Eqw+HimUAJhGae9RjbcL5Ablxg
	IygrolrC8laPStutjjDJxNvytcfpUzgpm0QIOsh1qyieRO/QIMdKTKV5povPGUy5MPFguzC+UnW
	OSabldxAcB9Q/8RSUeMmRXwO79stU+702LHQQplyI+PXfnGIsw43ZMXpQLD5YaAnHdzQLly3U6c
	jQjdetqtQQA2f8maE54eYn8ypnEwBsSp1MEV/bwI5Q==
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr4695216eec.1.1797189497178;
        Sun, 13 Dec 2026 11:18:17 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:18:16 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:50 +0530
Subject: [PATCH v3 9/9] ARM: dts: ti: omap: omap3: drop redundant
 ti,omap34xx compatible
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
Message-Id: <20261214-ti-omap-dts-fix-v3-9-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=3535;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=jri6nBzGvo7WR0hrKsV9CTp3NHp+rQpMzDIfCM+mcUU=;
 b=1lS7PEFCOio5pZtVeK4cloYF1GMA4+9PVFgFZQCXlhz27euxBVf+Ll3rva6cY1BrWiXAnVKPX
 hcsoLH6KL86A2IwjK2UIgYdyJ8Ns5xKe6RtT2ccl4seOqbcIBFeydDT
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Commit 6ddf6c91e6f8 ("ARM: dts: omap3: bulk convert compatible to be
explicitly ti,omap3430 or ti,omap3630 or ti,am3517") added "ti,omap3430"
to but left "ti,omap34xx" behind. Drop the redundant "ti,omap34xx".

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts  | 2 +-
 arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts    | 3 ++-
 arch/arm/boot/dts/ti/omap/omap3-ha.dts        | 3 ++-
 arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts | 3 ++-
 arch/arm/boot/dts/ti/omap/omap3-thunder.dts   | 3 ++-
 5 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts b/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts
index 0c6f14963e5ea..0a32ccc84e932 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "CompuLab CM-T3530";
-	compatible = "compulab,omap3-cm-t3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "compulab,omap3-cm-t3530", "ti,omap3430", "ti,omap3";
 
 	/* Regulator to trigger the reset signal of the Wifi module */
 	mmc2_sdio_reset: regulator-mmc2-sdio-reset {
diff --git a/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts b/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts
index 94f6b7931e333..e231209be3a15 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "TI OMAP3 HEAD acoustics LCD-baseboard with TAO3530 SOM";
-	compatible = "headacoustics,omap3-ha-lcd", "technexion,omap3-tao3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "headacoustics,omap3-ha-lcd", "technexion,omap3-tao3530",
+		     "ti,omap3430", "ti,omap3";
 };
 
 &omap3_pmx_core {
diff --git a/arch/arm/boot/dts/ti/omap/omap3-ha.dts b/arch/arm/boot/dts/ti/omap/omap3-ha.dts
index 19e471eb3b4e1..d4d883f588eca 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-ha.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-ha.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "TI OMAP3 HEAD acoustics baseboard with TAO3530 SOM";
-	compatible = "headacoustics,omap3-ha", "technexion,omap3-tao3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "headacoustics,omap3-ha", "technexion,omap3-tao3530",
+		     "ti,omap3430", "ti,omap3";
 };
 
 &omap3_pmx_core {
diff --git a/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts b/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts
index 1beefc3194224..c2b4c707cd9e0 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "CompuLab SBC-T3530 with CM-T3530";
-	compatible = "compulab,omap3-sbc-t3530", "compulab,omap3-cm-t3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "compulab,omap3-sbc-t3530", "compulab,omap3-cm-t3530",
+		     "ti,omap3430", "ti,omap3";
 
 	aliases {
 		display0 = &dvi0;
diff --git a/arch/arm/boot/dts/ti/omap/omap3-thunder.dts b/arch/arm/boot/dts/ti/omap/omap3-thunder.dts
index c87956c59b083..a0cd06d4e39ac 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-thunder.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-thunder.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "TI OMAP3 Thunder baseboard with TAO3530 SOM";
-	compatible = "technexion,omap3-thunder", "technexion,omap3-tao3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "technexion,omap3-thunder", "technexion,omap3-tao3530",
+		     "ti,omap3430", "ti,omap3";
 };
 
 &omap3_pmx_core {

-- 
2.56.1

