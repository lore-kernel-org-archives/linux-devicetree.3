Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681645;
	b=G5FPRm54rfPryOD3USUI9wYfckC97/qhXpRBstyI5ERBloyvxeLggZ6ioIjehHUKKq42
	 /z1GTcg2gWyaj9w0yhJUxDjrSSlQ8oWVV8LifuIEnbOf2m1sGUaDM+26/LMFhyei8VGsx
	 4DtwNECyAKv0m4DjjsxTrvLqRUnIRJ7OzyJgiKta8LAGluttclTTws+4c3FDskQJm/ECA
	 kCWaOpXt310KEIU76S9weabktYx5hmSdppjIrqO1miQuDoNDYf43iZtRACHUT6XqK7Q8j
	 LQbrNUKAIfDalJrYXIPF22U+XZ6KtCKvMVWAUA7cbQNVxBBATQ/3R6ImK4aPDV/JFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
	b=d4fL1wSBjc7izDcaou47MHY0OchYOeBecuXtQS8mWo2AZ+FxlWMlpH5h/ykO6Oes1I/U
	 lZ9PgqySxWzr4CzpSN9heHPTqx+qmLTrBAahdnKt2RGajqAkU8LHDJngPI3eEmTQlsymO
	 jRyconsZBz8EaFnqBiN28NRD1gOhIx2lyykEWo8NspSX32OJ9HqodToMioaqWEFNU7chP
	 kCcJKt/EohmkLH8u5H5bhTqQr3WYKYVm2v2Mk2gEbq0bUdDumoMiqwwHKR8WXjCDdCwyt
	 wcRxVzhn+LEMQIZOvuiYpHnYBBZhFbR6dZlnt0Po6dpEAfzX7U2D27Aa0R0lQ4XGFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFFerfM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147A3606A68D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147A3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFFerfM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so2165302f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681643; x=1797286443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=sRFFerfMbeUEs3LgBdORw5M/y0GF2aChCl0jSKnLzZxF+WxTyChdqkakVBqE1sASHB
         T9wHFJhRYvLW68yPLd5wtpZ+RYt7aSO/2I8F4G5/m0dpLDs9N7Kc6olve7zP7uCOEBgW
         n4aF2l2r9UqYMBTLb65/Q4lfihXK87R1Xv0/KKyhLsc4H99LjAUyyzfhczXtMyFAWZQk
         IIZ7kWAZZH/LLhwTbe5uCA2/Z7iZIAqrGsI0Hoz1nds+a47DVuerY6S4771chizysTH7
         ONTS+IB8ehv3KmIuGVbMlbVUSx2JUGmyMVtrxDX3haiG4bujPix/tm4j/izk9OpErm9N
         /FqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681643; x=1797286443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=ba7GGueoLKTWPYjGOUxxFu46tx69Qo7pT72yH1NlNO11EYhgVJyXqjXULxPKD2oeIe
         9H39PotmQfehpEWABLQLwcqUghBABaf/cyU1LxUecoX1cNRh6CyAxm4Bt0h3gRv45pAY
         i3xHiiYk4V6/7ELte5fR1UhktCUEMGzhiNsuLQ7ien7TVVPNTTj7Nef4nliS0MQkPOJG
         32dLgOwDQhiWAGPxiwT/3loTMxpq5CqiB4cprDvlUoeHqqU+KPM4nJT7S05ovVkzPEdQ
         3wAtsQuNm0RLJM+BzhnwOqEFJ8maXb08LVqsXwd5ecMsybRYHuGwKIJRSFP/WnYFQZ5l
         sd0A==
X-Forwarded-Encrypted: i=1; AL+hErFsWoiQoG+NMzYDMNk/kvyK48DNWkcqkzanLUXWny20PUTgMuvvfeqKKYTT8ESmmTEHwBHDPgE154xQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGX6C2DFUy+ZIJ4RRi+cjY12SPDV4AcyO6LBD3w7d91VjDMkOab
	KRvmlDCy7tcgIrcauNpxbqCM9WVTARPR/nX/VbEznaZRoJhBatmb7iBd
X-Gm-Gg: AZFdTZek6JMIbuDetbIijwRKtG0oTcPJK/usPDl7c4myoJcwFBrGAgRvmRj6bWtp/Db
	phigyQ96N/BfSTGVNNwjxWPuKx7ahbl1XEbdqJnkp2lmuRAu890mXde8u+bXqeFZ0HmIcEWXe3M
	GhqeRbPB+g3+eCvcdh+5P9h5hyBVeFByMFkGXRKJBYYBxZ9Vgv5Pjlm4L1/H5jEmR2JXp5bpmj9
	vZOIvM97JbhguzMh+F6fsjzVwsUZpl2XAoku9oFM7voaJJ8QMGpr9FsMosPYXXKTFQ4oPjG0jFd
	Jt6p0q5VjRrtwQwvT7KLGK1IjM4+HKdx/6zuvqNFobEF0pUlIK5nkMmL6TXbPY2t6ffBvLH9n67
	TjI6NlOn42xBuM8A/Zpks1HRY9l8SuLadA7q0BH4Hlnp66G4u3zIwSea6AkwHLq29e6mt11ZOzf
	XoZ9HarCqFZD2P1eKUzMkNUs9uddg7+YYvKqNIsElTtnkPSSLDHn5QHlhmIACyWaETwBIKZ2mxE
	n/EMaq/GE0yz5S5YKBoX7G9gFIpWRg0w87gT6eKn+fvSOOUhZdnOkPDNc+uZra03CqCcKP+85SA
	pO/T7f9lqKir0rVOEERXQFotCShhbt7V/fRncWisEKESxrq7
X-Received: by 2002:adf:e19a:0:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4d1ea4b2cbemr23263056f8f.32.1796681643235;
        Mon, 07 Dec 2026 14:14:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm27191356f8f.43.2026.12.07.14.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Mon,  7 Dec 2026 23:13:49 +0100
Message-ID: <20261207221352.64396-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

