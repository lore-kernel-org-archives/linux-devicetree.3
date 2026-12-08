Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735307;
	b=AkI5gPIJ+UkDsHzF+hbfUwlJiK3c1D/sZfG5L11CVUtKnSqzhdLe7d8bjhQH0sVGxuLJ
	 gdK8u1as4qzzpGldt6Y8lSQ79C/r6RgoIer/0vpEJNKL225+Lv4TUG5UhSaALpKTCCyMF
	 tfsutcjP+GE6apaq07R8Ez+dEN5ocQNpN7431ohdP80f0inI5WEenUOXAPWv5wE+fdIfj
	 shw1gLHiHKXyouGj/3CmHPz6dL0J+YimCfWWjDgrb+ssvxlF1ZGaykZpOVjn5zMQTxk17
	 Jucn7G2UinfQ3TmY92cxefb3Oe3uCUWBqKfz5MJjLpr/a4ehwU87CeErhY3/miz1xAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
	b=h1Jq5r0wxhR9pIy54D7uzhKh+Ca9vEaWy/KQ8XpRqxps4C+kWPh7K7r/kNl79ztnobR/
	 z86xq9twn8Fy0YKxtQOOB0mWh8/f/t4QObnCGJQbSxI4FDi+MPhRnGkvQjCxLNb3Th+TI
	 pcuDQLBrY4BSAH7XsieqRc+vhmHE0vmpjWcXzKijDS4AYxK6kBb0kazLBUOvTFRbXkpAJ
	 Zdr0TUaCl81EqsGZsYYnnUWeNRPC+EqGyGzib0Wh2kMCCe7DGqKwGzb9SALzLXnIBC2RU
	 JWtNH7Cv0LoaUe8WQkWGX0gMU1p1p7jMKoF7wgvT78keqJOSYh5deHF3SPBFB3hndrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fixbT41g;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5349E606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5349E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fixbT41g
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso28647465e9.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796735306; x=1797340106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=fixbT41gaKLPHzRdCzhsQTBEZ9/7W/qyonlGus34fPFlVhFmbKLHn0EB+lV5jWNJqn
         TRrBAz/OgkhrJHeC3Zj/edQmYQa8I72O5alY8SS6bHuSovYfPwXkoDWpToc7JZlJmmM7
         6aGPEuu/5Uo1Nti1Ah1O1nGqA5hxCprTunXgbELKdI2ssXXUr8EOBfzasMlJBp3XGEq2
         ZiJxVzmo2BCJsxA1LHzjyStXLzrWQcJueVjbelELTYA+HNTW1/t4knx9Ulel+0i5pI4y
         byJbmmR/KVUgAcNfYyu9nS3V6p7/3l/TEsrRgmwCgJ1hh4b4Og+k//kkK9Y0Qygy0sFh
         ts1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735306; x=1797340106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=osvUGvTGVESyqskbSwV12SEj3SNzK8f1qeCrPemmun2iDvksYdn2AC1DXVhgrymi8Q
         IVS+hGfRjfmpQEAaWku8sPmldiA93YAaWuLtXdsVg1/b5EEISC2mHt75bAPg6cS2Jy7V
         HHINUU98tWS4hP1YBPMzIkCKN4D2AIYHGNwaBBgimpC7VwCFgTbbexyAfC6/6iVDIqfQ
         GFMQ3wofxujtFOUVS4MrRQhwx7lACRfQmFT1T5GuPWyLjiR8mnZbE3VJMZcFUJoC/5Wc
         dA1dyB9ewKWo7zK0z1/vtxsD+BnuOk52+jrfxeQAWdEPllemLFInh4c9nFjfZ9xeJSef
         kHXw==
X-Forwarded-Encrypted: i=1; AL+hErGBSJni7+PVtCqQleZDb6vk+sC1ICCNOBRXhbQwCdZNT0adH2kdP/oXMVfodyzfE+YTUsibuV0XLBpF@vger.kernel.org
X-Gm-Message-State: APuU4Z9zrYAbVbFT9xcPzCzGmiL5aLXun/QEIq7YQOaxAY5Gk2to1Yua
	65nxK8Y4gjr+9HGGjgu0xKp5qkpFlp5Lpkt9hNl7B14bn+O2+mqSwrShun/txhVaM1A=
X-Gm-Gg: AZFdTZcpyYDHUJZ4V1AJSpkU/Op79ydRXjvcW5m7q63jh1aT6G8VsGqZMogMj7meXPa
	G20rdS8zLCghyJc7kIBayz4AF3fXEgTfqII6g6U3D1Em34kMIZ/x/DwAICo5ydYMDfVng5FfT3F
	XM/AMf+ez+KOKJ7jbsq/kU+bDcpDsPSC+cKzrUebivvHZbK9yByWXs1W6qZETKgm3G3eRkjfxun
	68HNWFBpEfZIzrG4SC0uAlqUoasN9LzmCYoAHaXMHAzn89x4i5iC9RH4V/haEYacc5uJozKYFA4
	vdnqgZcZANPkD+kSi42SEIOdgvduV6qUXdujZBtr2yaBp6Z+kfT8edK/cXXSF3tIS9tjFyt2H6T
	eldjSLImmaisduFzJ8l3gl3iktAWK5w9KFJaMKAGYeOTgSzW/JtmItSzUC4f5oO2RS2Qmj0a4TW
	itQ0GAzSX4A9hN70Wuzl8yT2Lv4ng/KBdkomUEavd4M3wSx3aBJwsnwvbPAYtrrVa4U+zxamVy1
	kcZdF+s/FRuNoi1acyG6qOPrhz9h7giZwdwLejLa3sbYWba/Cj+NXzlbbd2EM5WIhHbHa9SBt+r
	IbL93cIVNLVqq6YvAmDbU1QcJqn8Q6cTS+pSedbVLmne4sHhuxkGHOE9B+abYthV2taQq6FK96u
	2Q7nWLdxWfg==
X-Received: by 2002:a05:600c:698e:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc078e3aeemr43136975e9.34.1796735305614;
        Tue, 08 Dec 2026 05:08:25 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm45182975e9.0.2026.12.08.05.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:08:25 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 1/2] dt-bindings: arm: ti: Add byteENGINE K3 am625
Date: Tue,  8 Dec 2026 14:07:56 +0100
Message-ID: <20261208130757.559408-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
References: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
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

Document the vendor prefix for bytesatwork AG and add the compatible
strings for the byteENGINE-am625 System on Module (SoM) on the
byteDEVKIT-am625 carrier board.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml       | 7 +++++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..1ad83660225e 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -50,6 +50,13 @@ properties:
               - ti,am62p5-sk
           - const: ti,am62p5
 
+      - description: K3 boards with bytesatwork byteENGINE and byteDEVKIT
+        items:
+          - enum:
+              - bytesatwork,bytedevkit-am625
+          - const: bytesatwork,byteengine-am625
+          - const: ti,am625
+
       - description: K3 AM625 SoC PHYTEC phyBOARD-Lyra
         items:
           - const: phytec,am625-phyboard-lyra-rdk
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..b88083c1b0ad 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -285,6 +285,8 @@ patternProperties:
     description: B&R Industrial Automation GmbH
   "^bytedance,.*":
     description: ByteDance Ltd.
+  "^bytesatwork,.*":
+    description: bytesatwork AG
   "^calamp,.*":
     description: CalAmp Corp.
   "^calao,.*":
-- 
2.47.3

