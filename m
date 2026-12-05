Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458069;
	b=FPaUBNfvMjNTEkD/P0PUyWcBUqZIT0QcyHkB5OJTVhVb1kJs57WOvbV/FZjZR69pGwY6
	 v8z9aKj4hf0ZETXPd8Hpwi9tDWedDehVyQ3GjIzNN8eO64MUoZFcP2W2U2bW/J2BI6Qh4
	 3k6uyBd+7325xneiM20YC3YZfNw1Dk0DuGBil5g1aWhu6i748pP0z2DJUlbeILp1Of0lL
	 aKmBnnCmhR9d8Yw7++oH8nqwWM5MVh4sx566AET7EVNoIZsF/BsP1kQnu7wZz9ZQvTcA2
	 nh06jtH2I80APrbFmoHjQhu2EL4iaArkkdS1CiN0RbYdt1ECv5689M8L6z/k/J0r11g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X3Ghr5huM8WNsQYiZutoZNHDzwopayYzcgKuQo62g8g=;
	b=OZi81FL3MsYYfULV+dJYsM2nCXwCXkYyRsOZMRNRFzmZc2i3ULVm04tZ58V7tX43TQfB
	 8W70YWpSWHLVREgQluTwp2YEL9sFFFN0/XWycjRTOw7AgOhcYEKQ0hBT4Zh6UGi1edU30
	 Fmk+Iw7REvKQi2l4nHoTmUhH0yEexn2xYgzFURks2CzFeVmIOa2MrQDuR0AljqBkmk+k3
	 jqiSS8+WWvb8OPJn3dEEAwA5CTyO6s/UuIjgyU3CDD/Zhmf0UEMS4sUXPXJ87acEHXq6C
	 +29BrSlHpC7jnpED+6wGZf1+3NcshKBjIId059yq4zPJ/SJ2cmUPzJ0kb9/YlNnxHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0dJatKF;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A598606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A598606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0dJatKF
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso12319215ad.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458068; x=1797062868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X3Ghr5huM8WNsQYiZutoZNHDzwopayYzcgKuQo62g8g=;
        b=e0dJatKFZpDNONnctGhRJcVi6FUlNvPcZuCklPlONN41V/cgQEecd4/Nc7zBRIksVw
         8TAgG03PZMeVHLEIlsO8/mb1gWxC0aGQA8kOG1hXsCWOvRBZxx+7LGinKlH5+7muCLFl
         10g0ND607h0dKuHQ2+dsn3nyEM+CuBnP0IB1bgI7/csdJKCAsdJAHCwccN+VAca63+SF
         SKYdPhSVB+TgsJX/UJ/HOVrm/2mI4OY0tHdpHUi1hbqFoXMpB1SY7mNq1j0NV4husGa7
         M1l3K3Nq1dAoW4e5AzhVRFBRgNASH0WWPvfPfgmAs0w3sQwbGqyXsvhHAIYFNaZOYEws
         fGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458068; x=1797062868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3Ghr5huM8WNsQYiZutoZNHDzwopayYzcgKuQo62g8g=;
        b=ydLNEn6McVu2w+M4G2x4OC9tBImj2yyuUrT0v1SVs+SwH2Lnxrn7TLT2YQCNlLcOwn
         D1PObAH2oKwmrregw7JL0u3XTD5VS0fb3/w0AbMDfR1pIufBkSXBlTcylNuPtzI6hDyt
         KvzOL0qlTN9ydOjYruQlS6TAHA9jRiorkrHa5Invh6N/654qlW2UOeR+1ljlJ18bJ/7W
         Pdpr/54yeHQMwwTs0ZpMSYeWH9+P6lBfVaIX+UgGEOlJb0/U7Dx2msBuGp6Rnw9fUoOw
         s5SX9D0Rk414E/GR/n+1/X4ir/kCqTjqFHBqUWaStaM0yO2NRuulGbF6kCe1T6P8xzVU
         cvIg==
