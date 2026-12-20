Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743331;
	b=jRFZ8d1qDk34cQqdEs8qYvMUm0TWBsJhVy8Aladb1RjdrNEkrVUwUYRBEAIdakrUn+a4
	 AfoUAPfyolv68FWvZeZAyzXn8tmyKr+XKTWeYEeMyBYW2gCnNj24ZYdFmz0kGEAxf4MPf
	 Y8uNVnGpEA/XGE8350O4zmmp4iodWE5oMbRlluUAYO5v8Ycvt4XF8QOLNkOaiwZaYQn6F
	 i2cM/Tb8eYhHqPF5tAaipb8VGMRzNd6X0XVmoEWeJV7mxuXabt7akT7a9tajxe7gVyDnB
	 qFQ0huhSVvdw6eNfRkCSkatHp8JbugcZ28OaxCY9iMQAqYokEIYPmApmBxz72fj9xEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
	b=Y2ZpRx1ySIReQSmro8KPfp5Atmo5LH2byONcQworexOSg3blT3gcleDokHVrwKByBRwi
	 d4yGAK3K13JlpupQbqy86gOlPUvLpWNnNx40zr5OTqX6SLBZ/Ee7C+oMBKgkZyvM0UsVH
	 pv0mvo2yFHP5sPAO5HXMnv03oGkdi9mjTPOLVKLIyDgdZU5TjNAFw5NAl4HT0iday5Hfz
	 1XRGqUr2UArW8Tfb2rz9jC93qzXO8YaFL/4HXI8I9wpnqrjiUPG9L66+lwMhPpV25/uIC
	 FnP8LG1nn7UA3t+iFaS9uOa0dVAf7+j+lxHX2xYj8r9VTtFK/73ok7/W0iJ+dDkibgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvHoUcxq;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1A0606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvHoUcxq
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c568849c81so1982769e87.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 21:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743329; x=1798348129; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=tvHoUcxqW8VQvIu8Na+lkM7+t403ocZzFnVPf1eIf+pBsiiUjfrr9apQcMnrw0E3IP
         ocW/BUiXMjYrOKznq7T+AyKbEELWRVryE+ZTLDdkx4f3fqgnu99yDwcRAlsEf4Fls53v
         6X0d99MqoPnQXHRBCSPDefN4Edx69xnHaof1sIr5kJBCcqJbHwaSKdUjWpn+WHPKuKDv
         CEegBDVR/M24W7uCCW18qjnN7WVH/UtRxW4yXMT+Hdlf/CF788pWomHK1DiyvjysMHx9
         OgBNw7TzanD8Jcc9daT0dEnXwjNysO8fx4Wj0zTdO3ndmP0anc9+FbSWddcP/uqXzADe
         8FbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743329; x=1798348129;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=iAqOqVQtZ7BIvmLDi9e1RXLUdHUuygLflVxD3PUBmQDAGef6xHrYi4uXE5nU7GSebB
         Rojei2JEtSnc3t3N/UTaTd5miVpCvD6yLsZlLAJMiKrz+ku2J6VjO8DuLE2PQEM1WC43
         SpwP+m/M/fZJudSlELuRleDKEI2AkQusgskTVw35psuayxpdjQmbmg1u65MfJsMX7P8E
         CVpqwqioXXiEipQ3jbgE9YlKyQzt9/7MFke7Li/4K4d4v7wAJnWXcNJeg+P/568SELOp
         1rVvz0g2+3Z5fJYdHmdsOyRC1HJKJUic6R/Ni3KbP5ON0RNYla+2x2lJRlOf38Of01og
         GuGg==
X-Forwarded-Encrypted: i=1; AL+hErHd6mPLym4aJ6RhSms5tOBLwowhy6QxNX0fi87tU8fWjuF5HA5QOz64qYhcaYBwW169hy3t34AWhJCw@vger.kernel.org
X-Gm-Message-State: AB4q+uFpsBpv1lv65LvGJnRTBOIe0jFhD7jEhFoe6/VI4lIwHf04PYFO
	WexbD3tBfk+Z9BYQokYVMX8xDMZGYaubgd3Bv6GaNHTWyK+42FeZa3ZU
X-Gm-Gg: AZFdTZeZJ+T0ZdUQa5G7773l62Ea3BlXX6p8EvzNjutSpi+VZXbE8zG7U8ZS3t09N5e
	0oH8/uQ9lEnW8lTcl2SNuvNtBg5r9O5gvkvoXQ5sVMRGwPVTp3DlNen75XO2ctcTUo+soT0Lfe9
	TkS8kMhgborVLBCTFg07ugcYNEXBdMUEdlLG3J76en2laFwGsE5whKywR52ioTA8mM9tI1EwwSP
	ejZeqRwhcpu/s5ZLYnH5FqEqapDwfeCZi3zvVtOdic3wlmEULbaU6m1jp6JEJYkToRZsgENGdCO
	Mu7m83e+gNj2gdI3vfOalFXyXcdK+qKFd26BWNtOBqbPNhgYDkmut78CtfBeWWSAfPW8Uk/Y0Hz
	K/PXtV1wloX0/y4y5px3m49qPvABNVlyURG6d9ukLRcpwsQ57ptwzjyoNzmKmOC/Xw51oWkahgB
	mMVXE7WdlQs48Ff5EagRTJoOv3tQxLRt5XdJy1wmu7l3xKyjSZNYUhwkBzMY9du+JG9T5YG48tF
	tRMW94CIx/PeUrjXK+8ClbuWXJgdMTUGTzspPNGYPgKNicdv3DBFJ8FIkndHajEUC9Yyyydbkp8
	aY8qqTa22KnYppympSAAzSG/kd7dp4GVVD1HyffgOKCug5/vUGhP5rHtq5fQNpS0InRS7onF/zc
	s
X-Received: by 2002:a05:6512:10c1:b0:5c5:7880:49f0 with SMTP id 2adb3069b0e04-5c580a53e9fmr527400e87.45.1797743329314;
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5b69sm699575e87.34.2026.12.19.21.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
In-Reply-To: <179744727884.3136.18156986134418819983@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
 <179744727884.3136.18156986134418819983@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.18076991162549466005@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Shouldn't the binding describe the hardware, rather than the subset one
> driver uses today?

Yes. There is no existing upstream DT to preserve here. I've removed
the three-interrupt fallback locally and checked that the schema
rejects the shortened lists. All 14 interrupt lines must be described
even though the driver only requests three.

The reset header comes from the CS7542 global-controls series. I'll
make the dependency explicit and check the example on the intended
base before resubmitting.

The three WoL interrupts alone don't establish that the board can
wake the system. I haven't verified a wake path on Almond+, so I've
left out wakeup-source. The board uses non-coherent DMA without an
IOMMU. I haven't identified additional clock or power-domain inputs
to describe.

Thanks,
Fil
