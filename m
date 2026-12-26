Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265603;
	b=v3W517QD4eLsfftte+N7tdM66+BWG4k/2JyQU2GAFfAf/nSaPRVd9/w90DKqaaxyqqxw
	 F+6hf8/CVDnJSwQlrD4HrI6eC2ORoYU7vSA8LjPCZ1L7tKe8CYfdLRjMfDYZv4ioBjdRG
	 tiMaek7SwO7Ii3i/gkC9x9srdIrJQLl5Ev9jxzm38Xn5iqkP1cN48b+6hChPBkrJaygoP
	 P/HHI+JnuGsJ5tTjX2G11GdbIaF+pck0F4J5QidJ9axuR11Muv4UgZL21JzKqHUiLImK1
	 a9Bor8gKpe+yzMqacBPl4Foe6wJd+4o6pS3tw9ZoCbNFt363ppuaI41fFCPSCSZDHlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265603;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
	b=MgNSSR4ejrnU0Y4qXuEnw/QoON/33a/9kT34GPXbVcBZX9TLchHjxmK8rmWIrWJizBc7
	 IwMSkwBMem3RTfV+92VwbpxjYrHlVZpl7QsSMAO2e0eVX9VIz97pR7tad0a1QTacBL9/h
	 4lkzvDQDOaKQwdqhRmzizPGH8h8pXgzh/vEyOJ5FvrL/Ma78C5JCtsmZ0GMabr6R/Reiq
	 VNz+T6AfsLIpgElTBzVBiVbXH5hLlEe0L6/b6pr+tjYFuH0ugbFmnAQjV6K1L4RbDy3nk
	 li58e11GtfG8lK2kqp/9rwXbONRHH3xqqB8AUL+vox9Fvax/s8PmTimZeEqaxoIC0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D5B606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 06:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D5B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b95772f672so2280657b3.3
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 22:13:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265602; x=1798870402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
        b=aCs0GOsbN7DTOo/aRA25PamVQxs+0Nqhs7GeAs5u5863px5HMOE4Nq+WAMfbRGe/xt
         xN5SePXusOxV2C97gwvMHxB3wmpXZ+AYteeewZkbI6gYZ2At8vkb5dq/stP/+n/IwziG
         3fAr7oyEV5Gt02/jdyU2xRaHsSY/ouUJNMiIizt0aRvQLeu38C2HRSShDc5t2MgpANF1
         gCt1z4RlJ2FVAARMPnUAjZru8sg928soyeO8gsAWBVAcqkxN75Zgai3yAF0h9isDVg/P
         oH0A56xm2TAutd571YnXNCA7FFLZ+D4ER4UEp0d+HBAqRtAE8bSyriu1Dcb6VSdSoPb6
         aISQ==
X-Forwarded-Encrypted: i=1; AL+hErHqtoF9bMc2oWRph7QRhywCwXiZpfsta8rXB1TYu5cAXLgitf+C0/B5i0qW96OnYOI0F+DQZjeFLsQn@vger.kernel.org
X-Gm-Message-State: AB4q+uGCZurmPvTIJfmriiJHZ0H95CAmEQIYXr1gS4yN2geKluM8IvEU
	ggfQXgc+UI06lZiFrfXuuX4WoIP0VHKid3vQVpq+j5J6UXA0zT2aG5zf
X-Gm-Gg: AZFdTZeP0IeZ6FUqwnC2Waitz40frw3txHZY6bNp6ueU8HZ3gYeYEwG3ZG8KJgNrDER
	ZnUbwavOXt60c2fYNBvPYNZ6OOh0IcwSoNkwwzIHXY9bJG2lsD7WbtYXhefEkQfJsSS2jgzaDk9
	YXRhhq/Wgm5xsz1DL+WeT9jXSf2IbWvupLA4DZHiKiTFlIX7+/WI/GXKYHCwbNE/mrTOkLsmt5a
	buFtFRbLj9rOromTN9rMQnYEV5ESG9s5mDrnYYu9w9ZL2Lf+WqZ39kJhoj8cCMj3VsSD/uwQLBp
	WzSzE0mykvK3zULMHKW7FV5MeEoQojvmKSMGjx3zJUWQiOAwQdjhpznporyYgwkGxBm6fOm+hWV
	KCDq5qpyI08RM4TWXuOFSPjda7Nxw/2jNTKsSRgryqhBI75XNnAkquVFcPpZ5hSeb+gPOrpCLL5
	otAJYCYvgTx5az8k4+Sj5NDAlQv9TEsuIABOVcx96gNj+/SNHKIARtfNcL0JWubUbb5KaMPvhpl
	sBulp3aPUK23+iFixMNhsLraSorhxr0uF/mivAqs6dYpUGGWldZcIgjkcF3lM5SrPrUmIo84LG4
	R4wB/RjxZWxDDHM6ndwuA8kQCjMUHWPajTp3aFf4v72gPaJVUNUgcroCg+AiGsAE7bpvK8eALOa
	Gpu1iQXDt2JncS5/M8G8IvnTSrOkqnbI4Bmb1eNNH5lWJ8GvXG2xo
X-Received: by 2002:a05:690c:e213:20b0:8b3:90df:3952 with SMTP id 00721157ae682-8b91925e1acmr26661017b3.30.1798265602238;
        Fri, 25 Dec 2026 22:13:22 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm82221827b3.27.2026.12.25.22.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:21 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	=?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/5] dt-bindings: net: ethernet-controller: Allow a unique ID NVMEM cell
Date: Sat, 26 Dec 2026 01:13:19 -0500
Message-ID: <20261226061319.76832-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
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

Hi Alexey,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. It conflicts with this patch. In your respin,
"unique-id" would probably go into rockchip-dwmac.yaml instead, which
now allows only "mac-address".

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b
