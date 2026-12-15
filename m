Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343027;
	b=lQRv+BIKPfoaOFjn7Ys9SYTcZvH2vxFUswIXIx3aYCiXTkQY8Q/8SL3jC9OHoEVT8il8
	 XlTNS/eNtoq3rGU9JqHAZraoz7pFcRXOISV6gP8yNDSKdo9/W8DlZSqKPCk8MaiNHZQn7
	 fhTbIxyztq5IB8/sfyE9Xhr4seq0F29x1NtCxZKYgZUCW5vt1Xkit2oGAp2knfnTmJYes
	 Q5Luf4jrSjc2calgJXxsYpkX4fBwWtF4djvloZIg2vCtcllI/AaXS0wnxpJRJAQu9pS/K
	 gonX7xBPT1BfgctnNWuKJQ/pPSI45O6pBIyUHhzj8JTeLcoka/J6cJ4hD6ZfbwRnF6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
	b=qr3vFEyfWkGHJn1/R8blNjLzHtPqY3wxZrDdMUy7Tzy22Pm4i/tG5JkEvhLqiMZOlxSy
	 sg6Cja8ajWMN5x4jjvLQ1DYOy4Gbg86nvNgqsf7AFFXdOCmOKaPVs8MBrVsgU7iairZlS
	 oel2/bvFeleXkcmk+wBwFdixfQ+Ntv2zpaK5Nsh5ho9gsFz1z5HT4TroR6YpIEh1U2sZW
	 leYGQmpIE6DbZy0jAZ/0KkuO1x0Y4a7fwKAmtP/obIZnjdCKRfWUnhpgpIYz9YgLkNTIt
	 OlYf6T6C61H1K5/6zYq5DVsdj3tIhq0/6/+1e9OtlLqq8jk6UfKE712vEevRWjRqUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=aJ9HEdrT;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEE8606A68A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEE8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=aJ9HEdrT
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so7910185e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343026; x=1797947826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=aJ9HEdrTjWEF20hAjCtrdP8qWHGTvkelAN7pRfVzN1HhKIW6JYAeG9xYQ6F+TAK67f
         XMArE/Tiu5rs4UmVNevlPPAMewcoif39sqDBfzkvROLTZejv6r06Vb5kiL9gE5DHLz7S
         cIzwXIRfAwh33uzOWFbWxHrESEURaOvLSFljSVzWd9U7iZ3bXGyGiV8bIYabobUtBx1j
         8WfUjsK8cihon2UZ4V6AL3sgWPZPojx0VoPQfNz6J31UszKQMoCmYybEiv5lB4jYDDM4
         SaIKTWe/NAADFSIWcGiobROpLNW3/GT6Vwt0y2GmSSV+fLLRHf31Q+Wn55TUymZVxkDl
         e/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343026; x=1797947826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=gkErfXU0wHII3iw9JaggJy7qT6fEL86YXIrE3t/AO9S9+2UzkXHI/7rcFqATTW7gAC
         7CUQThSrDmFHRvF5GUEP6gPXjJCAfSCO5W5qKorSbomzikZVWyUCmEI0w0AuhgdSGO5U
         S7Eemfz2QTBvSA6IrBazEZm0wSE5vywob2NxKSiLAUGmsM6cJHGG3EvIOippQPzTAQRP
         8FjLC6npDKKplNB5VMDPSYkRuJDyJZ0RcybZl1QlVD5Av8pjZDDj4gFXlxgJY8ngbD04
         26aX4TooF299Cnca9kxFJw1FnWh4USJrDVT4f5hCO71Fd2YmioOOnuZ/MozL7aHjNks5
         XHgw==
X-Forwarded-Encrypted: i=1; AL+hErGNzL/9G7LteYf0QSEQfSwS8IrWnXqKZEjfgrQT1UryPudEdhXnywBMvEFic9u/ro6PRptANA/7HM6l@vger.kernel.org
X-Gm-Message-State: AB4q+uF4mltO5ng7Z76IKyQQu2XQdNxmPHbwjQ5A2+sZlPw8uOA72UNk
	/5QM+DJcL/I5xdMG8gIBtsoUxYy985Yw3VnNZAcHBPq7fG/DY2qvshxVaLSoL9Azeg==
