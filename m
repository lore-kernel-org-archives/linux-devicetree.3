Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899665;
	b=0SzfKgZWK7fdBqBBfhyeWBT5fF8OqxiLZJ6q3MEcqNSoGfGRMkWNx3FQ3/rzNm0myNIB
	 eBYM2YX+l7L8zhUya11LLn2rWGbEnlTGnnEjSGSEWFe/JF1b6z2UivGI845didkYMgQNh
	 wuH2GwB2Gww9EvleshkeTyKR9riYsPzU3WWCvA16UpZ/YHen2RYoKNMD8SaiVOrbTpGQc
	 bW67EOlUKzdrpti0LxxFIPj1v2fvob/iPkdDaRf2rsh4b1ShJAL4cG6hE1DjmTyVRzsCH
	 Qw+FZgcWv7RPUQiiRicV5JQKsA3JzrAQBebFr6KeCX07P9a6hGaR7dXzCDGn5Y17ylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UIRoq47ZvwqbpGeHTKlQe5p6X8R68no2SyeQk+toPs0=;
	b=XU+LRkEKgGwClcqmMv+c7Jv/NmvrEq7/9nVsMihaKHwqlvc5IT9bhVAdwFL9hHfLSD1m
	 DEQdPrrbMgUYNHjemv7vjAxU6pJlw3gAcxta8Kn3abv+ds1bR8bc9Lll7AJ8SbKjfdsmZ
	 kD1RqvY0Y/PTOF8K/wIXwEonjcAyKY5eB1ayuZ4Fzre1ZoCWgiVujKgIslMPtlcVbG7gi
	 zFKdLsinq9eWRZ02Fk8DphqUHI3V1W4Bvg3Iz/ITKL9fsoUVvpqtBezoHKIeA+nZLgp2L
	 2oyeHvVbn9xKqnif6dvAjp3yG4K2J2dpqPQzMvVF9aEIGudzp6ST7B23kb0Afg9W8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDT57R6L;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E98B606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E98B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDT57R6L
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b931543721so106845a91.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797899664; x=1798504464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UIRoq47ZvwqbpGeHTKlQe5p6X8R68no2SyeQk+toPs0=;
        b=YDT57R6LK42INjPmwSjNF1L4c9WGAj7Wuao6DAdPg9o1qbTYzevMQMjgLC6wB2B2hh
         WkVeddv6flqvqzn1bDmuhaC/lBwaxgSSpVQb/QflO7sbpfVDklHTiv69Vd7A4PTIQvJ9
         04cvx1NtySCTSZ8KxSu0oyX5l1Pjgy3WndVrYm2M93L0R73nrR91kdjhS1y5s25sCbGJ
         4oGQT+O1JTtybOcnUupqAs4x5RnsY1Jh2IQHZHE3TzeIf/Q3t/RDchcLQEH0ygSenoOy
         xL/JvKlv5vjLtfGxClbmW6Xsta2+n/e7cwoAMeNiK3XdrXlrSCR2g0RB5ld01+NvCMen
         B2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899664; x=1798504464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIRoq47ZvwqbpGeHTKlQe5p6X8R68no2SyeQk+toPs0=;
        b=x3IIu+i5EuYEVlzSSWdbe25DFe/+R6Wol+0PBMKfghca/IvLVMRiHQFBsX/izR7wkc
         EyPr2/gBLkXVzOlABr8Y4DaJ4i8bOjpOurvYUR65maODNs+Rb2iwGtwNQ0c27lxf2x6K
         7INDOl+0ZnqcSadMmwbLRFRlw0Yn4ZpChvFegs599XBPgyM4IfRajD/jM1QWiS+bLCpo
         c1DyEKPGhhNwChPGNT2jxP7gzaekPLiggmczGdAzaFu43LJTLxyDs9WOXmOKDkP4AmDX
         p75xkwKAytivbvERgfh8hktktd5qe9ImzhqpJ/vAYIXa2EtQjT7PBBrKq7Vz8uFYgTnD
         QQWA==
