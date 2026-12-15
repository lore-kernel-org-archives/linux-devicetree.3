Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342931;
	b=ACnSDE9vrO+wrdk+q5QcSeX0tCOo9sy2MMhiYFZK5ZYCTyd9hGD/81CD74rMFWCZ1QWz
	 MBrzPJXihkLZZg5OZuZQSNBldACmC6Gb9+Rc2Op0O/DsMQjTx1r+PEaIcOXTNPVvG/Ukn
	 /YpEtU5yi13h3V6EAe/bREkclKrMu5yMCnGHTqcngSPQk6sVXtjMIBLonpz19loYb6R4S
	 GKQAyKLp2NIRQvejNO3gtKyLQ8QVKmrO4q13qe4HZrTRenuF4GaoEm7XyBFgkB1R/5AD4
	 GSro8oJ91/+SV+S0t8559KvGosowP8XIkGcgG6J0S57c4oBnWjCaecL+H5Cbv0TMByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342931;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To;
	bh=OAX2WIS9ZxAWuXaIFMruRXuFEBATQIY+/JPLsD1WYkg=;
	b=xvbilsp+pjt4yQfogI2X+EbIjgCbjdsOydiPdEsUeOfUq3qu86nIJFhZpGCTShJOYya+
	 z4sE8Hz1RV+ndHEDAXDIo3lUePhl6dn9xMyDupND2iLtDvnccBPZqkec2qiRHxnMj/hIr
	 77nLnCnQRGVj6fL5wzFrusyBWLQwrGuS7bH71EDR6tS7LJEhIq1KdLB/cRaZW4UXtZKei
	 vBY/KZ1GZ2AnqrSYvKC3KZ1RJZiCPeAJpvudeHvnghXRIIo/Jo7G8z1GcLYyDj6kc8Jbs
	 InV6UhoMGIzMrXfnNoU7hjXZy9uyORxqyYOVhdnpSQ5kRnKkEExMBSQG/FQ6Hxcb9lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HJdTlmXv;
	arc=none smtp.remote-ip=91.218.175.218
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D31606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D31606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HJdTlmXv
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HHdAINh0LDYoNbb6qV4wehdfFi9MTrQ31EFet5qDWLs=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797342928; v=1; x=1797947728;
 b=HJdTlmXvaUVa6h1qYE50hyuhUW6Za1nxNAx8DnqoluBnu53TjmWPO5XHpCTSr+VRJTrvp7Nu
 Ye4IJNvRxdxjSW3qUOYCpF3TndaQ4B9D2Gmu6Gy97O6m4w2Fj59tk+4ZIPvN0EEo5AKFX08BZVE
 yO7b7AvzkZowXzp74q9ZoAclfGlMR3QjlL4DhbzYUll0+QbhGzF6MKIeQcKNTZA/UC8J8QwA9it
 EkO1K8nHYISqovn2Al0I6cWsq8Fx9Ew8by+2OqrpBAOrRfLiMPgbNLnZmOEOwmGXoUnKYkSwKl+
 J3m8Bc+khXIJ9GWClIJ8Ron2ARYn7Af1YZtbSr5EbGITA==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4599aed80137ba25;
	Tue, 15 Dec 2026 13:55:26 +0000
X-Mizu-Trace-ID: 4599aed80137ba25
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 14:55:24 +0100
Message-Id: <DNLCW4U78UQZ.1WZDPJMPHZIDH@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Freimut Diener"
 <f.diener@pengutronix.de>, <wens@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>, "Pengutronix Kernel Team"
 <kernel@pengutronix.de>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de> <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com> <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>

On Tue Dec 15, 2026 at 12:47 PM CET, Heiko St=C3=BCbner wrote:
> Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
>> On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengutr=
onix.de> wrote:
>> >
>> > Remove the DMA properties inherited from the SoC device tree
>> > to avoid unnecessary DMA setup for the designated serial console.
>> >
>> > UART2 is routed to the debug UART pins on the GPIO header of
>> > these boards and selected as the serial console via the
>> > stdout-path property in the chosen node.
>> >
>> > The 8250 driver deliberately disables DMA for kernel console
>> > ports, resulting in the following warning during boot on the
>> > ROCK 5T:
>> >
>> >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
>>=20
>> You are pushing the operating system's decision into the device tree.
>> Doesn't seem right.
>
> Yeah, the description is about a kernel-issue that is not hardware
> related.
>
> Also it seems nobody has reported that UART/DMA/flow-control issue  [0]
> for the RK3588, so it seems they also fixed that nowadays?

I may misunderstand it, but AFAIK the above kernel warning is always there
on all of my devices. At least when using ``console=3DttyS2,1500000n8`` in
my cmdline ... which is essentially always.
Never reported it as I thought it was expected.
