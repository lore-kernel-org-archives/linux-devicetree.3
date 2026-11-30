Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072089;
	b=4Aks6MwNAjjkYaaQhgtml4GnelvQUzHRThE5n4Q6Wd9qvzxiv4Ojg1FFtIpoofMdxGee
	 9o5GBXOksh+X0XG7QcdDL9lsvpNI8mKaUTiiKEjYyK9Sm4sevtih2+5rqALc3wRH8l99/
	 Aa9pW7q1SWCgZdinuuKw1/i7HF7IRj3+nXzD35KCYAAUDF3aSdJ1dW9VspgonfmX9pyE9
	 UcFtfPncHxNMQv7Ay8kZTDuHofd7uyG4dnnkfkmypa3fjzu9c8zR5OglIQ69kouAo9Q7a
	 LhIuXcweskhQDQbqASyG1hOvgM41pC8Ja+5paxgh3igPMGiFQzl0l/pco65YZyJ+ERA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072089;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YWJSJbRfp8z0VQLw7PA20Lhj+ENdXZXvfRqkS7Bam1o=;
	b=SPln2zPS4ja0vKbFZnwOSV9RWi2JhAzL8oxCWgLYXCrPMJ9mBe7calQfjOR2NHwE7gj0
	 V/juFZb8ZaKnvtmMNE50W6+ZZLaJSWHbpjhd3CI0LAhYIcMM4ksQUR1OHbS71f5Hou1AH
	 2n8738o+IsjjPE6zXxdzLTDyCD7vcqCpDhg1CyhHBxZN3R/6tw5oaew7OcejD24Uu8HOi
	 qfxXvNpmVtNlOjdmzq958+gb4EMnKmWzrv2kpUtAr9Vxn8qMJQ6Cefxl5HOuwtdTO9yFv
	 ct9vmDAR2u+Rtia2FA0yvTVWzWKykWWukkKlDYTAFNieTgkPT0SexnSJD4l1dabw6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="JO+3S0Q/";
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBB8606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JO+3S0Q/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796072080; x=1796331280;
	bh=YWJSJbRfp8z0VQLw7PA20Lhj+ENdXZXvfRqkS7Bam1o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JO+3S0Q/EUnrmpMqvQvv+DOwtA1kM7XvkQsxxAzQcjoLRgp72OpEyl4H450Dc4oF1
	 wTK/I68Nlrf+t6pLXdGFhxHcgPo8BoCQNXspLi0VD8FYg9s94TR5WaaixlvXKI0brb
	 sAcAhjbKnYD39tQCqwi4ccUo+iZZBlnqpBTcrXwY53zPeSu24UylPM92wmG5zyqfeR
	 AqEQhThoEwhqJzmfsuV/NmDW3a5cahJbG75tQglaPGvyxMzx2hwdoeWEhC+ewAZ0Cx
	 Nr4Bnn28x27297HaoaW5xE5K0AKodJSR1W/Vu1VIqIcJaKfydMcvSJEi2/EndPwEnW
	 MkKdfBwIIZ1vA==
Date: Mon, 30 Nov 2026 20:54:33 +0000
To: Luca Leonardo Scorcia <l.scorcia@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: devnull+rva333.protonmail.com@kernel.org, andrew-ct.chen@mediatek.com, angelogioacchino.delregno@collabora.com, conor+dt@kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org, lala.lin@mediatek.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, robh@kernel.org, srini@kernel.org
Subject: Re: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Message-ID: <0YQSUvYlZ2tIsw0hevzRE_HpdAnZhwvROER8odrbAbMmzoSs40L2Ys2EQrCbGjoGj56yMS6mvXcu0YKJ0cw9ocmzoFwQjBcmvFdshzvFQNQ=@protonmail.com>
In-Reply-To: <20261130201147.439221-1-l.scorcia@gmail.com>
References: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com> <20261130201147.439221-1-l.scorcia@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: c2078076f376db405ac64e3fbb095ec3626a83e6
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Luca,

On Monday, November 30th, 2026 at 10:11 PM, Luca Leonardo Scorcia <l.scorci=
a@gmail.com> wrote:

> Hello, I am interested in this series as I have the same need to identify
> the cpu variant for OPPs on MT8167A/S/D.
>=20
> I have two questions:
>=20
> 1. Is post-processing really needed?

Yes.

> It seems that nvmem cells can use
> the bits property to retrieve only the necessary bits from the cell, e.g.=
:
>=20
>   cpu_speed_bin: cpu-speed-bin@40 {
>     reg =3D <0x40 0x4>;
>     bits =3D <0 2>;
>   };
>
> To me this seems more intuitive than driver-based post-processing and
> is already supported by device tree syntax. I did a quick test and it
> seems to work, but I'm sure there's some step that I'm missing.

I guess you're missing how this links with OPP tables. In short, there's
opp-supported-hw property, which expects a *bitmask*.

Let's assume the mt8167 A/S/D is 0 (the worst), 1 (medium) and 2 (the
best) in the efuse. There's e.g. 16 OPPs, some of them are shared for
worst and medium, and some are exclusive to the best. If we simply take
raw numbers, we can't create a bitmask.

That's why there's post-processing - we apply BIT (so 1 << n) to
the raw number, so we can have opp-supported-hw =3D <0x03> (after
post-processing: BIT(0) and BIT(1) =3D 3) for the shared opp, and
opp-supported-hw =3D <0x04> for best-tier OPP.
(note you can also mix BIT(1) and BIT(2) to exclude the worst speedbin).

> 2. Am I correct in saying that at the moment there is no upstream support
> for nvmem-cells references in the operating-points-v2 OPPs? How do you
> plan to connect your new cpu-speedbin support to OPPs?

There's generic nvmem-cells and nvmem-cell-names =3D "speed_grade" for
device_type =3D "cpu". I've posted series for mediatek-cpufreq driver
support some time ago [1], but it's blocked by this one.

If you want to look at more complex example regarding speedbins
and maybe pick some patches (note they're not very upstream ready),
you can take a look at mt6768 fork [2].

[1] https://lore.kernel.org/linux-mediatek/20260923-6572-cpufreq-v1-1-41f7a=
f6d6d1a@protonmail.com/
[2] https://github.com/mt6768-mainline/linux

Best regards,
Roman
