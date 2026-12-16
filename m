Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440634;
	b=w1DyXiprP1n6ZsgLHWGPrBbxpKuccWKpirb3RLqN8r9ZA6Wj4FUBbMPzHFdsYrxtxpXN
	 Sl0k4pxtYNoPRSMz+SjB3zPUsB7mwqi1dA6PNhP9rIk9gDWXZhe7AfFtj6SUGN4cxceKB
	 DPxYYd+5JKfNneYZY5+gIP9iVA3y7N89ilg39k8c4jIcg8yUpcylH3UX9jycbXF2Ll/m9
	 fIwW+Bmg7XNE14NjHBwdRdcrJXqWiHRnYCz79tEUqLU0Wr4CPCttLTtT1pFyAn9f78WSq
	 4WFoHnkRPcPSQMEZoE3RloLNbHhnQQDtTJzZDvGvUVhLXqeJqHHEZahrJBx39Mt+98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
	b=cRLNjAvZf+ynkiB5uoGeQ86CWbOJqqEQinwT6EYvqm0E2sXgVV+L/Vv5E699P/vGNS4U
	 Y+L5DXLj+oIFqwGyX36FVEHTX8jmUAWtcVjgwP9BVNF23c326th0fwkIVQrVbSD09mLGC
	 w7K+oT4eB5VMvqpeD6t1XILTI8NQ22qtgZ6ADe6x8dErZ9z3EzCxdVNZ/kwpbzjkNAHA7
	 CY1z3b71vncjDkz5qzFuUR75EIpPB46xsTBRRPnPReCCHJVizH1ghT0HM7hVxQDAYhrQQ
	 nzaJCEyfszJ4ZUjN7mqNb4H0vNMFeHFAoG/Ywx3C/FmieHUHayknansA56D8p+QNwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5Yy9w5V;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFAA606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFAA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5Yy9w5V
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0213202fdso13251595ad.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440633; x=1798045433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=f5Yy9w5VidrmOipdcN0K8dIroq/YSGjlZgic7TORkaeNySjXBf5ckffJ607x4GUhzo
         Jt9ob2DuQ2U1FGSf4Jh/7/NsFEju1VjijcTyDgrOVPlHFdu9qo3UaLwKXzUADDkVSg/p
         ITD3cfONsDb0TrmQyFAJeDqo3fUAhZ1rxIkZDo/HqECOP3zqaRn6wR5fI8f+Y+aA4kSB
         1W6Y/fGm0Itunk+AQ31Ye4EcJuNG8oq2FmJaBZyplaPK6o8XDgq3rdX2pC4yUDHgoTZP
         b+enz6AEyUn4VmFQ6OETAyiSvk6nhCjlL1cHNJGqESCjx0mOuXIMGnffCRl6XfQAX0NR
         w9kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440633; x=1798045433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=G3ebpR0bucIikankRdRHkpM7pn3oOTMhJKqrzay6npaeKVJYMCtX9S3GTv5CPPXQnm
         ztNVEKf9JTTDMlGEQC2L2RhJoMih95Q39gXnWYWAXBYq59EGmDqJxaAui6sf1oftVI+k
         0ppKwFaerYBf/EtRrO231OQdn14Og/xJF6W2J9Os6gGIiDR3dyyk69KtkJWBqe6N0o4m
         tKqmqyUtxwVAh1TAtgWeXa27l5nmJZnI6neIAwB1QhhFZDIt1GrIdnNPu8seWvvA6vB5
         2WaSBi34bfqxNGbX2+255NWXoPqex7eRes/HxmjXdk0p9yUgzdIjSREh1yMP5L9u4tJF
         4xew==
X-Forwarded-Encrypted: i=1; AL+hErEMAZEGMyOQAWjWXRtEqo/gBXtuiYeOmyWomu6KRfW5N4QLPYwVj4suh/8r0nLb12OvTrE7K7+UUgIY@vger.kernel.org
X-Gm-Message-State: AB4q+uGo3iqcVLNO2H1RD34sDx4M5KC/TmFeCL7pXEG8fufWUpcS7AsJ
	UynCLRj5rDVWl3TOtBPt2U+FNK7sgf9AN1C0W/OQkzPjAXbZUkJ31cVA
X-Gm-Gg: AZFdTZcuaEJUWEBVYw8grOwg6H+qD3MPMAzoxyYt/OXy1oHuM5Tv646x8fFY9LxAZKO
	hj5MgqbnfyuTju8Phv/EnRJG2JmYpYbWFkT/5ov0i+YCJCmOdHwkFPURsVkJn10ODLYd7Rbbcyg
	gi1j2BNlR1jPLzi3cf8LeSVpc6Z7rhtFSAG5ybrVss1RCgZRkQGQX+AJcYTOfDhbm11T1dhl/nH
	2y23GAkI9DBDn8S5GcGZGF68M7PVkCvOCUA2NzidgmLt2KeDulxKKPQNrXyr7+wH+qWiGmX54hv
	rCvPpN37Nqv9j5pJZfr9ndqhAa0t1q07y2Jue/UQsPwv9xO94FDBKHQTqB6np6NQ3b4lvARLrOQ
	HhqP7lZCMhyQjJUZTtjDh3q7BENaeV9DiTdhF8J/I4PA5xgb+XT/ajlZEYqZewXJYXVPaCPN5Uo
	ZUFj1ne9umJGx4xTY7Z86mkufHa9mGGgGJLff3Ku3CLcWB/5uq4i5e3QKRy9Ppjs3d+Hp+ZXtDX
	FVKtvtB6AaqfUSzIvF5OPRIl0roldVaCA7skHPJOOQJh2xeudIjE27vtJt9YDo0JuM2y+BLCPvP
	/6WborFNAWUaKJ3oNSbQRrENnrCXzvsRTs6B0ZrEpUyJ9yY=
X-Received: by 2002:a17:903:3203:b0:2f0:2ff0:12c6 with SMTP id d9443c01a7336-2f51f635f32mr27885945ad.33.1797440633456;
        Wed, 16 Dec 2026 09:03:53 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm51033545ad.70.2026.12.16.09.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:52 -0800 (PST)
Date: Thu, 17 Dec 2026 01:03:41 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <efkrvkxggvernkvvmhn4ussj6iju55kgygxvnsp6ss24m77pah@4zwyxhhcsk75>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

The intent is to mask all TSEN interrupts while polling. The
downstream driver also writes 0xffffffff to INT_ENB [1].

I've asked SpacemiT about the polarity and am waiting for a reply.

Troy, could you or someone else at SpacemiT confirm on this thread
whether writing a 1 masks the corresponding interrupt?

[1] https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c#L46-L48

Thanks,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
