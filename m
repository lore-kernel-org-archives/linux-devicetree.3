Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739176;
	b=bnFvWQGLDbMKUGBgCPmghAB7otwD8WQSUXkaJ6HtsMfOf4ybRej0sd+8NUPJnfVpVLT3
	 NeQ/6TTzynt1aNRL/rVhZsQe0ejXkMnwPNU0mu8ZvselYpCiDqsJkz8wdRoGSuQdaepgv
	 sVON5ce9i/XJ6pDPLEHk6UbRpR56aNm7ASPv7CIVs+j4mrVy6vWrosnOFL5XzDac8UPrg
	 Ykj3AhfztnCpBjPE/LRSMGVo/LK+AbctpQQoSwcGpWDjR4S2w8vMi4F9fOZfqvw3XOTMB
	 wbi70RyvE9Q8ou2PT3EHGDGRM63gyBaQjEn22Vp2a9z9BXoMSqQN3O2L4DeJxl42bQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
	b=n+Oe8OmLBB6TYcSlLvf2PizrXCbPCkMW121kkpETHIHk+HApggdZ3SAthjkCCpB51VpX
	 zfhzdVM9coMvmoCXAPSIG1hlh+5Rr89MeG/GlDu7u/WxcgIGCR7bFXPB7ngfMGPiYCDy6
	 OjLFscXH6sYXPTFXw+hjqiastL+RwPVhHMEk8nvRJfdPgRscITxyJ6PFNyUaheg3Z5XNt
	 ypuugEsufvnz1VyEbO5thnt7nHKyojBy5CXQVFaHeSDLvYDzpKDIAARWSgOekzZQ1eukS
	 0ngfyj4UqrPqyVYdCjWlZ6m+HGokeAGOWctN1KHSYLKOdvC4EKobcvQLBEBWbcenzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=sw19mJow;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A55606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A55606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=sw19mJow
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so57149705e9.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739174; x=1799343974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
        b=sw19mJowzyCMnJE6SV6Kuannw7cd0pTjK62C6M/DupVZWpv7hkCGfsGbFoq2V7xFDP
         7Vxq5682tap/w6IzXo5IRiWz9Tk5z2KweyMBZM6R20MaGp/BbKKUsHpKbJvm+ajoNwIq
         sgKF4hOEUrZP7RJ0BJ3lqiyzMUPCRfTx4sYU3P8eK8gtQn4kx4Hsn74QaVLUe6dMUGvw
         yZm2GiYmbBbOmC1zrZgw2k3ZpTfBMGsmhLvYAH3z4pAKu+TNLmMrMGPQBLopPp4JIi8A
         jYmfvnRqVNBItNyGus16OZpzmJmYjH07sAb4YW4jfuHjwn/lkqctlfhNN/uxsuYzGgI6
         iOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739174; x=1799343974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
        b=LZBRhVJxp+d5CdSpzS4p+ZNtB/CFAg+hy+9wWXATnJF2ZzBRVlcs6yHZQzsMtH5O8/
         YlXbEWpszSM5gqS3r8XEL89LqcbPPbcVzRUoU4nECCl2FKuWuqL/fQjBuy2p9aG2vFVf
         V+9SixVY1qAze4gfa+qGEBOa6omu66X9pa14yan0c2eKuVnPRR2F7FWoRDO2WJxUshlU
         Ac4p70WGnnI2NlBe96dET/eblfjEXbO6dQAla1e230lJ2pL7ObGXUZw7WFSMkgGh+303
         zoWOobid6oLor/ZYDP4ja0BulF9QvkCE2qC4z4TThckkJqmc0M0EHRvnLktoKDDFW3sn
         DcOQ==
X-Forwarded-Encrypted: i=1; AL+hErFieWJgbbWKengnQEp5ADrp2cpNVAokGEFeIeq7YYnRbi+kapFkjobmPubt8XW06RK4mmJ9MXYW8RSt@vger.kernel.org
X-Gm-Message-State: AB4q+uHMrhIfLKSuQ0CKxrCi3leCnEeXUxDZjY5hzzDRw1uDg0xxt/Id
	whqdvQpCdAAqXuwRwj1lOOCxXKAd3ctrtRdxmE+AvYcBNbW72uuhlK5dav+IWr3ucC4=
X-Gm-Gg: AZFdTZeH6v9Bbtn1tZ9hFsRiWS+JUC1hJfFEJ9RrByAIgpv2JBAjeQshiS3uAd73tLn
	1TcO0Kh68clrGWxZ91g/x+FeMz3/KNsg5SBnn7DT7VGbYroXZ2vKTLTD7e33hldM08ez1fz89r6
	YoqFqH9xbxJ+99E1eaOX0TJnmHCJoZ82G7thAVXbU43rv3yEji18uQ6LxMBL9WSn+4XC/ds/U48
	Em6tAWzpH7aWpe5TEqP6kVZsm4p8H0vSMSQC1vJkKOtbg+Mki0NbBJHSGuyve52ONcTspgkYN0e
	4Du8neCxC6uP0rh1RYBzE5sEJyT9eWmA4YE7UwWAzz7qIXbwj6hmi9+VHX1UPiMZm/50xY9nJri
	XQ3rHMGlbz9dJKoi+SzGYkDHui9odgm6Hq3jxazOiVszy8BX4D+Z+epCZpjLXAoxk2hiTN271aY
	JqoLwSQnr9F444CJlzF3zrMnzY0VwWJtyToy0unbp1XW/0Cy77LcNt7PT03R0c0BDdfk7LDTO6H
	xG6SbBHhVc9bCX4QtC+FJMBHUmW03WWRsxwH8k8MtA4M5CTd8W41dccSXTPB8ByY9OtLCOc5JZY
	0KruonpEhC0LEJOEzCSVoIT7D1sniy10rUfz6j/W7YRecYi0QI8y+ztaCY63EobN3LaHcgHrPw4
	8nXOSTO0LYiQP5BKGLLJpRgB4AV+EIcjopyVpujVXn9jDYunSBC5qUca88TPm5tDOByS+eorI5t
	yDTk8R8Z4B4Sfz69yoHssYziQ+RM3T8YI1+b0T/A0qdPn5
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr481525995e9.28.1798739174521;
        Thu, 31 Dec 2026 09:46:14 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:14 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 5/5] arm64: dts: microchip: ev23x71a: enable eMMC
Date: Thu, 31 Dec 2026 18:45:10 +0100
Message-ID: <20261231174601.1011498-6-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

Enable the non-removable eMMC connected to SDMMC0.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v3:
* Add no-sd and no-sdio to skip SD and SDIO probing on the eMMC bus.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Remove the unnecessary maximum-frequency property.
* Expand the commit description.

 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
index c0ed3013e877b..134770a49eec3 100644
--- a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
+++ b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
@@ -476,6 +476,18 @@ flash@0 {
 	};
 };
 
+&sdmmc0 {
+	pinctrl-0 = <&emmc_sd_pins>;
+	pinctrl-names = "default";
+	bus-width = <8>;
+	mmc-ddr-1_8v;
+	non-removable;
+	no-sd;
+	no-sdio;
+	disable-wp;
+	status = "okay";
+};
+
 &serdes {
 	status = "okay";
 };
-- 
2.98.0

