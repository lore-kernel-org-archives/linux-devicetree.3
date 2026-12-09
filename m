Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803596;
	b=s7MRQDjQ8abWGD5V6S22xEvHQIIlWloapIoI0zGO03Hae7bVr3JjcvcnqkrYTBttPSLz
	 mSuOGMsgFAyKHxPfKIx3WfEGFyIm1FUuB0YuGmJH2KNjU8459eAxZ9P0CXmf+7E/DDXmg
	 9HlYECJVc1zmIEV05y5E1WxoSKtjrNL0HE0/+xOYq54IlvxvbyLIRXJ73RA3EsIEHVm/R
	 i+bHbj/ewpRUS+EkBWDH3nXoeUAUvaNTpb5UmWwb4CVQPW4e0kIgcC4g0ZIKfFSQPCu0B
	 kiodthntJYLqxgCLwW/zzw9ubArjEhE3/Oyl1i/KpODimyClixDmYLRis9B6jDjt21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
	b=N4l3vQLge+2ami6obkAxp57H1vOPXMx0KVo0F23JQ7mFqdH6w47HJRfex6vFcUKDG3Tt
	 FiC0H8XZ5lV2vUC/59e9Dd7AQ4OHyCS7FZmqPRGiYnTSZTAFOSSf83Xsb+X9M8zq7dokU
	 uALmo7AGqf4x6C+vJvc85JJlpMuIIPIJ1EzifPNRlynvzzAmx0koCCGt//e81GTXazivA
	 6dNzdXCRGLMfZ58Dpcsz5uwKOzfU7bn+j5CdnOWPZ2FdhZ/BUv47jnPLjNrSYCNLjuCF8
	 nzhn4ipvCgKn0GwWHsFMAARL0FMEeoGWPMj1ZNnMyxfDanVjKD2+nK6uDvQsvTpiUVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWOXMhHS;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFAA606A33B
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFAA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWOXMhHS
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso79060366b.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803594; x=1797408394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=bWOXMhHSJX6fV7XYq+4jpKMKf9SPQx2dtuWAxVSceRR4WtIK63ZgUheBJ0JM4cbqF3
         wqXopP5+ib07B5cQhd4ie7vdTjXSqP5Ikbhw9BHz96Yn4vHNJ7rn8WXy7jxNg0bZ3hny
         IdqRnaV/PuhlF+lWcxKGrLqWpwx60pIuIm9KA/PrD/nPrwcH3ap6lfv/jjDvhsElAB2D
         1Qbf6BGMdT6fSIgQ4d5jxV3AskCiJRYnHciobxKUbZW3NrCiKAAImb/nAVuoe/DgEVAq
         n8ZDYvEcqiYWrheGpwunO492jBSRmU443HxHrgXRtWE8I6PmkRlLdauJQA/PiHcZwR0a
         KvfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803594; x=1797408394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=PW5vEVTmwEp9d1BemBavUQFGwJJ/oB39mH0CMaxRtQN2d89YG9CCDK3dzdp5A81R2L
         IJNcePb8/iDrjBiF//gZOuKp7+cu8ZIFVqv9/OcxNXBqBroLOWs8cSH7ACSgg87G/q7G
         bbht7D2rMLKyOoZdRgJFEM/rdASQ0y7foE/8vp7ALf356ogOoACsCv3toND8pXe86wOl
         Nzptm1gy6rc9msz1dIKlZOLHXXHuzb6BJsbyZ5nfYpw0Ju/4r/xJgNCEANFvTu0ucgnC
         ffo7BOBDp34fnlLYhEM+jvq9dQZCgJbcIEHdRS1IUTBGtDMfYPYhOq4BPoZac7SIrJQu
         y2pQ==
X-Forwarded-Encrypted: i=1; AL+hErFcJyBfkQ8YpUWA6FeM8t0PngTY12xqGe7iLFnrZNxpcRfMBdxX1vVF898xjeSkUOnzXnMSOMF50wS7@vger.kernel.org
X-Gm-Message-State: APuU4Z8BI6kRxJUEHEwb5qdEMfXiUwCX+HPdiL0kRSwrhKrbSOnSxSO8
	C52xE5Cl1kMFVWcZFZ1+pOj/+yPg0qA5e8R/tUfNXPA/ZjqzlgTEPc83
X-Gm-Gg: AZFdTZcENFacsTyI997RgzftLvbVV6ci/qDmdY9xnwl6IYwY5iXgE3Q3ARS2gkqI35l
	xPWOLG8+PL018rfesuhh46bNEyklb02S4CuaHdbRXbFCxHXNPfTRIrilVRbzoyvk1irgZJdKFML
	7rXBMs+d5N7e4e0PabhE3WqiMTlVYtkOd4DbEpKI/NrXoRX+YrpKvDSjXH0FPK8jPUply0xqwbJ
	WPG5KxaN3/Sy0Dbb21Jb0qsfFToFoTieVn4CLw08kKaK/aTCfX3HcAvUdXD6KFhoQzlf0bMJoBG
	b3f2a0SIP5yiMCTfhVU1COX220lRGM6g1mYYAruxDzJvaLpscVMRsUJUNgvgQeSZBUz9HC6NbKp
	c4ncCpJoA5lvJnc3gPF4FPvmRSOK0oBjof0hO/djciC5Q+MSj/Wry14sYmSpZp9v8zE4kBc3i9f
	dOvi1+i8NdiSA0DPawqkv3KKpgeyWPaInkN95gsS818DL8Si7cYDCnMlAEPKmUF8j5XpSM05vv6
	zUzVnJ0Qzk/1dblbIxIaOpgFobtlDv/txFusrd8AQI60MQ4CFO0FbGXoOs4yDp3AIBsAGUB02Ui
	iaubJamJ5fGtPYltdIaFE4C75bLK/ZFmxw7vIJUMeWTRS9tY
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id a640c23a62f3a-c5596706b9bmr151076666b.49.1796803593982;
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm56693766b.22.2026.12.09.00.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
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
Subject: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Wed,  9 Dec 2026 09:06:27 +0100
Message-ID: <20261209080629.24676-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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

Add the timer/watchdog block and the MDIO controller. Reboot is done
by the watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..4da8466af3de 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,19 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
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
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

