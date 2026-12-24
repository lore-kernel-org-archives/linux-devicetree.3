Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798092515;
	b=Vgj0xZApRjIzupxc7vtk6cWazX1q2QIwCYLuiVXHFZi5w4V7LfesbffIDqZtdtoJLZM6
	 YqtNwnP7QQxzE0gN5iFLR5bpgczaaAATMyqjGlfkHXqo4WxRdtd2tB2wbWqgJ0mVn9C12
	 3FHzKT/1/lZj3M4N21LB95/A9PMc9FM07VrBzdy/cvYO1x8GoGQtB+w6yWfhagwIVV+1W
	 IgjQOL9R5Q2MmNZTTI92aoJwHHbeUNipOkqi5jzOHR4d6zne+I2qYGp6WFTbDsdjkfEPu
	 Agfg7kv9aG09jBeABbZ0w7uecytnjTdhDLaRLYMAVFT3WpIrBjodWmAf4lPpqCGjayg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
	b=O9U3nUTdgyTCyRs6uBmZYoP9DG7zkJPPWYzQaNPHk7Z/gX4bM2DFUZS2Bs7P72ntrK6k
	 GkZfw1Ab+P6kOVCzhe4XfOtILAnieuwK4uiFFB0r3fuuFphs8NQEXKjvSRqIrHz7PAUiN
	 qdbckwSnDagfx3gxj5F9rIZ7LnOPucX7ggZ/n3AsYLMuvIegpau/2K7PwzPyTJOvptCPf
	 YpvofV0EzZ4sT4hxaElcEUdRoxkCAfJk/W6936kJ2h3ot55toF/DQMszd+EIODSFSaJO8
	 aDjGeX2XpQqt3UyO5anj9vteQSorDmLwhU595gIT8D+snqZFrDZTu1/3S35pGYEzZxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4B0606A333
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8665b03d4b5so2045543a34.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092514; cv=none;
        d=google.com; s=arc-20260327;
        b=S4piTcIJ76o4yB8nwh/cXVtXAWP2CUb0N5NnNR0j6s/0NUJXi3dSd84IttvhfKgONQ
         U+Ig7KXfCQu2KesnyrxjjZBBTssaLJXPea1zXM1DjDy0zcUQpSbOxSrmSUtbbjz1vzXD
         U9k54ndEZLiAyEr2BRECfCy02xoJotl3qaIo54ECkWlI9zzKRskDmYcaef01EMMH+9mI
         Tjl6zAmJS0EkHnvoKpEA1E5GNjCtr3en5TysNWxLJDvA4QZrZSrB6zxVDYjoJvDSA12I
         jUj8UAfctQSWFEIJ7gs2wwufW6OBrW4O4yHnW8Az1ImpGX9vAxntX2faqvrB1yQtILAK
         Gsgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        fh=kx6J/VqpsOpg43Uiih46+7y0XeaFgyu/oL0g8WlVLBI=;
        b=PPWhW3GjvVXz5Idn6GKmt+RY59+kH40nPqnw8GQVzMO6loqy1jiquNPXNLwWJsdXt8
         qkFzd15NCFL5pdcmivFpzo9ZEZf9uUes8aN/H2fSkfwnMFM4WWN2NF+UoqtAelzhO03G
         +m0/sa4PT5CIffbBqg4H+fFRJQAnTJ0qmVoCbx6E4IdpvtCwe62ZiKRsU7QTOAn3OMgX
         iW4dXIGCBYFRVa6osWIh4sHBvKQZibGdMLB5HtO2T8vZxxTn8uB8rldUHSQg3JhjVnT+
         /Ja5huf6Msb5M9BAzIDizCoQK8J5VaXaV9Cma79fSsmZgrEWu8iJRVuCtxhrKyreXcNN
         Yv8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092514; x=1798697314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=Ij2BzHbHQ/39sd2j8nU+lp1IilJMzE7ZhF8hVNctmU6Xn3R1XdB++Ju4JpbPn7RqeP
         BUoNqQBd8In2vHXWRD6bI0+6Pw8kmZE4Ziiz4Y5qjMkALmdbrFY8lRhRohJii4CnKo/G
         a1o+a3h+BtO2vETpFENCBpVx/tAebJr3eghA1957ksamRDPgSvfu7LMfmbZVHNXtPNpV
         coCisGdEfS0OJUEP7Y7ZzMktFT1KddYazYi9saMDBQePWvs1J3stImGNYECl9HUXHCU+
         SGpXYxRvbf/UUEF+JiPFEyUC9Adnykh4odQciejRE7dqf0Bbx+g+FD0T1hfreY1IGR67
         IvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092514; x=1798697314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=dRa0vDqYqbLU4ck54Me6UJiLqyds6pLKfQTHV0UMhGWyVL9ctqt/BSs4W823elXPju
         iD4TnDZJI+VuJQOe4shxXDDqtltVQbPp38fcREgd0eZFw0EMEbd8Ae7++vcCY6TpW84r
         9OYblW+/VsoMPys7KvI3APe/H3zB+WbAz0G76jyye59AhBZeH3Gf7Jp4TWm3t+fsrinI
         Do7kY+oBXugwZ8n7d0x+5q932HeHQynGVyqmT56B8mCqA7cL1BwoFYHXdy3D8plQcrlb
         QTkW6ErlJ6KhDcTB5y9tMJs4LHXF9gAM8kbEUA4qtgYtqO6J4HMEhYBfrvqfPiB01D2q
         8bPQ==
