Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187634;
	b=o3X/bxBPUL0i+C1V5zwAdg0j3mSwFVGeqxmc4EXUwSsIGrIubczgBzzgZQLfpOBb548C
	 RzYuM+aklWPDgc6nU0r5P3j2ws8XgGb/6TjI5jaOWS4fv9osccdIe8n4TjVkt19ewB8iV
	 ZjwoP76FYHgZX3HW6Hm3LUM8t4bCXmt59kpZh0Tama1Tr2a952G5Ttdp2uC5N/HcPoO03
	 PYZzLB7YNJJ0LZXrASshcReqvj4dQxSgrgWD9Io6b31g79uYQDYKwYsdiSHgUXBJG8PBE
	 hlsDROpdDAO7373GCYuqGsNLt+W0paDdEpxuAHSggWU34GYPpwpFVXm8e2MEl2L6zEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187634;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=DBFXF8AOykdGTUwvXYWRzoBp6/C0IXFtUbZeR8Z+SUY=;
	b=MoRJKyntJSXbUT51tyjGzuhQ146HTx3p5Zjbg1oyGd5I2bDG+ar3IzmU+YDcZD7m3bed
	 wU4Gi146DWc6m0CfVkVxzoE9NaK/Ht884M4sE4oUTozIRwHKeMQOMv3JntFK/OcUSgjaj
	 yaPqzTn9su3MYpFr4NYhLQGfUprzoKmJ57g0Fvv16w4YKL8xweLUpWZamxJTgak9enMVd
	 Sb+rv7BsfIJ3w9E8r872P564eORwGpBoC7Ro5xhgup50hcDZjV8wtlUjmIMPybMHS/4tD
	 D1yl7BL9OduosdlLvZlpPkVXwoAXbf6waXbGut82fJOacLlRFs0ZhyS572eiGlDQBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DynX5tr3;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270B5606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DynX5tr3
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1968251a91.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187633; x=1796792433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBFXF8AOykdGTUwvXYWRzoBp6/C0IXFtUbZeR8Z+SUY=;
        b=QL3WkJb4LpHjby63UqZNaWSmMzI6DIgsb4N1JJtRRPJ4rnRwi3xjdJZX6sFaYsRY72
         TSOn0uwpLyn3Hqd5oh7DrpJxgKv1BwPl7b4K0uODTa9+OK4Ea7olFnMVA0Bx6mWIsiSz
         7rBSjdVoDb13uC6qvhwTb6usAoKZ6c2xCkWSKJDiLJcdKPqAh12by/O2MNVSa2btsNz4
         DPMO+soFVvStGK9jbLYoMirW/tAa4f6tQmrnRA8am9Uj6HQ5hED5+JYHyM5sSQhAB/26
         WhzxntF1Qs5RP+A5KZh5Sb11yg3YLRB4IWiYhFglz4rfDZG61VS+ZDJlxUKDTxy27qm4
         tBWg==
X-Forwarded-Encrypted: i=1; AL+hErFOJzcjN6hhkeSQCK2eGO8/X7Z4dUOUsthr83YsRqBnebz5LDaXpfKe0a/ovFnb1fUBFcKvSepmtpAt@vger.kernel.org
X-Gm-Message-State: APuU4Z+RrMMJRuqXNsS72du7k3iyfM7c0hLDA2ZKC018hMACRF1vWMFE
	uflHMjXnlLBx/KnI3rjzpQ9v+gHFf2RHE/sCsLzTewIqLEHrO7AxoENA+0FrDdF3EejlCWnW5qL
	RYChYBL1WdnlPeuP9ezV04sPm1QAikUUXzmN5iQ6ApGtp3KRNIrO1wzctKCEcyLNRRPlsA3Cf2F
	p99A4xEgEpF040qykowIhsESLQm5WB9vS3qsWXM8aD+1ItPtGJjFv15+Tjx9J3waoL629hpmO7f
	l8gIiLQvZMhQU0n5xIcXQ==
X-Gm-Gg: AZFdTZfNVLnXe4M5vA7c7IH7UKuPO5hGAValAN8sdFWgkg83unPznKuajcIEQAyb21R
	EEgg/pJFhGPgXHXiAbdT/Nsx8J6Ro4UvwB3gv2KN51W8mIg8hKMtgrGAiIzbJ++97j5KGaaGBRs
	Oh7BB/gx4eg+HhbFSNF22NKfH/6+EnlRuG+yqQQHfqpzZ40R3SKNvnyzbi8I45qpmlfO1ZrksVU
	bQ3yypryX+dlYdWj9scjJy1IgpG+ht3ZW92RQIPnhZl34bk4TD9x4+kFbjhbNi+NVhNblf58IKZ
	+2KtB6rK/t5SGFk1I/R+Ci8UPd2TeqdBzWJDWyKIlofGftIv3kn54qZ9TJh1MvxXXkUt9Qx2RTU
	tQBSxTbtEd9fgjeZ5KfguQJuyzxYPSd6Up4756R4y+48bhQJVCbWoHMnGQF6ZzdnZhAvaunYv5l
	SsCRARiSFRW4hwsiShffocLe6lC2mQTK5SYidOdI8/ox0=
X-Received: by 2002:a17:90b:578f:b0:3b5:175:5aa8 with SMTP id 98e67ed59e1d1-3b501755ac9mr24981773a91.11.1796187633021;
        Tue, 01 Dec 2026 21:00:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac84fd5sm25959023a91.2.2026.12.01.21.00.31
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921052e3e92so211293116d6.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187631; x=1796792431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBFXF8AOykdGTUwvXYWRzoBp6/C0IXFtUbZeR8Z+SUY=;
        b=DynX5tr36t7KU3yUiirUWOkFt/z3cP2zNeJakAwtAGpwJN0C+YejmnxQVuc2/U7RKj
         Y94Ixi0VVmrCn2tzF+iM9IkjiyLdcV1iBmwTDfiUARQGJDpN5b5GWGHs3aXJBNzoNS9A
         2VRodVLRxPDNCb11SYvC55I7XbZdOOHzXl7+w=
X-Forwarded-Encrypted: i=1; AL+hErHT2CaHjR9vcBMmbx54gkGQwWJkmC0nFV5EjeZlpQShDQb4HWLX/gTYKo4A0QXnaTXQTc1TYTxoUcGh@vger.kernel.org
X-Received: by 2002:a05:620a:1a0e:b0:93e:618e:a2d0 with SMTP id af79cd13be357-949ba9fdf21mr6975596885a.60.1796187630850;
        Tue, 01 Dec 2026 21:00:30 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:93e:618e:a2d0 with SMTP id af79cd13be357-949ba9fdf21mr6975592285a.60.1796187630380;
        Tue, 01 Dec 2026 21:00:30 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2992431285a.19.2026.12.01.21.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:29 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 03/22] ARM: dts: BCM5301X: N18U: specify switch
Date: Tue,  1 Dec 2026 21:00:27 -0800
Message-ID: <20261202050027.4062568-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-4-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-4-rosenp@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:43 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> having to handle this in userspace.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
