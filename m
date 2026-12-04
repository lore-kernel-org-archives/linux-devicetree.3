Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397065;
	b=TjJvrP4XJ0/ghj5bTJcTQmNcLxpOMKYqj7C7NRRe6oxkIwd3KdjN5fT3pSUBosgD1JiV
	 aL4oBMl+7AKmxXndFx8MoSVAa/W6KMPAUbz8o07OMKVh0oER8WTS2HNLDP9oOoOpRF5ee
	 RRFfDAcVAEdyjt2Qkh6OAc+3/hn8Wi98Io77BH+uX7gC9aZcrd9zfYnUoLxb6gM+6Ptrv
	 aQBwW3sUpWjauT8xyvWr3xjKKSjtdiIJ4Yb9hRKbYirTOeQ3uixAVglmIU6i6YJn4kG5M
	 Vhu6jHcOYPxlClmSXTzFrQOrvabjFI+EVpk/yJoR561aXJUh3MvB9QLTIcfeHqB5znA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
	b=ivE53ZTy+BaGPl3GjcdwghEmsIaiRYu1IjHP8I0GLx1COOohVf23CvFNYFQhhJrJTU7h
	 9azmQ4Wc+MA/TNnHVbREMAIapx1P3PmjWSMSWeE4wmTlZuKiKu/Zil9nQ8aKZIfESSSCU
	 bjtb8xQExnBpzvLvGt+jPhFpgPu2XK99zISoE+4glncOFAS4w0u+GUcnxcRHbdsejXYOw
	 youfgyEYJnoGZpyIw7t2Qhqaa6mdnpQqeS7reiVJeloVOnEHrYZm7zopAQGFCQknlYCax
	 lbf19VIVknlxxjTdOTVDOUJh/rw2HoILxlJNHKV2wjywLGyjqodp5G5aP969t4CExwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Saf6ZGrg;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B916606A6A4
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B916606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Saf6ZGrg
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c513a854320so142954366b.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397064; x=1797001864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=Saf6ZGrgd+DZT1O2JHjq2bZW026yMpiDBxEnVH6AsfDsUowBM1nvkz1Q4fhzmThJm0
         mdeSsg8WT4IGNV7PQhAUuxWi9qgCNoIXyBKtT5OEzGfFIieqCv9df3nYARopj1aL4oWR
         H/DlR1bZN4/Q4QUi62CsD1pUCV+UsnoyEDg8qcDJh9HK3x4CF8EGR7UiGfAfBje/+IxE
         BKdAPuaWJn9Rudw5Lhm07B4yM42gg4F13guBm0S+yMuAVeqXThB8EwnUPXH8NpFrWio8
         rfLQwNbUN74cHCUZoZIdvWt9xvKUyXG5ajdfGm5iWZwBcfcGnaLnXXckvvKroEMAuYRT
         nTbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397064; x=1797001864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=vNF+ullgwEs+rC6SpWNeb7S0YhQ04R+HGSSSezhZ8ZAjCzM7MfkcyZEhzU0QnaFIS2
         AFRecfjQ9IpHttw/7nAvmS9qRcA0jrmNuCOv94kvlyf/0UkM8Jy+xMKHmEnf2YW6iPKW
         f1j2oHt6oRfQRugAQJogqgiblWRocVXPi2+c24EeSDVWKo7I/NCuAYq2dBcsLpviKm+g
         w35xIOHiWhDJvPcAvQCA+aPiQ+PB/RgQj6AxbpCd7N77l5ORbFBwwt9ufm1kneoPcrs4
         xJ5evx0eVZoqP8TA+xJk4dZkM4X0h1DkGEKkWbewvjUCdkMDvwizT12xeEbNgcQScucE
         RYMw==
X-Forwarded-Encrypted: i=1; AL+hErF+wIn2WcMivR1rUjuEmz2Az8cWflc29vrZ9zKHw1bOq5Al8XLiJTU5EBu17r3ypCyy74apPtLa8QMs@vger.kernel.org
X-Gm-Message-State: APuU4Z+xp4ge8JBI3Mfl1L7hjO7tLiUJs5tOQ2GFgTdWqpa44oSme3Sj
	vlLX5UxKDruUUPeEe8ae5XdnGfDCh8AGs1o9YPSJ7PzmmzvoeDS0CGiR
X-Gm-Gg: AZFdTZd6yQcSjKtM4jPfsarif1jaVl55HHaMXOk7VLYJWfHpL34Zmk024sIY81iSXeh
	2epyPa8hd0jR2o7KBcVHjlOiOvXHB7z1eBpzw9GijYQWB4fvMptwIuQhz+R2tyNFpv/LJFzltzr
	KMKdJOIm6oNvE+1Q/YD8l3K9xTayeoueqWKZe3w1KQk1lP68vt7SJheoZKzCtiRu1uVoZOl12CC
	KSs2mtffj40Y0dvI2j9NdQycKkOj5T0pDYUI24FfCzM3mvCmT9th2ZbFxYQE78YfFCiTQqC/PG3
	k610xUM4WFDokNEODDVIZ5SLNtWuu+MI/FN588ctmO+JF9QZzvAQSOsWo5Aba4E4ZgLlHxXQOfs
	nc7mp3e4kZqg63hml9NWgwYFfkWCaCDwSxFgaaENrPpusYy+ZdTAs5c8limiJZxTJDQgO+r1Hbb
	23swXwnfwrREaRYtCNJHvPkSr3kuNmWFkIV+yoZ9Dt+XFZdHeQi3L7jUWJUvCYl7+Nk1FK3BkGW
	DUDlnloVM0ilHaTePtZ/RjCkJX6yHprCP6XTMZxRWZKl2bGW0wGXI42SRqF0zfXnxA1vO4Z7IsE
	v1u3IIWzYSBTv89/5KvFY9MN76y4
X-Received: by 2002:a17:906:4789:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c5261b3b04bmr159667366b.2.1796397063599;
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527089f2e6sm55002666b.87.2026.12.04.07.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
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
Subject: [RFC PATCH 5/6] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:51 +0100
Message-ID: <20261204151052.393800-6-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420..3d957de74 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,6 +25,7 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
           - const: brcm,bcm47622
           - const: brcm,bcmbca
-- 
2.56.1