X-Forwarded-Encrypted: i=1; AL+hErH9FAnSpUj6F71eOnviANbgFhoxQ+GruTcbd6yiSNcIifkLv9yxRFr+Q0erG0jXawY5Huu+IhsO7DWD@vger.kernel.org
X-Gm-Message-State: AB4q+uEUJvdxTFscBlg+yws03ueh+66thkPjd4ffzmUZH7o20mrfxvb5
	VTKR4o7p1/27v1/1HopsrH/lWDV49XTx81Dws8wvjNge9S28DIYOPdfxeNs/FBHkokjjH0HWGOR
	c9saizR3LtC5wNlWX+9gqxygvo3D9g3c=
X-Gm-Gg: AZFdTZdXW+xYWKGL1lGIwSTgfrTLabOLjk/YN85p1BXwbWFmLHZgPgT0dfZvK4z5JAx
	Yf81n9gIJQGjNaiKJtxZT15S80SJTUFR7OeyDwMfsXNU1w9Cwk/Kzt7zF/lVDYbxa+AOwafJ1AQ
	8YdxxBFuFtkTzZ+pAxPv3e2ME2rDatNUHdB42plcYCkuuxtBthgXbNV/NZzp04sYgeMVK4fEKIY
	7gZb1yy7Hlg7Ti4UHrJCWPx7wOi0ZDsJcjPOizo8zgJtGE4ozp/zC7QZAUwp35H3PhE195BjeE+
	8cdI1Ejyyhlew5+OT7SVoxxVqLkwc+5rqj1Wsb5J4c4MR+A9U8wsoNmi9q6eqWESbecU+B4Y6gp
	Q+RCFixP99qzMPr+UJBY9BoFAukYgm47B/fVAVZAtsnhQHlUmL/1whc6aEORDQuPngC+57ppPKq
	4yentUZCs/0Gi2e9DAVBBvUT4MfR/ER8H6PdO03N0+eemcJPqkavnv
X-Received: by 2002:a05:6820:f026:b0:71a:ee96:b2e6 with SMTP id
 006d021491bc7-7395af6b37emr5819433eaf.0.1798092514405; Wed, 23 Dec 2026
 22:08:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
 <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
 <20261214104148.2958113-1-wafgo01@gmail.com>
In-Reply-To: <20261214104148.2958113-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 24 Dec 2026 14:07:58 +0800
X-Gm-Features: Aa3M54qt0-_7QZx3lJsuVKQ8t69c64D5uHBhzQp4H1iX7zE-gnH0eyyrRIrUUMU
Message-ID: <CABOQOSWQR3zWzkQp6xrx4=jVuVA4zY8rf=KnC37P=B6xxRC=oQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Alessio Ferri <alessio.ferri@mythread.it>, anand.gore@broadcom.com, 
	arend.vanspriel@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
	brcm80211-dev-list.pdl@broadcom.com, brcm80211@lists.linux.dev, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, 
	florian.fainelli@broadcom.com, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kursad.oney@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-wireless@vger.kernel.org, robh@kernel.org, ulfh@kernel.org, 
	william.zhang@broadcom.com, zajec5@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 18:41, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Alessio,
>
> (Cc Jie, see the b67 question at the end.)
>
> On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> > From insmod wl to wl up with bss out, some rounds of perical, and wl
> > down.
>
> Ok.
>
> > https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
> >
> > Probably need some adapting for kernel 4.1, because I did it for kernel
> > 4.4, but I can help you.
>
> Thanks, I will try the ARM build. What I see in the vendor 4.1 config
> for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
> no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
> through /dev/mem, but the module can read it from the kernel itself
> and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
> A32 emulator should fit. The d11 cores are not behind PCI, both slices
> sit on an embedded backplane, so I will use win_phys= with the two
> slice windows. I will report back when the self-test passes.
>
> > Not enough, I need to recreate a virtual chip that wl can drive.
>
> Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
> cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
> ucode). Would you model the SoC like your bcm4708 machine, or put the
> cores behind a fake PCI device? And does the PSM interpreter already
> handle the rev 130 ucode?
>
> > Which kind of secrets your nvram contains? I plant all values on the
> > fake router board for wl to read them.
>
> MAC addresses, the WPS PIN, the admin password and the old SSIDs with
> passphrases. I will replace these with dummy values and send you the
> rest as it is, off-list.
>
> > Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> > initial AX support, using some of the tools I described.
>
> I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
> the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
> much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
> similar" you wrote about? On which board did you test it, and how does
> it work today?
Yes this is the driver I mentioned. It works quite well, you can use
the b67-next from the b43-next repo. Throughput is quite good too.
It is the same chip, but I tested it on a RT-AX55, which looks like a
stripped down version of RT-AX56U without USB and smaller flash/RAM.

> Upstream will not take two drivers for the same core, and I do not
> want to compete with you. I would prefer to work on one driver
> together. I can test b67 on my RT-AX56U and compare with brcmax, if
> you tell me where the b67-bcma tree is. Then we can see what to keep
> from each.
The b67-bcma stuff should already be merged into the bcma-next in
b43-next, so you can either take it from there, or use your own set of
patches, which should work too.

> Thanks,
> Wadim
