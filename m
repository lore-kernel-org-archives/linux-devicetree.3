Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107938;
	b=X9MEASoYp+pm6sRunvpgE+QqqGaNwavyWg0Mv9r32UuS5Gn94AbH86VPpxQKcH7GzMKV
	 v/pGv5AH7oaSvn1tmaYINXFprx2vmLuAlsEvJ/rpZHyN1eb1DOM5ZauFVUDjKkqRkdutN
	 kIP6EotCfOMhkUFlEj5kYr+TNX4CQ0Youg5QE5GWgXX/+smvCxp4h3dLpeX00TN2B5gQl
	 lK66o82ZJmy+D6MEVEX/NPCRSr587fG29p+S/PSg9Bz/Exfp+5JTTpQ/VBthz8dWBB6y2
	 Szd68J9MYnVChll03fUCxzkiPfjdPgJvfaD6gq2rrLqxCEvgglxVtt1lmyWcbRH9Kig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
	b=n58fvsF0/bWmvFO0xiME0r+k1zs6+VDOyRsdIFZMzsOdzlmNXqbTDZP1vLAW+rn6R5vc
	 ADos2Fgc9Xe4qVKPJB5dphP6TToaneMrmwl9AETUDMoeCfBA4LcTUjUJm0cBNpxusISO0
	 GfrY6bS8wNI+wvg5sRSbkvrUh6c5+Iv3DcBdCVFurZD/0zHGaG3RjpuAOQvM3pw0VDg7N
	 MQjbkzkaNJK9aWrzf/PMsG6pFMw3FxmXzcd3OujYefyYCGU+GziehFVqBbAFi40A2Y+89
	 dDCVbcSRfa5vMRHkRv+mITIOOCkCJcfHU36vMfc1vJBccHTG/iqzAT5s23I/6doxRVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81138606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81138606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f720af013eso18398325ad.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 02:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107938; x=1798712738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=anZ2dFvYJoKRLrihG0xiQueidAJMua2920/+AInWMj5m7PGVPedRJB3cx8NKGWUm21
         lvLguZF6RUYBt9s9rOls3966RlmEzhO6ApMBIZG4EYfRdwq/zmfQzjvQOg1Zo7VxDP48
         z9ybuS5WBHTKTjS0Ph4BbyztpbwQUK6FaA79qV6x+NnVfsEA5ApFpo91BXpOtK5O98ek
         NRWsU+TFe6Tvrwbp01C7P+oBRQjuhmwK0YplyjCWCINnT6iiyftXMHcFj6erU+mQS4lM
         F5E3veThwHl09gFfK9tUYuN3L74YzAVCfiZP/P0EVEVnuipiDmIGb4b5jlqCo1Ch84dj
         qKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107938; x=1798712738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=GJqW/S4IUYRwkpwLL/hxEINKphcJyEZyXdQRccj/wdzwOLeZwt4Kk6/rWX4v3hgnGQ
         dp8I9o6wPYt8G2J8ErE6bnECBecWmEEp/+xTLgUcBMC87VdMHknL/QkTUoqEHLtrBPd1
         8z0KR1o5krbwOY82IgHpA4awvfyY+zK4XHt0XzshHzMb2WVwaDr8/94C5Zm/oVbwAKt0
         jC6pv0GJEz+wFJPU54w3t6BswaJgbQcsmRUBFmXdzuPX16k+cn+xERaqVnRaD6HdtdwG
         h/W0p8aw9nvW9y5vG4uVaMYvDov91q6uQso1LUO6SXXQaOtA4uPvFByd5ib2w0mSYXsv
         cVnQ==
X-Forwarded-Encrypted: i=1; AL+hErEOSed6QO66vHfuZ+awoZCTAGcKfSgXKa0ZvGhVGxCJDsG6FN9RJyHqNQycg3mndoVRJWWPjXyQ5qBd@vger.kernel.org
X-Gm-Message-State: AB4q+uHEAlCpILEIaMgsD1mITGlQI0219kx/g4ih+Ikg7aCflR7D/3Va
	EyoZivomu3nPYKYPjyiFpQp2IV/MCCQUgqep9e4MkTLn3wCeHZftg95H
X-Gm-Gg: AZFdTZfPFwNjsqvIyXv0BinqlWurMiNHsHW2GkVn+3/rJRkHy9lnoGHCbb/PjdgJmob
	rVJzYZRJCBZAw6gx4xcI8HjP0FVJsoyVkimtMUU8vKPe8dq3chBXPc1ZZCi/zRLaar72RML4xB1
	d12q2uM/eypcn/YL+n/Oqv/lelz1WoGfZgWomOogYC9O5MoTlNeQl0IbRAFonIWzLZBZU6Eqk/W
	R73mgV7r4il9igBOC906zFYCuWNWg69OrZKIgO/InKe5EA0yHa8HtsS7Ds8uUvzuCXf3oYxmlLU
	38DmkQmZ0O31+MMCRr/pQVk08cOt4QfcckPRNASWGDXOWTho7QRKdODxwWq12rlbGLNMWy6iAj1
	4M6VwcHTq34+SUR5SF0fCrVIYbtTcFrAGBKAqzsJYVsOWi7/bYHZIH6HmTmNWV/2+NHd0/zRa3P
	RXQP8jfTUYL7xB1/RanV1pOjLYhUs9cVI4KkHatR7fhndQma5bkETn/2w0o1ijGqAAvxlfum6RD
	uyhR5O8AD2oNE2HNPHyTjjQO/s2f877k1sGSSX0ja6q4LhJXIRHEzKItRFUpZTcYkqeNAuLgL57
	sxWuKM3togygWA9trVz4RDfu0BOmAAikOEUswdoAIlmzrvhYLIaOD5dsOTWFQEgh9eSVEsCy+9z
	rHGc=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr64413175ad.14.1798107937280;
        Thu, 24 Dec 2026 02:25:37 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm113540055ad.52.2026.12.24.02.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:25:36 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Date: Thu, 24 Dec 2026 18:25:30 +0800
Message-ID: <20261224102531.2999727-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: 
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

Hi,

On Thu, 24 Dec 2026 11:10:33 +0100 Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> > Allow each SG2042 PCIe host controller to specify its local NUMA node.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> > --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > @@ -34,6 +34,10 @@ properties:
> >  
> >    msi-parent: true
> >  
> > +  numa-node-id:
> 
> : true
> 
> You do not need to redefine standard properties.

It seems this was previously described in numa.txt,
but that file appears to be completely gone now.

However, of_numa.c still uses these attributes.

$ rg numa-node-id | grep -v dts
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:    * "numa-node-id" property
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:   *  "numa-node-id".  Any other type of error indicates
drivers/of/of_numa.c:  pr_warn("Invalid \"numa-node-id\" property in node %pOFn\n",

$ rg numa-node-id | grep binding

Nothing

Thanks,
Han

> 
> Best regards,
> Krzysztof
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
