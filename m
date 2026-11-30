Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037953;
	b=nVMAbL5HPExh/QR7W+HnWMWVVB9GGv8+W3T9saxbcKwbJ5yawVShO4vhDrH/fE2jNJBJ
	 rlkTSOLuLzINolbHuPwFMY+SE6y/Hr7fx//t9D+2adDtoQQV5SmzW6yMvierYc30bIjrB
	 5/ylLjkzooX5ejdYOyhbzsQ3O/Mw1vgzOPFV1uUeSHh2fF0hy1zx8juThGSLmnYJ+SGHf
	 YIcCvgtj/gOJCJbl5bKxvtOGT+nQ0p/nc/m1RP7ZspVWOWlMTKJhaXt4IbZKAc1bnsRpm
	 5Q6BEBeXkIsXX8CfctbVr4BszUKYUqiT5CSPCBD3mx1QTdGfObpIUlsOoFXygX2nW+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
	b=hW17rm5f/EH8tDi86fJc/YGEDEVt2c91CBe9uCpes8amaGKGKonsYznCKgF5CFYoQbjP
	 R2ZN0e9lVLqlYQY8IKlT+GbpFTMCcmJa7VLaUxo84ahzCWP8XbF1vcUlJcjsVl/pzhadk
	 etgZ4gGE/pCWt5qasM+IeYQYxWCUSb9k35HKvbjgvlNnrHdYcbU+IKdzxoHw2qGqcLwop
	 ppha8JWtfbWqH0SuPy0Km1GEqUKM0ws1H55lxvoKg9HmEknE8CjiTIyCfglbKFyr+bcF4
	 jbpn0KlpDiEy0Y3bAiTbhJB2QrbGFawNA7cRaGkv5uJ63D4CW3aL8EI4gam9ydnWUMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcLnFkNj;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3470606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3470606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcLnFkNj
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so5486703241.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037952; x=1796642752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=dcLnFkNj0eLKS9geCK1nryXPtBDWIqKCz4b0fXhqOaaLa9Gjpc/vEHrfqxOZpqqsek
         e+m9Bma31oFfngooTPpJtiBmdkZgA0n7HSu44uCeif7XDv/dQlrqOnpyC8k5UmE60A8v
         T281eHvEtS8RlXNol2+NE2sL027Uyw6jsN5k0cu4pQwx8XU/aDqUBb5EEVwb6EDWR3PE
         HOe7xkXXYnLMVAOe45RvgkbLtyA41JorgVK7lPoPCu7khZU69oIBrrjqXa9s6hXwEUwK
         SGL/1LtWwzGJ10aDc/Ea8pWkLYkCVbUB3Nrdc1p0cKLmLPfEx1E4gvPw4nFLtxJailvY
         lGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037952; x=1796642752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=Smhj5TZoBwGkVfTae9xIF8ywzkSxA24gBvoyOuCs1B7uYtRpJ1x/9J88pfPP6lcxbY
         P/kOUdS2N2hp4CVMe48suYZa/Vq+kL6HLF79AODCwPAb1Lmr6NG2l37QjSEWB58lICRX
         Of8bLoO/NgJF3YyS3rY1lNsI9dWKtKDxYntP9PmzfxvNmlH0QjhoNcYZ2OFgyYMb8JrZ
         9qUo00QGHD1gBvqsUSoRACxnT0GjTB0rzorZkpjMe+HFjJhO7Mun1OfnAEn+j9IZfuXg
         dVo7Xx7f4g6oG0l29g+DDFBySwkBpkQP3MJowu6+fL8DNpJcPpsanqyyrqLwkBtHNur7
         rbIw==
X-Forwarded-Encrypted: i=1; AL+hErE5OklEvAm6HRcNbWXLuMM7w0lV8MsPCY63CdSkqWwtjHAYsfPUq2XkfPgd1WPZoA9uyP+IK3Sj/vwK@vger.kernel.org
X-Gm-Message-State: APuU4Z9cu+G9OhiutnOHlS9EASQ5NW6t+QvaswuqzEcWg34sS2PlismD
	oQn19DiV+cVywS6hsxz8Y7uGaAVrDEZZHtHJhUn6k116w0WN9iPtYwyY
X-Gm-Gg: AZFdTZfxd2PO4L/QFKKm+EyiC7YZXIISbAMnrHBBj8Xl0n2bJq2nLCYLIaaUDyS+72b
	8P6VZ0tsA/fpVNFIO1IF5L7+85sWdvZe2d70Oi64zc+fj4+UKkGdF7boGROQGniaTKC+UVxjVvb
	PusDG9RUvWWD/VNGv8DnPa5mHTrBilapNGEumz6q/82ofw6tPiwAFHjdO8KqGQPIvpErJ78hf6G
	2tJQur4BZAZ0Ta+r/Fb3JnHGhHp+rhSk3EvlzvqKxIUmGahkvdKTz7p4mKK5nOLJu4Dn3aB0rr+
	s/Qhk3/BIyWI3di/E//GaJn1A4ZZ7qFk0GN3LweM2BYZqEtWA18n7SGFM2rCWKu0u17sxmPVHX+
	CkIxgqJuoriPvGxzFVJAIzFZ3ShxwZE24ys7GVRztqbkZhBlhpU2oPWs0v/4aZ9aKUziygEaRPP
	z9d9XwNqsCIDUO3HMBrapu1BNI+YbxdUpjJf3CLa24FcXsG/ZrODzOTZiWhSiAT5UOwMhhtaDtm
	mm48xOKEAXzplcZJen/PMpgIIMObSzd07NeHXh025kPENnSprCAZPoOD6fQMBvgbRJzIh/Ft9W+
	xFuWVw5RFsGk2XDqoddX2N0FNIffc9mS2Kd6Qwo18JVF7xyqtn/tJga4x++vRQ5K+MlmM/aj+Lk
	VrF8DEMLSiMd7AUrZkB8FSwAHgh7pi+8XDcgl2ak0yJIxcoG+
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr20346647137.14.1796037951855;
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm33582313241.11.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733 support
Date: Mon, 30 Nov 2026 08:25:37 -0300
Message-ID: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-5-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-5-alastair@d-silva.org>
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

Hi Alastair,

On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 out
> of reset and SIDDQ while any PHY is active.

This overlaps with my A733 USB PHY v2 [1], which adds the same
compatible and of_match entry.

My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
doesn't include that early clear.

On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
warm boots with a separate local PHY tuning change, and 1/31 without
it. The early clear had no failures in 60 warm and 10 cold boots.
I haven't established why the order matters, and the comparison
within the interleaved run wasn't conclusive.

My driver patch has Manivannan's Reviewed-by, and the binding has
Krzysztof's Acked-by.

Would it make sense to base your changes on my v2 and keep both the
early SIDDQ clear and your PHY0 handling? I can test the combined
code on my A7Z.

[1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
