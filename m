Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942623;
	b=LhxgNTJ+lnm2/thW28wVt5M3Z5Cx85GgKbnQDbAkF556CFyIE6YrAOvylNXFrW0ML0Gn
	 t2XZR6fKprU+G2jMQog7arlGinPt7wrrrAO3ft+i4gtBVQ6TVj4zmHjzHYIv/u1WlmcKp
	 i3W7rQ149dEvYd1AgvieG0dAea0hRTuBdP75xpEJ8CdowN+1z6zZUefvpJFCve8H8AQUq
	 z3bUgckGuUFM163jIsHdOE0AyEdqgRDSGrMhw4yiNm/P1NEMBwaFIf3120yw0X0m1dxto
	 Gc09kGxTTtG8RgfWMgtuUhJ7/WheNhirDvzLRt/1fcscvmHgPTZ87ImTNelxKYwLEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
	b=4vpxoOdiL73CXSBd7abzIwMzsa2EDqUzJtgXLlsYGEU1Zxes19I+qQcujQbKabgCMsE4
	 Tsx82iOoc/4w8k2fzEYfY8GvQMvnyc+MEWl2hztO+NG2rCLVt4a7BXaDWADMNpkmA3dEd
	 rRkGkkBr0mYiioC+fUIPuzHsWRT/ZIPyiIiH4nyRZaeCTha9KwjjOhgUuByIg0s586A8H
	 PfEHGN3fnQlji1m/l+T+oDnYCIQ5o2QTpNlQTxiEfum3dhb1fLKic4EtFpWu3fegrfLJi
	 a43cVA6rZmWMrSCAOgMu8Kvhdn5kyPWojp7T3spn7lvkrBQp1TgBU5yI+hpnfsG33Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPlLBrb;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B838606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B838606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPlLBrb
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59b602888cso116470666b.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942622; x=1798547422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=TXPlLBrbsax7vphjJszmKV0K3Ja5I0DHIm6TbJx62xN/+m2/NVTLXeE42SpitB5L1I
         TZPmWxi/JHJS0YSQ/dHj+hjSMtPJDroECeUwdeUhpF3HHPN+PfQVypAspD51VSKUo//r
         w+JIz3U3lPW/0XpOKjTNnwNeWTy6E11suj0k629WPMfTpPr7DDsnQCIuJ97z2cb4gQUS
         cBsa+MoVQsHPiJcpjB+0ZaQlhNWUYGc45V1IiaivcUe9BmwkiK/4ap0a06DhyEg+EI0p
         vCeJiqN0r80zeAs4c8NYxLfLJ8c+H1h9GwZtor7nh/VzOCWXj5s3euWuejMxuBGUX1v9
         e9Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942622; x=1798547422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=mnk+LqZa4zrA6YLJqevlVVbUe9z052CUtWo795vcmmbbbuUoc907WbKOW5+bMi0b9c
         eiwIJUGEEMFCI7IVUsLP+TpDgqoezfNlRna6Ma/0PUCGr1tXNWfaoweWLFfZ/RR3w0QE
         wM+MWqIBlDiThKV5W0Jvp8GhvPm1oOK772iHm0ZbHnZJHiTXkETXGKMmDv0/SKVDOnun
         pbmYVEaglGGFSRFxfq1OkzP4wF9rouftyag2YNQHpTm1kBJlkpQDtKcdmp/aRKNGE5+x
         ef6mMKJPs2EwmmyWi+Jblx/kGkSCoJgxs+1vDHv63BgZigzpNWPIvQLruCDyM0DgIC2I
         FTTA==
X-Forwarded-Encrypted: i=1; AL+hErEqwFGBCf6ao0vExlJmv3ZXP3wLyXeDVwPusI/XhIkM1U39y4YohBe/OH+YiCts+MISNL1fnntWiZyu@vger.kernel.org
X-Gm-Message-State: AB4q+uGDWFxaEFNvSThTOJO0SrF2yoCKo2OSQnPhAZAxDejrxNmNUgBl
	gKbyoLRZFEcY2FZlIEEzHQE+TEGqiql5b/2FbGH7clU4yJCGP3POZOplBFvcDiYx
