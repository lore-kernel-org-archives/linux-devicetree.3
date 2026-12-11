Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973082;
	b=zLsFBAFXRG/SerNYmMllk3er7fNskyVYItICISNr7R/XVflNR5Uykli1nxCPmtlqeFk3
	 4mzoFJprsZG+FVz2hdg2o2z6MvSLmNHr7uf8tgL14O2pYvGV3g1ryuV/qlAwNW7FN3ZCs
	 kDwOmwsG61xLLxIhkL289+bSQswEmHwjz7Q0BFBjGXfMDack8ewPygus1S/DOqsMQnvc1
	 GicRtRYpyR7qrps3Z+OhxsbvyUWm0sOwwY4UoRq4bkyg57PGwLKbk18A882IPFM2tsEli
	 qfUJ4cirINFHLqXOAGA0HlekggmrRSiQjN92K4i9rWsmUnF8eOWLcSMmI1w1V/apfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
	b=TMmSJNsShMtLSStHZ2YBhPATuR3NwMOUv30VkqUZNWWMyWi9wkV7mZswBQUnQWPg5sDo
	 NvCokj0LS4bTmvcmLsldIREsAlrw9xoY8yxCmWior6vjdN+W4a3RxiHE+fo+p8Gc3njaX
	 gibGdYY7qRrlXl68gD4O7bmGALPp2mZZIr20lv5dTfComfgD6In+M05mcIb1P+mYDvCXi
	 maMw358PnSVuWj5nhQPW26LVc3UeO7OVUcnlFLftXcdriPKkpZerfLorqATcl0tSnm3sb
	 Cd1jGKEjnwGlD5j5vQFSJINSSD7LdusrI37Y4fa+Y6+iS0jUjkGaX7J54hWeWJxSoRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRbdFz+9;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA45606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA45606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRbdFz+9
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f11330e550so3269755ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973081; x=1797577881; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
        b=WRbdFz+9e0aGPv5PH1Fee/5f9ohu2q2dyaYQm+/2iRlii/Lp6Bj62JAnx4ZTydUDaR
         Q2jPzTsC4sYIQBMqDXHtrz+kzLtHzunb31O63diiJjcDO22a5SqalAq5ydeorPvnL6+S
         f+X+Q2TPB1ZOfqaaLf++IzmC/wJTWsM80QGUqgoP/1NxMfweAlzxm4w6kD39boKVO3SV
         MAwBDOD7tU3jxa4wKr+QoTK5akUKr6uCpODhiTkeuppzLhoyKWUTqSmOW9dOSPOiOIW4
         MKyE4XQ+hK2+KPZhxzg0oUYv47SM3mU+Zhyt6inuxyhibxqEVytTjqtkq2tkmdAsjEp9
         Hsmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973081; x=1797577881;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
        b=PpOqqO2O8z2e+jbqYX5JXD8lvmbBxkov7UdObfW6YAdK2/tsWhsYzfzeizNWjgSP3r
         7GjB472N/pw3jhLG9elxgu+5ZibCqsjHOJ34OID9HFrtNyLTCbVceCb52AE8ga4xTc/a
         nU+lf9A66/dztwqgg+aLcAjcaoNGIbvp+r4NQb2Q2CeNaeUPVPwMF8xYbFPLrRB/krQu
         JAgBaM5cWRsa6VSwZlAr/N3tNt0mcH4GWwDb1ZpjBwhB3DEhJEko2tcdw1WF7Ip7A8yM
         irKv6YqUMUMHux9a7JOuHODVwaL5RbCqoBiDYiSnMSOCJtm1oTfnLreLzTsx042vujpH
         SWig==
X-Gm-Message-State: AB4q+uGsUjt1EwuFt3KdmBXJRgtVcoQC03xnmHXjxU0BB+fgMsvAZdw/
	rjlFr3dl6KmHjHYUcBRAFNAtkfvmM2butY3qc4bi0OsORHlRAJPhDrKd