X-Gm-Gg: AZFdTZfu6HFOn2s2henlyhk6lpXWgeDujzj3QKGWdw7NJ8CT8xCRAH/ByAtMNOIaZpo
	dFMXXik4VwbJYUXoceQ/Oqvbcww5Qr73GXMGGIzsD5DkrlxCOtZNh41OIpqsyodboGMhxILhXpI
	AgCUjtBGztOXSY9/Ws9CMDw5ia9XM4z83zwRDaREcJ8GAuU3z/tQPN0AuoytIMKJlgLqpg8Tn+e
	s1wBcu42rfU8IW7spPIh0BgX0ZHaJn2B4qJ4KFSs5GCEbORzrw5l4vC6t/S0mahERw0fuJ6jzuD
	q1NnwrMCZgNNL4+/iceVKm31EfTwUqwhNwV7CeBefxkWUfxephvo5DBsoFsHa0EqMJBvu9JMdEw
	B8vyRqwwAiX6/kJaCUwk9FCMtCYmjVP5RkcAMWJYls9tJPAD9HIGf4UOQ38j3P+nsKEWyhf9Ois
	JjI17CnAuJB06R6xCYKCWwFaCbkvXL4Z5KJYUQLvUhgLYaNaWC2S68v3FRsN7zMZjXzY1sZtggh
	im7IdAc27ixkylXedSLuZp7rst+bgrzy4LmiC0C+pb0CCqgXuwrXf2IJlsjfOEEtnghBwTRNuYK
	SrIAHb/WSlIvRP7fws4xkRnCQWqRShlmXJYH
X-Received: by 2002:a05:600c:6304:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc368bd0famr181643635e9.29.1797343025693;
        Tue, 15 Dec 2026 05:57:05 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:05 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:05 +0100
Subject: [PATCH net-next v3 2/5] reset: simple: add HPE GXP support
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-umac-v3-2-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=z+ipZzwI9Nb+alHlXPhhVdFpEyagvOXgw2vRpkMTCaA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcOJdb8ZMm3+verOWbzjqSUmI8OyDaUeZTsf
 YpTd594B7GJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHDgAKCRBimpLMgN6T
 yzynEAClDSLiuIeMT/tDN0rNHfJvaWQoSJQ+eUWQcCV6sW92jBzQx49wREg+6lgalj/7Lmyjzk0
 Y1qWuF9QBqB9pbOEwsjP45e1Y1qc7+MLiFBuEwKM+PgFbEOjkqqLbkEvD4VXjHPSxA7A/q5UP6u
 dSGVe99wYPEtgCEgB6ZDQvS2YJ7SJTm+HUbBDDhGeTD3EZ82n8wmXdbFoZlJiOcnA+uf0IQBXmb
 nZVf7jIoOLjMXDar8eiFzsbfyuUENMZd+mslc9OtwLEYBdSScwIFCHLkHhEcPD9X7OXa5Y8LDGg
 1qZX3QYR4mvcU2APvn/2jhLJviC3zZdpeNpZJT88KB9SVrGsFMEWRlgV62DugpQe6N8HpkuTIdM
 nTitxzXbU2C5Okwihb4Ax2aD/gcSZQOzkexwYqAn9Gk8qynngU5CSgOGLtnovwOv+62UYMjx73B
 qM2m6nOCXLxIwXJ4S7ZbpEzrw6IK20GPmMPoKfuISxCs9f6zTl3qBnJvJJdjzywoNMDi5P9MHTw
 kzvkIqmcdOzCHzCumLAU/7yi1yAf5coMNZF+OYeBoveJXcQ9H3fiPQW4r0JUxKkE+UxDA7tEbD+
 aYP89iMxACkN/89xVgdW4eJ9tKmYDYDoOFRzCk6FJevoIBSJNH65XLwo6Hden8/pZ8iOnGPLOtA
 kecgUWoIJq5XFeQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Reuse reset-simple driver for the HPE GXP reset controller.
It is used on the GXP SoCs for the UMAC controller resetting.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/reset/Kconfig        | 3 ++-
 drivers/reset/reset-simple.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..fb20f52451fe 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
@@ -313,6 +313,7 @@ config RESET_SIMPLE
 	   - Allwinner SoCs
 	   - SiFive FU740 SoCs
 	   - Sophgo SoCs
+	   - HPE GXP SoCs
 
 config RESET_SKY1
 	bool "Cix Sky1 reset controller"
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 85e3ac55cccf..d1d4c471b181 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -155,6 +155,7 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "sophgo,sg2042-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "hpe,gxp-reset" },
 	{ /* sentinel */ },
 };
 

-- 
2.56.0

