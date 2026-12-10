Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916470;
	b=Ot71bkO6jqn8okbcXej2ulrZNskP7+/H2j2P0jfA+H3VYih5EVssjpN1Nm6cQt5TpyLW
	 +Ba7h3KH7WT24ynGDK51oX9Um5VZhb6N0mbiDv2SzqyOapAMmR/qCCWmr3LCk98KI/WvJ
	 spIiSjiWCDvpxvzoyKB5tVgQcSJRJITew0PX9h8Y64BpIG0QqXePTaqbGGH35crl1Vrvy
	 J0lyIQLOVHcm3t2sxZXsDKT/paJJQ1AuyuYFO8MNAhsEG4WHfLqzFs7tliq9KKklFLA72
	 r5ilnc/YlD5gwtmsvQldP1KtwCrPs4U2XxBDbS/nNNUw4zj/3Sv+dsiScykp+wOBjow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
	b=OEPDbppXXDgFMA1FigCQEt0KJl2XDUI+36JReApXKRj9o++vvisiWgfbTl7BUGE02MrW
	 xuvDX6WRg39T5QAdbmJU5N+O0I06pIcUFAwdlI1EP0codO587QW3L+QeZ/VJrQMQXOfSg
	 gBSP/fDL7d3CChfMrY1TAcZO8NGe28dvTx91g1TuLKf5trnz/+UjpmSCs3vbCec76PYf+
	 5hFUrWLUwzqX9B70FHMP/Rquf3YCNe0XEa+iZ0mX1zGNCY4iLU4wAD1Egif+2Z+GMJn44
	 wVa4A2/hlD6THX4lpu3XdX+Hh8UuoSjZutc9UjI0I0PRwN8HOQAT4nVl5jOoyUHVBBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8C3uXS;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C013E606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C013E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8C3uXS
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0213202fdso14576455ad.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916469; x=1797521269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=PG8C3uXSdSxQXbLd8rDzY9Ju+d5I4aoxiBuOoxBDhOwTHuUSub7ktmnWPH9MzncpRL
         RaQ1iTG1/SUy+XS9lhaPORF1GqPKISWZW1SfsCkVbbWbRAP1s3t+8h795U7ZDDKCfSNj
         7UbLKwocETOWMATLvy8dzKKSfZ6c820dk+YeKejjX2Iz23tII8jP/qXl46ragtXEb59f
         eKHEKCOOJcsenv176sI43QIdhbGOkhRXIzSfDy1jy9vpvtg6Iky7PTFeTq8Ib/9mxgKN
         pI2OvdsOlkctA6spLt+kOwRRnyKVdFYqMlsH5MhIvUw7L2ewMN4FEp6e5+4rCIihQ7h6
         uqpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916469; x=1797521269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=ESxORvK7T2QmzBfYpxF2PIWnWEd7ukUSPtzaFWDTl+LF9tylNEwpxsNVKSS8Yxy9zt
         w+Odqn0nKXlAcy4hXKb8Ef2qqyXw1TMXQfhH1j0rcnpG8rsb8gOxyTX57oEoLRfylJxj
         IKC22esMZ5PBqXYiL47A6yA7Ok+o7bt7BSRaTH4yFgqRXwlhqT8dKdvnGPZHdLdgAthO
         B2EDHkoBysftXfjKVIOfHqTlga5zSXnFP8TXC8i+P/tbClf4KH+1+mKlGeavQZiHmnej
         kfsBIVb8eYcV+ZCuZ22jtWM9IIbK0RsA85YNSgnBHT1qCKzKxt3PKRGKT/MKDxtaqwoQ
         GnJw==
X-Forwarded-Encrypted: i=1; AL+hErH7XbU3LFCid3+2UdIusfbCXYiInXeL83JXyXwSp/iHGRV8E36JXDn6CuB92/2V3t6zZin8Vti5zz+M@vger.kernel.org
X-Gm-Message-State: AB4q+uFb2cFLxrbdPHz73G3aOX6K5yEwzWUykr22jpZ+hJtS9uF4kRs5
	M5M2FS+bZSsQx3nlRC8+ysfeaA4gzjcA2/woujN7+9tgh8wTrrRrlMi7
X-Gm-Gg: AZFdTZczn+4oHTo1SH5vGGowlcZYNqppNAvvnpl+Bma5iQI2uVN3qjKzRhR81gQ1C66
	CPkSj1hOytbtr8PqSfw76na0D1/BFPVDPI3hBDtigHp83c8w6c8rsbV68em22TiJXUx770yWxvj
	ROnfYwDjAafkP3k9XNHtlh0venA8/pIR9g5YdwgspW78MYdNLRUn+/e4hgwfsl1+e0tvjGN2MyI
	7wKFL7OnybsOrkbGSHzirh2WWcWeQTaYuVrFYOuFIfIREqJ/7JcwtuHVvd9NqWGNxOULiMuCYle
	wYmd8ETjLKAcHwanY3iXE8sFt2Jy2INpynEr7Tj9Hz2PuqcsEAjUoz0ahtafMD4sEYAs16SxNrc
	VUc11s9Q42FjIsydv0rdzYxRvwDsFiLwEqN6zoe46U+8KP6lpEu6QzfDTFNKBbCAFHHjgE1C/on
	I6YjT12rB+PO8z7XTpotd+cXKe2RnqmD9pHluMRRBLRRSBO5i0RW4FRuo/AUTnGeMZdmiQvAlm1
	BUAd3W2p0qy5t3TzVVNPvi+DpmJ7bSqkGj7SzL2iI/bqC4eriVTIPYKD0oiaRvQyGUxpaTOcF73
	CNX52O8wukPfvR+hosgoytU=
X-Received: by 2002:a17:902:c403:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f42c421e79mr72409245ad.12.1796916469066;
        Thu, 10 Dec 2026 07:27:49 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:48 -0800 (PST)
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
Subject: [PATCH v4 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Thu, 10 Dec 2026 23:27:23 +0800
Message-ID: <20261210152731.95070-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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
index 5471a06f93f10..374568acb2c74 100644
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
-- 
2.47.3

