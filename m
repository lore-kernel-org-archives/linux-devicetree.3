Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804053;
	b=UuPtG/x5MzD6ORl7d2IAlcyWzaL4ZAFpabcvBX6G+0Otqp2ahSf+gaVyGr0wmdMSjtCy
	 W7X6IH7ME9krEjQEGF11ZWle4oGQTZis8s+1axALLIIQndXysEJ5O5/1Aefc5AKKXaUpp
	 hprUnS7Rrp1uFttfS5WRPiDA7OLFL5mu/XPmON6UQn/eBFb07CECTdAV17vlbGsB3Hxhc
	 c+mGek9s8ioAoowR4QnV6gn8F9MiP0UTAOWkIjudDXm5H/aiTKb7ln+WntjgraARvoSgx
	 x578Ba5Y+VyUnMWuRmPq9OpoRLxIOx8RV10fSX4Grszpzz3ZayCo3lEtUwiCREdPciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
	b=HKcxYCBSIpUx5XGqtAAfM8y6wvTZ9ZMvN4Us9izQ8XM4ZdS7NbChffWwoGK+COatwZEu
	 xfjnK4WRN6ewWaTFORGihcqhPRrQ/etFqKjD1m1WeT1IWfaiNTxPbQTLg/QUbqug4SUYw
	 aTJNbHS1yX6yBJRouhRZ5ArLNc/msX13TjfSeYmdXl2acL2f8h+CdQ0xoXMeuhEURKxSH
	 UgT+aov65svwFmlxzGvG0Kdx+FqsawqmspTSF7f3pG89P8HjkoNd1KNfrk1UQSjxnPn4b
	 r9ME/riyNEYM8S7xVyXRZPmhyKu1pTBqA8LIozA0BkIajZWlZlxYt5/yKaa0tQXiHhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsvUtxvy;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9300D606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9300D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsvUtxvy
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso757237a12.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804051; x=1797408851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
        b=FsvUtxvygXn1Uo6EgGdLh5uXApSRlfCl2EUKXwTvluHAAEeR9rT8GiomOjHxy582vX
         tSLqxhTF7SioC2vdckyC0ystTr76M4JuOMUe5Mph/qwD1lDySKJdbANdCSY779qayoo+
         qeZSP1OzHD1nzgBRDnmVfqMwG2bj34yATt5yy/EGZRQ+kKigRHx7idWF2hhkQRs97dd/
         EUDLXJP9kUCS39fqhtHVYo+btjCgl6qRUskbukeRLM9MkrCTnrpOSuiO0bhpJTRgjWKS
         gv8cT5XJIvqjB58De0Y4p/Dd58ZetdetI9PEhSLh2qZHLGwa5jQEvvX99rjYOCuG96qe
         uF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804051; x=1797408851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
        b=LnLv399BKhRGxUcz2IlA/TorT3VbcmxvP/0l7fwozNNjcmhbqxTG8yN7p+X139o4Hi
         CcFoxu+9BXVbyb6uXt5AAaGS4OX+J3enjnhaq6hwM8P+boplkgcO3inY3JvFyXKjZNj2
         bdS+tDiOZ744MLoW+sp3axiKN0dnr79k0r9zXMEpKEJZ3ehIDg+2/3glVJvmshOoNvBJ
         1NUlLVoOVV2gAv+RMinwmz5OvY9U1Y2W07nctFhKKXnv+WBmKZCdD0FgPiyUerIds0hp
         J7cFHwjvNqcWwxD1ZHD5yZhJ+3PKpKlHlop4ezKGaAD3/69KqPcKMbWs9LbkUVa5Du2W
         OcLQ==
X-Forwarded-Encrypted: i=1; AL+hErHp1jjvXRFXZMyq6ZkAUjEuArVfztcT8CM3s0O+GWOVLb76RUjjDq9RPf5dK5oQVhgMtyBpYGMEipRi@vger.kernel.org
X-Gm-Message-State: AB4q+uHP3fZjRc8cBG2VqZlgWxRhsAVleJ9fjQl/L9pEd9cZ8lxRJ20F
	W1os8kp5mO66/fxJnXxQ8fX534qCD/94l2UaJD45rIfWzsc2CVLuD3rM
X-Gm-Gg: AZFdTZc8WP8QTWMw/IXSeaVbuQr15aoX8y04PsZ1v+LQBkVzUSffHnzA8KXcRwJJ4HY
	j/FwllgNhktbl8kaBFA5FTUHdHZw1N5YdDyR7f4e8Y/pZYmWTAWIhCXXYtqBSBu8NS1687W6oPI
	YB4jSIHtPV/RCwFJcdkobx4IshCZ5Z3GrcbhJHejmCSgYu/e5HYq/eDP0oe9kw4FNe1laUfUd/W
	JNE2pkplJlrncVIAf9IfafQ5N3IRC0r7YHzIaAcnfCFoqEk57HrELINoCyLHF3hN/xDmYf+6bJe
	yZlOoKmsVIPDEVnZDSxjxfhP+9hGz9FE+t3/rdOo/KtwkZAd+TfSTgQQr/2rkkrldLrQ7i2CU8f
	geMatE3oA+t6RgoX2bY4CjK9iskv7kyzFmO6RJXy6cp9XyzEkuFb61tSfBF5XgYwt5B2QmSes48
	X86Vqqlg3JGnFd2ABJlXqg3MrR3k5lLthNBw/WgBCZK2C/DS//xwPtJ2yrsK5TWB5bbEAB1x+2o
	1HJhzN+XiVXdBcJxlnkr1qwkIUNi7hJpyy4GYvDDV1g1HzfDR81IbnQgBU1ODjZv+BjPFle+cmt
	W0KaZDguIrSN7mDokvXfQmgZqg==
X-Received: by 2002:a05:6402:a6c3:10b0:6bc:4863:5712 with SMTP id 4fb4d7f45d1cf-6be65f5099cmr672528a12.21.1796804050789;
        Wed, 09 Dec 2026 00:14:10 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666408e2sm486487a12.15.2026.12.09.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:14:10 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed,  9 Dec 2026 09:14:04 +0100
Message-ID: <20261209081407.26294-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-3-wafgo01@gmail.com> <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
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

On 12/7/26 14:31, Florian Fainelli wrote:
> This is a pre-existing thing, but the GPIO could presumably be on a
> sleepable bus so we might need to convert this to
> gpiod_set_value_cansleep().

Yes. The reset runs from b53_setup(), so sleeping is fine there. I will
use gpiod_set_value_cansleep() and msleep() in v2.

> I was concerned this could introduce a regression on BCM47xx systems but
> those set GPIOF_OUT_INIT_HIGH and using gpiod_toggle_active_low() does
> what we would want.

Thanks for checking this.

> Since this switch is likely on a MDIO bus, the MDIO core can already
> claim a "reset-gpios" GPIO, can this conflict with your code here?

I think no. mdiobus_register_device() only gets the reset GPIO when
MDIO_DEVICE_FLAG_PHY is set. The switch is a plain mdio_device, so the
core does not touch it. mv88e6xxx also gets its "reset" GPIO in its own
probe. On my board /sys/kernel/debug/gpio shows only the b53 user.

Sashiko found two more problems in this patch, I will fix them in v2:

Thanks,
Wadim
