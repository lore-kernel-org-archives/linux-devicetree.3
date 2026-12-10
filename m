Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945593;
	b=HYznPx6/wGWa07bDWn9cSNGctiauNsZMPSZPd08l2wTJBw1TP3WjoDy8wzLB9K7ahneQ
	 UEmhD5Kuqp2zV045uMv9+IS9vcObpa5BxvFTzw8hnKJJH7WXcEP0JgFJS+jwbfK46bZ26
	 CEbvEAPzk8ybI6KQ/SPe9WVV0Tv3URM/qog1TgjpDyLb4N1W4zVtxtN+BC4YzLEcMVXAM
	 PP1wDsdhBsdjZS0BJ3eRfGESXkzNU2y2baob1K8JhsoSXkXfYwlRRmVbDXdeS1obOjpiy
	 Ij5xbFvX0G/Lq4P5lb1B+CYuIWukSdjCQa2ZHlWJe8ZojoFt81tgT3ktDpf45AkAGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
	b=E6ky0BNGvErOlV49tq70qluESpM+29Nfzek9KEKQFIR5m/2tb01vhNsy6rTKqb0zQQfj
	 wkGwoRjbygipP/CM8+Q3gcCAu91q1GAwrZkwZviq7lTIVxiPmxIDdDYAzL7wk/59y+JqA
	 stNgBaAxUZBR6g11ISFYKGdYgPxlujtf6AjNSIpe1PFXQmyjnd3yw6nwa1qh+FbSP32oI
	 OAdC7vb56PoMd3Z5RlopwkzShRzsePrG3HhGk3/Q+czs9unIkJ9wSLtkitkHAm2yaxmKe
	 uNf2bGLWYXVO2ODMB2fsLnY7kIehWGYasI/XzkvVDQrSwFVZV8AP426XlnResKVMLMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTDon32E;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62198606A33C
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62198606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTDon32E
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f3f8e00920so266495ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796945592; x=1797550392; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=KTDon32Ex8iT+/TbmZWSHwY4lZ47u3nlM2G+y4hgSUwc1BMVR5x5BPcLILBXj3eCyX
         LjZkRD/KWZHw29I1A+PdV+dIoVdB3u8dspURsUEhjGxW+2DV/tAPQkm1zIJQkTYEYyNX
         1tKLYXVCXRtiSUhasFdWkGsdoeNhW4FrPaFKbgio42DIN4YXbxIncx39LvIlNlQbgwmA
         qsJgVqrrlwJuPoCtCKHhhswodXHmE16slRzs9SzEEWVpyK5DgB6DEeVnDZAGChLMTig7
         P/u+hZGk+GP70MXbFyVPpRJghIGXz6Aw3AoV1I9EhNAsIUsed6Prz4PFTi8hF5ggiV6V
         hk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945592; x=1797550392;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=0vYkjPkZqals7Y7o5hibw9uM+522ZyUebl2Gj4Mn5Rw952oJpSg7vgCWuo/FpqYkdR
         52+SQY5oqQMpxRDDaK56Y4i7wXlnzivXhI6J3ZwmUEiIVPcyQK3dsERv8YEYTe6u1qC5
         FbGFcy8UxUENv8jj4wZ+5TfHpsZ82QE8FoP7d2Cs3QNFlzjFgYJAD9twT0PMhwZqii/2
         /+YlfUs2P6WZGO0GU4hBDYYcRPB3YlwbfGcD3+JgStyGZhBWJuyXSNP7yrnAy3RWCyol
         /LbB1n3vk/gsrGkWQfunIJrcnrTKR3mpwvtLytANGNrGvrNU74oMX53Dvy9U0Ycbhg2L
         35IQ==
X-Forwarded-Encrypted: i=1; AL+hErGmvZA3N5VCWu5o4cRG9djV07sEmnHMsAHDs5xZ3Y23RS0jVJCR38cVQOinc1auZ6M/VYPyKoCXj0HH@vger.kernel.org
X-Gm-Message-State: AB4q+uGsvhUoXOCopNR98MyACxBcD0NIADdrWoLXXvL8JjJv1CSzzdQG
	r4qqvCgSxDd+9gZLgBt0S2TkRTqsL3QZZRZNdw5bKxr4oEHfaERI1LAwqBtwT38mFCA=
X-Gm-Gg: AZFdTZcNlETrUNZUrCLu5ayczF7Upo4R+4a80X0IgFI8H28Ax7wYzV9skdWOFj01xj6
	ZmZdP0xHj78JyYfQOk4EW6NqcvCKTuJxWy2s6sJEenqePcW+4orhXyANjXx/rg9rTaorKbdwjoq
	beC/WAmdmT5UvKcJwXvxOydfuiTnUgao29XkZsakNDMGDOBtmSBgQO+9Pz7kixkkC3ofWKneHge
	haa4Dcmcp6t47TX9ItT0JNeqB1vCU7BScA1Cu+xqvWOmFnDhdgFQw0N1WfgD4Mphb/D6fY6QREk
	cCVQfm/3toJJvQhcZLEa0VJdnfKfOvHfqwM7u9aRQJmfHDFkIKXdJYXQS5wsU2buXAddBnBb9eS
	mRp1L7Q9JaVouVVawonzICZ6DE7+37st/JBQXMO4KMCas5cyuf99NFUKRVB6dGDjNDj25usmzN1
	ptTTxHmqHaIuQ9VhBsQFugM02WFEDEW/Fp6nUjN3Lrzdc7Nr+OI079KOHgsvEMnbYggVwKA8Nie
	PIBCHBB0L36q49MzUngyxcGlvGDCt7EYWYw60W2+D5CTECT25aVgaKSHP0nsqOnlDfn8FkU9Qy6
	zHsSB0sFxx+ReLj/1drfDt0qhQ==
X-Received: by 2002:a17:903:3504:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f47d36a88dmr4079415ad.14.1796945591773;
        Thu, 10 Dec 2026 15:33:11 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d9b8413sm2766425ad.75.2026.12.10.15.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:33:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yixun Lan <dlan@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>,
	linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v11 0/2] Add UFS Host driver support for SpacemiT K3 SoC
In-Reply-To: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 15:33:10 -0800
Message-ID: <7hecbon22x.fsf@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yixun Lan <dlan@kernel.org> writes:

[...]

> The DTS patch has been set in this series [2], Please grab and apply
> if want to test.

[...]

> Link: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org [2]

Tested this series with the v6 DTS patch [2] on a K3 Pico-ITX: the
controller probes, the link comes up at HS-Gear 3 x2, and reads work
fine (~550 MiB/s).

Tested-by: Kevin Hilman <khilman@baylibre.com>
