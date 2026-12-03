Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318252;
	b=w7UZI26aKCvh+QXyv/+p6HZK+UXm1rM4VETdgX0v1TtXj0n6iCH8tV2GEcWwvTJtWtDy
	 +Hu3z7jOlqpIyKkC69JC/Q42IrbdYu4GThCsBmwkM3Zdz4KE/tmEP9AnWlki+cfUIlnP8
	 ejrnTDB5ezDdBgVdMXk5k6OUjcflhINvtSVPxDYZhAlAyBxKE1Cm4V1S24NQ1VvkF1COE
	 S4HtMo+N0pjTe6c8mriTu1XqiNfNE3lYzkmEO3YI5MqrwdIunPlBWcCSTk1YPi7hL3C9X
	 Jh1XpC6eaFj3Rbx1lf7YyyWmRQI6gZ6DFcRkO7PtVH1uwqYzMQ1MUlkeg133RcgjCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318252;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=j0w5vbiQYecIXHr6FAgVusw6LfmXWZk0/1fFb6xZ2Bc=;
	b=DVRrYQh/lCWYsAr60veS2uXAIEYevnvlIUwnSSeJEDk8+YoYnePzzp58znfzazjyToUb
	 NLxbLnbBnGUZgH2/AOwrAWxhz6JXSedj4NPPzvEw4blCflnndfseWVfHh8Ul+IimcNbmR
	 IbtIxTGJl+ATrqMgMfqaXGlDlDZAYm8BkEjtaQxqgQ7mO40e1hKUg2wm3qKzr8XOJKMaj
	 ouxWDCINa0BBkRO4timVHg37ak8gfsHHwaJ58CG3oHjcb+VhHaLFpR3U3a3WHPu0SIHzv
	 tGvxZjlWd8/G7v2XKkSyfblOrCOlwfyJWl1J10bXh39PMPLPX0sASPj6bNu4wwb184w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=Y8I2b8WG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hyRFz4JH;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76D2606A689
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 17:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76D2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=Y8I2b8WG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hyRFz4JH
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailflow.phl.internal (Postfix) with ESMTP id 1590D13800D8
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:17:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 12:17:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796318251;
	 x=1796321851; bh=j0w5vbiQYecIXHr6FAgVusw6LfmXWZk0/1fFb6xZ2Bc=; b=
	Y8I2b8WGgfmimiYoMvLqB9e7dUHWuNL2FWL7mLmKgpHpn9MrODrIel2jbNL1YmnV
	cmhSZT1uYS2G9nsaWyE5F74OnLZgFIvgCuKGVxfBO4RYvnxcLB0eli+t1RviVh8p
	n8B1O88kgQRIDfysYt3o5sLgDVjuEoDO8suPwI16VQB/Cjldoi33scC5P8o4YTrI
	G7aZkcz+XIZ0EblZI6QFqGksSy/67yglm4xWP7Qo4O3V8y4a8V7lfbU+uq819YGw
	V0oRf1mek1e7wC7MlWktlVUHaUUeabnQPLOtacSxqH7J2U97vsSmF40AEHD4hKcw
	BtOc2ZE7BkN2hH4J+SGusw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796318251; x=
	1796321851; bh=j0w5vbiQYecIXHr6FAgVusw6LfmXWZk0/1fFb6xZ2Bc=; b=h
	yRFz4JHxqQNUe6k6b95Xr9/nXpR03uU6ziCSxN91pyvsaIrF9lv6UmNUMaqwHH4k
	vTSB07wenZbhQdf8MEOo8RnrsLieIyEl7TovfFestctPLOekk1gmfAlYinal/fX+
	UIocginIZVZjVuHtO/S0QxVqwU3bvntPuM7AC1bjXB2BMz6oTZzq1kjK0Ss5AbZL
	QqGowvmbkIbRrzgjpF7f2r91PDAZWnpLQ145NaqHBm7ls9yOKxAPX8mEId6pHUlG
	dVTntIHcBFZymWOj/wolRnC5186SYmpWHJiJcQ8UBpd1AVL9of6c0n4Rpat3Koqf
	LcFuIWhVOYW2yJKXu7DBg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796318251; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:jPUi8C4qLNm4qd5V42b5z7BUFK9P7lTGaxrkfn3bIr2iU0x
	c4cK/U42rMKai+HDPNLqfX6+qiOrbbmkGJ3F0SnZdRsTT+Yefk2XPtGX9ZV4+9lu
	fYWbhZUlk9EvsEKUkm3/eYfWdAG/1+uk6cmtbRggyWZSoZ2thTphkic5/vpxqTtE
	JRdGu3agtPmg9ClqvGG4y9J2H0AlytmRV9wjBjSIYeHjIJ1rHpXdn2BHTYklieWP
	6zsOy46i/hpGJhLJbw3ROqm+ZsnRAr2yiwewGPNzUoiJYUr8Z1cWfPDaOGcXSiB7
	zjYZPxLh5P9hSMA8m9/BufasxtjySwO7zTufdvg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SumscDbJWBxz9L3BLK3YE8RCSsbdQYRTXIKlGZ8gpoI=:j0w5vbiQYecIXHr6FAgVusw6LfmXWZk0/1fFb6xZ2Bc=;
