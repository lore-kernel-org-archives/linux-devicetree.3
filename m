Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807549;
	b=NWgCL/Nwuiqm9fEOkPfDVmkH5cMN7+55SQ/d8YN+qAnHtySgY7i4SAMnfp1S0hLbfYuF
	 fQpc7BkIrw/0bAj6iveIC9ityc1qU0kBBowFyXQ2rWuHS2aeWjr/JJSxWYEbWFT38bzWn
	 PJSR0YvxOdpEtAnR1d6ag1XRTsHnXwxvQuO18SHnjjtGkLTatg8pWwy7lZPQ/w9mOLe/C
	 JXb8go50UHuBRKKrO8lqoUSyy/gER549fJHfN40+9vZJouQbPkStqpE2Vvlv7Kk81pu69
	 5VB9aBI4vb8RjGyZCZbAD4bV1DnHTWTdPp0Yhj88Ho6OcLuCHZYTazbHewmroKyklmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
	b=jSSQm0N/j7c8Z44BZDLw75TIObs1aeAaZJwXT1ZBbwGZkCpi8LrO3OJSAfLNiZ/t3sQ9
	 vjg4w0BnNt0GrvpqaqYWsnrnMURwQhkhf7GCtp07e2rR1V+VYax+P/HvV9U5PBRCwxT85
	 8BUi9Khx+zgG3UrEY5NAhY3ecu8quECMuFU4t4Nz6o88I5YzzuliQ87B8+8AafIJ6Oue/
	 fJC/ndolKYjNe3mhWPJnK7xcD+CQ9/2S+3GSpTtdxIorQ322dKiCQOUzsBHPYE5OCZZjJ
	 zX9boYs8mUJuRfCoWumlyNEaz+WjBupEVZs0ucnKSZrwqE2KhdieLxso8/ekWwvqlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XD7P5SpL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239ED606A336
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XD7P5SpL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so3167305e9.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796807547; x=1797412347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
        b=XD7P5SpLGoGM1rlvkqnPuayLg9YR9H2dDxy9EA3KkOtlL1LnH+LnszV1oXtEY6vLwV
         DUlslFYpa9XJ9QaWcrAWXcJpd+aMNVT5AvRNyctstnlI2wFdXaNnK7HNfLJubB8ZlLzB
         AiRrT7MVgL5aymAqYSAKOk+opElGPweEbPyLFraVejyDnAqo5+GZlGc1QibKLQ2AZfrj
         or4I2QrgLgt+B0IKMnPbSTCG2Dl75bkfmPU+vqmOLk0VgM/2IZhlgNqjrzX3PJnYEJol
         FWNDm4HanfusoY12ZFjnhuo6YyaZLpRPdfvTYs/L2GogJtgtAnh8bbUF8BrMQ/iD016r
         Pxvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807547; x=1797412347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
        b=wxhBfMBUrOkJt9iLZRQC8qxS8Tu/5ZgujhoWMFfjHTw82nI+29WejMQ9s6WahgA/U7
         hKaUqcuvRsQiUWlbDKQOIjgQnChYPvn1xFYtMOv4a0uC/5Jj5eXp5q31hE2jB7KKlSkd
         gaNBS73uu1oXfAOnPigS4jswsf/7h+5nVAWjD9diPnxiJT0KnuLwpkGtzYuSTMiZ8YpG
         qAdFdShtEmsaTcscv2jUr482Gzwm1FIzxwqsWe3Gk8ss60JyvZXqZVa587XTOAEAOqjn
         ngNn/RHFNMMBRGht/5xMLwQbOzKyhXYKzteDqm5SveRgyMrDXbgl8N8ROGjWeGZAeqkc
         NUlQ==
X-Forwarded-Encrypted: i=1; AL+hErEd5W2G8B++rukurc/hn2eNGXddhyhIXDZ1fspceLia+wSUsmR40FnBU76gwv7Xr+hgZAgzCphMwqoI@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ae0K9DMWg6rJlZBXvkCxbkx6upcKFd+LhcxhJphRtpRiRDqCs
	tlZdx7hiwbXKJsx6VWJ8yYlV+HHEMSWAxaZ6d7oWZ21M+tU8B6Pr9c1isoirQUAbzOk=
X-Gm-Gg: AZFdTZdwd0S7QyDWW31hwzyXleOCI26QoklXOI7PLkUjhMlIpEvPMNyigtureShy+XL
	xmKnxmvG0OeVi264gPcMaiVENm+qEWDj9TK26W1Al9V2e68DoJxwxMc02//7KKqbWVVsVH6EQDE
	4b+r/c7OjUfqRYmJhgiAn9c3n6V9LtAuAFpLp2O31DnJvxB3VExZmEaNmB7gn+CxtAV25TBLF3H
	OVEr19+qwEBAswLXgklGg3p61ryh2Iytm/OFrloCG31sjggf4YSKXv4ls8/Kyjyazo+4pmtbU2S
	BxGEAr8tkb+x5YfpG7lGeb0Fpsonl5e1JoR4+fWNRCPvJKDgEaxBIN02iA5A1GqjjqlZQuoh4dn
	3Pkmt+AcnbXgcHzRYhhSqNhroz6ZUyfvJ2eMi0aBwhsVvbxnd0oIGLimprF1rywO8sXhXG5brYr
	XWQiZsjywonhuHtxdwTP2I1sqomSwiNCTYZbgftYXY+Qe4B5pFd+L9VwXeXPoBVOOVqq947q73v
	3+Z6taEAF665OP9AJ3ynFGi6CGggL/mm5Z8RyXu5r6Rp+wo9As6BmH7p1KRWWRRBiZCi2bjIMDv
	2vLw20J31f39pDCLpjufl0aeROh1Kw+cCpjlptl7tHjBrBTw4CUTrWT2ncLScEw3Z6lbQrxDq++
	mpm/+GfF9bw==
X-Received: by 2002:a05:600c:4e14:b0:4bc:5e8:80ed with SMTP id 5b1f17b1804b1-4bc0ed341b4mr38115245e9.25.1796807547596;
        Wed, 09 Dec 2026 01:12:27 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm20606485e9.1.2026.12.09.01.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:12:26 -0800 (PST)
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
	Frank Obergfell <frank.obergfell@bytesatwork.ch>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Date: Wed,  9 Dec 2026 10:12:13 +0100
Message-ID: <20261209091214.674690-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
References: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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