X-Gm-Gg: AZFdTZeJdmVMwn2HLF/6/3+nkPDpZg5TPzSz0malqHZB2Lnc0z86RFlrDoM2pxGTXrq
	NNARHAIWe6pj+QA3ej3IUBDe3FDsQDT/Suvp2dNtdbyzrdEfy0CmCTyz1q7KxOmFPmdd4fnZhRm
	JXlyiYMMt8dMnyXvPb9bW9RaeqXXjgnrG3CTQ6Sc0EvcJ3CKlmWGKzjYnsa6mahc4dZwZiaysUd
	KIACmFUqxrwZXz3wkao48LBV4VWUF3hjnheOnZdtG5F9B8lVPPDfPTH/vmCcD3b2a5zEydh47Aw
	y04hwzlxpLgJJsHunFJxr4vY/93qpm/AGEnx53yYo3kqzIp0AZGfSfTRr1pnKefAnGTBZOZjyQJ
	RVILLEqrxbgN/vZqKsc1AoLvz+VIFMwNnlH8G/SKDL6NId4jZI2IEwDOXSfrSBuITE7vF3YBOMz
	CX6rZf/oOAp7HnHClLQhziihOic/LoiVOErzIJx0noUB07piPLRwWL74vN7exmkxYKbAj8EXx/r
	giVrukU3GyDZ06s9wFWpZqUHxwqKRAzvjmV3EKANxtbg8Rr6C+aKLQjvO7YDODQBpoOlXnsnv9P
	DymV6RPQl+3OhVUzS9I8amLH9YUlfvpHhlkT1LaemNzMsSTWHSHEZY9Qu8rfZ5oeZgMYxg==
X-Received: by 2002:a17:902:cf0a:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f47bc637c2mr17625415ad.35.1796973081330;
        Thu, 10 Dec 2026 23:11:21 -0800 (PST)
Received: from [127.0.1.1] (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f5dsm9959485ad.36.2026.12.10.23.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:11:21 -0800 (PST)
From: Mike Hsieh <mike.quanta.115@gmail.com>
X-Google-Original-From: Mike Hsieh <mike_hsieh@quantatw.com>
Date: Fri, 11 Dec 2026 15:12:39 +0800
Subject: [PATCH v2] ARM: dts: aspeed: clemente: Remove nct3018y rtc node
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
Message-Id: <20261211-clemente-remove-rtc-v2-1-9c344714582b@quantatw.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MQQ7CIBCF4as0s3YMUKHoynsYF3ScWhIBpVhNm
 t5d4sKVq5dv8f4FJs6eJzg0C2Se/eRTrFCbBmh08croL9WghDJSSYl048CxMGYOaa5TCLXujBD
 U7skQ1Oc98+Df3+rpXD3kFLCMmd2vJWz7vzVLlGh3A+nOds70/fHxdLG48tpSCrCuH9OULASzA
 AAA
X-Change-ID: 20261211-clemente-remove-rtc-557600c39c6c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, Cosmo Chou <cosmo.chou@quantatw.com>, 
 Potin Lai <potin.lai@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, 
 Mike Hsieh <mike.quanta.115@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796973163; l=1303;
 i=mike_hsieh@quantatw.com; s=20260522; h=from:subject:message-id;
 bh=gji1JtQGfzrDyk+1mVGBcoWAqlkuoZQMZPG3Bmhe958=;
 b=qTe5nNHDywOkdbLfN4JGazhoDfLkJ9SF/bNUKrbl+x93Yk+5vtVG1xkMSg6NCXfOxOAkvrrk3
 jxpidL9voN4B2rcVneIcyRKOqPlQBLftj8Qa1ZyZkf0mq9ESb8LS+gG
X-Developer-Key: i=mike_hsieh@quantatw.com; a=ed25519;
 pk=DRIErV0xX0KMBlR/irAsbuN4L3egitHbC8FHruUH4HE=

From: Mike Hsieh <mike.quanta.115@gmail.com>

The Clemente platform has a second source RTC chip (PCF85053A) that
shares the same I2C address (0x6f) with the existing NCT3018Y.

Remove the statically defined nct3018y RTC node from the device tree.
The correct RTC driver will be dynamically detected and instantiated
from userspace/early-init script at runtime.

Signed-off-by: Mike Hsieh <mike.quanta.115@gmail.com>
---
Changes in v2:
- Fix Signed-off-by to match the sender address
- Link to v1: https://lore.kernel.org/r/20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com
---
 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
index 820d39a92974..51e90a4fba0e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
@@ -958,11 +958,6 @@ io_expander3: gpio@21 {
 			"",
 			"";
 	};
-
-	rtc@6f {
-		compatible = "nuvoton,nct3018y";
-		reg = <0x6f>;
-	};
 };
 
 &i2c7 {

---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-clemente-remove-rtc-557600c39c6c

Best regards,
-- 
Mike Hsieh <mike_hsieh@quantatw.com>

