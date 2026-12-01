Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796122421;
	b=PIiiSMxGPg4F415cZJly1RypX30TVL/lfk286Qwve2168WwSDzyVD8ij9uP2eggjZ6qn
	 HWyImC+1YlJS63nMaYiMiFZdysUjNfs9cN9dMy2MgiGCT9He92nYZPDpTrzOp7Qs/I04l
	 HR6m7drkGxQTRHzLrpUE/P3BbulXweiDXRVYxKC6IRMGsNdVM/yPYR/nIb7VhJPDhBbPo
	 yfKuGP7OTIGHpKTpnepl51hwnWwkVzXS4Lk9kShPULGb0+xeSq9znav1RziLJT+c/rLef
	 XIaslUGrdIiByIycIeZpCpE/yh+A9rgoC7fTl3gyqpg9muWf2Zh7kXtDtdwUZD7074g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
	b=vBFeata/OZfssH62RefJduV/PV4QMZEqRBdu1MeBrZ4glJK7sEAXyAXiVCny1bTbaPWB
	 9qEzvPxubi/LkHQ+QXsfSWszCOfhiSKmzLJVrd9wO1xS1Cocg/nLeGpdD9xw+asiQchMh
	 BjLeM9Gl53N0pfePuGhEHWO6q18F6cnmlXYhk8EdR9I5mFzh/qCb/5KHhrcryrk+f3r/d
	 fdUH98lr1M8YOyApxH2PDGB5q+d9tHdei7qbM6ZVWsH+nA1AeQb95HDNzbe0v53ATLcXI
	 YYSrjjU81ttiNwMMDeN4tN/XD0gAiexb+Gp+wDxEfRjeRZSxolWmWlqhgNyuMirtFdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hs2d/DS3";
	arc=fail smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584B6606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs2d/DS3
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cddc250d815so4465504a12.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122420; cv=none;
        d=google.com; s=arc-20260327;
        b=KqkwcyJxKsNuH7gcVXdqGNdGw+Eu7X9RrVW+CzHm5Mto7J4wl1sYSrEHBcrIyGOWjM
         XVyojIJgKHUYaCRExUySp/pHbj6ONfx13m9ZuoMZ+EZc6hA1Uyru+7E/s2mLg7dK9NVn
         yjMqqixTvDXAwu7rRqlspFiMFnsJiqcaisnnV575ZK2dKIcFrZ5YOaVPpesJU6Zy15UT
         KkBgsNHlaSdqOjp55VrI9w9Jdd2W8o/SAY4b8GpJuvDJGWNE/BixiQSSMQ7xQ+Tjkaq6
         /sKvAsDGf3zS2cUXvaEvMtwBMN1OexNYQdqWQkDvPvjk4rSYE1IjLWrLXGQ9Wfon+yzA
         hoXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        fh=uMb395wjoTY64kBEReKiLz+LAgHXpdiyRnX15Lhulfs=;
        b=ddkNWuHubOGe8E6b7DSOouGG9IjErQbH0Prckcwnoe8JKq1/vQ6RBVO25rQDrxxF+0
         7q/Ri90eJMBSRx8q3MtZj8AQjL4KffnTwgu6RKuJr2lWCg00fkuLhcxuf8kcmKsKV/Kg
         tIR0n3+g2uz226b5irTHmeItdnVoVGDdcZa41zbWQET9DKX7o4XtxDmmH1gUl4MmIQI8
         dnXxLF35/uAbmxIlIOhqBx0iOkCQNfOWsvGzRoBF6ME21YVisKCmR8MPEiX0gBBsoXUw
         F8s4EkvjTCQpxkPo0ppTliXbD0ijTLc4Ft4wWg3w9Kti9g99NtwAceV146P8dyNTD/we
         zfog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122420; x=1796727220; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=hs2d/DS3PmCrxizfELF8zeeMbeCCqiCHZOfhd2sj3pm/jLImqt9lTw/6FDllFLcinh
         tCr8dsh28skpvmGQVpOhAKGYmCtxEms3b0mmk2C3uo9VmUVEXglttzgw2edPfDp2pB8a
         wVrHPC3sVBwVrO4Q2UbxTUiIK1FBrX/ldwnBRXAaGI9hMKDAel8GGveryfmD5kNEgQUj
         +kiZX2WqYg2U8ByIu+7nZsLElAXfN/oHNuD9JNbjJmr2+Tvt49rpOLxkcrd7usOiZB0e
         MS8Aw7yS+ZCityMPPZShGWXCaQmxE1/0rkVVIiPyNd7VVEHADBSgPXaCC4LlYvjWguun
         c+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122420; x=1796727220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=mdoHisgOkbpeYw1bj7IarC8PVLqFwk0RJC3XXTZxKqsPmhkoF/w4SGDp04D27s/R7X
         pE+fZQr0O1uIjIar6RDnGJwZIxzjg3Lwahraqd2/kC0YBgrgFIXUk/R9HlakLf0eR4Uc
         VbqnmuZQwvK0mwsCEDkFmeqyZF/UY9XxwVYNBPd+8DGbcMoDNCs4dxs0yvG/KEGAK5kT
         wEWZqE9+OMB82TRQVZ1fNxcFTqOpCAz3QAx5j9pUK+mLLdSqMNFKqMfZNlcjW2MzTxkg
         f1PK0vvQTnQsfyuyVwP7mJXCUTmTUXIuXzTc3Nw/BK2tbZyOwZuLvVAoQHYZee1WtfgB
         s/+g==
