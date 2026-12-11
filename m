Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997533;
	b=ZCZrgnHN7H058ECbofB2CnbXQHEk6C3bocsJ3w95qFfeoYwA8QCkuBxSUb1DG0bxCu1t
	 bQZ9RFxQ1qgVqi3+Y1T7a70hFIP1Og0MzyeUL4NBcrYnyUSDNIkO7KnxhJNEavdVn3pPw
	 3pc9Fbh8nIA2TyuOZ1UP4ozqKhd14b8W/ZeF9fuQIsNblJR8jIusrjF6gngckJFotSn/W
	 w6SJA/1Z+jiR1EwAsREUxtJZtPMX+YbPJ4YzpmILz0hNmgkmZPhpq81kmGHQ8HP8pzJWP
	 iJqiqeFns1PWfRWQiYMGPwhTpWFa86ccNL45q0A870TiXBTqN27ZODFd7bDw9bdGILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
	b=i8Al1pTQ98Pv1hTvG/IufjIYsKCJNwHdUX6k1F/8HFTPdbQ7HsWrvojcLKWaYS9BC5Dj
	 dKohfqO7QnoSE9wPxJns9E490OfJ2U/pTEXxkCk9A9kRnbQ4TbhOCNKOjZtyt4lfkFC3c
	 Av8hxDFka+/FcCvv0t/CwhdkUVw1tMRbHmknui56hTiTG790nuj3z0M1MCGUhiDXz+c5z
	 21qVxEVCj8+iMzMkTBqAc2oQtsXckfUTWUmdkB3ZfZLkm94+Eg3Ehz6Yi26JM+nlAKX1P
	 kwwR/bA7oelDfPYINYj4aDEkHCkpE21+dPE1aBWBNsl5h9AH3BBQpbbQ09H22GoGe1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5clPgBC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F04606A68C
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F04606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5clPgBC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so5377695e9.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997531; x=1797602331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=T5clPgBCzXTgS4DiMWwTjaaNRdeqJOYiZ+nU8cL+IF7l5PgX8LLPDFa1xn1Xgn3DSD
         yY4BiXlbvjVqWV/C+KZCLZ3LRf3mx4pdOBf84b4LUQ3g1VG/BmFFU02N6VGlEwMrMoUw
         dR/1L/xcNM7xk0yDbIkZ+rAM67YQxUWB3f1GLYqQj2uUtKQqGYM9GZTchKRCboMx96Uo
         a1neDGBNL2A0FXzi+j/J9ekia2p9XE9u2l3+EfnemGOjRIOiwzAkDGA40oSG4Zs00FAg
         uxvw32BRFBSXHH10lQIFohPT074s56SnMDoz3b9Oi40JJQ/L9933HlgKFaUSFhRi+42r
         S7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997531; x=1797602331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=PIJRLDCxagZYNaLdDnkfpG1qgmVqjHXYqTvxXkMCI2PmBY5EqpL/+RiOODDgcJ0KE+
         CvX4TKC6ZtCep0CKrDPtKFTymtR2k5EuWBetZwtJzcEj/beszjLyIIRHU+gmOQQV3J0o
         gCyVvigZNmKuo7G3m0JdV+bNdaWpwBvix6h1ZzqdkWIqJEOt7UeyG4QlXwCBlGEF8hxB
         ubR0iUzLbu8IZKmLIwE1cfDE+SpFSTHlnCYVnw5veDvVvhkRIY4flgtDNXo/44XerEBy
         0G4QGqNKBHf82njyfj5Lr9T0/1oVBQyAYi7QzUNK2BBIewScVsjyy1tbL/ybC241H5Fk
         OI5A==
X-Forwarded-Encrypted: i=1; AL+hErGh9Ih7yfCAT4aJX4q5sry6wnW/TVfQixW/UpbHxesTuXaNtHRZ6QBGJIrpDPiMs3W6YdGl3/MknEVQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+eGVf0VZM6cvj6kSvrMe8+a6Dmat2sFUm9dNpcTN96sGiwGncp
	hB/IwzUrKejcfV7PkD+cydxtVIsjtnxXLenyc54dItgLoZQjT/bV92Oz
X-Gm-Gg: AZFdTZf1iwTD5eVBCITvOQHeR3dIGqsRRVweDHpqZ9Ff+CtQaox6xWrJ+SmK1APCH8x
	Hfz5iOF651qp/4G6kxcW8dyy+eddBUz477pn2tlz8bPavzaHkRk0nxc2qoT1zEtBF1ZlRe+QcmQ
	LpdqiTKw6mmsr8qLgEqHq4ismCThbAYO7WkgB4BLjZ69gZZxqM6NLNZn/CF/LIzBUtUmwVbOeeQ
	tovXJq9MU/5J1Hz0qm3Hfd+0cBuGW28jPRAh2+hsbrS2X/N82CRYFksZZwEAlmOZlszRRA88i/M
	cHblaAuUwnKBxAjOgXWxUXt+kdux8cOeLmSRPOUubi21alN4qDn3iDoGKGKO0Fyk3KzNrthUa7z
	M0AykrKaexeJJ8OMnRG2Uh1fmqL7rrlQwWk7K8fF/7qF5A2DpUMdDQ8g2X4ExWRlc8EgbrhgNl1
	nL4j0PLobQzn3u9tqNNreSVMqqyctm0oyxf23eXXFchimUtRttww0QsmjCck7aRv3FBxJN1jAha
	Jn0CU5t4aQo6a5LNeBbIIej4wz5ZZGxZqDlJNppEemlRhcdc58WiTzLJRAmapy/UG+61wbWaqsI
	v/ZtxxVjfO/7Iy6Gihs0zETKLcpLBxJU09um/KBCqdNWvNS/SeA=
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc27a543f3mr53835855e9.35.1796997531150;
        Fri, 11 Dec 2026 05:58:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 6/9] ARM: dts: sigmastar: infinity2m: ssd202d: Correct memory node name
Date: Fri, 11 Dec 2026 14:58:34 +0100
Message-ID: <20261211135837.1216279-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

Memory node name didn't include the address which was causing
validation for all of the boards using the dtsi.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
index 176e10a298968..74621a7628b21 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
@@ -7,7 +7,7 @@
 #include "mstar-infinity2m-ssd20xd.dtsi"
 
 / {
-	memory {
+	memory@20000000 {
 		device_type = "memory";
 		reg = <0x20000000 0x8000000>;
 	};
-- 
2.53.0

