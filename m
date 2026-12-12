Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089563;
	b=g20+1+nBMcYJkxFIJexWPc5YilR/+AiTAun0OD46cBJeu85BCwo8T0GIeCwfKUy9MFBz
	 8xZP1S5pOA+DNNpcPZzgYLYgrQ8GgyvwV2ubOyP0Y81WktLUaGLAZ9u1b8pSY/RSW7+fc
	 zq1URv2FigL648sY6XeQ+FcVS44VR3VXGSHcx2KOS+tk/K509Xly7JB5PFfSBp7AvFHM5
	 9CgDYUUHRvGfIklPJCJkkedK3SYS8bfWNd4/DZfzjAnpfIIja8p7oWaSmu70+GhFDOGxA
	 o6Img+JKfcJurazKqwvWrwlLSWbXtcsdGVS3p2wfL4yIsZE/VJGS397gpaWuwLjq9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
	b=TifE7+B3IjINoVS6CgfGItYAiMQjsOcr/osOYf3GPKX/crFi4K4wQxcPnqz1eVE21wLl
	 wFRccHbEyo01zAwC86QWEHjxnZF+pjhw1i4M8NcNWSQafXiR99qIIxtCKwcb6TTzewhvs
	 cJmCe4Huk+ZP8mLAr0h0Bmy7V8E92OdhKiJpZEuykXXiP//DS+i4c6D5pgWARYwBTTjwg
	 d+/cDNR5DNjm8dAoX81hxgjBg0D4r3hAwxO230qLfV5uCeOJ3TCVHm53DSaHLNqgXdEt/
	 /yXaC3liW++snLDvuCb2yx9Pn7TxtGOLOSxlEEt9UPnRZyN1plHSHT62QXRi/89Gn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2795C606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2795C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1302462e87.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089561; x=1797694361; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=heUK1nUy07qSKaeBc1FgyISmx0iQxWXku5lcfc8vqfVz+mhTNiDtQvoP4J29SuJgVi
         UfeZg6MY4TzGb4znr1zbBTn69WqYSGcCoppySpj4TW7cxOajS4u2eTTmHugmTJpR+Kop
         6h0QuBblZe3BxMqhdicw1kecXacLhQd13pc0oG0+1RubWDgqaDpRnog9HK8ArDiD/dMP
         w9Vkrt4Wik42bccD8PaC8SogUPof/17u/jcNJ4BlwOl3qfrYuticneZugupo0nJ7K0Aq
         LQcUOpL2kNfSlIBaFXEKWrNNXyVdu7/p1bB5E3Ew8yf4+NFSK5wJ6IJOLwxjlrOxzaVC
         KxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089561; x=1797694361;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=zD3Z+nTBxf/CXTefFXht4em5TI1GLCpK1Va+adnrHph2DGWDuPVjzHGduLaFDriM58
         qrYZA7Tyzu//gz0Gvyrzf5e2/cBJfj4lA7O/a+X6uSgTRhB00up+Bw+fYrAa3fBdEy/A
         WE8CzLWKAFQKZYFEfkcsx8RQIaDOa43C2REh54XcvSXs2GW22A2yFWT4drOKa2aRDzZr
         VMSi3J3ZWBXqLAbBjp5kC3ZpiXXHeJHN6IKKPcfrs9gYFPXAJZQfdZFnH0ZV3ivBXwJl
         Pu+GCuNtl0ALjbU7FO4fTjMCM5KIU4/iFdxooXRVU0P8f9wRhTwFc6ymRhr+Dl57aRU1
         huxw==
X-Forwarded-Encrypted: i=1; AL+hErEgFSb1iwjzLOmFOK4RiNUkCET3HqJZABchEzcem/rRXkc8J0O8IUdRYOEsWuSNsXebmg9LhnhOwNEp@vger.kernel.org
X-Gm-Message-State: AB4q+uFtvZcnrqUZ0EVXBRBM6/oQNN6Q/9v0olLU94ayi0v0p/zjun+m
	Mz7lgP6yGu6VjKjH7YZnCH9xlzUMbBt8Vligi7PmxfBSzO/x6bdl0tLpMmEmCMAtEII=
