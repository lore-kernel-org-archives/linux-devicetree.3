Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576252;
	b=o1J9p2fib0DFKGhxelwANcz/QyAF+ne56h1toyfG6kylZj+UWA2oJrIeGOQZb3dR9IeX
	 lIX3muo00PFaiphAikfIct8FDyQaJLZTUGo2XcnCpeaAAomOppGz9U4lL4XVkWU8hDjli
	 jNKx1HqpezBoa+cxG2uWBF3Pe5I1oeXeOzHBf5bzaSy40ohiWc9StTXFjAQZwW8Y/UjGp
	 TKqYAoqq0wEcA2EStMBdDg6cXUg1DbseJnp0I22oeOvgAuVywJobZlw9ehG7Zf9jnPyYJ
	 9BoetCpSU/U8bTZxC4V10b33WVAqTug3nvedyrSqt36rvRcdip/cSZa1LRfY1WOg9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
	b=kdAJLE3euunf7sIsRxscvAE5OsF7oKgdABzjnbKYu4t848lxXg8jVOTDNV+TcwmReoBd
	 vLMvDdlxNUiu0SecpyNYsI21zBCgT0sdTxJzs2/RiDi0kTUehURPHLC8dCie9QZPZU2AH
	 +Pudw1+r1ILlcZ3Jxo13QhKnqe/KdY7no/7JIAuaoVgEGAZ0+KY7xFLtxFI5WZ6cQicbx
	 2OmwYAYrgEYLJsNb5jLBIeANnrZnr7G6JRL56gX7jnqk+Ffsc/VS7i6DI5XGt+UiFb9rB
	 Gx6NRR4Gb9t1ftKEzUvinhAschycqlB8zcbrVVIU4lt29uAi4OgASG3fuzS2ZAGVH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jhl6S/Dg";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523BC606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523BC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhl6S/Dg
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so12099045e9.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576251; x=1797181051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=jhl6S/DgGsjzL0zCtb0qtjTHeBgNhbjvTFrFzz10VjPt+F//TtuQgl8TGGq3L5nV/q
         A4OXkMi40CTZXsUU1EbuogK2hqzIBDfdOvHuzX3UDJVX9iZSlmmiNeVJsS/ystGLEWX8
         EtCiaCfvj4wuGzZo4+EIyBHlFla8ko/fQLQylL2jPTT6y8o9pR6+ek1N2vIKpW/TLLAX
         3zo4qjDUOAy7ylHdVGcB88W5StXlhi8gPeeogQfXLHJeKi054As9RjTnGXDMAYkWuhrt
         B66ab1hN8cRlKRydzmrNOHp6Gn4J6Ut0VWYKRpz3ch5UAxfwE3cUUlTuDTz9sBFL0Cyt
         ob6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576251; x=1797181051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=kBxlatR99YpTX+ElXBSyHQBI4psT2mE8pDy3/6I4w6DNyBgoY4xNiq6aX4dvedwFuK
         n9SFqONiG2vsMplh0MX16Qb9hzSu35DlJp2wOrBotn7Qb6Ku/mmCFSFWTLPiY36z5lOa
         xFpGEOMjcicHflSoZ4A8nJmKF8tBtfWn+Qb21VFP0YDk/Pcc2ANDMKWcdfgAdGl8y8a6
         8oQRhTpXedjyuLtcpedg/Tot+1E9yCvW1eYvMwfEU8GvOZgpIqNde2cmPNEPrSRNCbdI
         0WDQjF98G/AVLEvW5/qYwe446hcB/aCcI6wXmOo/KhzoKtCNqRq/MQ4YrpKZAdbkRWi9
         AfhA==
X-Forwarded-Encrypted: i=1; AL+hErE1YHnUNg77pCThc01U/iENWWZIOd0oF0+kTvUdppK1Im6Ar9/BG97HB3bs/y2cFHo3jFY2a6X3yV1A@vger.kernel.org
X-Gm-Message-State: APuU4Z+4KMWCbVSfvMlcnAZjlDz1PD/WS3F+yA3D9XKCWSK8DghQJvct
	fcEYDZ5eNxrkou/k2HI0L3wIL9eKZTVm5D24XNM+pajKE0Rlyqt5bKc+
X-Gm-Gg: AZFdTZdcV1jLSH/68LlMzH1MLMfdWlyfCGpVjKYEObRdCFHikXRDJ/ALjZYtP4WcIlg
	OItk7EcF2/T300p1TgcPmGLzg5DvhaVbpURkkXbl/c8iD+UG2ezuUV63VuGa8Pds8VLjLuxQK0b
	xDGe3iLJV1OMjpvrO2+Hr2FLMHv/1teAX62e+UvAHqwj25deOTb+jl1a7rpQh9MO8igwBF/5a2/
	sY8nAXq4t+jBY6UONFf4+X1L+415e2DOuvHdmOHa5+LLIbL+dQBWrCrm5Vgj2n/MvDi+xXf1BoB
	KoWDnHC0PMRD0On76bMIdGtdVlwtmcmMKS5T9ilGr1hSK1bGsthfvdLbrEdZXBPoMjjFyjGLWLp
	hDYNKiJFspzRW4euOQ/YnEuP+qcOkb6dL1+ktJjadf61zbQxKEb5+b+V/+3daQnzLNeUB6n56+n
	0IprRPzrv/4KqaD44I2N8riKtdDIOro2dKvULqtOGZW3g2LpI8XPp47lKJGZ9YVKG+m/U56UFqG
	EKgtrqXOjesXvHjQBGjxQbkY3sbsHdXFLTSMTZNaUXDpHsug4M/C8ILdmXBmZW5lOGdIzWkerWh
	iBuh/wE5nyRs3q+crKM8+1g6fljPIUSpilb9ynFxvFpudmSf
X-Received: by 2002:a05:600c:c0ca:b0:4a1:dda8:eb73 with SMTP id 5b1f17b1804b1-4bbeb8d0c7bmr118596055e9.27.1796576250598;
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm209205335e9.3.2026.12.06.08.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jie Feng Ho <hjf3108@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 17:57:23 +0100
Message-ID: <20261206165727.71090-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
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

Hi William,

On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> This smp enable method was already added by Linus recently:
> https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/

Thanks, I missed this. I will drop my binding patch and rebase on
Florian's soc/next.

There is one difference on BCM47622: it has four cores and CFE wakes
up all secondary cores together, and they all jump to the same address.
Linus' code only supports CPU1, so with more cores I need the holding
pen. In v2 I will send this as an extension on top of Linus' code, it
keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
should work like before.

Linus, I hope this is ok for you, I will put you on Cc.

Thanks,
Wadim
