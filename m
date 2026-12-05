Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485064;
	b=JHJRkUxHkX7n1E+ZYmNrLlooquO9JAxVMeRFLfxLd3+mPgMrIaWSAUg86CaIYzRzTTnD
	 AM3W48L7ilHJGKzT/RP0mRK+syx+R+cyW0wpnlE+61I+iaUKSYOisxSTyp4hCQGsNfuNl
	 ZPS3wQuxVj8p8qvd68Kkk0mibild10aXlgChvMqbelZqoABrH7XpANS7SR4v1IuACDAjy
	 xQZ5IRnU9RyEgJQRCl/93nKwmpAbtHCwrXTu+67AcUeAHrGKsxjPk7OJwk+92NYOX6oxg
	 6P1wVsWYU53DO8UgET/0aOc8vh43aJ2m/rpJBEX4QIHYN+DkjVbLpfnw/zthPwEntYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
	b=Hvyer1AlrC5NfivTsuLUY2JgzAT4GFeMRkCQ34gFvwmbuZ8GodktRuTf0ydZTfj6nIok
	 Epkz+YBHNO+HdkLoR/JJDC/4s/Wen+4dlLLwATq5r9MMr2W0qI7dRdpdu6oiZ5QqUzgx+
	 soXhZEL3Ii0d7/Z7C6wBgPe/riF/IU/RP4xxVMpeqAq8ZyzoDUcEFqUymwgT+RAEx4Gby
	 FEJHpq2K7AOyI7y3MHHnPGSJ+AasgL9cSHtaXZCNVHS7/iB5PrW+Q1Igy4QFwp6IeDFKr
	 TSHU5zx3T7zVoY3ZQcY1eEpgNZ6M5Wono50x2vRhcif0CpQe3+wCAyaexouLfiIuxHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b="f/ab8e4U";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A20606A335
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A20606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=f/ab8e4U
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1619358f8f.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 07:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485062; x=1797089862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
        b=f/ab8e4UPQCuOOM+dP2mP8S34maXIV+eleo8uokA2qIhYbmcBfED61dxDGeJLF6jmP
         +ExuEC7k+MmJWE+vwsslKFY5yD8tl5OdHpXJ/XCElgHg+7SkJFjceQSR9Ey3BkFlbqow
         FVqE89Zudge9a6g0OvTa1NypsuF57SoAHCnpbYPAj4o+MOEe7/TEcBxIigg/1bONyW59
         ztgzC+81cVfsiXVQUF69qGY9BKHNfIE/BNijXF/ycoFfeW2zQvrnrMaACr3hk52ZZaAj
         329fdxUVDfEqOVHq0ZcH/VYA+vAYp/9TF3XyBQUGCmir2n7wtc68TdRPLvq16HVwhqM6
         lcmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485062; x=1797089862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
        b=fG7Gg/hpmtyjszC2HTnRgP9wicQruhADhobc5VYiDQ4rthAmoXetxqWfYI1jU599vW
         S4p4yG7xL04e+IDZIJ2dKbrGwcnN4WzGHePEqyECmkRV8Wlsd5wy8vK6FuehT+wcZOQF
         y7AbY6H60/w/4yC/lzk6of9X1EGOzqsRaomanMKdxUPFb9727HgZvih54ywdrnizUe6D
         lbnhHMSw+KShe2QG+yT1MzkATLs0rDdNuoES27/Zpe/j/5Q2TKTfbsi8hNckcrWJonq3
         jULs62v7VVMcB5mw1Vi9J/wwl7036kEmwDYU/c/UTE0LUQhHDrtcDjeBH39kzxjadKze
         n30A==
X-Forwarded-Encrypted: i=1; AL+hErGbP0cywnkJz1tbldTnt3KJuUYKgNSJXqqyDyqzpTnmYKroGksIq6nGWH5pdl1Bbi4Oizg3VCTAeqcD@vger.kernel.org
X-Gm-Message-State: AB4q+uGnijYFKXZQdHRupynktXVRL60Nu6JnNQn7jP0H+HPjaBDyF571
	Lw0u1tLWkJ6Jn/haX+FTtxaH5tu58B0I5dWvEstrvIZz88oGF8yAogENvyGQVvLE7TQ=
X-Gm-Gg: AZFdTZemb0+IkzEq+5ob1coEonLWR3dp4+DKCq/zYJTVz6bSzxkorVVL5Tlrib3C1nE
	2Qvs8PP8Jml1q25XzbCkB1bh/KquBkjaXXxSZhLugQAf9yUQcjAN8npC3/y62H8J/0BqysOGdBo
	Kc7smfwVy/7BCI5oRmbsgn3Pv3F9Yu2bRLIZvxbXSCxGs6kMLfMxd+2Xpgzy8oWSZcAZUgW2tBS
	UJATh2izr/yb/aS/oAiO+dP+XoRSehaBqYvkz1d0qnbwABpJWomnJzpZwQ/E+GZIDbhhPWLiibn
	P99GNRpWBQDeKQ1woht0AJ3lplmFcYNlPym4cuS1kJ9hXfmzMVmOiZT06nXRJFHR8eJo3TbTpff
	gqbwihDY+JuZx0a3Rryp1mM37QCoUvwn4cDqgod8zYc8KXD0BoOWYwLNhQ5CjD7Lv5a7DfLx0b7
	3Rk7lMLRWccRn4AEmpFgRsBvQpG5DvCaFIm7LdpNzP4Zge+r1oRuQ/Hp+DnfAKZkvD3ZhA6yqek
	Tc42t+uxxc8BpNA152GsT7F10u2o99V0T8M237Jer1k1IBZemLIgMVY/bCAAkVu7kNs3m6shOGb
	BY9qsPFdSZkC2aLxxesKqyFIpYj+432M4F+oV8DweYXAsCf6ejrB1u0tnoSC1Mw=
X-Received: by 2002:a05:6000:3c5:b0:4a4:368:409d with SMTP id ffacd0b85a97d-4d1e291c322mr10599300f8f.3.1796485062466;
        Sat, 05 Dec 2026 07:37:42 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:42 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/7] dt-bindings: mfd: x-powers,axp152: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:18 +0100
Message-ID: <20261205153625.21329-2-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's interrupt line is optional, as for the AXP313A and the
AXP15060: the driver then registers only the regulators. It has no DCDC
frequency setting.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
index 45f015d63..024de5553 100644
--- a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
+++ b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
@@ -69,6 +69,7 @@ allOf:
             contains:
               enum:
                 - x-powers,axp15060
+                - x-powers,axp2101
                 - x-powers,axp305
                 - x-powers,axp313a
                 - x-powers,axp323
@@ -85,6 +86,7 @@ allOf:
               - x-powers,axp313a
               - x-powers,axp323
               - x-powers,axp15060
+              - x-powers,axp2101
               - x-powers,axp717
 
     then:
@@ -108,6 +110,7 @@ properties:
           - x-powers,axp806
           - x-powers,axp809
           - x-powers,axp813
+          - x-powers,axp2101
           - x-powers,axp15060
       - items:
           - const: x-powers,axp228
-- 
2.39.5

