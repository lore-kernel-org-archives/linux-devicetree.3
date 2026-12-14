Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236019;
	b=tDEOh8MZTCaGP64j28Ak0ybu7OhPHX8jk4Bm4uZoXBWcfn7B9Pf6uqI6hWGrbFVPTbBf
	 8zuU1hP9lmg1AzeIiC5TOtiltPQ/RAmbKPn9lQ4TO0RL9fL68iPaM8wNYM10KXyz5rf9N
	 F+1FUM5ebwhNR6k27GORsUzlaB/nVPGiPbOFoTJkAsZjIpzNVojCTkb/zRDyyfa54a1bf
	 g6oCpBH8c4ODv/kd29MkLDFwAho5iqVUVqk6HwZOwerSKdDHNSSfuYWOU8nUpynYsDowU
	 7xGsgEw41KDCmlskkRYhBLB0Z+L4qXTPIHnX8Zzmy47B2AsUQAcHEWerIiTMv9jdnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236019;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=xGWWoYRbFYXqTinlFDdnAOJ1opuU6OzSjxtYLyQ2O4M=;
	b=OIrwZmclOne4NkPPbRc7vP+3eWCFbLiqoX74DiDO0Uthh+VXiwuU7co1z+c7LBPYUbj4
	 04ez8frm4WnCF9y9BNsQdMts2KbUPJC1NEt9CB1iTWyK5N29VABcgTuFRK3CVKXBjIruG
	 AdoW9OrE6MRD4ziIo+raO6o+e+rUJ7I3oto3apeySixoI4u/psQ0dhxBR59hyWEDepwg7
	 v8an5fvc5qReEDd+pHgPQ3J8APc5jaUlSUlPyWstxrFX1xbHz9L/6QQOwdGurRg/ZdMXT
	 ypkrbbogBF4x8KK+wueTV8smjwjMZpaNckfnUowuHEnJnUpC6LK8tmOANcUirVrclwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=I9zoFhh3;
	arc=none smtp.remote-ip=62.149.156.41