X-Forwarded-Encrypted: i=1; AL+hErGEaAgZ49UzheueDbhwFinDb+ARsb/CJBANWiqkRGLWCO4pg7V76F5yLfflZ3X1854KbbHWXYihL3Pp@vger.kernel.org
X-Gm-Message-State: APuU4Z/pl4aqfuVnM679q60cfJL1iajShHqTt+UkPjCbE0ZCk9OBDhCl
	tSxJqsn9dfTtULKGgpJ4fdWfvskscouM54rkehO4d4jmu7UY2TCYIWbDzKi9/7sctaUH6quVwN9
	ttpRYfM4+QlCdoI6LbyUoQGYGf/tH5fGjKv0g
X-Gm-Gg: AZFdTZcko06RP8Ks/F44v9bMv7S0dFMpVvjSKwbfw/Ipiq8b/uyv3Wiu5qr5s5fgIRl
	brL4BhWee/pn9AhojN+dkU4Xkzvcni+KQNdXchk9ezDrFjO4gBstQJNsx40vLIlNJmxpHcqvpAj
	DTq6KC99a9P8LCtMOdmgHXSReZIYPhWxy+0Tz1X2kJUTGMsI3BDvwTNQq1FfTkJGWCgyTdPEkd4
	owUNxTjPZNngCf6IhEqnX2URUsxDcZL1tBkxqk0dLEohpJwjGXq6oh1aUAekmqURr59ph19PBqS
	u0O7Ng2BtVFhwUaSERMePAv8u+wKmy4SjsYo4oi/sBUihsr/NZkTzfpk8pExJtTwXJZiC1dOmUr
	/PQ3Otm+JYWWyL3OcBgwJC/ygsPPk6VsGYt9i8g==
X-Received: by 2002:a17:90b:3d50:b0:3b4:d312:8fb4 with SMTP id
 98e67ed59e1d1-3b4d31292ebmr26119059a91.43.1796122420493; Tue, 01 Dec 2026
 02:53:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com> <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
In-Reply-To: <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
From: Chunyan Zhang <zhang.lyra@gmail.com>
Date: Tue, 1 Dec 2026 18:53:03 +0800
X-Gm-Features: Aa3M54oKVnFexD_SO-JyNStb9teBHLPXmTkIoUtTyUytHWqkreh3SaqMP6C4ASU
Message-ID: <CAAfSe-uyETDTxp4zyLWbLHAiRhtmz=AR_N3bOPhY_aqA8OYCwQ@mail.gmail.com>
Subject: Re: [PATCH V2] riscv: dts: spacemit: k3: add USB3 port A (DRD) nodes
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yixun Lan <dlan@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, spacemit@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Junhui,

On Sun, 29 Nov 2026 at 01:15, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
>
> Hi Chunyan,
>
> Thanks for your work, but I found an issue when testing this patch...
>
> On Thu Nov 5, 2026 at 6:31 PM CST, Chunyan Zhang wrote:
> > Describe the DWC3 controller and its USB 2.0 PHY for USB3 port A
> > of the K3 SoC.
> >
> > Only the U2 lane is described: Port A's SuperSpeed PHY has no driver
> > yet, so the port runs at high-speed (maximum-speed = "high-speed").
> >
> > On the K3 Pico-ITX, Port A is a Type-C connector behind a FUSB301 CC
> > controller, which is not described yet. Nothing configures the
> > FUSB301, so the port relies on its power-on CC mode. Enable Port A
> > with dr_mode = "peripheral"; it is device-only until the CC
> > controller is described.
>
> In my testing, this patch alone does not make the USB gadget work unless
> I manually run the following command after the kernel has booted:
>
>   devmem2 0xcad30040 w 0xA4080401
>
> 0xCAD30040 is a register in Port A's USB3 PHY. It seems that even when
> using only USB2, the USB3 PHY registers still need to be configured,
> so USB3 PHY driver support appears to be needed first for the gadget
> to work properly.

I re-ran it from a clean environment and confirm your finding: with
the DT change alone the
gadget does not enumerate, and writing 0xcad30040 bit[10] by hand makes it work.
So the U2-only description is not self-sufficient, and my earlier test
result was misleading -- I was focused on adb usage. Sorry for the noise.

Please ignore this patch for now.

Thanks,
Chunyan
