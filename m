Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884516;
	b=0fcT5f1kk/froUvpWiZnQyseUPLej22sS0D2jMg+ht35bQQgmalksVJbctutjeQBptzZ
	 W1A1syJa8TJMnzTe3afXTlSOJ59dYnwNimag9uWXtFQW7uWkW3F+ouh1AqLTk1Fhgs9Cq
	 AdypNkpzRR/YfIkbWV7rPNq2DWLn9mL7b3oOmd/Rs2W5N0QFXpkFH7mVUm+BKzF7h0mzX
	 kT2/NEkjm3AKSi6s9eVSjwGYbOqC4m266ajqrK7Bwwcn83HWKMDiRqoMNjecLj1b3hN/j
	 zNOL4GrQDtszSE4N6IyhNyDe08RiFqJ9dc1F1waDycfvZ5hiBrwPF4cbHECqNOFIKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
	b=MB7Inc2T2ZTJjQMm4ulyHaX/SLuZkmgAn54SrVhQjNvvOyvKfGKidtxOxUCbcnWj1ti1
	 VuhhxxNMdJFfsuTkt6uTxim+89Vbod8p+u8UJeYAN039chgoV26N3jY6kiotzTbCRpLD3
	 gZo7WPyTyEHLQF3lfRKsgPibLICXZZN3w7xqHvXn8UaHCnqpVGZKNZQQJ+Fftz/JTygpH
	 U0yTU4Ks/nkcBi+yLOT4YVRInNq0FeuBdpkFLBYmx/6IRdPPpwjM5g24qFOceeyIA+OJX
	 fc+/IBcy0dR5FMCJBo1OdeOwl1BzB09iKkIF2prkEhuHNNnuJLgNecBW1YGuwt5rQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCrRNA9Y;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BBA606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCrRNA9Y
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b040694fe2so2599421fa.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796884514; x=1797489314; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
        b=PCrRNA9YWN8MSEdYeJmQYfBMMvxMyVsZgyj9G7gaXFT6wlGE1maF0qzxhr0IQlfVwA
         pC4itPuuCe1CX9dlnegJKqM03X4FXxMaFAUyxYb3OFBJObeJxSA9U4JtF5dYA+JigVrL
         cfesgUwHFmMa7ciQ4ASNkmrrxjdjS3fYA1/3p7LEa5zqdoJ7FAvxuCCCZB/upP2a/L+c
         CNWrx+XMGLK5AQDpddrRJeY+Jdlslvm7pA+sVAMEKJHmOSqym4VSl/suW09ucRpwglzk
         HemmdzjWERJGf4KGoo34cO9HjfyYeXHFnHZxviBx0MFH8ZqIYKazmv8qqbMnCXbshg17
         /Fcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884514; x=1797489314;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
        b=neJJwr+/jpB8dnseZ/Pr6j/lxnOc0SXF49Mkim8XmOFC2MFQbiomptaRDpSPHv549f
         oSRHaAs5U29c9bB9z1Evr6sDuN+EQzWMPBgBXmTj7Eoh2nx8Gs+YjtwJlkuO4QeKLiGX
         NjaDtet50K6D8tQgSbP5ExLa1qD2u6Xpo2xGFbl2DfkqSctULn6by5MVMlh6HJ3F6LCA
         1k8D1+yhGEXxHC/zq7m5kicKWmef+dTJYgkd6u32oFsiOfdlJ0Pzb1fUt/Pmmd7mGh69
         23cNRtkBN5FCZAE9SpzJrn17S+nGJPn1cd/jOciDetxJo4iq78LKXTPtcmWE7ZIXUtck
         oxsw==
X-Forwarded-Encrypted: i=1; AL+hErEuw5nujCF16LBPT6OmxHrDW4CBvv4b/Haq2KW/pu3ceQMxAZdPG0fx3IeQcCMvLbjHfxlqnCGvX5Xf@vger.kernel.org
X-Gm-Message-State: AB4q+uFG6dgeH27jmYQ5/ltLM2HZD4D9JZbRsUdIewwdXeuz6S3f4PHx
	XWnbApkoWH1zff1hAp1HPVbqIN1k8zz43FiIRTantDn6o1mCZDqK1CuU
X-Gm-Gg: AZFdTZcwW1FLH8Lzlz9OeMRvI2jXTVEZCjY6tPbyo1ere3Njiyl/KK3V2jm+hoIH49S
	RUdFIRxjpe3aUErkS/0e6HW2OLC0NghJcODmcsdE9265GWZFw0sIo5AHe2Pm8aOKhFJJrGCw33c
	QG5y5AJjV1der1lR66b/7wqE6jTYGOy2KaNr3JVejFq+FOnL8Ro7wKVJhFYrzmXZl6DXqfdy9/t
	vSfQlgrZA5fQRrg8qp925imcJDBhO2uTn0pSYFgyJWQargke9u1Ax46lse7j1qcCxgR8QrvnvVs
	xXqXzAwpN/2LDIqWjJ5oG6xUgzLwVy5Slk8lJK0fooSy7Uq6WYYTUFwQEqALX8I4hFKcxTn6Ou+
	yg7zo6UyBLQ3A3W9gwSDCwAIy7Jz1DZavycQ60tZbBkCZI+bmw1Wejdoob6w7EI2jil/C5i6/VI
	9ra+4bzuIakRY3UKBpc9uR+tCfSPzZjA3Oq4Qs/1pqnN+IeLwda9HZ80+0Nf50yF2OPwR9JcHV6
	ycwIGEdNyNcYqi0N+euRP5HRYGBmATs2gp93l+GaVD7YMtyYplY5U3zvdwO1ZUlbqQrOZSXUeHX
	zgqa9p+gFK8QMmR628zBOwxK06SvFJOuQPPwepsD+45YvFJWZDMsUGDR
X-Received: by 2002:a05:6512:b94:b0:5c3:a00e:fa01 with SMTP id 2adb3069b0e04-5c3b4bbda55mr1218544e87.26.1796884513666;
        Wed, 09 Dec 2026 22:35:13 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45963a9sm1022084e87.18.2026.12.09.22.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:35:13 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v8 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
 <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
 <09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch>
Date: Thu, 10 Dec 2026 09:34:42 +0300
Message-ID: <179688448284.4.1254801188100378527@gmail.com>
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
Content-Type: text/plain; charset="utf-8"; format="fixed"

Hi Andrew,

> Can there legitimately be a late completion?

I brought pending back after a test that deliberately slowed MDC. It
changed the divider from 75 to 65535 after the driver had calculated
its 10 ms timeout. The frame finished about 56 ms later.

I retested v8 on the Almond+ with the firmware divider of 32 and no
clock-frequency property. APB was 150 MHz, giving an MDC of 2.34375 MHz
and a driver timeout of 10 ms. With the LAN link up at 1 Gbit/s, I made
10,000 alternating Clause 22 reads of PHY 0 registers 2 and 3. All
returned the expected IDs (0x004d and 0xd036). I timed each read after
taking the MDIO bus lock. The minimum was 32.7 us, the average
35.9 us and the maximum 1.259 ms. None timed out.

I haven't seen a late completion with the divider and timeout matched.
I don't have a normal hardware case that justifies keeping pending.

Thanks,
Fil