X-Gm-Gg: AZFdTZdIYz40zFbI/T//pEnLB3H02KRh9EJHi0MgffYCnGRnteekjgLMWxEalfl4qSW
	UwaP7KowRolG4t0m5M5Y1Vd4tsztauuCbSzOOFD8z+X83wmTGxOZhuk9yhDpIFgKGd1LtLqyV2J
	h9cGXp7DFNirMMRVOfFjZVs41pHzZ9JCfM/woONwLZmnWGIu98Lt0mJQHyvktNaLByMHNCELGVf
	9AF6B2PruvEvGLerXckPwO/e1CEoT1xLZq25NQKu4lrfy2Fzu+WGZ+PAK3PJYwlry9nxXpfOvIL
	SkYsD410qnHt801nROwWqLOqzwqtDTYiZHTgMMi6Su0qiSFL0ADX+FExktYrE7ZhBWHJQgpClvq
	+RPCoXC/itn0B2wvQaTmGox/fpSJXEe26vZ4gqqAuTLljcYmGUKReTrYSfcWXxEendFN1gDV2iH
	Julif4bZKPqI6kLCgovZ1zjEzU7xWhbtbt18zXiwcBf0CUKJIHS99lhVpJNQy8DEHgrLFqUNd8v
	9QuYnmLK3I1T1jBdWKJKsvhQLSuREkKHG/XzHlbZ2SOK3ASG2EalUADSFaRF6hRlk0UJQst2W1N
	nuDkpN5cqZ2Th1z8DimT1DbKMnArlMRNOZVsKA3nJTMGh6Q97Rkf0h3MrXJz9A==
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c59ea934c87mr119638166b.45.1797942621596;
        Tue, 22 Dec 2026 04:30:21 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ca89sm242218466b.68.2026.12.22.04.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:30:20 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	han.junyang@zte.com.cn,
	stefandoesinger@gmail.com,
	nbd@nbd.name,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 22 Dec 2026 13:30:18 +0100
Message-Id: <20261222123018.594250-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261215074111.741074-1-ghahramani.navid@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com> <20261215074111.741074-1-ghahramani.navid@gmail.com>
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

Hi Navid,

Thanks a lot for the review, the tests and the fix.

On Tue, Dec 15, 2026 at 07:41, Navid Ghahremani wrote:
> With the AP as a port of br-lan the stations send to br-lan's address,
> which is in the table, and your patches work as they are. I guess that
> is how you tested.

Yes, I tested with the AP in br-lan.  I'll fold your fix into patch 4
with your Co-developed-by and Signed-off-by.

> Towards the client it saves nothing I can measure: delivering from the
> ring to the AP seems to cost about what the software flowtable costs

My numbers were against the CPU path without a flowtable, I'll add the
software flowtable to the comparison.  In that direction the CPU still
does the whole WiFi transmit, and it runs in the NAPI poll of the ring,
so I would expect it all on the CPU that takes the ring interrupt.  That
may be the load you see on CPU0, but I have not measured it.

> in hw mode TCP from the client had 25 retransmissions in 15 s with one
> stream and 100 with four, against none in sw mode.

I have not measured retransmissions yet, I'll look at it on my side.  If
you run it again, does tx_busy in wlan_state go up?  That counts frames
dropped because the ring was full.  It was 0 in my runs.

> I think the reference has to be taken inside the RCU section, and
> netdev_hold() with a tracker would be nicer than dev_hold().

You are right, I'll do both.  I'll also refuse an interface that is
already being unregistered, or it could be bound after the notifier has
run.

> Maybe the WLAN part should get its own Kconfig symbol that depends on
> CFG80211 and NETFILTER_INGRESS, with stubs when it is off.

Agreed, I'll do that.

> The marker in skb->cb[40].

Agreed, I'll look for a way to do it without bytes in the cb.  My first
idea is to deliver those frames with netif_receive_skb_core() from the
poll, with a per-CPU flag that the hook checks.  I have not tried it
yet.

> It only checks that 20 bytes are there, not that ihl is at least 5 and
> that the whole header is inside the frame.

Will fix.

> Is there a bit in the descriptor that says which layout it is?

Not that I know of.  In my test about 100000 injected frames came back
and all of them parsed.  I'll count the two offsets separately, and if 2
never shows up I'll drop it and the guessing with it.

> Two small ones in zx_eth_rx().

Will fix both, the constant and the dma_rmb().

> a small hash table would do later.

OK, I'll leave that for later.

> did you ever see a tagged frame go through the ring?

No, I have not tested VLANs on the WiFi side.  The hook needs one more
check there: the stack removes the tag before the ingress hook runs, so
a tagged frame with the same addresses and ports as an offloaded flow
would be injected without its tag.  I'll make the hook skip frames with
a tag.

> When you have a version on top of the new series I will test it again
> on my unit.

Thanks, I'll rebase it when your series is out.

Agustin
