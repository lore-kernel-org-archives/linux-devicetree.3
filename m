Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265606;
	b=1SF/21kCxcyeoC+1e4tbUEk+mGVWFnujWI5TCFC2sXLxti8h74v9y/9jrypF1giO+gEX
	 xgmO+lv4j2c0V2Nd5tujVFinz8s4e36D/V/U6cOtntdGz0Mh8x1hjcPbU1LdidKz9Q6CO
	 qm1WYQMjqUf6kDyb0tJaMgOQSwHlkbCItaf2xKpbIrd+GHtE8LqGpxBWqYskncpsaYW3s
	 EUAC0DmoZ7cU+E1nxkhjZpB9duQ7jz1tMSAakVbUDvqCuXgZX/Y/ItImBwtPpI/PpgPd5
	 wQTr8iKwvja1s/lb2gpqdo3xv16Qy7adXTFlyMQfciMMcqtryhrkOdyS2X0ZBsJh6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265606;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=skNbhpRDFXtgylkX4UG6qpzQllWiFCDo+1F0krY1HLE=;
	b=Sa/r7uzFgpDILMrT65BRAkoG6vVg/zYo0DoLJBdKhyKd6LwC+jcSbfdzcCUm8bEoLfCB
	 OCkxbE5iYTtc4pp3XsuHF+R9Aj/OgaP42MQnAJhbNHxnxLkHEq76cX/WS/nb6d+jI4e0z
	 HSZUMx47COrBiwdD0jNsHxtnUrGifygSyaO9mcR9106TJAXu9W9jpxWQFnlNNfjzIYSWi
	 CzIx0aIa/bnY5QXoWeweLPZxEE1S92OkSSgRkvGqjZP9eWa0uh/OQdIjtTWemwepKQy5e
	 bMTArWIhao6mDqmu7nGwM9eCGR01ufr8W+eu/uQx7pfVL2wX5ZXw9NAT2ZnAEi4hLOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF626606A324
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 06:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF626606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8f0a24ec2so38203967b3.2
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 22:13:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265605; x=1798870405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skNbhpRDFXtgylkX4UG6qpzQllWiFCDo+1F0krY1HLE=;
        b=1ajwKJ3kBC6ivUqJHSquNTL9dnwU53pI7xAY1m7g2KLTjqIg5R5p4BSIkyCq4gPdYA
         92iodi8whLUDBkfwNh8N2efxFbyg7u8zs3Gwvpw09Cn+EM3+P8zuOBtcdodWL28NhmkH
         h4cyv1O78jCx1w8qRrN4ddCI2SkHJLzAA3dDvGVlXg9dRyvcqSpjm8qrJN/nc+l6bZR4
         4q5XRGgT1mJ2ouSYV0B0jX4kYGGGmYPhbRWw7XiHmakIO+P34R1oul59xwD1XYyoyBPb
         /aYT6UKHDhT8Bhm82x98vWyI4a0HAQj2YGitM/uh7BslRYEIV3DUmF7tEV/CKI00IomG
         PBLQ==
X-Forwarded-Encrypted: i=1; AL+hErG2IpeuD+ZOElIejQ7x4FQTwGcEUZWCcGvMSPsLrjpxa6NpohcKdQ+bTzlygB4Q7jciCDrf8IJt6GKd@vger.kernel.org
X-Gm-Message-State: AB4q+uFTy/xVXQKINkYqkxB7WjGsTZ84x8XwYY5CbyF0aQjpH+WO7ZLT
	xJl1MJiNkLre8egt5dgbZPz/hjprJrwaeWFZ2HjXoQWgOj8to5VpNo4V
X-Gm-Gg: AZFdTZeYP4fLl1cTrhUIu3C/8qwOF/KoQX5DWkrXw4e1ggEHlR+Idz5A/3YwdQuSp7k
	ZMzByPAM1zAHWpkYxQxGMmVZzF2I4lKghfrd1UZGZ6rimAI4o4fVh62b8jAYbT3/7NuPpPQma2p
	TI6nEafeBl24h1QNVUlFGg4HRRvRYKvC/3IEfa1INqYFXFXPkaIvnl1osvMgHapnRN2ztaWhGTv
	u0Bslj9g9ZKm1pyyl1kf08AxmbUDzjGbMdebadQirmRGUnR1jlk3+lwJwwO+ipcaammOzKYc0x4
	1EQSVsvHaVSHD6cJrHT92ARd+mi5OSn1J6SHqcW4yO7s/9TmwQ1DDS/ArZsIMKG3QvBJmDN418r
	9kMRaRH6MYU22cL9EmBuVp9Ln12ZwgOnMzK1DbCX7Feqff2yZ6fE95ZKneyOGnXCzMTQrsp+LeU
	Rx0YOiHQBZxyaD7VFjhWkIMHz3Ea5zv6KWuI/Y7KJ+c7AUHJnjPT5WVLwGgFbdgIJvrZl2uDIRm
	oNgpj1cNPdlncnow9crUN82LEx7GhRqAToKLaYZT35sZHbchNtQ0/LkzOjvWAjbNVpXetpD5TTB
	OSCmNW9R/wylivj/RyL6q/4+jxyUxBQxHbqXgrYF6+jnxScEevxu11uQk0/5/fiQyWBoKWuwZYz
	JGFTulD+nuP5AsWkzUwJY+JpGWsWKoUifK9IQEA3q7Pge0O09MZSoLQ==
X-Received: by 2002:a05:690c:f8b:b0:8b3:bb2f:4106 with SMTP id 00721157ae682-8b91927fd2emr35955387b3.31.1798265604964;
        Fri, 25 Dec 2026 22:13:24 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b91da9b7b6sm54539377b3.21.2026.12.25.22.13.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:24 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC Ethernet controller
Date: Sat, 26 Dec 2026 01:13:22 -0500
Message-ID: <20261226061322.76856-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217-umac-v4-4-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com> <20261217-umac-v4-4-5b09ed224277@9elements.com>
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

Hi Michal,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. Your example uses a mac-address cell, so for
v5 hpe,gxp-umac.yaml needs to list the two properties itself, as the
other Ethernet bindings now do.

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b
