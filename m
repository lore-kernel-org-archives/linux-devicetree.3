Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460161;
	b=Xdyf3FlbUZXyOJKrtEvDtDLaUq+Mbvuynj9BgLcXyFWMoH1N3Gy7Kk/mm1cKPxGJoZuB
	 uGFOL4IvOAwBnKzirWk4DUOzlWFwkHIxXvgSxCDjcoGlBtx1Km1e8NzcJn0TgBAI5imc0
	 AGo1Sbr4bfq+msp0pxVY2xqWEoVueJ+f2lvqwccVhkGzmpSDigvLld5euZwJqIvmFfOgl
	 g0H47iSbMkI2JrV9CYEIgiM07m837cHqb0WRmOkEezpBqSX13/PrTQOPN+Kv+YmikCO1E
	 qq73ng7HZyc2OJ3jWu8eeN1X6CmjyTQqT2foHN2qvDTKQ2E9JW2b2ATQUO7rSYbb8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
	b=MecNOlfhh5Jo9ZVE87uqAF1ZnSswm9Krxpz4M138Hn/4tPW6f+2u6DZ5e1Ck0pWWg+e1
	 87WqgAv465JNFsRb2WIKZUZ5qWIYPvRNcPchdF+u+e82+aFhMx/ge80L3rUBFFTBLbvSH
	 HGQxAhic0MiZSCKrGq5AYh0BxVRHAM2T4FUa51S1blgM47qzM4EDIgxy2oIi6kqAxJRtA
	 yW+fptxUiUCRpTaJIvBYsYlc3cwcJ65BrpPLv097bqa1uQEaHRYPENRFm6sv4ImfwAuJb
	 7ESV+ipQChOqmp2pedq09sqvHFo0ywlYIOgAjarY16keMuDj8u8vvByEBxFw25gvcMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leG5CTTT;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020CA606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 020CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leG5CTTT
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1302514a91.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460160; x=1797064960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
        b=leG5CTTTsE+RiSmXgCkJZ37N6uQD79uvYTMQLn2pFxvD/pkjVQQxQR/gd+JPhx10fl
         zgyoK73pkSAKJa0SEM/ScNvc/8WF647Ook2cAyNZC0kRCOF6whM5R7HC6yKpFtRRvqPs
         PGxlS0KCg6EGxRf2NJrfk5eSEBzFveO6eMwm0K7/D0vdXoxlfP7RCJGMnu/9Y4gkBLhk
         IjWBuSA6tZE53hoMR21Q5SHaHmSUYi6wgiYf1wJQzE5G9aJ2E3c0L4HbxOczfhXO2om+
         7wzWnQVr9yCncu+7sY2ZhJqPB0oIQTz458ygiySU2G7uVlHfEybPwaBOrw6HvbaOCUb9
         TJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460160; x=1797064960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
        b=PnA0m0Asa4Xuc6XmxWjMWKaFx/QPcOUueIwyiHTjx09+SLR6pWMxUgTR25k9jPE0Ee
         y/jD4sk38e3bzMxm5GNIu+WLwpIOWkNnm46OYu+5/zzQPa9AwEPX4pXc34BKBi8hCVc0
         8b6KlnuCrk4Sg+V0NCISa58y8++VVqX+cfAgazEZQxchnniQ+t9n8JFbm9W/Xv6FgfFG
         JNXLYCpNJozkzrTuUqFjF/oT/lMMw43fuacybHUIrpFQQtXXcbpsyxAZi/lKFCCT801D
         gDX6kgASboMpx9Iu1nfwHIgX6+Y7RqTCfj+r57jG/K22deUTak/EhhsN5JpoQSioRl8Z
         4d7g==
X-Gm-Message-State: AB4q+uHmqMXJczpmti2wqGZIl0/KZ3hA1vJw6kk/CrrlTkQOX2BilGT1
	G+Gl9VWIpToBmMhBrWwaC19YqRJoFnsldXT96wzFfcy80Cc2ASjXBxL9
X-Gm-Gg: AZFdTZcraSjRzNnmQfYtss/BMeUBiFuU6fHNV50mHQhablRl3RXlhGIqpss4z3ayQWs
	hoEa82FlVCwZG1jDcm6CUw1ox5q7kwsNI7+GS0fYFNJNCE+IQ0lk4Ew/qDr2bY/GajbNaDx4ETk
	mNo/7ReeckWmDPythhjm83nOzhmM8wfXZvNc0BH/h7UK8YpvlQxi2YjpGvWQoQOKPjO0bbu9t1o
	e9hPnObSfKElngoK2CeOVi9E31EldKQa2W4dRe7V3M1MyuOr+WNIgRKsWLmEfkbodFt5BuIiei/
	0NQ4jz3FZ48M7w+h8sOaW4/RyZW4rHhv5hCeQattm5qeSRIyka+qrtexF36N3JiD9Lqx53mHHqy
	k4SebFehBenFBrOhUx/DUu99DwKbd1ByPeq6WJkoQn0sFhn6gHZCFsp7h8RWIy1M6FVtJwhoTTm
	RAV7lckGBZK0TsnNG+V1788LL7bH1emS3OTgrSTvau73mi8RfpwGqQVUGMSH6Wzc8kDVNWBu5HN
	obSidXrqm1VcP+ONFr6+3xRiIbuS5bsIeg82xdMtBVg+N+N0tNn3eC0/6MygecJ5AA1yOHffkEB
	vDYZ1W/veNtIwfvOk3GLkkopx9YOqkibUt9MuZV7EdQMGieVDHARwXOvZUDUe1D76FOvU67kUDZ
	gZhp0a1AWQA/cG24WGJ/AUjNAg/WUP+2fx+tf3WdcI/M=
X-Received: by 2002:a17:90b:2d8e:b0:3ae:533e:7e40 with SMTP id 98e67ed59e1d1-3b5e0649eaamr4101819a91.23.1796460160341;
        Sat, 05 Dec 2026 00:42:40 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:40 -0800 (PST)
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
Subject: [PATCH 1/5] ARM: dts: bcm47622: Add iproc rng
Date: Sat,  5 Dec 2026 16:42:17 +0800
Message-ID: <20261205084221.1564842-2-hjf3108@gmail.com>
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

The BCM47622 has a standard iProc RNG200 block matching the
existing brcm,iproc-rng200 binding.

Add it to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c4..f7953effc1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -126,6 +126,12 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		rng: rng@b80 {
+			compatible = "brcm,iproc-rng200";
+			reg = <0xb80 0x28>;
+			interrupts = <GIC_SPI 81 IRQ_TYPE_LEVEL_HIGH>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.53.0