X-Forwarded-Encrypted: i=1; AL+hErHV2axEae2JrV6agC/Ja5hNEXyGeQYkZAaqBBhqfZEkBcYsj1co5nkh+w2jAUGsmlo46e4s3LIsSDcm@vger.kernel.org
X-Gm-Message-State: AB4q+uFfkXfLwoltxypfQxl0P4T+iNjudELSGs1NZE1p3EZLVagQseVq
	Q5V1zcbU2dm4ti0zUhX2s1ml3GqeQD2NIDyIXvUrEgxW7iaoR0uAdF2T
X-Gm-Gg: AZFdTZd7HQwp4nCBMCmLErTArbTNjKUj9+yEVVzG8cMcBYo+SGWKgazD7mj+19ovX4B
	GBvnGkD1qL31pFycOykkzp8aR7dp4cfJoPvpwV1WWnRTrvIBVxaDd+RtpJonk5ye1qjAj0H193+
	UJJvjY0pcOE751NBgqxSI4dJlYaXF2xq1I/AC8FM2THPPix2ulSq/j7jgOBj7pccjGhXABHlhnq
	Sxq6TljHAwu68NybnFcU3D1RcqcJR+H66m76FbTdv9glUqlz6pcjJ6HzwEkvyNAcWjWM9h4wfgv
	Gt0YxLXkGrKafMIhccFApbxtpG0Cjpt3ebws3iANOHeOrPPcAwjZf2EotxgOgi4juIO3TcWoEsa
	93ldQTyTYXoV9tt/IIBl6egXqyIFN3YLK9c6QP9lrvdlxT9sHk+hzZDF6UDhpXtxuTuYlgfQqzO
	WocOQjoGJ8XvDNFW20VxZWRLv3XWK+ykEtmsDwNt0c8GB+ZojrSi+/eD7OAQ+y9VTDj2E9nd/QQ
	Lv3lXlayMltHbNKc7CXN4RdTVzqp42cN0eyQD+yV8Ks/EjG7QEmT8IumP4t600QjC8lwoGK8w4J
	O/G+7Tq9XlflIXFxbMbnolucc6JLG6wZ4w56qi9YDM9QTrxovVZxuw/bvPboGnCmG2+APY5IgzW
	XJc5B3zanxEg4CG0cEY4Fyk5Gfcp/gG30DU1Y2xJUd811CoeFjjaZfdl2Ddxe/kHu9POtJsUsNy
	6Lf8AsJOfmSFM1Xy9875a4KZHzRcnCaARfLBEC9j+2fBuZaUqYF0hm/zQ/wVA=
X-Received: by 2002:a17:90b:274c:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3bbbb4845f0mr402429a91.27.1797899664421;
        Mon, 21 Dec 2026 16:34:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm13637095a91.7.2026.12.21.16.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:34:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vivek Unune <npcomplete13@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH] ARM: dts: BCM5301X: panamera: drop cell properties from switch@0
Date: Mon, 21 Dec 2026 16:34:20 -0800
Message-ID: <20261222003420.75744-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The BCM53125 node has no addressable children (only the ports node,
which has no unit address), so #address-cells and #size-cells are
meaningless there and are rejected by the b53 binding:

  switch@0 (brcm,bcm53125): Unevaluated properties are not allowed
  ('#address-cells', '#size-cells' were unexpected)

Fixes: 2bebdfcdcd0f ("ARM: dts: BCM5301X: Add support for Linksys EA9500")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
index ceaa3ed73969..48a8503a97fd 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
@@ -143,8 +143,6 @@ mdio@200 {
 
 			switch@0 {
 				compatible = "brcm,bcm53125";
-				#address-cells = <1>;
-				#size-cells = <0>;
 				reset-gpios = <&chipcommon 10 GPIO_ACTIVE_LOW>;
 				reg = <0>;
 				dsa,member = <1 0>;
-- 
2.56.1

