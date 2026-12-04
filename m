Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380159;
	b=LNc8EHhJjt2HW3tj5KK03fQqPfIzzGwD6ISzwXnV4n5NkXTbg8dQAeYiBsPmWMipM8g+
	 qd2jvN9tMwXivCJqC8Zh6EE9TeVdrn4iSAOiWbk/hWFTlZ3WOIfYdGLYYySbm2/74Cy8v
	 8+ZooNg9olkmhJ2sryAHMblHRgSM/RX0sPp11tQVY7awlHVkteS3toXp8z0/vk9rdNVh/
	 6FrJsB7T61nAwEfMDhYgvpexEWAiWmAdk6fPx1vZurPL7Iu5qx1lRu5AnldcqBYpKRw0V
	 JC59KNdX/v7xLp/mi8bjh8WtvN0DRjdrdJfZRnUpdz5MRO2EAdidzyrjbOIqu0g7vMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=4ELcAVJnGS5RhKc8578RJR4g409jCwN+YNTCpVAOZ6xzTioZ0z5S4yYGVwkSYBjQa9pb
	 WT++/REvJmg3L6dtu2V44lSEN/vVRPeWhAH8JkbxBewYjSDOyQbgueSa1vAW2XFs948Vi
	 Q7fl0cRqq9r8gtwb/Zm1/c14L6cC6+1s/6n5fPkP6t68umq1fsgRvSXaVTR+g9jZ9pUXP
	 O/xgkVoCy7da6jiTNQKUDI/wGBEZFKsmot6CVJR6KHYvvVDIDMxjZTlsoKkQnRWV3LfYy
	 WYnPf1BbZghB94sHJg7CfPBNUHXRNjYezUVFAeiyvac+coEKZ/FISLvD8hFR6hnsuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wT4gNFia;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A4360A261B
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A4360A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wT4gNFia
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b945cc4a6so438357eaf.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380158; x=1796984958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=wT4gNFia4t7PSjLhklQKPf5KCwsBB04k3v1dQFwIyxTFjKyU4rZqHvK5rade81cwU8
         ya+RCl9J1Oejq7ou5sDgg5IAOLdHcrS//VlxVZOsh1lP4w1P7o8RKsePax2hRtPsz5As
         1RM72QBDbIlDuCInvY317YCCqKnbObId6e1VFk77SuVZiNOVgDFd7gd31yPIygyqbQSP
         etAX5ATL80SaAxQOlTqgwmlk/+BysGHDT+Z4qMc5NIjOXQKuxiSc8wMKhu8w2Njl6CeL
         LSRtOA1YzgtyLgQRE/TgCVieg7aHHOPjG8IKsMT844naJkpdR7ZF7lGeP8gtfCSxT0Ce
         hNwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380158; x=1796984958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=hR4o0a/QqEH6CTMFFv0ZVt7sXKNVDF1uT1cONgMRZgXUsNPPREOHtvpaRmaLzJF6nT
         hqXLyH14Q7p++xE/wTspgRd+VSFt3E/H61v0pYrWlmNYSMWehsLDikgh8HPGZGzYpVIC
         D2c6PzbnN8r9KRuno0924WSdrxPzifswUdZBIY32NMfsJj1LFLyDeJf97d1d59JVXnu8
         tRNrtWI97JOp3PRkFghVn+hhxAJSXxy8AZAWFQ42vMFPFyiQlgS9EKjaeelvF0vHk1Ya
         +8Slcwgvch7e4AO9Y4R1c3jbHVX/Rn+VvoCB5NAYNNK5SHUFqO77MitPjU/chFEpijoI
         KU1Q==
X-Forwarded-Encrypted: i=1; AL+hErEJLl++2YuBHsRFEO43BG9DfeUAiPj2fVoPdYE0GPG6DSabSjwYb7NhjM4e2mcdOiUAezeHjPEpN5Sg@vger.kernel.org
X-Gm-Message-State: APuU4Z+cfD7R84KZ1nZWHc1DQ/PphgkmXkSSqo09WUA4l34wuJKLGpdc
	bCDInFznQZQt2eZIJ0eQLA6hl3VZ4V5nYkB5ZL9SuI02dhYj+3oh/NOi
X-Gm-Gg: AZFdTZdZkXyxVUpdrgJgaSgU+KrLrxWD5/+acsEvYpTbFioSHQvpbhJrRknY9/tOt/I
	QuOaZm2dTDL6+/sTthpzKzeglu3epzHJj4a/gt/n2yMGOWHQRTlnwq+Y1sgIf3m8Oh/Cc+mf12u
	nD6fKM4uBIDdAdINSbZAhGFr2dKo7wROW/4gJnWgVsN1QpF1NLZ24zxdVDvU9YEPs2jniOvokpz
	wc4MzJ5gn6jXgNEGxebQar1Ko9HJaCQC+IQYOADt0+1hPxIXrIIJ2BOfKSBt8oNp7a0xItTBFix
	NAjZl89j7DCOeyJFLPEmH6MK47Dch6sMaI+vwCvYIcDqzxq2ojWkBOQ2XqsUjITbeSBNaBjUqpQ
	r1JoLFnmU6a6sjP6kC2t/uVysbe80jaM7egaLBOwzANvzbm3cIk9n6fhV0RsGhcL7aYFWd0rKFM
	GmfJ7vwDnLGMeNlE0ob+WTm0vanQyuEGV+dgwRJQDHe8NuVmhmo46+W/1NhJa2W9LaMJQfXUb7V
	QyYe5zLAWz9Xc70RaupISpKV61k57/t6b5YU7RchjByBBAhwBHtr84bwd2E34FDb9JZY0D9EWry
	yCsfBotE5Z3dxCa5j+QktZuq5PD7QpXkpyVlQNp7ZKNSQ+wO8QF7uNQ4HfonQrbgULFgRgudcTi
	zje57QSg0QQ0eTm0xC3KCNn1/sNQTUPzpqiANDNOLUkVkvjPkaJ34ZfIcbcfU8vb+okD+6Ut74r
	AqVhgxPbFpXw6+fj9KWes7Z1hh+WZnhi6Yp1AlPbHB3mlH0xYPK3zH5g==
X-Received: by 2002:a05:6820:418d:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71bf22d7e3cmr876868eaf.86.1796380158581;
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:54 -0700
Subject: [PATCH v10 09/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-9-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

