Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037868;
	b=vo9A+Z+GLGBF+FnnXO0DpZAbCt2x6Fm/u3fOVKkVFtFW/4+P+KmcXJtzuCO5oBdb3OtN
	 VQPjjyleuaQykU6ZuZAau8CbSTjeV1QRKn7WxK5OnoZjgD+BMtD1B5fdyiI1BiJiaTAD+
	 p5vJuVB/PlJ3jgBdmg1xg+MgX0ML4gZIAdbXRnDpU/r5qtE2RxgjTM7ZVvB1iNAPuwucJ
	 l1n2i6YFfrolxBFqzbmUw3mC7bYoS30Rcqni9AEeBsJXrgQfPnrKYA9xVqiM3lX0ctVif
	 gqPJxhHGUZCvmYpWWL/w5VJ59f2xo/OFm+WVWxXFQOYXCMXyUwn21conFb+moMr0hUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
	b=lgbMYe7ZXRhmJJQfNrGv3fuYgCGYkE1MfeESfPZxSv5UfXu+seeiAxcXAMKBHE8S+1dC
	 rJMH6yhv09cwAEHDj0LrJ/WJnB11umh8DrUCbWhF3kebWWvHDhq5Ld7KRHpVMjX3+/1hd
	 zgQY2kQ3Q4gXDMafLn+d0ztbAVc2QyY3TdfJ0YgCdELDkRmoaOUyHx/uPKau6tFV7C03+
	 44Ah8GgyckTyhY8odYTx22/ZYplsyRT3UhUCHD18p0cW/dY1XkDTqRR6Gf4b252oSLbKR
	 pjRtXR6PPjSLMm/UXBkqmEMANs6NQINXr8Z2W0xOmj6Vhkz4n9uA3k+wlzBvuqAHNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5ODd73Z;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3CC606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF3CC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5ODd73Z
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5ec20398b05so8547805e0c.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037867; x=1796642667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=k5ODd73ZsVeVa3TCoweimz9ft+vrxxaHRaIzYY7Qg/MlIEdPTMJdMeF5u5eXBl6D5T
         ++no0zmv9v3IfkDF1ZYhhs42d4It1if3AVR5P4JM3ij0YjCTzSz+ayZHxRqgY5L9Uj+j
         SvaCGUoDO63rPjwHcrxnAq93jX8JiBox3QN2lecBQPdwKaee5d4+ha/1CxpDhPcNgHPy
         8lQ1Lb/Pf723lgkO7sNY+bTH+WWYyP6a6X75DzAezYBBXZucqLwCmCrwaC3yx55GrmDd
         gIpE3QkcOpkgnoocQzNea7gvatZG49F3t/swqTjiPD8lY2AkI1LW2ZNbyfqiUBPYuGOZ
         YCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037867; x=1796642667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=xpv5Noeig6TBxhmWe5JrwDkVeCBKaYAuf56G3/HrZC9u+mYEweh4MdKUqP8wKYxrCL
         refYZSsQtgtR93ZQT/ZKKY2N1Tysb7ZWep+CTTNoGi53GYe5cCdwjA2dqRfJxft0EX5o
         EGgMzS0uM+ePqq4ZhGJRpwD6TBV8O+okAKmr6XZaG475CPoMrmF/lPGd9XgX1E82Kf8i
         pusks/9/Dnt237iJLBeKgxs4KUaHXZP4eHy3hM48JngKBmZolzDLDYoJCPWmfgsJeNSs
         Xt3CbYlAJzlmdbJ5GG46MMiMEovAqgr7sh6LT3EUNsS+mpsJyJjUAmsnJ8huKnIrek2X
         BP+A==
X-Forwarded-Encrypted: i=1; AL+hErEcE8vXfQ3994Hdtwf7ynpp1rt7KCjo0s53EIpbrCV4vRWBOle8SWjM0TJxEjvAay5iWWgojLMDFaDP@vger.kernel.org
X-Gm-Message-State: APuU4Z8nYzmg9bEtq7KfcoMwxFe0Tj/eH5TcJsXqt41NepVzn1F3xu5h
	fWYWjCrsh3YZCkGx6HJgu2yCX0a2uWCW/4llaAKNxSXR8Mxqe0WsaSCw
X-Gm-Gg: AZFdTZdiST0oZ/bjYf+18BKTLPTYF680kJGfPdKWxy+cdZcQn685nRuwq9CU4teDqWY
	s4CZcjDTMctkekirpclF61dKtBuYgxT6rgPJLpSvZOSQ3HNkcx9Kq6+vThgtThWL+J4knMIdEsJ
	IZHCKxu4fKYX3MRAzJZNpdRgo6wknB8bootBGmYscKnMT3AXeJojrMfY+EtQgacA1Z0ZZbIgJZd
	KE0Vu41yZx9HgCN1Gu0G91mnEUP6TTPyyTrowmHfFHmibq3fuMYSxgX2KlI9RkBeBk676wt70HM
	3Y1t86ne5pkrKKfYTse5VdJgILQMbcECKk/K3mPs3v6ODmedU++PwX8wVF3DuktK3+3YoVLFftj
	md8xCVWpzgBNGf1H/vYY+stnQtSHgJuIKXncvWrOE7wneDI/4ZHqQgz5NrXnLWCcSbNWJRLhd00
	7qjH7p27D0GS+ALfE5E0fK/eXR5hw8T1t5KwETtItXv9lW0Fclid5cZNuzl00RW6ToSig1KsDNt
	xqsECIGWhBl6R+2CQpkHzY/2y74ZvBrBtREGcDcsx1qyB/XXs7R9xM+PZxIFWLf+Rp2GhDe+Lv+
	Ych29u6CoUutxqJ0IIjMw04+Fu9FG3Y3WNkZEsfPrVhV4pKII3qmUIKjvv7bgH7dIG9IGKisQNY
	suaIDeXoUDKgG6w2e5BPRwWDmyoMuDlZCo3zjqaqK5wwonxEBXlN33qMpEoqiqPMUJI+DAQ==
X-Received: by 2002:a05:6122:4d08:b0:5ea:a1ad:6376 with SMTP id 71dfb90a1353d-5ee8adf13e9mr21512136e0c.1.1796037866718;
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b6641d6sm32480880e0c.17.2026.11.30.03.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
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
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon, 30 Nov 2026 08:24:08 -0300
Message-ID: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-2-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org>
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

On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> to the two PHY reference clocks.

My A733 PHY binding v2 [1] already adds this compatible with the D1
fallback, and Krzysztof acked it. Your patch adds the same compatible
without the fallback and requires a third clock.

On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
left enabled by firmware, so this doesn't establish that the clock
is unnecessary.

Is there a manual reference or a test showing that the PHY needs
this clock explicitly? Could we keep the D1 fallback when combining
the binding changes, if it's still appropriate?

[1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
