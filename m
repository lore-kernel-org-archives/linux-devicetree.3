Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619026;
	b=kfPk50zXVBB9EN2H0rh7UVNods/Hmi3vEdwGcB7pL3rPAtxNRMF1Qd7gLADKeoxz50uy
	 yIqldtdf8hiqflt8hHBCLxR6+m+An93yIibxHw+rC/edPYNX+p3gCxZnRMExOutfRcS5v
	 ujWlg5Fi3iiqrcWZOmJ93+hJ8XRtfM1jW1Tf4VShA65YY4tjuJSWR47uZuqpTTR8urNd0
	 2vr7OjOeVHy/VZSAgg6WpGlvgUFLjHc5DBcR1nvn71WDn1j3JxMyX9CGTorVixzHlQysD
	 EwrO4o9Owjw1iocv4MyXExueJSjkLghSCz8u31jpWBg73DconSYH05nlD4pIs8YM0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
	b=K7CAxcKVkFe6G4wHJfI5voh22TFFO6fpnwt8EIkVkCK7BnbTdgEzAZg0LDHGrsCkcwO/
	 JJbL83GGSUqXYjHlERd9/ql56vG3AD831d+FDs2s6d1gILfIhQze9T5CtyKELtAl3cV3p
	 Xi0WWkPGf0z2dbPrN70aOw6tqDFEXSA8pESgdu2PoAb8zv5UbB90prtDsicAYa9UsqsFE
	 yUZ8FkmHECl+3VYVWM7AvEJ9uqD6OoN8mxscwy1RsaC2QD6jSHH36JLWYgOQOa1zR/uIV
	 IXFTBW4fVnEU5IflY2H65jZiWDDR7ZNpittn4P3ZGQEBfhXEpYrnYh9f7YY0UjQOfHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UOoccpH;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C825606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C825606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UOoccpH
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3135849f8f.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619025; x=1799223825; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=0UOoccpHgxWo/KEPwLlTtw879crWxaWm8k3GBv6gT11fVvONNAM/zSp9JM2f2cTWpZ
         TVKq/UnPF4/vmkjVpcXJd0vtkcxvMGWIjFDEH1jfm0/ZtOdkZefzDhbkm17JdkUarBj8
         aSHX9/5QAiU5XaRhzO37CEceHckFqU07VvQF4AZGNhVTWkZwt2lcB2ZBkGF3RdgTomeU
         vtZ648NEysz4CDWCHrEGDw16Mtwwgs8d1h3uaeMWXTQRT8BFCXqfMkVS3xLQcS+qyA1k
         futY5eBO89qd+zHzmGud5ExkpRNQYCnp+EeIOJHnPi8JiB1P9UZGKdxMUcTHXZXvOajJ
         oq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619025; x=1799223825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=pdoCb6NEyOUisO3RzQgWgqraFBhNkskToE7ownHaTSuGQ3FBT/1trVVVWV98gq/d9Q
         qcVVad9BSZewlCOFinPTRNH3WdZyVArjpqmVz+YFyHaft4daaI0KPzr+AOnhWWJHXUYf
         6y0TcEtPbO61HONSzxsPr9utgHTz21wB90RKvducR5V7zpoAgEGYqe0wbj5Y5teG6h/7
         uLtAtY6O7AU6LUTGHj6zQoWg8a/4Tr6Bv5+ZRrG3aQytv3pYLvWMQ559pCwCB1933tmm
         LFoXrB+1wXXmFxhn7r69jzDouAqJluJOR6tddy5fYsoVNJNcnZRD23I5RvKW64T7FIy6
         pltQ==
X-Gm-Message-State: AB4q+uEhHF7fy14zp5l7ji9dVX94xBJ1hdIsEFI75bRENPycPvBWZMMI
	3G9p1TMcglWFrQILkj1Hx87w7v/Xhl7tvlACLYUjcM42IHqcZkxJlbQBc3h2iDrJa7M=
X-Gm-Gg: AZFdTZfDZXQ6GSTTkLH5vfUz2fydYledHlaNUnA8ifzusIqTdBOx+dqJfTYx9TmqDXe
	CFcdax4hhKMBdAIbo5BFjfUM1ZSnp58SJrWc5Rm5E4/1Xq814/Kh2VobcWLb7s1USvhQ4bYsB7l
	BZ5bAEKIujYm2BdOjb01nIr8UMmp+Z9kt621cAF+PC38PBqtADogUeeBD5SD37yfGDksQY4D0xb
	404c6cVEU8YXF2Ii+rx97sU73gZUSVcRyc2xKMDu7RKp9SdMjPkEJr8skMwXeRa7+V+Clzu9Vag
	ED0bYaZir6vcWh5zqTiZNzFC6V7m6fudfpcZf10pk+buuuOagwyyvXQiAcw8dyEeTzmvKe+sAO7
	+0+f3StF68yLW9lUZ9RdKkKdGtbc7fM1LOUXM3tanblQxdTFTrpNsGev9s7ZelfBgaC322An3kH
	1Ok7GxqyvkDjuoxmTMgrpgzX30IQQTL3nP5hoKab5N2F9Jj7wX8cwfZjxEM3FgoQiX3LNl8et51
	aGa6iaoQtl+LfW0GqEgysW0ywr8e6XO6RRM1Svrcm8CLBBLV4h+ioyrnFF9x7YJcAb1u3ibg+s1
	SkRS7xMAlVjrN0jfb18zT/W5NnVITj+XEnnXwdhe2SEyq8/e
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr40235452f8f.27.1798619024929;
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:29 +0100
Subject: [PATCH v5 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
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
Message-Id: <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro

-- 
2.98.0

