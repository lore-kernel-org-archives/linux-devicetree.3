Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633954;
	b=NIo8hIu1Pf+cqakZAUxkeRH0/1LCmRONj/W0VwB1V4Wac3niqapiNgz1SvFB+bYpdW+K
	 AP7HcMcyNE+Qnwc6GfVcEIGgUtlCNxFr4B2MfhEfMYCVSDrPXE1JaTo6hZIrnqOztscOO
	 aTteeKqdT74qZ8i+1JlPDfZjwaQ/xHlkUUZ2C8tB+ghrDgOU5SEW2+Hk4CR0I7SblgTo5
	 eNqvLT8PwWbZF8N73thGPiyV/vo0fjvbhWZ5muivr8EArlFPxui/HmYNaQ5CRBUDJqC1l
	 vxSDH+Afla3hRO1NziJg91Y3+k3cgdsoyeeAgTb0dyvI7dpQnIzL09Jw5gwY20C9XKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
	b=Sgy3IXwEnf2crfzRrk2V410NggJSumKb2DFIS1HiAXycCCDQ69PDAnTos00VkRCVEwwU
	 x5WlH7XPVkth38iybK6giWg4BmKKATOy7O7tar+S3P26OgUARZg4YSX9C9BUoBvT6uO65
	 Xit99SYO29cjUFk61apzp+ow1wunyBOorFa8ziPATiXZU6ntu0xQmgBP1kvddSh7cXyjq
	 74tilD8EBc81JsyQEvQjxtsqiXsHfiILiSl1FszEOrVQV3be7d08yn/tpkCbT45VaPK4v
	 caXcfL1ZivtoEIbhWuNU17564hLGuVKUBVfBxQbqS31eVLHveKAbdWUVfN/PHQJiMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k881exYC;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E9F606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k881exYC
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1799356f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633952; x=1797238752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
        b=k881exYC+jQzGeQHgyALjaCZ1sbtu38KhQV4OREvyMNXpJTeq83WQiWrS1IKE4Y51l
         U/bGnf2p2MPTB+SYKmLHpdzeo2gbJY2FjCO3gBJ/p+tnGbYx6reaOxIWKdBnG27+6svv
         z+GJUTyan3UUXFL8S1H8MVWZ8w+Y+vYOmtpp1oxwBFOi06NtZ7cKXfsWkbmlSGgRja5Z
         XnHpDpc4Myd/mor0O8vf01G1dCIE/QevMKkZulf+8o5nebZtFdE0sC0oUdoGPDY7D3rq
         u1WGIJiz8TF8LD05QdAnkd+QmGZ4LZN/s93O0tlRvR2SbGLX8zbAwEqAjFqW+lUjtwjx
         HeTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633952; x=1797238752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
        b=0IoB/Y1Q2xSCWgBb+/4siYW4iQ+CYixNuf+Waa1lMZ1418s18BR3qr3I9iuAabmXnU
         YiAA4toN+q0ZCGkni6ciJAsF89uRWWU3mVx+aXZTLqPzqp+6HY22zNjbhPX+nmsa3fd/
         Elip/8UcascY5+lma2G6g38PMIL1QVopY/LRLIiY4u46CWHf5EEOTe7JevmnyDzLmyMR
         TrFnFYJjwkbNgA1wgQLh71lkL9ghBaRhEVOPSpF6z/2BKiOrx2neEt+3nkHXEfqtpW3r
         E+5o4wTKIQ39M3cvbMZpdagttaiOdwMdchYfljTpibVkrp63KEbxugV4Z8tYNO9qusWC
         2qfA==
X-Forwarded-Encrypted: i=1; AL+hErF6MSSHIfjQMMhFYSPyE8lKoyq0UXlgEOmSd7gnTn+StL6a6lelzLoLpGctnTyZaqB7WZpyA/+iaK2O@vger.kernel.org
X-Gm-Message-State: AB4q+uEmNyI0IF2QKOrCSdRvRbB1N8lg6Ih8se/oEOUQaPOc9dMvixiv
	tigqub+jkqeJt7SnhJakIPTrgsM/1UEehXjNvrYtMKzQLqaUcHAHZOCyq9Gh9yMROiE=
X-Gm-Gg: AZFdTZctb+A7KibkLurhvNn2e+LaTfP57t/iFaBKRq0CE+3Gk00qKmhKKvrzrPzJacH
	k+NnBU/Wc75YRl97OBgaxsxAnsT7aNiDibrNG4nVmkJT7vwQxUM6PHaCXnGEtvozw9mOEcZBN0W
	rInd2ofFuOprV98zCrZLrttfJBIOSD3PUbr9aUY1IE2/TLZrU2Bsx+qIppKHlTQwOpPkAWiqgs3
	PZNKzFqKrhDSmPbSWwDejAXafnx6suy3cmuDCDf7I4A2OJ44lv3/DCdUgp7wLBb95oeO0SZ4huT
	9RhjOww6dyPxyj516fW5G7hX05PTbiHMp1IOZS+1hwgU/m+JdxdkOzMV/Gj2ml9l9SFL2w7BZK9
	jbI+SgwWKM/WWmDj68kuQPF+ClG3eTYvDsCxjEPoRbx2l1Q8ERNhErHn81gFN9/ikmK1zgLHShW
	XKv4KOsohIvqtbPKwjdQP5w/1Wp2vM4MYhJwNtbs7VnHjFcVvfHh/EkuMt4r3iJdOEuZvtF7GMB
	CGAz8WeZPFXsitzxLS/pXYIIHtQZ6i2aUEtFN6TVp6GstBJpytEl9S07dGWGl94JWDI3zu7T2M2
	IQ/0W3xYvk4dtMMRrbeq2dYKuaY9Or7FUaBmH6pcUZabhUcEXdlfxfHlXIZB
X-Received: by 2002:a05:6000:45c7:b0:488:88ec:59c3 with SMTP id ffacd0b85a97d-4d1e9b2095cmr13887017f8f.14.1796633952069;
        Mon, 07 Dec 2026 00:59:12 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:11 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v6 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Mon,  7 Dec 2026 10:58:44 +0200
Message-ID: <20261207085848.397481-3-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0

