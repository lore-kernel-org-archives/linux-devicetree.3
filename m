Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329676;
	b=RowlnBxgCxaLDYo5dNuBLfrbRd05pY0Tgx+Zcr+hkwwk88swVczhPSND2+YjSh23fucg
	 ANqRQ1aF8Cf8Oem60U8xLhSkTdcpV2G969b+O60TLRUyoAWqjqNmO0d3eFuGtQQ9nz0gU
	 oBvM5aAPVOHYNQAEOcnQnnMfhVUV5wRsHZ19/rG6PtIpjmvJ5/yfJTtfohiwjnsvrXtMF
	 mhbqckebUgx0k+QH3RWt9G6kOMb9f16t9ffJWER/q26rbkNdNFEOze4GRzkul4A/LqCoI
	 bXW7zgeSDI3a2wndOCrbe57nqT1uh0w3S7i3x+Zsn2n4ufDb0xZVwXK0wPda9T8nQZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
	b=V+l9ubOngxY0iq91xQtJGyYCr9lo8ybWbAy5mvzzC5uOxENKsiFmkcgHgx5tgyLXlwO8
	 ZxE86/eD+ItO9B+e6DfKT5lxChyznsM+HL5wyAM46qOLMUt9CyV562dmDsWafD7/7NURj
	 w7Z2bVlIPrUnS+p471zOikRqMPFXUPva0VSlLhoGBPqu2EMyPxO/I47T/FmZ0M3pGOcZo
	 V39IrAgr8l/wdGgYMdTVB4EuylK8Y1Az6H+2+N64mGJZSf52ZsY6ekNpRKWpEaXWz484t
	 xz2xybo7YekJ8dWQ26CS0GKL+DBibfFO4O68T5qHjKAft6yQCBBZ+HgOvM4si1lov1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6Srzn7v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D647606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D647606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6Srzn7v
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-68081eb31cfso604626d50.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:14:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329675; cv=none;
        d=google.com; s=arc-20260327;
        b=WacxcBsv9h9dnhGlmXeoEmokMsnz9Vy2QEj+aka5dbNiCzIpwYL3ObobOrbMFrmiiM
         sAEmzDINF5sDQjNnQiPz7c5eVJq5e4toouzZ+GSMR4wm7+aOyk2+mI5joyWV+QazAwIo
         Emhc1Srr6NYU5ves4k8/kZFCTSbRUDvg7GoqvW8BYKTH0mCr5l0hYLbLhlQnKeII+Okk
         5Fy7OUzcGw78f6v4T2BEmD8NfTser25BKeYePHyWF3WMUL8oDEFi21F0/KWI84WdhgDk
         HG3hMqM1kMzWxCx05rXxJwgA4JtoZwYqj1KvZnY4gLFyVEvXANqwPnteur0W9Lq8HQz+
         blSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        fh=Qhcul+e4cSfUhOk6v3v9iCUuRFGMc4mOkOV2ZnhEfHY=;
        b=PWHIzfZAkqSipCfas5eJmamaxQx2pPkRoikszzaPOqwyPe3lCtOgYtvc6WyBkGLrVc
         8T9ju54mtgVCmnCeND3JYoH8D3c6S46NuvcNnL4VHzUb+04rneuhwCX7zKsNIsNPVpDv
         Kh/FzV+vlWOW0OecmZnxZweFnHzzSfX/Lyqus3gbcfXXiv7lNfLvJNw+O4YKfLOiiN+K
         dYlBFcLB1mlyjccyZ6m4uJ0mWJ98Pr6Z3oYynXtgmoQH3K2UQqcRr6v/RTQPrp3EKXIB
         lMi7/HRukahPhOBUdihuys3H5imPCrHW8L+cynuN2wfOo7OjbupNiH4qPQWtlEwx1sZQ
         yGwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329675; x=1797934475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        b=Q6Srzn7vZ0ehAXbrshTGCVeUEJ8foBdA+j7opCCtQ2dEFv/f3mqajZHgr0fgCtrCGc
         K1BKkm3LU23t6Fj6NVeSiLSCuq5VvK0MJ0ZLKZcd48kGMcreYYy3+ZewISW+9n+4TCPe
         czBWuu8d+ft/SG3pdkDccrbnJak8mgo0XdRynjc8VvFR05tbuTDKTS2aKTyceuwE5JsC
         3VZkw5Ig+w/c6pRE545fvYGtJdFFshcwqorH6AR2wEUlDgJse/kjlMGsSZh63x7NACqj
         n3K4swefFdVz2EwNgMzeE5b+1fnpVEQjbFDWa3dVAC+jL5M3ifZVuDdCEsS9WZXHrDnj
         xqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329675; x=1797934475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qfAD0rZHn/uxX3payy9bbw88NrXXEKs42L50OZe3zdg=;
        b=m6cHIuynJWaJSQ1Oept78jFVVqjD/VUtnPCp7ATFlEJZa5/8BdqUVlSgB6tP/hyaF9
         Anyy8JYgMGVWu30GRANmUjPtIzRCjhYAKyNbr/n1j3QXW5rW669X1mJZOvvaeuJYQWoS
         jOT77AdOFEBEcCRzLkeuOhu7sDLobHEFoUYkYsps5Rr66pWka85e4Uor+7A0edyyUt6N
         rUZgsBvaQpMsseKqnEw5Wq/JmSE3lG13BBX6R8npSCe1kwWFHul9TTcApriRsx3JalHx
         31bCHU2HrvUP1IBHsr2Q6wB04hZyCb4JFvB0VUc3IeSNdTdf7v1FYwG3TambvDqHOSxM
         uGfg==
