Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789829;
	b=eqego3DABqUzDUxkTdYcWk9SlnTILLSbBR2q2DJroE//xK/eURpIDAyx4+1+S84jUkE3
	 nGkRMqp3HL/ajHwT5mS+QwLShouw44nBlTZ7HVfbgR4D3olCnyQBZUkDDmagYMw1zl7lj
	 V3ZtWA2o6IT5ov0gM6GXm1+SBS0RtT2ovNZszwItUE0jA6NQnbIScPS8Qk9otIxrFW/K8
	 ewVEdybyUgHRw+CqD9CJuiqYH7YLKLPd7J4XVy2nQ1AAY2dx6BkWkmU9Kb4yumq6jn0pd
	 8p7a1gmXQkc57mN25Tg45euH+50lxgHdD8luiVMtcwMwZQd9fv+Cfs4uFZyWykVfMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
	b=IlXHwnHo6z3V+cf3ESlG7ct1xWPCcCxDn0hJoD6mV7REh2potVBGaq6qkaPmB5ksBvOz
	 iFWJ94P9H6YEIuyrDltYyBgV0/5wl7RCz5UK7xMsNXBDdknGBk5vazpMulMy1kZe2tz0w
	 IR1Z77p/8tbFbyE7en+UyXtRNU5i3FrxydVlRyuBr3EYbgpMwiY3FvlCu5xGPIx6t8/cC
	 dBRaHnZQXCXOSR8cvX1lGaSRo+jzvYH61aNCshj+rm34U5hYfDjsX5NrEGV0cWR78bl1b
	 yOFlxk3Z/NbHp+O/mHofbjqMOpPIGThqKXTKvtNcc2eeqQKXI1jSRq9kjsKI1OdIb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pW3zf4pp;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BCB606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 04:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BCB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pW3zf4pp
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd972129so10765866d6.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 20:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796789828; x=1797394628; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=pW3zf4pp9iwiVtJ6sl8pAxbdtCWQaexuXuBuCp/SK4apaLtIzQpHfLahaB68KHZz1q
         Q+jYum3whK0/WKJ7XDnhA0AC7iHKtWBpeiYeXjDdJVelLgs7Y3jM1UyX9W6KYzcrbSqn
         d7LzsQF5LJOJA7SPALefpApdAMhqyqnZrNSaAhBLGABZA4Slvc+Va58UBiDEWXjRyL2a
         8jno1kQchH9SYIuQQ/1uPHLUSDDrXIZTj2FPgZPt2gLd7w891KiwdMerTPs1+lOINr6U
         2RhOJwvRqy4xjRovJ1oh0XXBhbT+UgdlvAx7Ock5f46jl85CYkoN5B0Jr9gqYhEyhDRS
         HlIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789828; x=1797394628;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=s/QjrztlNrAtH5QVyRgpejk/KvrOetBvx5zQn5QjX43wZK4i79ZXN3pyRD/lCMfqGA
         o09efvqDCXw77XktGP7mVw0kgaBBXFzIeGiqM06qIoGWuYugeE+yAthfzZiFR47IHf1y
         5mVS8gf9slNgVUNnKOTEG8UHiwumYznUZxS5z3x+GrJXeV9jQKVqISx9MppljeyjtNvP
         u7tF7TiKkjEnEGvauefTc2aFObad9xa6VlfdLZ7RcfFUu8lqQTqEuGy0dn27rqf0bTDl
         dDMyGGG7rLdjWSJqVpYtFj5KhrTnx4E+k4HQj9i7UWudl1fM/XrvjqGpfpE7RvMKYD8b
         jTrA==
X-Forwarded-Encrypted: i=1; AL+hErHxwCFVTSQOdAjsHpxbVUQFY0lxvyKrmsy/hhZQdnCLge7DdV42EMQ/1EYhVOaVcfRjjzc5PW9LHr3x@vger.kernel.org
X-Gm-Message-State: APuU4Z/pGmAYmpybBxtB06RitIs3lzoelOem/yyHCU8RuAcc5X5ZTLAp
	0AALwseu3PCNWDjDIvpxlp4+Nt04b3TNHDfTZNTby452F7a+odbO/Bpgci3HQCnxdLiDjXoPsLH
	kQ911lYwGKA==
X-Received: from qtbq23-n1.prod.google.com ([2002:a05:622b:117:10b0:53b:fb6b:5bc0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1211:b0:55d:3198:255e
 with SMTP id d75a77b69052e-55e7d9119f6mr18348421cf.8.1796789828160; Tue, 08
 Dec 2026 20:17:08 -0800 (PST)
Date: Tue, 08 Dec 2026 23:17:07 -0500
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130013002.3513695-1-alastair@d-silva.org>
Message-ID: <willemb.e6f72de7df25@google.com>
Subject: Re: [PATCH v2 0/7] net: stmmac: dwmac-sun55i: Enable Orange Pi 4 Pro
 GMAC0 Ethernet
From: Willem de Bruijn <willemb@google.com>
To: "Alastair D'Silva" <alastair@d-silva.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Richard Cochran <richardcochran@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
	"Alastair D'Silva" <alastair@d-silva.org>
Content-Type: text/plain; charset="utf-8"

Alastair D'Silva wrote:
> This series enables Gigabit Ethernet (GMAC0) on the Allwinner A733
> Xunlong Orange Pi 4 Pro board on top of linux-next/master and BayLibre's
> A733 GMAC210 series.
> 
> The goal is working 1000BASE-T RGMII Ethernet with mainline drivers and
> bindings. Tested on the Orange Pi 4 Pro with a YT8531 PHY (DHCP, ping,
> and iperf3 at 1Gbps/Full).

Please rebase and resubmit with target net-next.

Without that patchwork could not run its tests. 
