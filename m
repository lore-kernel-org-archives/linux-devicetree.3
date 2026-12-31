Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683216;
	b=40hRFQg0BSceoti3Fr+EOBd9WUYR7Qa8LmRCJ5g46sjTQxOhZLaGnRS4iz3XKK8QgY/i
	 KsBAc4Ql+C9g6Mde2ld/Y5qotFx+NE7XeJSlbnjm+dqI3Ti312Kv3SQutv5H592D5eKqq
	 OLP4VX6wBJbVYCJuFp/kfMdnRj55SwjDiM45H5qFfoEjAx6ly6U3xS4wo7sBfwjjMgvXR
	 gx8ZlGTkamflybJK4yS+OFVQy6APMtRe8KAlhBKjJvLBPoCy79LNqULmBDZQdvD7mVh1d
	 oX0UxQOXKeqAYp73QWyAv0HPj32whIsJDsI48gCtbjGf2EyilUICIrQcB99XpjiObig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bepez/R0EbOb1IrcaK7stzYobRvLoZngRozDwbxNTb8=;
	b=C/10KLaP4I+ZD9B6YjEZPLfBe/KAm2PYLdagbcxuAM5ljV+N2To6Ewm6Jdm7cFgs9Etd
	 Tw0NEYIIvjqg8ZYk29uL9NA2VICedffQIo6+p/qqvua4kjiqplDCLrrMn90PYhYffTBWU
	 utl9mW1xzNk36DS0RnZXhU2pynUkv1amczZVPOd05IqGJjTFemUhaxq8t2DWpFoCuaXCS
	 f1YKboJlOWyTXfyz6xDCToHd5KFry5MgR7iKWYT8/ri9oCYjfb6XE2fe9A2hJI8R+8TGe
	 eltjMrpwgxxpu97G6x1d3PECaGJjJYt2YDqd/Ki5RE3KVpzD+fwJERu4bSouCW7H5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEEoMIju;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D63A606A6B0
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D63A606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEEoMIju
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94bc68130cfso792706885a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 18:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683213; x=1799288013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bepez/R0EbOb1IrcaK7stzYobRvLoZngRozDwbxNTb8=;
        b=DEEoMIjux0hWm2LfZXK5EvNm6uHLsvxHgM4oqjb1O2XTC4bjVSZGR9YdaoZz+/cjYO
         T5X2kQmgT2MTwGjExPUkS8SFiI+gLlfDoFks+iSbLicEIdOf1rbM5Y/kdct65vFNd0Tt
         sgX3rOQUv/ykzF6cukIRWAogbgtxorwETYo1/PycqkWPPR/WiP96wYdYFaYfkOihOrdg
         2ECCDwYb02rVf17gz0aSkRKUXI3cxO4uP9Y/mQekgxQb0bdTvAofL/Fab28+WQgGlHQk
         FTw5yl+5Qq5kkRlEguOOO2yctB6aKmIGAWtLMudBqYxvE2PQzTjXhngRItymxR891WK8
         fnvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683213; x=1799288013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bepez/R0EbOb1IrcaK7stzYobRvLoZngRozDwbxNTb8=;
        b=dc1i0U5e9b3kJSSEXfjvlKFCF/xklVDSenjNmGALBicNM1Oc1npE1HeVH9JmQUSdbP
         HI7QrJlawjHEx6t21BLcOurJkAuMqPLbho2ukiMFs6ylkcTSKWe1ozDeTU+MrA9894W2
         qzaP1WjQHcrCv1MWsUaZ3be4lX1tZ96ej7peP4yemyuuQqnqcvlXGQAR7uis1TT5bDLm
         jj+R/zL1gOKlSaXEpa3Urm9FLfnavGi1K2DDhFXr5shabYvIj3VVhS0ZIKYUmXf+tMCe
         EB3V8PtN/QaWPsucn8kin+UhW/6sElK8NVd0tTfwKiG+iHQL6CLh/IxxLEe6boRihFFA
         XWSg==
X-Forwarded-Encrypted: i=1; AL+hErHctbW+dYP2e8vTVrCHR4jtJrA9qtMgj6mzJgD9Br+J0pmZw7nwcU2Lg7e8RPt/jix4i6qZJV5NU8Iz@vger.kernel.org
X-Gm-Message-State: AB4q+uFWheBOtxJPmT5BjFUFGX4F79Jtb64HnfBr7Z81WWJwIcCFz9G8
	/ZaQmDihcKGr41/+Ory7+vEH7G+VXmjRHa9pc3GABi23i2a4lhR1p6ApNdq2JMMUzbk=
X-Gm-Gg: AZFdTZeLALPoL++KGqUg+zBU8P5DuS7CAMl5zELDmtHgl77eyBI4EEzL2WMXDWIjF/+
	tkj2o26Kppuwx+QTONGVlOOE4WnKBIU5Pc80wolNtOmV0P6elE/SrwFwZe037cLB2pREI/l/YRm
	aT5DGLE6CwkZO5TOAZo7YuvFjFtI+IgtRVMPAht+ouNL9c41ALZ2LBghM89qGa9mcXOtzBCoqRY
	eMql555Dq5Mmnh20/eWTeIhTdQfSLKeWtWICeznHuTrIDlOA6ktZLoOIiFOC8e0ZkiXY48qPfe4
	+OSayesVHEgGDqrTez6x3t0QLw7nWmAzX583JxwkmwoZUnBb/f76o6LEWftxdYjMveTRua7v3Y2
	cMUMYoiliBH5Rj2jMg9nWRUoyNmZ3MmsJtVt4A5oc64YzgjeXuHOC8Ukt9Pav+w8YQUz0yVJpqs
	kIlocW4E0SjXn8GASniOIHkO6X66G1mbPeB+XXfIvBhCkI4/tcvz4hz7Knz9HONkmqFSv/ah2dd
	0vcpCkJaejBnDJzaxDOr9U8rbmK9sTQDw3zJ9d91o2uA9pZvuc2U71wUb89Z+kS0ubHJpz5hNO3
	DwcuOWRSOsv5bcaVVcy631u64VEytUTAw3u3AbVTVt/ucF0B6nfVgIKTYbJ11eTynnz+Gy8W5gl
	cX/dvGWXVnmjsJVzyvqPT2WkdIycuJbeNZ9MQATmc3NTUqS8nFt5jlCA5DytRDDBbaHcjDducyD
	r6cP5EOA==
X-Received: by 2002:a05:620a:7018:b0:94a:6de0:5f9c with SMTP id af79cd13be357-9562d656d43mr5424282485a.80.1798683213040;
        Wed, 30 Dec 2026 18:13:33 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2681632085a.20.2026.12.30.18.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:13:32 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: sboyd@kernel.org,
	abelvesa@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	luka.gejak@linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 3/3] MAINTAINERS: Add an entry for the SPMI GPIO bus driver
Date: Wed, 30 Dec 2026 21:13:25 -0500
Message-ID: <20261231021325.365078-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021325.365078-1-trijalsaha2012@gmail.com>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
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

Add an entry for the driver of the SPMI bus on GPIOs and its binding.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..2636dc946e66 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26888,6 +26888,14 @@ F:	include/linux/spi/
 F:	include/uapi/linux/spi/
 F:	tools/spi/
 
+SPMI GPIO BUS DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
+F:	drivers/spmi/spmi-gpio.c
+
 SPMI SUBSYSTEM
 M:	Stephen Boyd <sboyd@kernel.org>
 M:	Abel Vesa <abelvesa@kernel.org>
-- 
2.98.0

