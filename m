Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397064;
	b=GJrTn7JEMeQcJPe3U9oYcB4vOMkj+i++DYE5XQUJMV7YIKKGXtu2mN6WY/tPzflm4/ek
	 C2BtNN1DH3QCY+fkYJlo4GGNjJ9jtVcvlBZ6OFxrSH3+pmWH4ZiKc+EgCdLr//KnojTxu
	 OPnO/xWGHhXlvftYBdXhCxWN1RI2K1dZUeIz/sG6uOr3iputkEclPsM/jxVu3fEzkBues
	 gFNeKMpDIBnovAO9EuOkFO6h6bajBTH25ugBF8SJvv4PfJELfDH1zKUxDbFCtT8QDx1Pp
	 mSbeorSwT3jbT46nkcT4As1fp6M4N5Ij3GglYIWn7R89RbhEbD+SdjmTSTMzTnMteIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
	b=ghoN/PHdb5aEG95WL86aIap1j96dIhTxXtYCYDeQu59KZf8q097RQuteTs8a3BENB2wi
	 ADq9KVSM2Wcf4LqJBUhvSis8aaxdNdhJlusAkkFYb8IymPUUnA/UfXGqLe7vkXFW3ypmh
	 i2hjdi5vCtyjoq5XfuuVUH4BD2KBRatnS1UZfSnInSgXa7esIEijlmThXzHywywtwd33s
	 XeOGufpr7y1JrcdufcpNXRmMzRJTASJqE0KF7MuVbUztFadGG9jw4xofn0j52dWGJCxiF
	 Fzq+lDDgK8YjCjjohUc/G9B44hWNS0xxlPlnTgf8hjzYH9o5druL7tM0XmrEh02SXXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKu2Z2M7;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B83A606A684
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B83A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKu2Z2M7
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so177630266b.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397062; x=1797001862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=dKu2Z2M7WTxw+Y/3B0uJE4rivavthDLVb8jiW5+y6OOeVDmoNnLpaf/HMUbzJUGVXW
         eBAZvVtyPQMr03nKzbPZggSclqdA7Z9ToetABI/gioxk8GRwpdvPtLH8ltQkxJv0ue6e
         Q3LGliH/K2KvFb9lNfSMWP/GTreYCysNxvK5SfKgDia7wqXTJag7MoiniiWvc7a+tFbp
         jZ5x+OR40WOulDTmYOtX6Efw5GuwFH4SvtnVuNdqh8VPPXDLJcpwEbw8pScvleV00MY2
         K9iNtdORNwFSzz+wJwTizF6JSIWX5Lnm32OVK7KTQFSBFQ8hlbciDN0+9oFZ9HqQG8WV
         ZBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397062; x=1797001862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=y2pvpa9a6rLd6xcEblwA1i2KctPzAw6yTGDxxBZyNPqPw9MLK7AvEue1u+UlQShSWk
         nbNh7SbFtYdtfo2IFDzFKBNEO3FYeJOtmNqBISZlLCz3fj/8aukRSz84u71q09+Ua2bo
         NURB10ZEyxGMYtzOmT9FrexbLv+8kJdeGTnAgI5P7S1WOcvT9dJdvEX5YodMcPZqjvup
         d1y5xtlNGOAUHyXRNffjZFlMDs+Js7M8IEYZTp8pIGkXr7KV24823sOEgR+n+ql0/CLr
         LQnaQ+mNFx+TSHkyBhe0Swz92O88YDU1KAk0dVFZ2MVrQpUZie/Z0obqUQzAyIJpzjDD
         +Taw==
X-Forwarded-Encrypted: i=1; AL+hErHUdxR5fH/CqMISnhFZFB0ru3TFrBHrGPPezZwYaHGOpirfyfg3Uz1efUA4TM/Yz3EHyQIIK3goLl+V@vger.kernel.org
X-Gm-Message-State: APuU4Z/zz6NP2L+ozFDi5rsadjoiM2b/a3ManPF5PA7sazu3c9wDTq+4
	hZ5hdKUn/mHFD4pMXlXee0v4JsJpKR0x8AlKsWvMC8O/w97nwpxo2JZ+
X-Gm-Gg: AZFdTZclud4FM/GNsZCIxPsMF5TCAC0x4GbSqPpix/Rk+6rx2IaabjKD4zSTBK0WJ3i
	91yn5BgHElM9sxBPNV4v9T7h8fwglQs4t/Qn5zfhcgzxNhWJkkA258fAnD7LZ/B1yZrfxs3XPUZ
	0A/gXlV3Wxkz8QM6nflu0E9uUjhM0gs3mivYbizFvLVRx5ipzk/nXzakB6TjBcVReoXemhuZkNB
	HXcbDD5sYyUgJ4YX65Nlvld9f4CL00x5KTdQYP2J+7B2yjketiY99L00OYJJJTUkxRGd1FHjZ1v
	rvnGkDePz08EvGAbPFzc1/LO9Du6omrfcv3YM063B0qqzpdBxtHh5rQlaIIa960qvYlHlmpXyt5
	U1W6agZxySqAWuhegHLwVIPSqxFRx+kJmzT06qh31PsrkGufXplIBpdZ6YAH6kP5BfEGX+JSg6N
	4JfRktf0pH8fRWJUgTvS7pxIY1m0dbxaKRJ5pGU545IeA0expnYIYTm7l1gvCZovg/l9eEEgN+q
	RQnxUXD6GkwamE5yK6pM1uvtsV2Qv0K0OiLQKjVJ0ybnJOstYw8sCwDPbpFzN/vjFpaCBL06Vf1
	lFGkMvatBG+dwq+2tZImzuR2M1OS
X-Received: by 2002:a17:907:73c2:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c526200212emr173743566b.3.1796397061803;
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe1bsm128070866b.50.2026.12.04.07.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 3/6] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Fri,  4 Dec 2026 16:10:49 +0100
Message-ID: <20261204151052.393800-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b..217f621fa 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -20,6 +20,7 @@ properties:
     items:
       - enum:
           - brcm,bcm4908-twd
+          - brcm,bcm47622-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
       - const: syscon
-- 
2.56.1

