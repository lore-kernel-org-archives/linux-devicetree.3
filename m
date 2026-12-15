Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374867;
	b=AwRJCv25HpMFStkob+rUHjxykg6hPvwpGlhA9J1SKBvPHJUia/ey9cAV5GvjZq8Rzis+
	 V5V3kWwCTXRPSgJJt3rGmiMHJmGLxo3kUy1Wd3ZtX7GbNbqRuowDjX180+jU+wn5EfWT7
	 7ZGPJgR+okvb3NjSC2qsq0QBMjlyt1iMbAF0palSVufZicTOPr3iNQsl+bv0tjDkfZeSr
	 IJkl281vh9Vlmsm3U+zrkIOgaM1mgF8e1oJvB7ikkmShd5AaHvGWmdU+3Dz7MBdwi0Czg
	 sp9ZiBiDigv1ZPl4jsCjme3Ik2LZ5Tk6w9DI8imc6wCQRJXgV3i/aT3M26s1JepIIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
	b=3ocy32E9GyXtYwSa1PLFw57O87paOKA7yjilIavvVih+ifJYdPLpon4s8q+X7cRxcBCQ
	 x6hxOBf6dWGexf9HXbxfA9auAQ4i9XWnZ0Y0LB7kB0vJ5rliEyjAQ48etNJZdycAdL+px
	 6oYEmCHlVQXtP1Dg2cptvA8m45uaG44CIAcS+aV/zysqTXT+vqkt8yAccTGqyAVMh0qp6
	 pkBgmx+uFCR1HLGgf3+gr55VnV5sQcQ9qq3fPcqPT9cMMDg5D2j5NMeVVTt0rW95lWNfa
	 zl3z7hjFXTAZ+kt6HYARhOVRpb+qhewuzxOXeyicjFttuJpC2E6Sv4N3sx9PI2JS6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0F+7oLY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B00A606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B00A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0F+7oLY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so871862f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:47:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374865; x=1797979665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
        b=L0F+7oLYa++wBNczyOFugoXE+g81z0ZVmt7i7DUWCq5vSX/WE2Y4fDgjJ6QyTyzKwU
         zGnpJ9fAjgJvHSTiIuUkC3v6jyOWfbqsceM3MtMsgMiGJtuQ0pftlfbAw+Csjoy266jw
         vURSKpvzmFGlYpX8JFVJhPVdWdts2svwC9NYPQUiaT+ZbT0SJZvYOfg/CGZcXVhmSzxi
         Yh8a5TCufKG/Dm+PpTLDYBLh2C6ZLvALlodqrOj+CPJdhBWlpoz6c8KNoBTedtVcsjAo
         N9DL/xkuCjjl4W+/EOTYUfWC7ybBlOcCbZfXxPAsMZkK+IJm9u+A/D4UierDsprRXwXV
         FZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374865; x=1797979665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
        b=AHiijfn/QUo1gLyyx+gvoAyz/pUnZF6zIcgmn+emo/dGC5uvPxaSuFjRGrS9x1R2Q3
         DiUtPrFJpjpKb5ZnRTtNmuJoa004lFw7YJxNIbJx8VY86nqfkzy7xydVNsnPMIuVDpXu
         tM6S+2v3SAKukED0v0qAbv0HWkTx1zHUZFp2EZQMuI8U00D+oakSvwY3apiRZ62VhOW0
         OPowBGxHNdNTWDnzmQW/Ugzl/OJZyZE49JwBle496rvEuezJOipIIHQrDTqtsL2zurjD
         N6oI6cDpwXzPAXbqIdF0fzzZeQYTPIhUv//9ANH3iji/ECYPFR8L6VBbiF0JQ1TdwMVc
         6CYw==
X-Forwarded-Encrypted: i=1; AL+hErHG8qDbjYMWqWDtL4pR4dzCdsRxohqsO59Dv1O9EC9+NHtOyg75HCRE8zGgK2CB4Q+n+f6YmfmazNrm@vger.kernel.org
X-Gm-Message-State: AB4q+uHk4aNeYEy55ulE4KeLOMqpyouY/ReVY3wg5UvLjGJwfSE1Q7WM
	ootSxl+HJ4+Shm9li9f0pijGtoDAkiHJV4nwmwsUuqmcfqPntw0Ak0AY
X-Gm-Gg: AZFdTZdXNyPJACWI6PIKLzHT/PT5GjJGCbhV1ACuu9bN9icnz8JO+2O1oYRRIiUWyfk
	w4klG52O5EUsw7LhTnj221Y9YyRCtT7zwkzLd7A7Y4uNIZafRVxaKb7IQMU84pYsaaHvSSSkhmi
	gu+noGFKTeLC+XuFlpu5WJBG84dcUR7KP7MTmw6Y/ifE9uoRJlCPq7bHilwa/to+r8JpJxU0Ffr
	ojQyYf2UZn0zUxaVJoWHl0d47nzESLaHLwKWxGY8SvqBe+M/ny2fgwyTp01gdT+8PhpZyREVUFN
	tSf47Ehmxb3qm9Oa9Vn1LnrP/LRVTkuBzod6yOrj5BeBXqcostzFBz6vSEBeD+GOmwKzy14lLo9
	VwGRwXIwcTgiElIRc6emvwFs5OcVGkAGY40Msmg4+81VVwd8uELUQ7OowjkFAGezgIak8swW+A0
	A2ey8eA55dKOp+Qtb9BLpbARxhNa+wm7xC2fV9YG35aotFszoe0Z3hE8pwQVEY0Q4R7+9J1vyGh
	YdBXQe8a7L7q4bs7eQgbtPor5UCA+2H6ehthOgvNQjuvDgUduH68yCJmVskPtG92unYN7Hne8yr
	R+JmXoCnAaizWcW8gZqqRxBZ4A==
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr7364115e9.23.1797374864961;
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b04csm1455179f8f.3.2026.12.15.14.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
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
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Tue, 15 Dec 2026 23:47:37 +0100
Message-ID: <20261215224738.191955-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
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

Add the watchdog and the MDIO controller. The watchdog is a separate
block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
Reviewed-by: William Zhang <william.zhang@broadcom.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..acaa19bc858d 100644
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
@@ -126,6 +134,11 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		watchdog@480 {
+			compatible = "brcm,bcm6345-wdt";
+			reg = <0x480 0x10>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

