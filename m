Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665647;
	b=GlDHTpYzbVBp/7uc52usBlCGtH2euOoyoWK4spvyJTPD91izd1JgW66C98CyRyasGdWZ
	 IJNmxl12ODjjIIw1e6Sw1U/203q0OzsnPgt1WFV2qWNF3xY7YuD7wAHC6ALh89ZMXbYil
	 lClEW+84pLZZRrxkGt1UWjuGz5/12SnB+pdcSnULJnBjHx+5DIXTUfaH8WbvFrFlVaM7M
	 JWYPKb2r3KEFcyUgkpH7mdDfwG+Q1JDoKSP/PmnG9mV8KKusZSF6nCkGHBabwK8gq5EtU
	 mdAKlHwcrS+zrnRSiEdvocN+ulPHSoDdc7frKfzTqUB1LZvF5eglr7kOvaRxOKu7NuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
	b=aEqMEU1NkYkMwFsUjaPyGc9A5qBxMtSkXbtQfKzY/JdlDE2DIsA3MmqDr3WSMtHKsHke
	 J8tj593kMOpNLZBnRLqHQHcGiwxXoXpJ+CwRok+JhNxOkD3JVzo4wQUFlkz0c8q7EQT7J
	 Mbwh8/njWMcfkqsrWmMDaDwncw7X3dZooMBLVvWGGYB/KIyx8yQdE5cCX1JRLnijTA3r3
	 QrBWDkxXljjgCM5yt0VumdxUOJGCHifCieSGkuWYloq8zk0yIRDrFbJDy5ohaLXVUQH/L
	 Wv7a/cjwffHXMOEFefrrNoXuab8v6vIF4xxG5PnKWUb/ivFoQUWBDWeOMYYtHotAleg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nr/LAVYL";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CEF60A2607
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 21:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CEF60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr/LAVYL
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so238785e9.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 13:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798665646; x=1799270446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=nr/LAVYLxwSuN0Ag/GGbe3VV6vc8VoSmtRww3/+ozS/r70gfWdsTl/BJfsQZc4GdnO
         k4IFdyTl428UZ7O6cuj/YHibCHUUTN156Xl/mgPuJs6PjiduvjLr6L+ain5KCooBYPRX
         6Sk3cia51MyjhJJqO0o1kqMPSVxHwPEmnt9kl7nk36xj34T7zMfUqnFE3yOn+S0teo+2
         8OhsCQxH0+T+fbUeB6w9jG5z4xjfA8Eup00F6typcSpGaKFH69mt6IxWyH+9BDOBiWQk
         rqpdqAqrsi5jk2fPvytDQuNx7MMmTE/fJAytoeUpmgWN2W3p+A/tE4La+lpXy/qiPFbp
         PCCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665646; x=1799270446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=alTXq4PNN9OEu0ynUEBL2bZppU+/A97lRWxCJKVgd6Qm04fRx/O3dM8aph8LWdJXPT
         D7zMcEkmUxbRSNUkZQrKL9I8JKsfsIAnPWnva2F2yDi5BamHAlbyYUaUQWkXzJIpMjtS
         q3VPVgyvX8uoiFy+P5VtkJ5CtQhyD6BfTUcAHM+WEaB8p7fZSsY3LH2gwhh+pmayxHW9
         BeYdQSlMYUisce11A9zwVXyMt7a402VkXURHZm0TZh5Dc/HdoOGjNw9XFmpMZvjyJK7y
         F0IKDxsfZF+4mJqOHMvPHMihTY/mIug6UDBU1g0sskWPOn9cDf6IIUDHukRklD0DJHh+
         zViw==
X-Forwarded-Encrypted: i=1; AL+hErFiF27oT1cP2f7jnKmTrbaOTYpRhj7qChny1Iyt7ItVtT1tQBz0bLBGXAiPNMvPoUJuycIa4qych8vI@vger.kernel.org
X-Gm-Message-State: AB4q+uFYbkrx5HEWKRG01VDGmKWNB+hy57C26M3i6JAtZdTLi3lL24xQ
	d2gYznwRXshanRiUaswCtLPegGbuEqG6EBktRfINQtru3QZsQDXE/7SQ
X-Gm-Gg: AZFdTZdGdy+yxJPxULRPIE2Rx8a3rO1o5Tfjr0xixeixVi8BDAav0XhuZfP4DTA1/GO
	LEntmdg1XvoaCxDkgzxgZnTW0IUf+zcMw6knJF0EyeQH2UnFRe4INqzgLarNYmPx4qvfiTCI7Tc
	aBFIeDl/EfGeffpOYA4XoM3PwvW57rXe0IZOSkYKrg3BpMGxkRhj6oKjvCUpvskALO1viARH258
	mt6umgOCoS1u2Hs1P9i0DGSKYeXFbS+mLuQ8BXYuSPkIAxOz5ZoTGCp8/P/d2VeOnhKYMOEZQiK
	Ys9hc1ppjSqiwd6iFpXA5LgzzdDRa7iUD0LhSJjOK2WmawrxECNt08DMKaXSoG7F4FK8ZlMo8IV
	Fnk99wr+31+ehP6VUjEZ/F4Pi4PEfUQHFXDI78eDDD1IUrN80wth4bs2z1je7scgW3pgz97+iVB
	b51JEmz7MRibqp/Ml3gvrJscqzghRw9jw4LiklR/gVvNY5NJid1F/Y0gNkyXKClL0/B/WR5x0yG
	hF1+r+D1ueLcC4nBZ2uGSBQ27gC+Hifu2DygaLO+HtKXnY43lbvypJi365HBiXFt+hxO+ZmkveV
	kSfecAYQD7PPiRHIuZLBePFlKIJmMWhxUfNl4oLosJhlwy3um7z0u1KPa8f/K5E4D/W8GNWImkH
	q0AsCGbW1oXLDe+rm98xGsB6AMrjLuwZKmkohPzC/xBVq61n4v+FsLtHcJiQOHx/vGC7ptQBrP6
	6e2TGOTTKAMJILsLyTuar+
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr400945485e9.18.1798665645684;
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm908364795e9.6.2026.12.30.13.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	Chen Pei <cp0613@linux.alibaba.com>,
	conor+dt@kernel.org
Subject: Re: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Wed, 30 Dec 2026 23:20:37 +0200
Message-ID: <20261230212037.51135-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <sashiko-outbox-292966@kernel.org>
References: <20261229150506.1644-1-kazuruuni@gmail.com> <20261229150506.1644-2-kazuruuni@gmail.com> <sashiko-outbox-292966@kernel.org>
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

On Wed, Dec 30, 2026 at 03:05:33PM +0000, sashiko-bot@kernel.org wrote:
> Does bumping KHO_FDT_COMPATIBLE to "kho-v5" break kexec handovers between
> v7.4 and v7.5 on all architectures, as well as v7.3 and v7.5 on x86_64?

Yes. The cover letter lists these cases with test results. Mike said in
the v1 thread that the rename should have changed the string [1].

> Backporting this via the Fixes tag would similarly break v7.4.0 <-> v7.4.y.

Also true, and the cover letter does not say it. Mike, Pratyush, should
this go to v7.4.y, or to mainline only? I can drop the Fixes tag if you
prefer.

[1] https://lore.kernel.org/all/ayesLWYsZz_OB3H1@kernel.org/

Thanks,
Seke
