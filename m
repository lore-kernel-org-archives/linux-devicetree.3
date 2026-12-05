Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472923;
	b=bULf0Zx6noaEUaHqm9HxHhPS4M40+j+0k0AQhsOEQY5Y8mcNHZ/b1GoTdLFdXfuOU0FC
	 Fk0H/8bkFOut4jtlCkAfeGbNjL8S46qCfQo+GrNgnmKbtaJaeGH68L0ob7oQRHzD1FTIb
	 lo98sfHeV6UjD2qZdpPwW9Oas+D8spHfCxnXFjNL+UHAsMqbapM32nZck5KBjqiBI+URz
	 o12EhDLrFSUPhnyMrxfs7WtcqQZQolOdu0gqA5n4FQR/zZk7uagJiQRrwNEerCvcdTDrX
	 SYVkDM1YHkiEdW9dWx2N/lRYTwRd7inPUYMqvIP7ZhBBmkUAffOUDjitz09UH1hbiNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
	b=gyHrLAQhpFMy7rNAD3fk+xzoyU3FH1uHeIYVHdplwZAZdxcZzp/UJSuVjVZBfCca2UJN
	 SHOxQ3ymM0c/yjP0HbVY1da+kLQumkXl81o2MEle65Z6EipPvzkPQ4bFpZ3TAzXTsq5iz
	 kC17rNOdoziF6aWajzpjhWOwr0QfLZ0dF6HZ5QfCxQeOXIf2YoMZ9b24LQcFFovAFjht+
	 CxIfHuDjUDWbWffjAcRa5s+xAl+9TluMVjGQ6l9yzvQ9biTro9/R+3JH14NXdiCyO15Pf
	 hO4C+5el5jIvvEl1JFeYSkW/FoA1dQClyN+U1SGBIQIjDyoLWfBoAr9J3wUkvz6wB/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saEKODyz;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C54606A334
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 12:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C54606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saEKODyz
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde827b7b95so824159a12.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 04:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472923; x=1797077723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=saEKODyzq4FFJUlHzt2t9EDLusV0EijsFEsTb2uEixIePI/8pLOr203YmM+y/XW5hS
         jSNHoUqIjqKMIQrvE2ut6wFj/iQeUxGXEajFixoSZ6R3WT3T6wj4CC+i/IyEBRVbBgrr
         5D67mL4G4rpX4Tp3mK3ZooUuaX1AMlPhQCMbG0Gq8q7Zk013+JldUx2IGiBEs0szN1Tw
         pzXMBIZyMg423DG944fZ16QbIrOIpMFaTiOD2s8kOGLJmTsy/WZfpATTe0uCLcAKyOrB
         Rw5wmGg6ydwnri63HpN5lSpotAMUunHxwzvU0ZJrYl954GGYYfoHfoYUJUtsVLFd/+YL
         HenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472923; x=1797077723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=AhpZAWCZ7Hh+XLJjjDW5Q2BInz06WKXZCUFfv9+mF7mf86CSDcxrHqv89QMftSy9Ng
         1GBQ3tAL4VRw+qNEA0t5UiazemLXdE8IFgpHeGkkOMsdrcEU2Cr7RsAWHDLnu6ytf7+m
         SEKS+yr5hUpyBl6dWHGQqJ3FV0ygEXUL2aD44p8IWL9AALFfNBHIfL5voyUcVhAwV8R1
         pGoPLdRtj0Xzc5fDpeGZt+bfU6qO3PnttFrMiuCrBgfaHfKcESPxTz/DVChWXNEHh/j9
         cnGrb85F5WKa05p66ltx988MBZXtFNplE9C2aGl+00WJ8AqSFCAhpO9h3kKbv30OfV/3
         KssQ==
X-Gm-Message-State: APuU4Z9Tyk4Qs9NXxPcQvNm6dV0gBeY6iOGw3S+OzptCDjbu8ZBEvYLc
	a5A8e1W5VOkNt8KytnR3OsPwodkeF7MPPF2htsmNUc9I/oomttijCSU3
X-Gm-Gg: AZFdTZdn5E/KShpyAapRj954B+FG3FXhbH8ucyqyd2Fb1m03fe6TLlmWK702au4MJEK
	AToM8dZP9h7hdfV0tLZZi1dbvntIAZzEN1QHg8+r/jaXmkLMovNzlcgHjI7l0cz3+qqSCu68I2N
	q0GbKqyXnAGJZe0L64dWeGl/2o0E0rcni5bjm5WUcuPIsPnKAtqFMJZxkrPx7K2CWuuSL6jA8UX
	Di2kiFikfKlV9pFthj7X/hXHjGj0vB+Td7o3NM19MKlVA6JdQDDW8o9fh3cLDwb+Kiy+F/+lA5I
	Yju/J1aIGt1d4PvL40lZcyFpyxwbJMkIeus62lpdVlCKmZf/0mcsacn0LxCD9hOWVbsmoPnDv3M
	A4X8Fmc0vw7cwCreUnp84QD8cPen37IO0bwSfGxJtfCVZu3gjCkrI8dWvqsH50A2ci5LyBD7YUL
	AldUn0m9r/82AdSE567J2+75RbL8z4wX4a4Rr/9KlHIdbiLc+B1CLoHHTRCSSZomyoDzW2uZcsO
	mk7q9lJNxDeQuAPqBkknE1yiZ4x2xPS4UiTcxWCAYtRXq14TuK8Tnq2UQs7c9GH2cf78AT7uhXC
	oWN/a2SHU8SGR/IWtWwO3oKkCpByEmIBaScfcss=
X-Received: by 2002:a05:6a20:cfad:b0:3f9:3f64:9b99 with SMTP id adf61e73a8af0-4156242fc81mr4886155637.58.1796472922758;
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat,  5 Dec 2026 20:15:06 +0800
Message-ID: <20261205121507.52434-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