X-Gm-Gg: AZFdTZcCU+cmAM94Vt7RrFfWigUK9HxkbvPIVPQggmRRBRrweBtLe2w1WXgfoJRSkm1
	U+nq/SYjbJuRuCC0L2Vhw1CNl7D4i2DgMxwWCKWqjj9BdDbaNsMys8jcZGmFTz6OVb4Ls/ifp9C
	GwRLREH2EtmjL6QoitWBrXvl9IVYqFwlkhmbwkW/xvCcWtkslwSqcoqDm4pQT38gdKRB/9pGsof
	6mcRIg9YHYXPtNn5lrUZ4bvMRlouCRPzrE9Vd3+BgsewFskFQLQG19KhTL5+LpVnRUI5mgWk7PP
	P1sYKwKxTI4WBVW8jNXrXzj5RgUaIvpiEPzp59XzYYsWtXf/EAjypW4YCNHIAeEYTVbIBuMWEF2
	qlv7R/R6qxDgzogrkDT1p8lfKFmRuQ3WVucn+FKIXxK5ejU7Ql32V5Q/PnaD+kG4ygILxO0tm3d
	0jKeoSsSz9ShRO6w9oo8f5goMZf3L4nMl7ez2JklVcRWDpTH1D9tSRMNUs42k6q6W40UTx3ykbK
	Vb/Jec4hUo8u+r4jW35ofTszEDIjIC4CUrwLaLnbnmhutvzEEIs6Y3CIsRncy9rBakbnsNFYeiR
	tBTxCit11knNyCcQK8xX3rNVVs9q9foiXVEVjnURUVrw7RPDjRkP5/wLG8WK5MRglQImEx78BGE
	V
X-Received: by 2002:a05:6512:2c90:b0:5c3:9d02:116d with SMTP id 2adb3069b0e04-5c518484922mr318391e87.3.1797089561125;
        Sat, 12 Dec 2026 07:32:41 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a5bfsm152131e87.18.2026.12.12.07.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:32:40 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To:
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
Date: Sat, 12 Dec 2026 18:32:09 +0300
Message-ID: <179708952929.5.17479795124274054889.cs7542-pcie-enable@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

I tried your divider model on Almond+. Registering CPU and APB early
and AXI at subsys_initcall time worked with the A9 timer. I'll keep
the PCIe enables out of the initial clock series.

For a follow-up, I measured serialized reads of the local root port
ID (DBI) and wrapper status (APP) on all three ports. These are A9
cycles per additional read including the interconnect and a DSB.
The AXI ratios come from the firmware tables.

  CPU MHz   CPU/APB   CPU/AXI     DBI     APP
      400         4         3    80.7   144.1
      600         6         4    98.6   186.9
      700         7         5   116.6   226.0
      750         5         5   117.0   226.7

The register path tracks AXI, but the enables also affect the link.
In a RAM kernel at 750 MHz, with both Wi-Fi drivers unloaded and bus
mastering disabled on both endpoints, I cleared GLOBAL_CONFIG bit 10
or 12 for 180 us and restored it before reading any PCIe registers.
I left PCIe2 (USB) enabled throughout.

Over each 192 us observation window the selected port counted only
2 incoming SKP ordered sets, versus 37 on the other Wi-Fi port. The
selected ports counted 19 and 20 TS1s respectively, versus zero on
the other port. On PCIe0 I caught Recovery.RcvrLock with rdlh_link_up
still set. I stopped the test there. The subsequent reboot stalled
and I had to power-cycle the board.

I can't tell whether each enable gates several clocks or the AXI
latency comes from the interconnect alone. Is there a way you would
recommend representing this control in CCF without claiming an
unverified parent or rate?

Thanks,
Fil
