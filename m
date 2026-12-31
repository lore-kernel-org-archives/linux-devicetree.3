Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719354;
	b=KsQ2lXDYYa+OM1YjVe53OvBFyXMT0krKT4TAU//x8NQcEwnfKpGDVr0R+xGwjNoKO3LS
	 J2bu0BEhgGtHSXpDunG2ap9HIkrDlPmdXeRQKEtJUWoR2CCw4p8SySqXwyGAsvEhX8slU
	 kTdrT20JFBEoQUXz9gRqlp+uJQhXku1MQwhlmU9Kw1SdKko7yJZVAHRcsTL4iFHEchDpF
	 TCS2GqD8HcNZDzUQ3sgzCiUMgKXL/ZT1j9W7sLoxECT3nUDmLWHbBDJosdKc2H2NpvvTJ
	 ZQ3md/Nrlkd/0B4BzzDzKJ8BMGDx7+GCcC0AuinT/I1cqJ/wvx9h1dEsNCyHMLGm7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
	b=FRJ1wXlpAg7d7W3ZShwzZLgmLgKuQXMsoKpYbL+gVNYLjPEwlvkgE8KoIlIyzsK//PUs
	 HKd23EgcEa62C1yzeNzvxIVVSHMejCnsZLcA2143NZRdiwAwPxm+jHuKo9nbltlnPI1Vc
	 63hwsiSzcyYFZCN7IUwb8EMrY3OkuJdRF4dJ/QYgPVtawOkX71R4kXuGV5HJgGWYtTIot
	 WQ+QMGnU3XZ5hq4Lx+pIgSPscZwlyreux9oe4W9h63GrcPdLnPLwl+ZTDDFaNeGv8dB3T
	 Nns5bCN1/7Z+lM2iW78PzorpHgTWelqSOAb9h/6wbhYbi6NR/7aYLeKcXD9eYEfnS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CnDtdf;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB857606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB857606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CnDtdf
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2340354f8f.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719352; x=1799324152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=d2CnDtdfYQXhZA1I/hn/S+IXxoK0S7MVboT/sPMrTCW40p2Y8ixLaskxDB+zT/oKnP
         T1VtbIdJZIh2jWsAT3S9PNUYOiddBG6+CEUn+ciktwHCAzK07GpDsdZQnp8A6PPXtPR6
         TB/a8Hj5RI13LnEOA96mMexF2/qAESma3OJwvyZmLutE+H6N8U0/Nob5mBCHBP6izEG3
         nOkO3u/EJ6s9ZxWxqAKzGa67E0kFxHnTnyN4QymVOvrhJ4Ik+Pu3lEoBboMAdIvHI8If
         aNEQrTny+rRmjyyfHUvqsruDx5HGKxpcD+FsDrXzl2dVhYLgVZPex1N71u5q+OrWktZW
         fx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719352; x=1799324152;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=Ru/rh83kuav3o3dPmUtMUMPJ497gSUh5q4VUrYfnbqYhULiS/wmjpv7ohKl1T1xY7k
         KhfKpZU6GIJQ7qwsixKG0yvTEE+lSSs0Nh2wfosKPdBnLx8lAdEADHHgUBr2tv7qgpaO
         xlNCa+e7s9otyhWZO6Qm0NwSxO1h4MOT/JtC546cVZU9XCZlp/+TtyE2upT1gFHccJT7
         FPMOpVqMcvv8MC/tGSqevbWSfGP9TkgToqHLDTr2u8/mjX/CQ4Xl8sOTsOgQ8ujb7Uhv
         BPY6MTHlqGh9qf0/Emc8TWFpnBydoBLxzfMTvf4T8sw317T3EtE0xSHUhlRjlnA/hrLP
         mtTQ==
X-Forwarded-Encrypted: i=1; AL+hErG5xg0+A7Qt9yAAAMSTWGd2YKDJDsyhOiAvALMkIB5CWViwXBXWLGotTjq1d2mksBTwticI7Y6gJ496@vger.kernel.org
X-Gm-Message-State: AB4q+uGrgfZgLFaxT5eOzaG4l9CL9wFu391BrXY5MyXGMATmq4+jWwDv
	V/YOsGrpQdjkLdPfJ+jxqt5dRp6B8h3cGe2o000tZ+BFZq48e5JeGY2f
X-Gm-Gg: AZFdTZeAZJoCAMYwKOpK2l0J1pp/PY1J6dVtn2wlcW+6kOJjKB4YOF1UsLm1WRP8Lzn
	jwDAUmLh/AOyRC9A6tle6RCB568BSk9S6fG8UvwUNwDwtq7JZ0kbcPZcX94slm7U5kz2SfwYic8
	FPxhfUW2mgcEP8UZuloXzOaWjtGPalEzmUBE7x8i/NvDx0Ic+Q+Kg0myqd1qKxtEwIghzpSPIYJ
	eh3HTZU085zl2ShRSK7wj2/FIYg7v9BiTBLMOhZp8KYcRgPJpbeG8udSvrpFzBHXq0VXGgxVns9
	VBe38b7EPdVwspjknQl7ZvDIdMQSpwbWG1zquNvTNnRNpxfKMbdJKxcVTv0wpPFCaIxdjHL9ETb
	8gBQ2jyGF5LKSLyQDyQSC4wFxW6fj9LIJ4Ht4FvCDBT6e8/dnIc7Ash9OfxeMpDq/q4mWnseey9
	mabu+G7TWz7uaiypznwuEuFoMEEdfl3NjqxAmIQ5RVhsZ5A1jYk8old2KnD0rcqTnLKBhtSx/4z
	0SfPjL1LQQOfohgMwV3Iz785C/B55NNg2oGvP3ddvuzVabZywU3MF0qxR9odehqXbBqIMkhhSGO
	h3mxkTkMryra66a1ehtPr+bjlB1tZRu5+tz9DYSV8gSxRJFLFJ5Vv11lhQZMZd/D4txnAX2+3/w
	Y/IY0R0yFQkE=
X-Received: by 2002:a5d:588d:0:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4f1729534edmr12782841f8f.27.1798719351719;
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm56857192f8f.10.2026.12.31.04.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Date: Thu, 31 Dec 2026 12:15:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
 robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
 devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <20261231121550.357f8641@pumpkin>
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 13:53:22 -0500
Pasha Tatashin <tatashin@kernel.org> wrote:

> A couple more fixes from working on kho-ro series...
> 
> FDT properties need only be four-byte aligned. With
> CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
> loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
> showed up in memblock. The first two patches use get_unaligned() for
> these reads.

Can you use a type that has 4-byte alignment for the relevant pointers?

This generates two 32bit loads on sparc64.

typedef long l4 __attribute__((aligned(4)));
long a(void *p)
{
    l4 *lp = p;
    return *lp;
}

David