X-Forwarded-Encrypted: i=1; AL+hErHC6ywiYf3ZOM1qitwDGbPbsQaPGTEUqK2uO2+4lS/L+88WgwvihYAtABpiRZrYvpe2VQpWAJvcHBhX@vger.kernel.org
X-Gm-Message-State: AB4q+uE0xIJJS1Wx/qd9EtQSVEy3ylxDgxblYewM6eHqM+IEFwOlhtJ+
	PX8iNbVU5h8qyyEZ3/OWx/rGhzaBtxCj0FpbK/CzJtiHsTOA1Z9/mZacu57khqkrdk47mzsnzaS
	DmWmgDalS36RQLqfDRM80r6bImy58OG+OJiWf
X-Gm-Gg: AZFdTZdUpOjoLBQ+jGzFl6HXBDjQxx3aGTawHhkvUQvdFnc3M9kH9oOPsJ5uBfHg0pc
	MdteBDpxYvN6FVhFx8aXVZh116jIvT2v78UWtka5g8e/eJ6bIZoTYq1Iqdjs3Exb9xQKscPaWlf
	tUBjw8IYPsG2U/MMY+4o4ETt0iIl4ERIAjvV20im3bldwMzulA6m1t1XHwwb0B+mQBbESmB3yf7
	dZxNzeObfJXk5/EL8q6Jhu0TVDuJdh51oAygLDAklNPf2bAJyZRae7B8INhvDuwkapvwILWNyjg
	dF2O6xiUF++iBEIpiac64fs9iYGUyw9dfx/aFeywRiNy+j6vH4F5DwhdUYIZEm38jXB+f5bvnuk
	sFOK5iWqdFLse7V9b7ALzdJT1PAog6zuBM7+QM/gIKufKcZGrRJ4C+b48WcNUVS0Coaxgi5a3ph
	WE9Wzj9qYzt6Sb0at4QwDvLdl/H0SDxuptO3PsOf1K2WE1TPHMxPnOMWToRTr4MNVPIe73RMGGE
	c4+/ZXYn5rQVco1gttjnoAqvtNUDh+jkAjzty5vgh1icYwc2nCbZB6ORPTx6e0R
X-Received: by 2002:a05:690e:480b:b0:67d:b096:d45 with SMTP id
 956f58d0204a3-68067e2b6b1mr1755826d50.48.1797329675369; Tue, 15 Dec 2026
 02:14:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:34 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:09 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 04:14:08 -0600
In-Reply-To: <sashiko-outbox-267503@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com> <sashiko-outbox-267503@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:34 -0800
X-Gm-Features: Aa3M54rtbHovL2Tn3SMvC2j_28yRXm1XWnCsYVhrdcYtQTVyZ5YQvbxrlmIy2R0
Message-ID: <CAKb52UQ4ShS9fgnxFhYNzdWeJbzUQuFdX7-ShOerc1yUpkpW_Q@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/6] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Is checking mac->hwlro_ip_cnt on only the single net_device sufficient
> on dual-GMAC HW LRO SoCs?

Thanks. A per-MAC rule count cannot tell us whether the shared HW
LRO rings still hold aggregates, including ones for another MAC.
Forcing RXCSUM on also makes the requested and active features
diverge.

I dropped the generic change for the next revision. MT7620 has no
HW LRO. Only on MT7620, the RX path checks the receiving device's
RXCSUM setting and the IP and L4 error bits in RXD4. Bit 23 alone
was also set on bad UDP packets on my WE826-T2. The GDM1 checker
follows RXCSUM on feature changes and on reopen.

The existing descriptor test and LRO rule handling stay in place
on other SoCs. I have no dual-MAC HW LRO test results.

Thanks,
Gleb