X-Forwarded-Encrypted: i=1; AL+hErErHFuaTa+BggAodtTRjhVRUqT114yRu+/2MRAvLxvCpu4pRFhLLPpIOYBmySFp6HCWBxKL6qxdL/XZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFOMrve11nOF63t78cvmrMT9xfyiq5cHoJ3PslD0gT4Ur6Llpkl
	E1wO9Ly2a9f7vYr7duGSsnry3/bk5WBFJSMD0p3lWExcgMCPumeIavnF
X-Gm-Gg: AZFdTZdml1uan1g+LIhcXJm3MDH5ApIf1UsPkxJSVI06Lqyx9L7tj+z1WRKJhEUl+RA
	SNCGVQGni3GXBgxDgc+VwalusrLly7LlEm9ymwQbfNCAMwEWsUYzu8zX9HizzmjXEIabVv8xjiW
	H+HAy5rHE+edWsLsEEXFz546SAPAzK65wlvoaLY9AJn17lw5QMMbLufF21CwanZQccVbvd87NsO
	OIuaz0QwCCU8+SEO3jbdei3Zm7BPYNK4anQPeNHTmWc5ugbV21847kc2vmsJFrxKR2WZA08KzFM
	p0+ZhqIJSyr6E3U6VQv5t5VePWVkgPoLo599y7g7SfodqZ+eSUCDOfJRqb2xpwJx8T/6p8U+h2e
	6fUjYadWnzoNZvCyMpJZwWWpJkjRHrKNmIb4Tly+77kK91HAtq/dYwBsBlUVwV1VOrYHvT1ejPD
	XHWShiP/FGPN13sbsw1kFTIp4Em4HT9aR2P5JtCskI1tSo/NX5/t7yRdvQYJZW9vW0BAxjiq6Ds
	9RCiJTkd1zTvyv3sAyZdOOgwXHyxkPs99UG0sXFccagQaZ6IrTsbuKxmeLjEJkDz7ewjKqLOVFi
	gUa7t1Ju0bF/7qGMMhpYEP41n6ITeIkSqBOmka8VqC0hNWKWAZii8hBtDz14rbavWLo8R2CdD7A
	GnJMyuNeOtEcd6yxOWo2zSzUwO3haKuVxq153jqzQ1+c=
X-Received: by 2002:a17:903:2b0f:b0:2f1:6b63:150a with SMTP id d9443c01a7336-2f1ba28158bmr29943765ad.20.1796458067946;
        Sat, 05 Dec 2026 00:07:47 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm24455855ad.25.2026.12.05.00.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:07:47 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries
Date: Sat,  5 Dec 2026 16:07:36 +0800
Message-ID: <20261205080738.1477219-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
on the same mailbox. Extend the brcm,bca-smp schema requirement so
cpu-release-addr is required on all secondary CPUs, not just CPU1.

CFE leaves the secondary CPUs in WFI, not in a holding pen. Correct the
property description to match.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
Changes in v2:
- Change the comment to "CFE leaves in WFI"

This is a companion patch to: https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/

 Documentation/devicetree/bindings/arm/cpus.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index b83c7785f6..edcf1d49b2 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -492,15 +492,15 @@ allOf:
           $ref: /schemas/types.yaml#/definitions/uint32
           description:
             Physical address of the 32-bit MMIO mailbox read by CFE after
-            a wakeup interrupt. Required on CPU1, which CFE leaves in
-            a holding pen. The kernel writes the ARM-state entry address
+            a wakeup interrupt. Required on secondary CPUs, which CFE leaves
+            in WFI. The kernel writes the ARM-state entry address
             before sending the interrupt. CPU0 is already running.
       if:
         properties:
           reg:
             items:
               - items:
-                  - const: 1
+                  - minimum: 1
       then:
         required:
           - cpu-release-addr

base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
-- 
2.53.0

