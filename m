Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073547;
	b=q45GgPUnxa/oVaoPJQqtI1VR3Y3oLIo7WAmsI52Rp4I9RD9eLUzXRzTL+0QrkXpmDtte
	 qgTpxPFb1+wX7oqR1v5tLcLJMTRhYlfrhtKIPdjgmjyFxgpKkZdM3+U+b0Uu+woNWUkro
	 2/ty9W1dUsaKFzWwxvpIZSDXKC/aW0mVcyrkmxaEruricaNqIz6q7VrP4J7xxQzaQvaJ/
	 BWWSSRGdJOuHxbuKlXlXg1MOTbYIcNxrMjUrPH+fvspoiNqGU9lKSp83AdaG+jUdFOw+B
	 P3CjpoEs2RFhc+N/bccqjljIl/yBBiM37BbMlxLQ3NukltCAFpGe1Cm7vUsJJBfbj/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073547;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=;
	b=SqupvoheeVI6KMEiACFObHuzpqjmTLU1jf/uXotB4CuZK3096pCE3Pl9U/lwZgvhJrUQ
	 IpxmzOdy90gq3ruoP2nZJl3BF15CIefzpZDtdMMCajQfQUVnffLY187szTyaqKM8el4qt
	 BnQJEmm9BKDBjN3VDlQzQv0pbpMlHCTt5gpYsq7Bv7/hvFjkiJ6l0AYVS5Sf/gx/bhY5q
	 6fDym6/avJNNva+sr3Uc+4w2OkzfcnfgP1wj/cgr8kOZkrPmEota6jM9BSHD/KmW5UVUI
	 jbppGcN0RmVC4x3f1+BQWDQaMNY7HJrREC64MyBdfl8Xe0H9nGTaK/KAEbt9upduvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfydC4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0894C606A329
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfydC4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5169F1F00935
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073546;
	bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lcfydC4dfz2Fqb0RIGiCqyijUzcUZuXLeuNhT3ncjzMN9j2dD/GuSRAouvoZBGfTv
	 JUYn6IQpeLaFR9HUNIENy7GBdozuimpv56QAmorUDLw1vJrlmRxoaapQzKoDHIzgwF
	 NlU4jfFAR2lF1XtAeD6T1FS5K45ROALC4elYzju7wj8034Pc2JJExqFsiaMm2B81mV
	 AU2W8T7WeQuR2QWkBttpp6js+KklqKTSy8CzWQIEEQ0KbIQpgfQoTPuI3hwYm/mIeH
	 s1jr14xQ7PGej4OjMdurgU5J/rHJO8SULUzaQvkGFFKqqkhZixK9SGqSL8Fc3WwEcA
	 m0QySIAozfmDw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adfed9a887so101550501fa.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:19:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+3hDLxgP9IBZbITiy7LYi2AoqwGdQjMtlg5UZlCWn9soKDNVR8/GUWIAsz9/Y09FZb8d7lYaGCGNU@vger.kernel.org
X-Gm-Message-State: APuU4Z++1YnclV6KIr09GcGRmsohA3dV2YgUK6CfWxpa90fhYUMANnLi
	GAXIaVGmhJzTk2eQw7WJFeTkMGeXiFV6fImjKhTQOYXEOBTP2wwUA0NpH3iNwvDLSyEJ2DhEUzG
	b+3/8cAAJx0aBI1zM1IAkHNeP1PUUMv0=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr4410575e87.63.1796073545090; Mon, 30 Nov 2026
 13:19:05 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110094339.749110-1-zhengping.zhang@airoha.com>
 <695991a0-ae67-4ce0-9b92-f191ae97a468@iopsys.eu> <CAD++jL=_q3SWsh6AW6PLOC=h-z-h-N8AcC8SRCPVKsbzEPktfg@mail.gmail.com>
 <av_rHJ5W-mq3UAZ3@mediatek.com>
In-Reply-To: <av_rHJ5W-mq3UAZ3@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:18:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
X-Gm-Features: Aa3M54pl1ovwhkQCjpXC8zG_GsWMv_zIw_MwExYHWUmzHmBdKT7JHmo_s_U3TM4
Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: airoha: configure GPIO muxes explicitly
 and fix pad mappings
To: Zhengping Zhang <zhengping.zhang@airoha.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, lorenzo@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, brgl@kernel.org, naseefkm@gmail.com, 
	benjamin.larsson@genexis.eu, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, lei.dong@airoha.com, ansuelsmth@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 7:39=E2=80=AFAM Zhengping Zhang
<zhengping.zhang@airoha.com> wrote:

> Thanks for the feedback. I investigated the formatting issues on my
> side, but have not yet been able to reproduce the problem.

Maybe something transient. Ignore it, fix the issues found by
Sashiko and others and repost the series. If b4 can work with
the series then so can I.

Yours,
Linus Walleij