Received: from smtpcmd0641.aruba.it (smtpcmd0641.aruba.it [62.149.156.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF18606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF18606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=I9zoFhh3
Received: from DELL-MOBILE03.ad.smart.it ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id d1BZxpIQ4NNN9d1BZxT9RQ; Mon, 14 Dec 2026 09:13:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1797236010; bh=cQEU4hdWHpcQuP6zXC5kK9p5ZdhwckVVuNbtvRcqEjU=;
	h=Date:From:To:Subject:MIME-Version:Content-Type;
	b=I9zoFhh3B3++dcevtCIpx2LKuCtblY1q0p1VuLm94HX6OV0sUi0Ghi7voGIJscBdz
	 Q0W43mPIwiKJKy9I9SNGVN4sxCQAZxl74zo9aH+Ln/4qZNP4sy1orORLp9SoAiITOd
	 p3QAELd76Gx553r+T1Jj4Y+JSTm8AiYMnPuPfX94CjSSN2khuhpMYt/AVx+s1ano2M
	 MtJE8XCbuxRxHUQW8E8sVyXmab0/bTQTpNh5Hde9ot9Ypexrz905BBYW42T2Zbbxwx
	 oH6oo6P2JiXH9NoDuFKOh/Iml+GIfr7PNwcsbO+lg5AezgImwadGKOLDiU32UKHJc+
	 yzaZl0UZezyjw==
Date: Mon, 14 Dec 2026 09:13:28 +0100
From: Alessio Ferri <alessio.ferri@mythread.it>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: anand.gore@broadcom.com, arend.vanspriel@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, brcm80211-dev-list.pdl@broadcom.com,
 brcm80211@lists.linux.dev, conor+dt@kernel.org, devicetree@vger.kernel.org,
 florian.fainelli@broadcom.com, johannes@sipsolutions.net,
 krzk+dt@kernel.org, kursad.oney@broadcom.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-wireless@vger.kernel.org, robh@kernel.org,
 ulfh@kernel.org, william.zhang@broadcom.com, zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
Message-ID: <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
In-Reply-To: <20261214072724.2754410-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
	<20261213165920.492db17b@fedora>
	<20261214072724.2754410-1-wafgo01@gmail.com>
X-Mailer: Claws Mail 4.2.0 (GTK 3.24.41; x86_64-pc-linux-gnu)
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
Content-Transfer-Encoding: quoted-printable
X-CMAE-Envelope: MS4xfLGZKuNJtpdx0T6R49H+ZRwavbJjQ08lU8EtTxI9jm4eC+L4YGUtnStk6F9PkitUj3X/OuzfB5I3GlDw7vzxHNNJnmrFoaY9NZXRgKZVku41Y1LnGdlF
 wYaRi4XfT/u+DNYjzwopNW/SSRkeY5ER3JZcj5QhaOvXqv5ItAFR67Uw5bwSgGMVCkWmwTP8q114923AI5Hxvunw9xgY5kb2xumqHkW4LirGmXKuW59t3t8F
 SWj42evtI9KoKBO0pvrHEn+xJGfmFWVxrMrAU99xnT/1JVRCk/u1eaTfQKUnYEl4tecBSASWmLYIa1cKze62Z6uoGLsb0bsF7B5Kw2qTVrrE2wcBt/o+bTV6
 Sgj6gj+2tUZ7fv1dt5gz6cn6PGcHTUmxkJ3kCnCnARpNunSJfcrRGStuvvMTkChMtjv9AZYidZL2BQ+b5BrZHp7pF2SO+G5FrXAn7Mps6e7iI4tXt0oEske9
 FPhvruMvP7rXUvGmgU+Ev1muMEelM9MHvuUr6SzVNxBpcQK5GcknuoufV41JAOIUsLxx14hDTf/JEAFIs4P5nrpBhdu4hGwTi0S7TigLF3BiQhCBOS11O0Ab
 CClVNEbQFOMwipkLPFe5UcXe3oetyBTUm96qAryvLV1+rytNdCWATXox2mbVorlM5lvykNavkhFfPa7p4AIWMibNidugKRCGdg/QAYepdxXTHUNOhJbKWsGA
 d2K1/T6NVcCzP9WnzaK84sYV+kXDQfo5vzPlkLyp7kK1zU3eOhAb7T5ifTl/I1mlUmeeR6hE35I3ukyx8+XsBeHd4wPzwoAMRxNMkav0/siKMY0sA9KbL7fJ
 0/eUqo9U+DC/3NZwtOEyqpu/I0Xh49uLvZ8/XS+IAhPku4z38H6aL06sHyOCOG4TakUCRwhR3WFxW+U9zwGY0Bhuv/09GEdItIRR1+XYL7yMrPsx/di9jf+H
 vY7dng==

On Mon, 14 Dec 2026 08:27:21 +0100
Wadim Mueller <wafgo01@gmail.com> wrote:

> Hi Alessio,
>=20
> On Sun, 13 Dec 2026 16:59:20 +0100, Alessio Ferri wrote:
> > if you share a mmio trace (or a mmio-like trace) from the
> > proprietary wl with me plus your nvram, I can try to generate the
> > proper calibration code, so it will actually works on other
> > devices. =20
>=20
> Thanks, this sounds very useful. Before I collect data, some
> questions:
>=20
> - What exactly do you need in the trace? Every register write in order
>   (addr, value, read or write) from wl load up to "radio up", and
> again for one channel change? Or also the PHY table and radio accesses
>   (they go through indirect address/data registers)?

=46rom insmod wl to wl up with bss out, some rounds of perical, and wl
down.

> - How did you trace on bcm4352/4360? I guess mmiotrace on x86 with
>   PCIe. Here the d11 cores are inside an ARM SoC and wl.ko is a closed
>   module for a 4.1 kernel, so there is no mmiotrace. I would need to
>   hook the vendor register accessors myself. If you have a tool for
>   this, please tell me.

No, I piled up hacks until I had a working mmio tracer for northstar
routers and bmips routers. I don't have desktop bcm4360 or bcm4352.

https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-t=
rap

Probably need some adapting for kernel 4.1, because I did it for kernel
4.4, but I can help you.

> - Today I have register, PHY table and radio dumps of the running
>   vendor driver after init and per channel, not a write trace. Is this
>   already enough for a first step?

Not enough, I need to recreate a virtual chip that wl can drive.=20
I have a virtual D11 core interpreter. For northstar I created a
virtual wifi chip from the traces, I'll create an equivalent from
your board and trace, then proceed to change one read that wl does at
time, observe the change in output and diff against the "baseline"
(your original mmio trace in this case). I scripted this already, so it
is automated, I can let it run on my PC for an hour or two and it
generates output.tsv. Output tsv can be used to fit the formulas and
find masks, polls, and so on, without ever looking at wl code. In fact,
I never look at wl code and was able to fix a large number of broadcom
wifi chips already.

https://github.com/aleferri/b43-tools/tree/vchip

> - Which NVRAM values do you use? I can send the WLAN related part
>   (pa*, rxgains, tssi, etc.) off-list, without secrets.

Which kind of secrets your nvram contains? I plant all values on the
fake router board for wl to read them.

>=20
> And where is your code for bcm4352/4360, so I can see how you turn
> the trace into calibration code?

https://github.com/aleferri/b43-next

Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
initial AX support, using some of the tools I described.

>=20
> Thanks,
> Wadim

