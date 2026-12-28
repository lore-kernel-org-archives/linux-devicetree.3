Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479242;
	b=fh7FbpEhR9MNlMkc+epUXVt0Jjy8VNT+GqbULctzUa9OxOtXTmBGVcDOSYM6qUG8HeEp
	 WwEypkCxELCibEH7axwNdbubPsCDKbFwy6hhKoCMW6zDEDnzdLbJHsZwJijm04krGXo2Q
	 0tNFa8dyCL279OpSkL2hYX13ZIFZhw2H0kpgUFku90NaBr0LhGyl9aRp3aBGCRKWLScgp
	 Un5Gso4szt6sLtasHsGioLFr1nlySPMDY8LEP6rLrjZRQnEgJXJmk4DpahmY+DekNEeS6
	 2GoMAy1XaMIbGhgBVQ8PuC831k0rv4Z0ByyU92nYWHvcoJ31GW1TM6d1BF8VVwmR4HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
	b=aAZGjCbFMwajfB92EVLWWAZRngeUaOHemTQOpkMHYLSnD0HeVdpaZMkCoiEysOQAS2W2
	 jpD/OCeqR5Ez8Mv7dw9A3LYGFRxPJzLIdy3F4/k8iQ76eKOZXe8XVMO4B49lTxyxf/VbG
	 bco92GfSmiPgzNyvZxH6XSPnEjGRX0GqcpOa7cZu+Uf+6u0uWFnyiv01KIHULgT6k8pKt
	 bdynebGTD+9TdUtqYKOby4/zikiuZZQ7eMPZXkhPxdaw8CVEvtVR8LRDMykzht63/mdJF
	 TaOBBcdwhNNIsdqkXjpGdgoWb/gpTVYDAIe5ib9Bdhn/gOvgRc2fqz7p4Go27XNXO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Il/r9SOt";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8408606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8408606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il/r9SOt
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so6315485e9.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479240; x=1799084040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=Il/r9SOtFEkPFGSlewQUdAK0yggQdgZu35L5HKU7gYZwBJvjsjjsbyAd/A4xG/mvIt
         jDWpgA6t4BHckZTutc+JlBFMnGAZHsxrj6+qbLItHC3Bj1wJvrp5pR3iQu1rTuBMU0et
         bOKBpVbir5QPMKjvDOOvVZSUXlt3Js9nmvGEQ09l3ZUuN0IUZO8wOcVOBmWQMh4XUdQr
         hLTPOJf5Awa/NIyBkR4xcmV0NfasARuPjmYMOrTw9xOzeyZkvCeA1JlW2poeAyUc6FM/
         xridKW9R96zt/Ea0kPnBsie8erbeavHM3DL3JfUy1W6cdPaMSo5qYAyqVJ0J6BUMMq+t
         aVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479240; x=1799084040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=sbT9JGZ77ouIJaIzXoijRTvYpZDb2OwpwyZVe62jy+WZ8X6a40fYuVhM1c4bv20GPN
         8ljRCi33rlArlvOVC4SmWi/qYrwiog53RdteHrmQhpHvk12+AXOQdu/kIIEVGsjXo9AG
         kQpUaG0N9zb9IxkrUFwEgihZARypjXsi41nackF90CpUmB6tc69Xq9eeBVUy+ecaq4Di
         xMdpb3IUacvRjgKJnBa6ozqyD3oE+Z1aHlDb2AH1eau0uzbwn6iHa0eZJcvybVvK+bgC
         1rT0ZMe2gy7yCVry3A/m5f3r5oObuZu2QiL7IJUWHS+3p8H7S6sdqtvS4o7X50wbE2yq
         FHUw==
X-Forwarded-Encrypted: i=1; AL+hErEfwCwk+Pnr3I3IuXsTSgDYpol2IxtEuGgHXKgM2mpUK4Ds1s6Ksue/KQhFI2AneEKOZiBe3eGwFtj8@vger.kernel.org
X-Gm-Message-State: AB4q+uFzkRD262QjQwV+MDj25vORq1p9c7Ha7zQIfgLDY3MGKLsDTWQC
	6Op1Ry4HPJu7mdrFxfL4lA8TQm83VdilaL9Tqu4/FHob1JPT4v1lpYn/
X-Gm-Gg: AZFdTZdJXdxc3Sn3eeCLy1Szi0qp3qENAuz+2kRuszhyNC/u9B/7xhNjw3KTWwtnN7w
	Hcu4D0FbeKsy48judtCkRXT8Rx751ygLOZXiFGmFeFe8F3uagGF/BAdw97IWjsSLzh5bR9OQ7dq
	s5zDJq4GKje0EPmL/48I5w1lW9p6+XNcVAu0fzxiTKzLX+Ghd0ScJ9Vg4pDLqBaYCG5rtdQXk4n
	oJTY2VPW6nOHWqdTcIkAIY/fvnVT0ExI/gat99BKLRMkAcpWjmfLCT4v6ko87Q2DMirLhKbMNkL
	YO5hq7Se+B2Xa6nkjsagKl95jehkcmdA109oc7NWssGGr4WsipMIOSm1e6iU+k4naj9BNeHq/DL
	1XRfb+NFhAgH9BijfGOtKr9AUTV1LflcWzcONLduWDgBbKpzfVP2/TSG8ltBN2LUiyHbVAuSywP
	OQhH284QDXZMQP1OSff6uOA8AQ83o9+v5jjun7aIdb2t3OMl5yDF19cXF/J7at/hQ5cfkqiIZAx
	tGgXAdrCMeym1IHgWaIalariYwAoeeCykb8S55F2bh22Hak4S1WxzvbgxrUnZeU/+Id7vuyfmyk
	jpYioMRUcG5e62d8tcHpERF6pszkeA6PxkcPwaqdKyLRu+/d59RoA/33k+0N3cFPBAbs9q5FzCn
	e9RPM1+c5y6redgdOn6P46Bq5ER/wLM00fyMCmrrZKpQdB66NS3bl/gKzNCZwR4NrJlGzBwHWJk
	G5O9uc0WrA/hjvRcvBxjfmhzBU
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr328887835e9.4.1798479239928;
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm524457655e9.10.2026.12.28.09.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info,
	Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	junjie.cao@linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Date: Mon, 28 Dec 2026 18:33:55 +0100
Message-ID: <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153239.4107a2ef@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info> <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info> <179681574315.43862.5332645907446183833@kernel.org> <20261216153239.4107a2ef@kemnade.info>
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

On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> end mess up with the parallel submission of two drivers for the same chip?
>
> In general before doing anything else, do your review comments indicate that
> you are fine with having two separate drivers for AW99703/6? Looking at the
> diffstat for adding AW99703 support to the AW99706 deos not look like much
> similarity.

Some context for Lee, since the two series were never linked on this
thread: I posted a separate AW99703 driver in October [1], and Daniel
asked for it to be folded into aw99706 instead [2]. The result is v2 of
"backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
the same compatible and the same awinic,aw99703.yaml.

Andreas is right that the register maps indeed have little in common, which is
why most of the AW99703 part is per-chip data. What the two chips share
is the rest: probe, HWEN and supply handling, DT parsing, the brightness
write and the enable logic, and the fixes that go with them (the chip ID
read before HWEN, the initial state fix Andreas sent).

Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.

[1] https://lore.kernel.org/all/20261016162912.64581-1-lukapanio@gmail.com/
[2] https://lore.kernel.org/all/atX2Sf4GJNFYq2ZY@aspen.lan/
[3] https://lore.kernel.org/all/20261205005118.884885-1-lukapanio@gmail.com/

Thanks,
Luka
