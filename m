Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345963;
	b=ES0SyV+r/LM9C7DrZ271ObZjNUlmwvwdw8Bk51nCxkGqLjI0SUzxQIbbA7/iEeJRvse6
	 Jpa1SaGf2vTCZwyk3mHXkan5uQpheZTZNyW+FCYHavEYuQypb0ZnREQ+Ju09Opw7pRiMg
	 fiLS1BWqJ+PtdDt6Kby1CgIfpz3L3+P5SaeZgIsct0tH0qGJ2o1G2/Ivj7j1qUU+vwnvP
	 tYNleT0N37bNTIRxDeZbG2UYBxF682vqGbeYHm9uKnKmY3AjBcr+y6PwHTJwL67kMDOlk
	 VeNqkMAogfeRoXTzczX4d1qODCt1U2wA0VPXTlwGhis1qEi1tYFihNjHkKw7GDovwag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
	b=JKRxovxHjfrWquSQzthhODBKHfm25kXX5fLTvbJAN1vYtZNQRmOhcb26Yz9WHWHtkrBW
	 gUo4Ig1t3eEAVATgGXF6S108A97DfmbnuFRSYKtaVasPUzAwqGPAiwt7oq0ziWSBudTBq
	 nHbD6qSbABJGaYaAWnLXfkBX5udpUSoWD/JeyvZzI/9wlIIKUqneOm4HCtWu7X+ASI/mi
	 2NnVhyqUAwKH5pTZ8gduta2N1iEITNFj20EWtmSVh49nsy8WqkM2ooZP1ZX/558RMTeuu
	 Cnok+ktGMsOe/UnGQOJhsUPEIlCmmzlvj2MbMGuKD+hv3fydTtRimG4Gzp1o2bG8H5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwMkuBq;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE77606A33B
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 00:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE77606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwMkuBq
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04fab527eso4455625ad.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 16:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345962; x=1796950762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=atwMkuBq11O25m45Ix+aV9bkXBKuMGaCk0550mOYblOI2ii/Dx0QBvM3G8KNgShaRN
         tTBI9dKAQMT0uNgzPl18aWHyzpZ9lPBgsQFHkbBxvMA8DX1HxOeprZ3BG9OrGD4DJxVt
         g+EFfvg7SkK0zANKpvt9dO+3ObZ54Ox5sHvwLG56bY4EmoeLzPbDbr+G/PkLZUQolJCz
         f40iiVNdbx1cWav6sYdULpiq/vxqQrxVoMqQFhPOU82pTJeX2Uu/o7RlranWT94eugBy
         45Y2iXZNfZZNofe1gxayupopOS8ib15JFRsIML6VbDHZQM2eVsSjryTG5NWFfmADS5ye
         lNLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345962; x=1796950762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=YHq7IBfD4oUzUKnc0562lj0XOjSLQ6tuuItjd/vpyilmE8mzhtsaj5/3wdwYCL5IYu
         i0ohcfNLRM8eyk4Rmvt0YC1JOYVb0UmNnyAmldJUd4mZHNUXE5w2dhddA0zoygYSOltO
         u4jtVHEv+miwKhk91evgzB0kW04OhdPuiPRLUgjKrQyDnbD8RdZUbqSNz3Bn6d7ad+MT
         nR9JVNSLFVmy4p+h71EqAt0lGRip0KRfZUjusV49QsygMWlfn4vGpip92ixve7IRcVxU
         1Kqwn2RHBMnEsJ9YHp7F5gx5H5q/UUY094QNzaTrbwPBKrh8LdC8GQfX+HVo2jYxCbOJ
         tnQA==
X-Forwarded-Encrypted: i=1; AL+hErHajx+XNIvCaAP5lFpn42EzIdEISO0JkweDIox3OMXRPETUYki5GS61bsaFTPoI265SjwLgIGxF4AA8@vger.kernel.org
X-Gm-Message-State: APuU4Z+in4thCdmVq8KZinsNWXJutazaveqAYNOzBiqssBDNoVt+fqPe
	nQrzk/66YwfAkK0rwj/71qvURiGlhBa2tLk9SjuoqHE1yec8ZZcRl+jU
X-Gm-Gg: AZFdTZetW0mMoYuH/p1RkrE7bP0qGBowrfwV3Vd8zTnDyvSe7L8xyke5rto4h/eOClK
	7FFjw7UjMXbNsLHa25B7yMDK92mW31QMc+2k0IBWWfUkq+gYr0Q+9A74qIl1JApUcAoDpUy7Fo+
	fOFOBiUDzn1ntUK7T33LBCY3iil/XDnrvAMCtSHZQ1BFs+NdR4bPRD9CPPuGGnhN4sx5t2Du/bB
	FvCn0Y+XI8t5U0DpVenkYb6mMBeRo1znTnsRqGE8yVzQrciT0iskBuoAC/Wjne47gbE5sokIL8J
	bK4E1YOGk5dyH2DbVqp1/OCy1phFA1MAd0T7tujQ7QWTPRHl1tFE/sTopf/hmQEpubBIrjrFOyz
	pNKL24I9x7apwGhYm99SOUgNnmxfyJ3uSKtivDP3WJrSzfxRSZfYxX6rgs18JYejowbzU+hUQhH
	qaxZUANbKf0OVRKt3lZasymD6i5IO9O5YmLFoeMwqlPlHwwBz/28nmZIoJ7U6KvL0oov2YOVCYO
	l0SBIynjuFTu+WVOZCDIvh2cDbZlruAHmjMTcNSkK9+/5LU6ncITEkGwXPJQKAbwRDaTZRYZr+t
	1564hDGLBMLTgS+5l+B+F9bPSonaxjdjyx9/Og==
X-Received: by 2002:a17:902:ce08:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f1ba164a6fmr2643695ad.22.1796345962151;
        Thu, 03 Dec 2026 16:59:22 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:21 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Fri,  4 Dec 2026 08:58:57 +0800
Message-ID: <20261204005905.29740-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

