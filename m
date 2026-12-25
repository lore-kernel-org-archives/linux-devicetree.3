Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210625;
	b=KRtuqua8Phufzjx4iz2dcg3y4+5XznjTSBRT9kkDYi1az1ZERHjsuW00gHXSYGgyHYSv
	 x7S3rNgG6VpcCA5pUtiDwEXDqj9UuunQpfb3aVzl8kCpQc0cBcaB9MHogZHzgr+rL3KCi
	 yfjE0jSFTBkC1lPMsEawcDhVILLGV8UK8NLmjThoCfCnhzcdWJmKXZu/MIW8p3efnZE+k
	 kyAns1FVtlcBXmj3nqaKiy9Ew3tIhltGIRWATkXqsBCV0rjxOk4n3CyZ62WCDuzMxJBZR
	 nXErE+5uLKML1Wa+28FP2MfBR1ggZT38prja/FijgDV+/RupeLvwyENDRSYWdsM2GDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
	b=ZT/SNJeyDCxCHBXzQJUQGOw1UR2yikJGhQAzpdvaxWtLuwGNMIr3oohSFsDdYlj/9muF
	 QFmknZY8pJ7EJ5yRDYa0WwE+HFB+AN2zGbK7iCnx1BIeuQeA2szzaVQfu5bDL4ak6VQvp
	 yC0O58wSbCxKkANW4nEmW9yvg1AikmO1AGpEQpmhCv9N6R1TsfH/ktZODr+YwfOombwUx
	 9VSOBkyYuEfqBKinjSoD7lsNfzT6LaKLecLYu0DH788HeDP/txMvUVAT68LRYo7rzaMiL
	 dJEKa2QRUcPJHl6hQBY9RnMXWZXSg42DrzHZqTbdIJt3hvsBAi9tAjZ5faFXMsljYEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9B+gQie;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBB6606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 14:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9B+gQie
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a757dabf8so1262787eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 06:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210624; x=1798815424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=r9B+gQie7+6qXDwCY84ifbzOIqlnem9IUbSuc3vXUZoZ9XUsdOkucc43WcYRzxCqNa
         Hx/Qf25gfBauIE6hNT5DkNWfScZsKjjML9Elvci7ivINg6nXrPTpin2hRphWCIXgBNHL
         UtDT2hX6cGWrXOgvYITzoLny7uAJ6K38phCA7BOsjU60B01rLvJ3xDdPiZ2BdQJ6cHnE
         GLO5ycyiEhPHNL5kNao+vrMl/Tpblkxaw9rmllfOE8OKcQXi2LBsL4ZwAERW3Gw5PpRY
         QBs7vQeZl+TXQVuDRFN7z2s0/T+K7L+xUx84EvRGYXI1ig9XsukweyLIlkdqwmMyUumY
         8B3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210624; x=1798815424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=sxfAoHzwm82NmhLEhxwJV8IFwdGGqQVgCaQTZ94jtSSm9RRFrm8t1vKlGHUjd/Mc97
         1XoGsUzaoWlYg4H9skiKHgoIXjooUZqBi0QvU++xbgexpb6tEfNFednxgnlvSGzrKwzO
         S4atVz0LxegU/DBevdbOMHADGWrLqIhntGS/KxMf/gBZm5DyKhgUcEjJL2ar0ma2gbcR
         zHaVTZcRHAUQwEFNCQJUet/xH1fb/2ylWezoXlxIOLDd+VAbExJrpWUuWSI11Of1FhLt
         XAkNCrvQ/R4ppkPMxOahZ08SZOnsC59/touprKPJbDogfXb/NpPfCi3cOC1aST3PHX+U
         exDQ==
X-Forwarded-Encrypted: i=1; AL+hErEhqMISNy7YpkUX3USFeTgiK0utW6vOm0h0mFvzE7xYmwPcRfvb63QBWj2R8oALSemVQr0yn0bNISHb@vger.kernel.org
X-Gm-Message-State: AB4q+uHtjZ37nCuEWWyKxDkOkgOMWxga6zoV/2jw49bT9x6Av1GETXVa
	3IWNMfr4b/EPNFyI5CReS3IWTje4kChfq/vQnvF3hKykjsVLLaxg31HB
X-Gm-Gg: AZFdTZd2FJ7UiiHElbpeMagVYs5rwMJoi0doSPt7xDvnGQrHsTmC78XpRDDbLZiI1OZ
	Tlm23cULXaIFkDqCv/4oBNasJXjD3+TwZO6Mg3YIqgoCkkR6oV463D3zHDR9rXcoqPhZ00m8zZi
	ySpsMcmokt0gD/fZcKkvj0rmclAcScn69jFzezY0MqlD135sjlioP0mLBSNO7HBT+lZ58WFgP1B
	5YObsRR3Om+T3lVVO1d8RdkmB25RJ3eAnFBiwwxSJeZzG8y1LwSPprS2q5evncq2m0PUykStpZP
	chqxaW8u05uGaszzMx1rSGh17iE+X67wQY5VQ1cJUqyjxg90Gt9w6AMiCG2qhHuurtjDprj69a8
	q2Gjl2glv/hzgZyTnantnbtUN9/iz3D7raiFvPL1hRaWFehSmioK+bLea50Az7OGHwPQuq50Gc6
	WSvki+Ut9HBYlyRQi0bin7I9eTRa5IH6TvRS9rlj1cV2msyi7XpJsfLsuQDEqcz9hQ5KosD9DB5
	X4uRq+L7sCess4Z7RpgPpjCcxM9OigPPdLlNVC0Y0IRtNMoGuk2CiF+aCAJEOpNIRTmk7GvEoBB
	bh9hl/kinkkbDNGxFM+ZxkM9wmeI/EDPUvAunIh5kGKUb27ytHws+z1nL7p/yZpSRKvcvlA2oJG
	i
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr16352472eec.18.1798210623678;
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58724035eec.4.2026.12.25.06.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: andrew@lunn.ch,
	bigfoot@classfun.cn,
	coiaprant@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	frank-w@public-files.de,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	pgwipeout@gmail.com,
	robh@kernel.org
Subject: Re: (subset) [PATCH v3 0/6] arm64: dts: rockchip: fix GMAC clocks and USB OTG power on RK3568 boards
Date: Fri, 25 Dec 2026 22:56:50 +0800
Message-ID: <20261225145649.3883587-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179538782477.3150822.9311810146574826911.b4-ty@b4>
References: <179538782477.3150822.9311810146574826911.b4-ty@b4>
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

Hi Heiko,

Thanks for applying the series.

I noticed that patch 5 ("arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode") was not included in the applied subset.

Could you share your thoughts on that patch? If there are any concerns or changes you'd like to see, I'd be happy to update it accordingly.

Thanks!

Best regards,
Coia Prant
