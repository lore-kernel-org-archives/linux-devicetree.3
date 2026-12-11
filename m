Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012850;
	b=MtTMlpIZyx1/FbtLWkdhnl79Te/5UNcRRTu1GOce4X0mPT/Ya0EVt5om8YK8C0z8S05v
	 OgUAvgQ3iiocVUKH5BsO28vSA3MF71z+6gb/pI6fuhbBbQHkSIh6Ya0xf3rkZY/4aQuWm
	 6CKjHkpKS/9c2SiuPtccccQCJc/NAccVtB5jqmURaxh7BRp6Q8qT+Jn6GU7s+qhfN+uBB
	 jlfaOHwN0DCvPssbMWyetcR2uyInmBzfiq6uuDoSccgvgsYi4YwLRKnZTCqXdjTsQjUb/
	 aHRt/S4LbF5ryCr80BZqHi4Ofbdp2uRqexY0/1+YNJoZqj/Zrmk6rXanPhhx0tjhL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=O6LUoyHCT/h/jbhrGl9kBSML5fD0juWv+ljuJuIrJOCdv/m26OSMUJYOb7eWxdHeqlXe
	 /gir9Bwq9TN0cZD5aBVwZNJyiN0FsSfn3iAYblzY3QJ5yhD+EMjVdpKxbPiwhSndQKfQu
	 SxNn41vwSFD6AT4pyyWR6ZgseDEyoidwINT9yURh9T2FdpidiZf55x7fvcdZJFuZSmdA8
	 xNiq2RCimlm+WLM6yLK1EdtQZw7qcrxlQ9moBGtasjk5QLHZ9auiei3y6fwKXZ0UGDFr4
	 zdj7dXMfaj1bRjgFxJRvRm+ABK4x+SDeMrUhmJO/KFNdoBhmBqncQ0pnbwo95wzPLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqLN7HdH;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16C260A2629
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16C260A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqLN7HdH
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71bb0f27587so746916eaf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=eqLN7HdHJmlV7HaNUj0pf/xVAB81U9P4gS09Mn+ZGdxIa1DEX3g1FQG4e2wiTvxi1v
         NEEvDfloXwftxM8XKYT2zwYU6BP64oZpRCdczF9ToPwZYqd31Y3hdsIM+QTJv6CnLCTC
         dQPabPJmatJ/WKbTVD/F9xxu0hDvsVfQQS/r+Mglk3ItRBtMtOybFnYb4fySj6YRE7hL
         G0ONczaYl1YeSNauieVWcikWEaczOBh4Pz2cYv6tlc+CRLEfDL3jbEA1tql8MLJHOK9f
         bir1hoos6NIp8k1vAq+5dAP5/OuwANJimkjHMO+TZ1lgKWNYTDXemywdGPoroYIEqOUM
         ukJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=Ji9/cDRiEddn0pCEPcYuCg9YByO4J+z9T6Q9FPfB/6WSBqQARHyN7g9j6K7qiysJ55
         Ozfbq9Q5FROvJz8pZvoXPzNsYVYwFjOVOqfxR9QYsD6clrMwLpeJ5dA6HqoaivOLyBH+
         V8CvmyhKz8VTf4DYcnskMNht3de3lvKBZttqxmS2eB0cM9aa6MZVxMEFs9wRcbZejj4/
         xTlGLMg3Jax0W2/UxVZq/qZq5a9hmVW1of8tZSy9EFHQ5FNlVpAjgEu99RWMVIZbLxEM
         Uko3VXzAFBfbQXJCSSF8FH81U42pujWoaRLmCHoxwJitJJrejnOYHCFgScuqY0DLlJuz
         w+Sg==
X-Forwarded-Encrypted: i=1; AL+hErGYcvRViaSTKIQ42tsCeZ0tBswaPLSsfVHDwUtFOydHdkLxwjAnc+nOeBWE2r2HwgpygFbIwBE0p0PZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/l4rwcQfEJ5YEmOF/SRhwPHRVyNhJSGwxGOeq/IDM8G3DXbGWN
	93TLnIUUhjv24Ip4IdLG2zP4sxvEzAC9Elf5o4S/b0NeMljT3F/0sjCp
X-Gm-Gg: AZFdTZdg2ozLc9bICpdFGvGvxKZWFov+Ko/fYaJh+DxY8mZT58wmAG8D2BmY77dKcXR
	WNckjmIBFTwKgGs3tBTDRBtl3uoS62WnTp4KtPD4xZoZe3/TDCu92MO7eVOOzmxEDsiZXWq6HJ0
	yqv6CyximNvgvJzDOx+EGhJfqGXTv9T258pLz/PLKxkld9wDazmKZaSSbK9tzYjli5ZkzSDWXpO
	6pjR8SPkYzP9LbR0S0c5XBYhb7ZayvpIlwk4Ln3pncg3UjPcupzCbLITBdVaFNYwKPNOFgYLyvF
	zZ7GopGwomoj7mY8CNmqbMouRJPOs+yh+2mqBJYQ5WdT177qzN75BKXf0LLwbhZEPP10Tb5bNn+
	+YQzpsw0JCIP2pMRPypLUyfMZg61molCLGnRQ2cA2e2g8sFpHw/YOZoqnyPLsh51+7aW8xqOXv0
	1uxhXr5/ieOsTNL9BN6SzPw7Ump1hkR9dCHGVJQKpGphB6BKIyNONnyvXGV0Bs+QbMjDSCxcqwh
	dypfb3wTTqaMS4ZA0XKtCKefejKSdGn8UmtCknF8xXJYd6xJhUHmmKY7PVgEiKbqFKc2V6nJJk6
	2HJgX/IK+XrRB3yKidSZmT3bprcz/+mRnCaLSmN1WeekP9uaNoSzWckF6pRl+BNzTEOav2in1Ah
	iSJwponjs4MrIWBAvkl/+U4fIilKvWj8McC6KE9uxdjLZ4nwIK0dY7Xwhg7lsaiIdQvwtxEo1vm
	FCHQXqxhTs2TbHFnLaQMoWXmOqXLO909ZnTrsx+zOfHSM3yWWrw9sNXn/Vqp9wq/VyHIg0IP5gB
	Xc=
X-Received: by 2002:a05:6820:c7d1:b0:71a:ef28:c18a with SMTP id 006d021491bc7-71c58b81b44mr590726eaf.52.1797012848594;
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:00 -0700
Subject: [PATCH v12 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-9-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