X-ME-Sender: <xms:KqQRayh8BXhMhAFLGJgktu9VtdpYL63UX8QssPU86xoqqF_NgQ9ksg>
    <xme:KqQRa0j3YrLEHv4BpFa9li7L8_Nh0A4aZrnUNztoyk8T-sE2Rt2inqfZhELdLMKjv
    s-8__LQDiHlAqCh2QC0hBuxfICMbjUHGpyXWmQQRcq1KH8EJ8xjs5dw>
X-ME-Received: <xmr:KqQRa6K2w3mJxeyZCF_0USDLzYl5eWd-1_PbD4bdzRsleFDzdjOV5uni5GE>
X-ME-Proxy-Cause: dmFkZTEm4nlhFnpRNcwjDCWgk5CCQtAaJ+EkiprTGoFn2Scg7mcist4w5kxaEVXNzRkrc1
    Y39b3wzHHmHT06g68YRQcveP5LKlNzeL/Di2/AdKWBWstO5cPgzXf/n3COmggq7vz91RGG
    N6vZfIAUM1krl0NiWkqt39Z/Lbs/ron9B4OOn01UhB+o5IhUD0S1QUjx4IqboSeqlx8Ys6
    iOg4IT7VURSuPGZJci8DH/WQO4vKO9h0w2fo5Bmhjy2YZjnZbB/vBctnq10WwUWo9Vrop8
    r8WcBC462EL/Wa4gauWZ0KUfOcZokQYnsdweY4Ipnk1MGUBLYYVfwepHnwSsb7JD0T4QlS
    kzMk6S5zDoABAJJZgJCdBWYxBH8SBy2lRVJYkNWXWwNtMzR+wO8OPyUvwLScMN22Z92O67
    nEpDwlNO80gnBLY33tHY7yeSn5LCa5QtHmrb5VVRwpIqgLX6JqM50M/R5zfr3Sye/wyTJK
    fnh7NX66mZD/Jf8AAdvpgWR2Cgx1653ZYcDmdXPvxEwcrB5WjqLC7C/ObE7oZ71/ettrHa
    L43iKZk/FcnCy4NZQ5/AzCBDaGadPTND3ok+q9GL+8wstXQOcFkC1o/OtYHhTGuaiuvpZR
    QCLmdO5DQBTsHgCmoxBL8U0DyLNiuHy9+/nUSniyGCZeEEv/N+F61U363RoA
X-ME-Proxy: <xmx:KqQRa7GovovXhuuFty62OoGXBzEYZVVGEZ8E70W2j-lJrDywRTKD6Q>
    <xmx:KqQRa2QhIiOSm2t7mHiH6_4INPT5yN247yH9qEhVwOWvTR2C2wt-7Q>
    <xmx:KqQRa_dQKRcHrRdEYhEfeMKc1fRk3bFt6nxpHRqKtcbL-kY6TpZetA>
    <xmx:KqQRa9q9zBkv7yeggMyvuTI346vJdLft1wO8-0jobmWiHvUrWuSA2w>
    <xmx:KqQRa86ij7x7GGMTLl8dSqJ4x6Y9sckb-W_T9MKajKs6aPbAp_79sygy>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 12:17:27 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org
Cc: robh@kernel.org,
	conor+dt@kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: Re: [RFC PATCH v3 3/4] arm: dts: novatek: Add NT98560, NT98562 and NT98566 SoCs
Date: Thu,  3 Dec 2026 17:17:25 +0000
Message-ID: <20261203171725.208b4e1e8e1a.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <sashiko-outbox-248163@kernel.org>
References: <cover.1796311961.git.evan.zean@fastmail.com> =?utf-8?q?=3C8b9fd?= =?utf-8?q?f355b46f68acc49312fdd84132ed5103cc9=2E1796311961=2Egit=2Eevan=2Ez?= =?utf-8?q?ean=40fastmail=2Ecom=3E?= <sashiko-outbox-248163@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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

Thanks for pointing this out. I've corrected the commit message locally
to describe the Cortex-A9 global timer and its 120 MHz input clock, and
to mention the PMU and the PL310 L2 cache controller. I'll include the
updated wording in the next revision of the series.

I included "novatek,nt98560" and "novatek,nt98562" as standalone root
compatibles in v2. After the v2 review, I dropped those entries from
the binding in v3 because no in-tree board DTS uses either as its SoC
compatible. The NT98566 EVB includes nt98562.dtsi indirectly, but its
SoC compatible is "novatek,nt98566".

Each compatible can be documented alongside the first board DTS that
uses it.

Thanks,
Evan
