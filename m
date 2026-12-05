Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460166;
	b=5La/RdN4okiPKnfnY2Eo3v5oyK9fT2pwB5BmkwHeV9/UWlShfCC25Zd5ihMxwrn1MMEq
	 ZEY+z9ax8LR6Hsr14vlFCXcSswM9+xbg5OzcpP3Kf17Tf3vuASFqukyAOm67Of1sdLZui
	 h0BOsjuY98O0rh9cRxMcB5wCI0tQenzQQovfrY3gZN5W20siYX+slnO8Itwd0quThZCK4
	 igjF6SaVyC4683QKKc00xCo+PCE0cpPYW+Fo6RdI5KOsVPpOzckhXUCOqLO2Jl8MjBBvS
	 JGGt5vfbfksJ7wT7+bThJghFobJdYYGuTNkNy/zxOtGvqSHUCWJInDGo6vuL1i3R+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
	b=23TtV5jbibDLG2GHZddnMZYreH9//DoX/ZOE045IN2noANqWVSBPRx3UcCQzTN3ldrz7
	 82lpcDutCXRZ9OOVjKolBKKvLbeW3q/NI8cyqSoRL+8FKizwW45M7Eavx8+gNYgfudNBO
	 0nptgYI3KvgnZe2S+VCOK61b7wLKGpyu+bUWocEyFDEpv9ZIwwzC2BQdaLUPTVQJY+wo9
	 FfvhrIP8+grFLJQ0zxHtB/UdAPd405gQ6e7gf3CGtUCONXkjkMP0UOUxJFqWGwWDYj0vP
	 mUQ/RZGMMUAxLw/oTHwUClWOXUSNW0OzLoWfsqLeejmQ25ySgGCQ41KuU7OnOXTkjPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCv2Syiw;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA30606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA30606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCv2Syiw
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1020411a91.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460165; x=1797064965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
        b=bCv2SyiwO7f5C4wL2+G1VPdfchztPoWmxoenheJxZjwyM6tZ2Vl4tA667h2b5ypwmf
         TaXjkLATFKx01ri4SbeOhlzi0tG1V93h/53mQ1zlLPnuWAw3hwzIV33pvTfgAnuAMUmz
         TFSReTOacOt7q45vWrmFQHkHT+n4NPHqIipnk9+s45vzVnR5OHAw1byy5hUjLrBmADek
         OWni3/C0q2cPkNsZnKZOgKl0u/IZ1WW8590ecXTNSaAijAITxOa2r9G7vc4Ab+6o456/
         Ipj+yuUSIinEv+o0nKFasa+Uqu+w+q47mxxSPRxk48DBA+aTUwIoaezTcjqScPdWqSSD
         CujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460165; x=1797064965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
        b=Cl0phWpXXH2cPfDYJp9dnIMWmkmutyroNJ51hIrJMxPeUlyml+HoluKdc08+p9oKNe
         wk23vP3d15QjIBm6HkzOsi5TAs2YGk+Yvl2RG3MzjrLeNrHMCKX+kOmr+jiDQNWHG6PU
         3P2Vs5r4a/8wwf4pDcIzWaQRDZQZ+KuTuJ4TNN1UDZSOm5bw/Im9+GtKzUp0kX5o6DmD
         0DVSM9jI/yUtxtxysrRRi62Xocd7+jkh8sSrTGyVQjBME+JHhPSl19BY43sKpLDV0nfG
         AUyskAOyfrY2pj4tjQI9eIfG94fQgK27/jZAET66RJDS9KVn/DLeHMmUwK7mSsFNMdoC
         Jh6g==
X-Gm-Message-State: AB4q+uEeCqGV/Oe/ARcDv226sG63pvgC2WtuDJV6wfbdb0PpS4A0Jtcm
	Udo2HAO7TZ1G/40kuOHyuU0Yz5RGsFQEofPLa0AEZC8kyGRUw98lw8YW
X-Gm-Gg: AZFdTZe7THDcKYtGoBaYnT4dzbtG2fa14PMP9mwItsVkxpwlcRAE5TnaxObE0PNuyJA
	2uKtQBORe9IguqmaO6LWTD4PTscykRKwV4/7PqUR1JhNKroA2GkvqQMwprueRRRO3fVLWpR/Y+y
	x3TpXsWzMVJ1ypnlbsk0BMnoX+TMvDvS3nUpYFExj+gFyhK1KUkz/zyAG5C1FjkHQig3xJ4pjr6
	vLaW6e1p80WcPFzD75e2+bL8UDVN7mx+Kc4pHkmtfHRz+e+kwkLQCJ/xabCWppTU96BfWkazLS9
	75WbasAx7pBv/AYPcKl3XvRqll1FbBpfdsMemcqeYN7qs2XdMC0LFcsn2ddS1BzfV43p5BJuFb7
	sVpal2O6y2Xo1MpRdGrb7gDaqAOLC5zWcHRnLwqnymcHPguN9GoFlt0ygHz/J1ooawITpZFQ93r
	LrD+Zb4I2xPFuwy2Pg9GesbqkqxPGomfxuYxmOIXxuGLNjLHKYSaBSKv4dvaU+nRg8RZt/acplY
	qy1WrKlinsJOmojeKuBcUqIho5OV2jc7bClOdHKYh8TE8DsnvsL13X1+foJv7bUvu6+Qp97+0ZZ
	HxdNrX7IVaccmD77LtOhnVJECwi//ceb1AZLd/wakgCQT/VFdc14SKKZuxqvTXCB8jCIyGzGnNT
	kNoppGoUM0jDnqbmUZ/yhLhwPuatjlio2pyxQh1XXrP8=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr3933542a91.39.1796460165175;
        Sat, 05 Dec 2026 00:42:45 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 2/5] ARM: dts: bcm47622: Add GPIO blocks
Date: Sat,  5 Dec 2026 16:42:18 +0800
Message-ID: <20261205084221.1564842-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 has four MMIO GPIO register banks compatible with
brcm,bcm6345-gpio.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index f7953effc1..f0359f7ae8 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -126,6 +126,47 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		/* GPIOs 0 .. 31 */
+		gpio0: gpio@500 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x500 0x04>, <0x520 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 32 .. 63 */
+		gpio1: gpio@504 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x504 0x04>, <0x524 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 64 .. 95 */
+		gpio2: gpio@508 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x508 0x04>, <0x528 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 96 .. 107 */
+		gpio3: gpio@50c {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x50c 0x04>, <0x52c 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			ngpios = <12>;
+			status = "disabled";
+		};
+
 		rng: rng@b80 {
 			compatible = "brcm,iproc-rng200";
 			reg = <0xb80 0x28>;
-- 
2.53.0

