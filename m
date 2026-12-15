Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329688;
	b=engOGJOr6PCxMrEOSwG9xe6jAys6hx4DCmI1QC6ExCU3AfWbHZn+Hfn2s6E+lDc4QlI9
	 ZoF5yEfbAEYa1dOnGUDbCOge33AHCIE6Bi8tM/S9H8RDtUqeL4sqBDpQdB45ixK6hfnaX
	 S/zKh5/S1ebMGYPLnZo2fw5dmQuwQOWdLBIcpiSrWqBF0hGr57tOd/zsJd5dZcrRxPCww
	 Ig+c8JKGW2E22lA5vcRqBAzfezCWNM2AXr9i5pPaEOgxWTGLWxXIRtGSX1FldtlmOhbj/
	 On0NTe4anr3ZeUcDckO+jgP0hv1l+LhteUQnpdCtIohdVKbMEOGNkxC2I3hkQnPlLmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
	b=C+44P0ZnjqLpHJxX7HORaHP5gxQCKrGRXbLpYBlvd40LiZp1h3R4hJAtyzn0vrSx1v8t
	 Ruaf4PM1MOgzJrTyy6EYIB9GqBtcmoGpNtnrgAWYoL5Jk3I6MlZQinU4mB3dMZq3mN/SC
	 3ts9hfsHflQp16KDAC5BPt3uj8yJfXDB+AJQTC+0nTHhb8EyvsCRQ0Qqj8xWXhteswWVp
	 J9PPx//wcMbdzdNg+y4D1YYMsXd0qRLnFY30vXkVM1IoZCNyGZShnA0tkoKe+GiNkYGkp
	 NZ0vCF0HznwHk0VkcZXaTT7qF0UUD6y1n71F3jkZo6zjk0Rvf51LNXwGh5WzqNcOfzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nVJQv/Qh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AAA606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32AAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVJQv/Qh
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db3a48dc6so539228d50.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:14:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329687; cv=none;
        d=google.com; s=arc-20260327;
        b=dHFDMqWkGCKqhUPC36CYZQwnY8cnPcsSMYC7Lf7GNcR9XgwT1x62vhoBeHrR6a0rHE
         DUPo4/CIUqKIVvxWQ5ravCOvjBdjX874Y4+VqqOCB1+Flty4hCaryYbGeCj+1/kL4yEG
         5fi6YMZeXmSLhe3XZjEYW11P+g+LPykdQ0YE5J3RYVn3wtstNoozH1HgmMjyJPofYZE0
         rCymT36RP6b7TlU2axEcibhN2RwOrt3eB86ZNpqzNn0PX9A9KFDKyMrdQWh791sNPNYn
         SeVPm/dQP7iNltIjYGeFziOJI5DQGICF+C3Uq6RL9eai/BXIoZwSy9FshJd319Lxw7AG
         fiBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        fh=JHKyXV44ea5OmXJjEwCDUq2bnm0oSjJ+GQsjcqY6Sk0=;
        b=RJVUcvRhfljhwHfWfO6pBVLJQ0dLhTZyHiTriL/70952/aPO1SdJ8sKbbYgdPMZ1cE
         I2f2epm9cE4bLeUFfP31eDjosp2pUZ6786i6UsB1qgO67zJk91g0PlairWTzL9a2KyKM
         s/FgZf8lPm9qkjwDHts1AaxVm7xpHHeKLYNjCPCgO0AWLRWTQs3faUj1aLqzRhZ94vdx
         li+jerigAyBDfvToEa0CB2MBs0jgcsWU+rYoLVE0IAqBXxxzNVoDwbzK/PHuemlpc/j6
         ekg/TE90Eg3nWn16537X3dAbcyp2u+wpcbfSWnBGBj1+k8bjI9ZaVDstwoYDd6Gd0/ed
         acEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329687; x=1797934487; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        b=nVJQv/QhVI9nq5sXl/unsyQC4XFzDcRxIU+9J5ReF85l+B1jbhjMEhDPrNvsoUIEiV
         /REK7lR+ExvQrmabEHYwmHsQgekShQwvdLvK4/3woEtsJzCDZVjce+cPJI/0AMDK/3mF
         llMCbD0+yi96z7rhN+tGeXmKSgjabfcYy9ZGhUE44g4w4wvFN4UOZuVemRyGgkP6egqr
         XvsknsXs4Em1UnOeoemVZmYW2c5SgqJfHYPedio/nx/b6AdDjlF9b8bCAcz5tdWSTTRr
         +49/Q5aV0FplOkj5SNDn80QTnonlmsDuaQRCLjQn3c+cfN67FCFXBQZBC84x12y154EW
         ijAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329687; x=1797934487;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        b=lQulWhHOnsFDXa/Pba6zemOFHKY457wuYz6g9L8Yq7n8FteQb0mhZlwGs1kt0iFOwZ
         8xm8AhSvH7sWt37ACcL9Oio/wlWLSCWsFcxP94r6Irt/9orf346zBCFGoxLF76xqoa6X
         t/zoKGqJCqTnrwjoKNdw9s5SzA+58oaZR7wyRmJCKQXIExyKtcsK3FCCG0s+WxVJmatm
         +nx8qyX10+ai+L77dyVaUIBfzX5fFZJBsNT46/2yBEcojyU3pP6EZnD15/X2iItvL1qS
         E95cmYCI5jTvrZpxH1/zYQVHs6qAOdRc+RVGTn+hwpcj4C6ltgOe/bOXlCZXbN2fSVGT
         52Yg==
