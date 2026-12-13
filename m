Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161683;
	b=ycICMyPvIOBL1lUDfrz6edN0tTynhjWTkadEvm6meeB1Ku5oyidbWLzMpSJCrnSvqyzw
	 WRMY/3G7seXMquV2sdn0HJHdu49macZL7vTWOOZEmqxCHsaNrWnpya0anbchlykVZEQTZ
	 Ddkpb+/nfnTXAOC5/5TnFhVxGQv6lGtRHL2IFrZtNNWy8ORLJVEHhAlLFkyWzYlOI/NOm
	 DxgVDmZVRvH4r0zOQwKfQolfe1J0khs2qX6kGHGwueHzPZm1LZSv7spUaiaL4UcdBCaGj
	 cqnrSEPhWN/MR/whW+2dmPtlG8wiWW4ZM/BqrLNec8ymLW1sj3jT6/8NJlfhGCzumwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
	b=0Z8parDYS56KgvTMs0gvLoiU8OQIFSot9kKv9hfZh/o3/C9qke2wx8sy66n6vBk3t1hI
	 m3QBFTKtfHoKnvNMfnSQHxVVPXr1XC/f1Fr1bPwp0atb+aDzZwwY1xnI7vjwUkrs2G/Ek
	 bkG37GANn0wIUi7sdWUBRIeB+k49z3zf7GbPBWkudVaxPmTa3ehY7DY7gAPpru1pVbLWx
	 c17BgOR+jvdi8t+gCRN0owWQiaVZgnmznW+0EEBeBuAl8fLxlSvCrDH1NMdpLY7KH0lit
	 Pk/HA50spFcXkQRV+L/b/tdLcIUS28eSuwuj6BU4J/ANYv18XEhRFHbitjK9MCf3XKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXRTDFCh;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDFB606A690
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDFB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXRTDFCh
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so406889766b.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161681; x=1797766481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=VXRTDFChouo+V3yiIT/KThLVyuzIO1vODQOj2uJ/pkol1ERNKeSEfsEabZMYpmn5Ud
         kaNEVwH26ILoOOuoi3Vogi2aLcg25vZPSOKtoB5kKBJ2z4RPMSGL9liFphO1n0+XOSe+
         JdIEZ6DZRgjmIadRzuxIkUc86X6GMwOsyzP0kyQ/M81ph7LfiEMDAPC7Wgmh+9HImqgJ
         piIrkE/cvPg2lIIAQ+mkp+S6sTGRddlXIP5S+VHjhRMm6YhiywMSQyNbDKmo35iHey3d
         QYxYxyzGkP/HkeFja7CEwCy+I9s+jfHGtl/TN4OPpy2aR/Bpm3c4xVAqaBTTqwVaaLzn
         wpEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161681; x=1797766481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=aBL0uP3mW5H/Q+dfFZRlz/ng7dT3FUPMdSUBcLintiBJMZ2TbrHSLlBUL7IM/VGJAZ
         5abeMzQlzj8Uy3WoVzxePY+zJfepAF8c/qt3j24XA+R5k11xZ+Uf64P+aXf53j8E05AV
         2+dzRFxs2FOzGpBnRuBKE0Z63ZBaf3HnX6XYMN9RrBDwpjSnP/qjghoqU+qZwELyQSTF
         2wnp9eZk4Gwp9du/OK3OWBb2fwCBjhSBXIC+HljCL4ucGKWf+ZrLnc2gcy29UUmnf1OE
         KXCQF868YdoawNfwR9X22HkbldW3TscwavDoSrGuivPS79NH3jOmsG9nyISXgWNL2wDt
         r7Qw==
X-Forwarded-Encrypted: i=1; AL+hErGkBQhK5nwiPRha048ErrbClR8v1r8E0Pi0+6zNZv9HXsxcKldKiDMVwXpW3rUn531P8+qf9OwmRFou@vger.kernel.org
X-Gm-Message-State: AB4q+uEd4WmLoaG8RP3EhP4/bMyVSfQkn/riTPwhLkFfzGRR3vZo2pUy
	PgOW3N8/4G8Bx5z0ToapHvlt1tD0tWFoXa0Fw+bs+q00l5gO0pzxNANj
X-Gm-Gg: AZFdTZfLnr+ndPeq/ECUM+Q/MtKcRsmTqEIPbcZXmyYdZnIoSfCtEp/pcJlTH6vj16b
	rBi5l081bnLYAznafC6kyCL2lQdz8/DKNDZr9T+5pdc6GihnPG0Ofg6Ei6nKZwpwV2ff4bPUOQS
	lyMYMy5PJFC8bsdxel4vplMQKU9aMwEJ6nSoJj+vRS32g6fptQXdna4WNOyDxmTZ92VtEARhcSq
	BiNNkz4cUKhywROrrwI0kKW4rX4EwnwrlgEVLB56EaUAAh9xhf1vxzmO81yCMAwLnRSbSvrfmck
	5Bn656hYMYNSpMdJFApjuH/JboeiMkidRU2GD4H49Ky833b+16ISMf3VqNdYphCEwy9gln3mf45
	pSKvUTpWpbuUNH53/CCwyICPTNDKi2rb3re6tazwm1V9p7VMtshMjXRSk+pxuKE9mupSsS3rA3L
	8PDomji2rmuFqpHEgYjaHkNhB4jU9V5MOhj45gHKBPv5eryJylziRjr+/7ltpb22tnJ7jzCGSJJ
	/8pZeI6FHNSFgayJ2Phjs7aD1sEDLj6xJ/84fVLMTKlAB+YgslpY+1EDX7R3CrqHqiXaeZ4K7YJ
	gdcbjZYLusvBosWxDIfZqEPAqIonxLY1hnNB5d6ehzgDCh20
X-Received: by 2002:a17:907:d8e:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55edda78c8mr221303166b.20.1797161681064;
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181bb60sm56431466b.87.2026.12.13.03.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Date: Sun, 13 Dec 2026 12:33:48 +0100
Message-ID: <20261213113411.2139181-14-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index d42777b7df8f..069e5417e10c 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -170,6 +170,10 @@ struct bcma_host_soc_data {
 	bool embedded_wlan;
 };
 
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -296,6 +300,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1

