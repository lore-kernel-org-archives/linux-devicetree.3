Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117253;
	b=d244xs2CGve8u+0ONIHvvXnP2aYxvZ/4mkqDg98rvFWJ1lctK/+oA7XGSslixuPRaPjx
	 SEHD3DN899L8ep8cdW9BRUrx6XlE/LQjDXYXlC16sYhK2362zmwnb6Vae+d8z0NlxZidh
	 ohl3dC0lx0R+r+M7TR9Lofye9zfDw9EPkdbxKvc0yxMPKz1+xgHOfhz4/Zy23j+KsrEiI
	 tOtkXUFOrj57ykuoDiBVIu19zweBQjHiAuZ1ezckFz1M73qVtv8atiRLDWDmAX/C/cBHr
	 wtY43e57LaTGJLs5YGU4YrLHly33b+fc3Qlx4//gdPTD498RPl0jQDItzfH3UHw6xIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117253;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Evc43kd4PZ9+M5QttfCLkkemqhWt5TbedMQdkmTYMMA=;
	b=IxJirrlyGCtG6tSQekVRB/ptoELQDvNm6V0l4002TuVh6WrO0d+EqA6JGc4h2eXgG0Mp
	 aLRgvrLYf9QI7B58Fr4KV5CouUDlKsEc6TuQoEak1YGSUvqt2nn7zheihAEy+O1dHG5n5
	 RLdll66bUl9q15YhYxjJTy56JNoPHnWTv3WnXdDfh+elLlexA8g78V5PYU0Y882fy3k5p
	 r6I6LpedXcQC6EEykyuRB9/BcupmT/6iAVoI7Rt0Af/j7GOaBIHBruPQJ2JcU1NyUOxAP
	 q/rcyD0uCYxHd5FVfU6w8oBAJrASkoUINg4Iim96VQyqomVyXctkE1HM8DZZLvEkrxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E9B606A33C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E9B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so8104764b3a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:27:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117252; x=1796722052;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Evc43kd4PZ9+M5QttfCLkkemqhWt5TbedMQdkmTYMMA=;
        b=pE9QFXiZrrnJul+Qhf8EHC+gUARzB0b2sEU5jOmITEYelL//HlsiwpgjAIQFaHfoAG
         cUpKM+/zVLxMgaj0su9eVDyU0NuRkgueLnfpLLX4tytcS4P/EyLUd2Mj+5Lc36LjvKwO
         y3WOL701kiG2rRVIhvw+M2T8q533yJ2zhUgjCFB5cejKH0tP0H9+2uQVo8GjLs57vS2l
         lNgKYSzNEh0lfmf1hA2S6BRK0OADBTNdVvPAHvOSiS8vry5SNLvlWA1Rh8XLxyZrabBK
         Ll5BXMQ2eDZfBO8TuYaDGlZFUX4maIkgKKH9NBIU52DHbZ8AOdgHgZyp35kUFCeVj01m
         PRhQ==
X-Forwarded-Encrypted: i=1; AL+hErEFMwCKGmisyJxLfhtB1+5qAAbdCs0dUTpZEdNnNB1iZC0dcboCrr5WxFFcSCAnVspXdxZ9kOoyU+T+@vger.kernel.org
X-Gm-Message-State: APuU4Z+CPe7ruYwCdDxkE+ACsevrh0xwW6m/UT4lfiomw6RrOfJfvIoy
	PCMkXtOPgGaZOKTN0pi84zC5pOs7HLhjXz4RDuwTjy6aKKiDlYrhZRG58WcaCGuH
X-Gm-Gg: AZFdTZdWX4kxJMD/L2OzUwSojy/rYb/oRLkyxvfon4C4KH9LyjXlNvCArkeU1r2vG3u
	DsoeJ80rkcVK3T7M4EnAXkRz1eEoRh5eqrzTI5HZeLy3MhAxF4NQ3unfXO3s+JgJtXi+GQFYcQV
	Kq7032JNlUoi75gXalXrUhCe4zXmhf5gQT8IwIlhOK0fYblgfCPCWgsylMb0ob7Xyqh8gkIFauI
	Q1o+9NsoFv3ICPCykTfa+V69u57gPEAWh5/Q8CIf+MdaCub9jULhkBSMFrYW0dMkDnwl1FRj5s1
	35PLesRHIzyhtRfJ52C+ddsxt8UhSoe5EFXlz2/rVrsi6GZITf5555j4zZOLL/mEG4sqPsb2sMV
	MzJjyOhChEQcUmHFCtquwsfUTDyOiGA/BHSuy+xWC/Mxh+wZ3+q6B/g+Ot1EWHG0c5vCXKQ3IVQ
	U/lxvYLVmfrXi2Jt5NlH24i2xk0eUqcLs/a2jlfzOtCTRe2urLJ1GsL/NHMTwd7U0SzEVrewcsy
	9IBYSWeZIO5lCofXCjo8PGDe9jSVEGHWthaGlH1lkZWvJoIshNRXO7qnZisc2vjNKSPIi88ReVu
	zm9AIOQzhc09p3grMqeCWUwm23lMTLGxa9XKI7pU4klistVh1Xz4m1fYLrglKehWIN96ICoBAdI
	p9E/zv3Z9cxiDbsfBZrqsWJyOJ47Phnb/GfW76MUHUX5Gk22bfQ==
X-Received: by 2002:a05:6a00:1488:b0:89a:5f8d:2e35 with SMTP id d2e1a72fcca58-8c87d11a313mr37597567b3a.49.1796117251938;
        Tue, 01 Dec 2026 01:27:31 -0800 (PST)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com. [74.125.82.181])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm19541282b3a.18.2026.12.01.01.27.28
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:27:31 -0800 (PST)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so408842eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:27:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGKyO7g3WVXIINWw+jlWQW4vBE5TCMCSAVAKhiIGF0FTh4j/a9YUW75g1vYyrC6LEhcJYRTdknxYywu@vger.kernel.org
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id
 5a478bee46e88-386a5d018c8mr29023332eec.37.1796117248103; Tue, 01 Dec 2026
 01:27:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev>
 <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev> <aw6Czj8lEWbt6bOE@alpha.franken.de>
In-Reply-To: <aw6Czj8lEWbt6bOE@alpha.franken.de>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:27:17 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
X-Gm-Features: Aa3M54qTvtnjDnID6xQTKVSblUWyDhUJLT_R3s_iAGRrQDygypv1_XOEU1B-TzU
Message-ID: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] MIPS: Add support for Siflower MIPS SoCs
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Chuanhong Guo <gch981213@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, linux-mips@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 09:18:22AM +0100, Thomas Bogendoerfer wrote:
> this looks like the same patch as in your clk patch set. It would be
> better to have it in just one of it... So how is your plan to get
> this merged ?

Brian suggested on the clk series [1] carrying MACH_SIFLOWER_MIPS as a
patch of its own, so that whichever tree takes it first can put it on
an immutable branch for the other. That is why it is in both.

I'd suggest it goes through the MIPS tree with the rest of this series,
which does not depend on the clk series, and I'll drop it from the clk
series. If the clk drivers are ready in the same cycle, an immutable
branch with just this patch would let the clk tree pull it.

[1] https://lore.kernel.org/all/179545199778.209212.13754058672210050271.b4-review@b4/

Thanks,
Joseph