X-Forwarded-Encrypted: i=1; AL+hErH6N7axtgVgN+O3hE0RkLRtnj5O1ZL19FZLFXd6HltoTcOzf7vO9fvPbqp98IVI5P6UNg9nJlJlV8tR@vger.kernel.org
X-Gm-Message-State: AB4q+uHrw8aOdqMvt8URiTeGmlbzDR85Jg1je8ZrbcoVMoPUvUncXekP
	lfwGl0vUUAVmLVDRq9memYCcAMTH5+vg5x/HjW9paNIYjaPe1uYJRcHwqy9+JAQYoT4jVBUwQ6c
	49V1cFuLMwyYq+hP0HFLZ/tcc1mmtGpw=
X-Gm-Gg: AZFdTZfbTJrqGw/LshPZIM5Cxmf/K2OjnugqR/xsQlTvWR8Bx8ToqX8rf39gYkF85wQ
	RJeEifLT/5MSia65gEPclnPYKfs6YjzoetREzF4/UwpGB+E9CrlChqweIjK9Q+fQ3SRL05LmH3O
	mjnnx9e3ZGRm5Cke3iQovIQh/4/Pvo8RgVfltU/fJx9XWBk39zxQhiqZbuSj0JGSOLZaf2PYPr7
	L8n1XRaHXhFvLi9kUqkimnZhEFdKLfj2yAsemV6KaP3x5So8mzsqOO4ZH3XgR9kjUQDjycfgMyR
	v7pYDLL/8Z1Pyi4oEti+VA7bAPnhOHBd0yLUMXn1YCrxp1i6pikWrTvcKP+EhqL6VuDjSjRSlig
	oh+LGZQ1B+wCPA3uutijt0Mg9bJv+ISOjI2SvVZqiO8WW1EnrKoica8PaqMvIKjuiGbdrnh/AU5
	fpDz1Un3DXlNY2ZBHwp4mWBn8dJutN+vWrPdRNaBHSmPc9b6KQ+Igblj+CBMwTb5b+xyCfpIxe2
	ZSuc2wblSRw7T9Yd1Yeh9/7+Nyvt9iEHItKOdcjQw==
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr1864421d50.122.1797329687343; Tue, 15 Dec 2026
 02:14:47 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:46 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:19 -0800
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
 Tue, 15 Dec 2026 02:14:18 -0800
In-Reply-To: <sashiko-outbox-269632@kernel.org>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com> <sashiko-outbox-269632@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 04:14:46 -0600
X-Gm-Features: Aa3M54roR7N-lxrl0PmfnwsIXla7J99uB6dc426gEl_HlcVfbJUOUgIhjALp0SU
Message-ID: <CAKb52USUEJeEVrz-H9sQuii7ZYrnXbwLUBfLfjoj7t03MPB1ow@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can this hijack RX frames for non-OOB DSA switches bound to an MT7620
> conduit?

Thanks. ETH_P_XDSA alone does not identify the tagger. The integrated
switch uses a fixed tagger, so I have not reproduced this with a
different protocol on MT7620.

In the next revision the MAC tracks attached MTK_OOB user ports on
NETDEV_CHANGEUPPER under RTNL. Both RX and TX check the active port
mask. NAPI does not dereference DSA ports during detach.

> Could netif_keep_dst() be called under RTNL only when an OOB DSA switch
> binds in dsa_conduit_setup() instead?

I moved netif_keep_dst() to the OOB attach path. A standalone MAC
keeps its default until the first OOB attachment. The request stays
in effect after detach because other users may also need the dst.
The extra reference in skb_dst_force() depends on skb_dst_is_noref().
I have no standalone TX performance measurements.

On a WE826-T2 I unbound the switch, brought up the conduit and a
VLAN upper, then rebound the switch. Both connected user ports
passed traffic afterwards.

Thanks,
Gleb
