Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585740;
	b=Avt1+3Jl25cTUh0XzhSmKFXhmrfG0fMtulkem8OYDTfolzXbjiGVeKQnMQ9G8pP2UlGr
	 jcpkWGICo+7f1jk60knY8OoUT4ODOMZo2I5KpQkEzChtZY2ctw5Ul91BaYdjttOWTkvLW
	 d1e11gegwo+P6TkU9edK3xb2wQXdKLZJraJkgeZdjS7xheifVVZiTr6RkRc1vuvs9yObP
	 fh131icso8dNpCmMHEdK8wbWeaO1q5fgjASx8iSWiut0CE8XG1lqnjZd5cCBh+WvUkG2S
	 NcoPmSxKXAFjleQAbexkLUCnUWxs+ZG6aB96/c8oqzTPTy4i3fKZMz+tcljoRD2uJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
	b=UaZ2zTp4iUK6mEM8dDoWOpY0zWLlg+FC272Gfe03PLMNI0uZz+cOTDWK9qiCSc0IJSsl
	 4hxRsMDsIVYvZu6h7SJ0eyeGL/O3fkDBKGeQH2Kh6NVHmfJ6mF7OwwJqHWS0ILQnz5nXC
	 s2lpKnFdJJGbYkfaCiZB4InYR8pXJR4QEWkipQJ2F8dbW0bR1Ajt6i0qJlBn/pgDkQp+D
	 JgKUHeHowDLdMCqr0LFn3sQSBVwTpSdAfdyz6EJhKWl0s0SXUWVbb/YDMYScO265wv6F5
	 HVOe1GK2JYCpRkvxk6RhFEeg1+Id7Y3mTbd9ipyTj7NPxVBqvMrT9fN9VSooc+Iem1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkppRDqF;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1F4606A681
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1F4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkppRDqF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1269112f8f.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585738; x=1797190538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=wkppRDqFlbpbcNzmT5phS4N6ktXr8v70FFYbbr1IOwGnIcGy2/rJcUiQbvMDtmmmjg
         U6REhhIzy2bm3HhhgfoZL618Zwv3LYH5yWnyh/aWOmRbuhokFmF8y4otbjJwTiDbJveg
         qBLbZl4ZF51HGPXMQrD9S2BKGcq8xerLkhcf6qucNdTM4b2sIdW7/zVjTCLPM3uxRn/P
         9/6+11ZEUmqCeLZApiG1HXapYCz9Zm9GKpzJ12amOD78YRjjlgUUtI48NpYmVi8Ee9Ak
         EVMKB9K6Vdv+CBLDTkIW4eO/PEyqcRDPVD1pvnuF7fzJm0tqFXMC0bo+NqtF6GXNZIt2
         u+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585738; x=1797190538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=be/0tdS/9CYI09hDc+EkcXAlxJJ3ZJu8lYbBTnd6vvDAcF797XD+aDelYPLgQ9noBA
         1NRHMQKYSe3rZgd8kuzxhJMxuA9jxGbIu7lbhvKX0ofy9rkzQmZ4j1NUqEm+UG9iG9/a
         bz82mWcfv3y9I0f5OR4ey5RrvB1BKxGSbUzKUJOVrtSP4T1+sIRbkeUlAtcrqZSBEYq4
         1uyxglS/wnRGD9n6/+4UJsFqxad4EWx4rqqaGu4RvP8Wg6hGTRngzFT3H91Us9NFyJnC
         2OdQSAISQzlBFjCpQdSX5HJ4HqR1hjfMOBMf949S0Sn++VT9xiii+LRTMc8gRtR8wdWf
         G7kw==
X-Forwarded-Encrypted: i=1; AL+hErEhuoSMjwyrZ7ys1pjveD10XVP/arKaebEJOvuOLznxseqF2W6Qynm7rEA3UAAfduuOFJfCp9h66mZ1@vger.kernel.org
X-Gm-Message-State: AB4q+uEIxSc9RDhwYUNAWLtztC7/58fj9uRsqK6aqqUu7TRFSlvzBq//
	BtR2ZxQrscKaYaCLWdX11slyK59I+6vHMhSBoTIZZbsEXngVhHyHu/sX
X-Gm-Gg: AZFdTZeQQhJkQUNPgBntpF4MIToMtQRfQtgchwxppq0u5TVE8dEPZRRd/phsX4mLgwC
	pJHhZFrHIJWuHy/kTHDa4BrMyh+CuiFVx8kcztiqTNPmWMYwtzT5M9dLElKAu26auIbFrESmVvg
	VZpPHPq37cDQPjWvBOyiMSmPOTQHFAwBVYRcP5y4I5pMwrZGvXfKduYDQuXp0JNGLXKLme3nVqN
	6rtQC9OZL75pBlN9oQRudrxqwjF/vgUuA0ueHiDcqC1QoXB3+08yWRzoRQ8aK5ncW/4ElBsv9pf
	Zxwev9FzSFT/XxkWiuvxg/1aPxCb/GZG8ZlTGbe2XLKhSdFB2Ms9lpBfusns8vA2eGxdBwhaS1z
	/oRzEF3aGHg8c+JOr16lGRY08/HUOwr8R9K0PwexA+pI0RBMWsvwCUQu7rdqltHT1sG4vAxOTqc
	R/kr9/KIZyVDLEJnF26qTqFdLTEVlBYgwMxY+sgki0blzUmxWuLKPOwrtbGPI1nxt8sXjBepXiZ
	+kPwBi+IMdXTDblkAU91Frlxu1CIkkY599PvgvkTn7zmF1XuWCK24OscxE5TNm6M1sug5PY4DJ5
	jmAOnp28eiRgYcJzFqQjgLDMlQ==
X-Received: by 2002:a05:6000:3102:b0:4a3:7954:ac75 with SMTP id ffacd0b85a97d-4d1ea4b2cb1mr17755450f8f.37.1796585738457;
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm19730078f8f.53.2026.12.06.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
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
Subject: [PATCH v2 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:27 +0100
Message-ID: <20261206193528.136838-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..10635b056610 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,14 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcm47622
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1

