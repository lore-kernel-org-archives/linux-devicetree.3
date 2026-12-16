Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403051;
	b=wI4jqYZJh1rcBp28KNp9ejsB7rRJbRm+DH/4nj6zOX679InJqY1+0icsDZjP4py3B9sg
	 2zbUh1/M/HqzATyVJ5rJiDp6e0CBBSCAhPyAKR1HKo35LLcREo9fl0JR8Ky++hMxh59Zm
	 C5gnrqXmSPgiCON6l9LDUo/A+59DiwI7Hfw1vHOorOaM0NMPyYINexMw8NNBRgRS6x1yo
	 3HnxpfuVhR0dhN3Ze99g214eS7tc501TDwpr9aBLZURLQGn9j2UpiJx1nx3TetakGEfhY
	 8csa7633SGKIxgQGL3ZxWnQBFDowSuFKZHXg6p2dI9OmgePJWIgoIX/D1h4hqMMqgRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
	b=hDux86KeyZonCprHMqdFUcqPJLCc5rZjzVTCoZSo7AcCdf9eBpsejAf1oCYDYKAtS3mF
	 jo/us7IOPa9rWnmQx95vfse+OBFQLKKLQtwUuNLeJb52tFN85Jx0fUWoZ/xM9l9nquzEb
	 W7r+ZtF5Jc+bAZhixh31RLCRAH6f9bFI6tFKjllg4Gn8ElJ/d/g3olA+swGp/Y9a65ed2
	 i6p5KM0Vqsilr40RuqjhWJM+Ggniv/Psq5h8hrV9ENG8oqfVhqDsw7cP6IHnlgbQyMqyr
	 aPNbKToPh007aqQDIkKb8tPwECeUoMwEF+yqK9SDG3pvm+n0eRe2TggUdzoxFGHSo2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcVxE0tK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16467606A33D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16467606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcVxE0tK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso9565725e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403049; x=1798007849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=wcVxE0tK9TKPr//ROveeKoOa/M5TfGfSa9LX317QXIlev2X+n8tm9TftIzbicgwuSd
         EGyHkOQwPbqBer1z0lZrS1uThitYoxrHSr2l0wVZppyKWPu43FRl0JCRE/ar5mek8WEI
         7sMkW1rb/Zd1COCJOH/BPoW+ziX68ZybenDp88Qc/C/ZRB7o00wq1H7pKBZrcc385dxh
         aLNOf1TGySZ/P33hyLel9A0cs2OfaMk07XHC+xIdl1fQau0YHsghblKPZylYI4o/7jI5
         RYRir/X2BKIm5zQFzCevSwvZCDdMLlbNKOgbXZWTXKdK0UZlJQ+3Avw3wZCzZvNF43+c
         YxNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403049; x=1798007849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GbspT7sYp3kxywUH7IyPFfGbR04J6nIeiLF00v/MDnE=;
        b=BolBZHqMl6fYnKX2JWQf+i2agRrq48+rMutPvg0ql6kqNUu+m7GYQjO6xz5wtXzIOV
         W0PWUfWBPbkdWxEXUeAXpTc2Vtuo1rzKUxk6lpBORK6SFOwYDQIRJ9XhPpUKi0BV+tRP
         lK8dGIbnvETmevWtabakKCprFvlA/p7uElsHBFF1v8di1ELEgvhLHJ+Ka2zFxeq1iIJm
         /Gv2MkbtFrr4hZnxy04Buoa2AFZp8uuZY5EPedkaW+PgyqPQCCKTM+JIpdvl6LnXVFGW
         YuJovUSMvQ6okjnIDmNMjALWMzeESB1oOarP1uSfFjVvQjLzA75R8efAs2B47n0lNxrA
         CYpA==
X-Forwarded-Encrypted: i=1; AL+hErGGhjW5Dc/0xkz/yanqSn5jgqlxlNdvPkXBaXGot/pL2v/jK/OAt+Aw9CIB0kC5ZKNjAu+PVtL6znkO@vger.kernel.org
X-Gm-Message-State: AB4q+uEJHf2UxjN4d9UdLNbPZTWl131pUBnlo3aUff8ibbD68cPO+Eli
	J+NTjZ/XAyPUPVMfjXi1y/fvnNOVbZE6mOPN7e59NEL2ju7ai7NjYZQi
X-Gm-Gg: AZFdTZcLWb7fkPopiKl5IXyXbo0K9BfvYIdt/ABTMVW5AzhM1CWAcil/dBZGZY3NnMO
	BrMtjWGrqjzub/MPq0AEeJB8ie3hCvnqY0Xi3eSjn/L81mFrTVzHlo03WqgfOFG0p8f0GhZ22Jf
	EPopWnsHawr9Mxu+yrQKdzYgIzpeC3raIaZornrn0RH23OPp4wc6mQe8hy/bjnxE7KdwO9rrOq/
	u8TpPxVW+X/HX3DCIv/2bEa5OZHw4cseLrLGvHH/KxeHVxyfssAvL6gs4ow4HFSQsY9IvvOxGIQ
	50ntEKXwhp7DdXOWUwpFj1J/O8lQ1OfMeUYIAQfs/JJt2RDADJei6KtW6TCo9a7vgC3n/uQksjO
	+S6JT7nmUs61kZdnxHxASmpLl5Wik8E/BGBndshqVPP0APA7bfJJ52ynFaQwo+B+2qpE8iPVZd7
	KHokfBJwNKBOwvDitOrw8AdublNcreNJjFmvlPNfBkgozDiRWEYac6lS8Iq/LlcnZ/HsXAq0wA+
	6fI/uvVfWq9lgdigNpcQIfjLVR+8USL2EJmkalxiDIq0zXNdnIrwFSN6CW5LeRRAt0DoYzA4JM9
	NCagD3KU04kOLN1wB2u7dyAW69Bwa3Ja6K3T7mobWlWgGf1C7xAWQdC4jDPCDQDmfDj0B+IZ7Wu
	Lz4axfIeTDih0eQ8x5cyn9FtUmH7taLtoI3SNaLvjqxaBh8mymXG0izA=
X-Received: by 2002:a05:600c:474f:b0:4bc:2f60:29e9 with SMTP id 5b1f17b1804b1-4bd92d1e442mr27219575e9.18.1797403049276;
        Tue, 15 Dec 2026 22:37:29 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Wed, 16 Dec 2026 07:37:11 +0100
Message-ID: <20261216063717.1771359-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..da47bb58ecfa 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,6 +67,8 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2: true
+
 required:
   - compatible
   - reg
-- 
2.55.0

