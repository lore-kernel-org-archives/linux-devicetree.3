Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428260;
	b=Jm3zm2FL7TFftoWkwaAADB2x/zwKPLgiFEAvis+MNJcEbbFwpodVITO1IR5FpPJE2G5c
	 LyS197pEcgKSbSUPiTS948dN5jtMAjvxUoZLzxw665vXPL0xVw0u/lBxBWMDPA+x79cUP
	 uAU59L/PMbfb8jNETQA6sbiwu2xJd4w7nb29Kj9rNkbqH5RVzPHunHHkFz0iY541EWr3S
	 B9I9zjmcIGBtwjjeC1VqpLpiDZmCk4pogZ3s2ydo+e3c1QB6TT7FsHAds4Dl++i7x1/KS
	 l4aR5ddyXBUpB3Ku5GVeqCpMXHP7VAzZLKizA0kwOnsjLd/R+Q249tlnfbFQTUdZKig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428260;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QELY87hGa1mWO1MPszThbBCssKpIfMvgxWHAKUZ8hWk=;
	b=2xdLP4HZYT63aXwdeX4MTjzC60Wnf7WttXtQhNcKjA/cHwQ6nriuY/KOvqKWlGD5u9Tr
	 8e3JlL5hhdqpbN3znZ5Zb+5HXkUKCb7qxQT2lBXw9CY52kTaY8AIUyYs5mL6o86ZUHfeV
	 nJwKjvFzvN1K0uKi+xgvUWTVCYaebLsk93aToTL5tuE74ZjpV6LcLopOpfSHU8D52lyfG
	 yISCwOue/PRpjpc5a5xVTIsIIzU5X45YhqclMFRQ9wAydSKq19m5LPcAHB4t26CNbHonN
	 nquQ0GLgrSNda6x2xpd0uCuAjUY+GqZqiqULeObWk55j+93KpB5siTGnvG69pdq2S0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=cAy9Dr9k;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sTaBQ+7P;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3C8606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=cAy9Dr9k;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sTaBQ+7P
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B2EB61380314
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:37:38 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:37:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797428251;
	 x=1797431851; bh=QELY87hGa1mWO1MPszThbBCssKpIfMvgxWHAKUZ8hWk=; b=
	cAy9Dr9kLKepjxYdj0pvGWn2nEzYpTld0mTpms9ysH8f9Idyj9ls5LhIluiie0wI
	lmHecpK5wgJcHeLtw2ZcTMofqGuVE9AVDn7hZZs6ZXK4NQ1HlZtwu/8Jhrnfd+IV
	SLPHBPLrwnCyTo4EecPBw7gzdVd4FpoE9nHrvq7fhOOHAi2VGcqq2nBlvGxa9b5C
	VeRsm2clbJmQYSvXBguMBOP055ZdSYwp/3fp+MbZRBDK6r1UZGLzqX9CzxBQTi4t
	aI++GKocbNT1HlAarBWK7yKInP+YPzMIi87xrVb0YAF6d1Zxpr7hU40umRwbB3ut
	mzJZbUa07lEIK031CXbq8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797428251; x=
	1797431851; bh=QELY87hGa1mWO1MPszThbBCssKpIfMvgxWHAKUZ8hWk=; b=s
	TaBQ+7PN8VOpsp17/5wmJKdQPFxHrTuTzaSr3470Cuk4fQrT9khD8nQ97GBn52vo
	yZ5nS69RwzwmcKkBQaT99TZ9QatLDi+ZWmUkGL09gF551wf8NhaNDNNFmqn493NT
	x/UgTkQKpEL3YBFUz914IHMFM/ZyZ52NuyCCITjZQhq3CmU35StCgGE8o5Mwpp2u
	p392T8crph2v2tItBUvzoOBVPow3pWaQSqyke+tnsE6ZRYp+RFgQhK2HTgUCC7yp
	Zy7YlCeKKE9dAVWfVUsQAhswPF1abhGewRzMSxuwGW0RR6t1yUcSdEFtXLp56jml
	1CqsCSKcvYXVlmY8C/hGA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797428251; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:X2NT9VQO6n3d4I0+dSMD/MIGqJI3tTVUmWab58tUUlnyznO
	SvPs4//pfawVStI6CAfmf0RdTe1aRV/MdO0oS9OifIZBBY3nP4HBDW+waZfSjiir
	w5bHguFlCd9sZ1ZRKc9Fw7FQRk91xnUME4kxIRQBhWsUkN0fcZRnmFsM+kVOEhRS
	fTDUOpkujwFWrkcU7GAv5boTo4ngZd0c9ytCJdWKGGFBUHn8toMEIpmHz7wW+Nxp
	qDS6VcxEsJN8BvRqIiF/NDGTqSCRjRQqj4vd6Dya7yMKVsjEToWVNkwSB3YbJDXE
	JdJp3p+0qXzTk7KKLfthbajQY1ySPk3rg8lYT8A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UcxpZd1AAhLDXqlY/fVMtJtCHgEEXHmDbZaNm8Ngwk4=:jP9glQKZbt6GvbmXOEUw2PT8Z5SCL6XhFGPq87x7tyA=;
X-ME-Sender: <xms:FpQiazqJfksLfuECC-TG5YSrIzT3tmqtw3D_Cyr-dDcGpgPehV8SsQ>
    <xme:FpQia4ddMX3oFrf6MVTzdTFUqIEhw9OI0vOm1HY-ZtQgTMxHUsKdYYBvbSwz_a3BG
    QgBrWqQaed4dgjUNNI4oWA5FFU-fRKOWs8C39npQl8IPJlBNrfwQ8Zt>
X-ME-Proxy-Cause: dmFkZTG4EzQZVl/GyKusF//SgoDoPbLHypwUGQ0B+pbt9npyW+PVKOcBW6bPIHXmXxpTC3
    YXhXsPEysqjHXEH0pg3azYECeNSjRZxUYdtTTa8/EWgYxe8QYoQz7VwF3k0VeqEWGzPzBr
    M332mXRK41TIQIdjDYjV1Kc0aZf0ANeJrVLSjQc7hiMblUAuFSnCE6p9a7HmtM+SmNGU11
    tjN8onjAR4mJFLtOqNgkSApd/YTyscMpQlrZR08cYnnVM4en/7qcpC84YqsdD6WJEVGGQU
    7vupZ1rLmUopW21pR8Zg27L+WPz3iknLUSJ8xL5wWr0QIfmKyzObMy2PlVlPbnT7nOCPp3
    7OaaK56PS5U60Ctn6JJPX11fnqLOBB3N8SyFqwa/klwC6SsY1FX4ecC63Ek5P6gFBFSG3e
    13Xf3LVWfTs2YCtzP4uVoEC8j5qUOCOynwEn/T3XTmZZrtSVpVaQdsFoRVxzgV3lTIWc2I
    dsHLvajm5i/Wvxn6ic36ZpUsm3k551X/hqk3VpPWlJlQRURdecTfstbIBchsShfu5D0T2y
    MZHb2cyNFSp1Sl7zGuXiscYuILA8wvlaIOv4k+NOmlOFm4lZ+eoGTckVeIGRt6MKX/6R0E
    1ShHZq8obFKWcoQcyptPzyQNxzOCU01gQxev5KycYlVO8D0WwkA2p00Bitzg
X-ME-Proxy: <xmx:GZQiawN92Tyz0iyp12t-eTtbepNTnlQ_MRbAcmwy0CUcErwZMLHU8g>
    <xmx:GZQia_uH18R4a6Haf-KvEzKeuPumvU3Wthp8coRvs3ZPfTkvo3k9oQ>
    <xmx:GZQia1-H88O8bcg4OScCXvdzYHCrjOP2K7EqtIi0hjiTqEbOqYwGLg>
    <xmx:GZQia7GU_slb-J6qMiTQtR9EiWGP7IHtd7ltMHN5h3UDdZQjFHys3w>
    <xmx:G5Qia2yXGGLxHsZeojgVUZuHdbXzAn6SYG9Ztz9DF4mnOYUmRSS9eL2W>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 028D5F8009E; Wed, 16 Dec 2026 08:37:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AWB8NttvLJYw
Date: Wed, 16 Dec 2026 14:37:05 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Randolph Lin" <randolph@andestech.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>,
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Randolph Lin" <randolph.sklin@gmail.com>, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Mina Hui-Min Chou" <minachou@andestech.com>,
 "Conor Dooley" <conor@kernel.org>
Message-Id: <1d53535b-5498-442a-94ac-bcbce2de50a6@app.fastmail.com>
In-Reply-To: <20261210100008.3628967-3-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-3-randolph@andestech.com>
Subject: Re: [PATCH v3 02/16] cache: ax45mp_cache: rename AX45MP-specific identifiers
 to generic ANDES
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 10:59, Randolph Lin wrote:
> From: Mina Hui-Min Chou <minachou@andestech.com>
>
> The Andes cache driver is not limited to AX45MP; it can also be used
> with other Andes CPUs such as the A27L2. To prepare for SoC support
> (Allwinner V821 with an A27L2 CPU), rename all AX45MP-specific
> identifiers to use generic ANDES prefixes.
>
> This is a mechanical rename with no functional change:
> - Kconfig: AX45MP_L2_CACHE -> ANDES_LLCACHE
> - struct: ax45mp_priv -> andes_priv
> - macros: AX45MP_* -> ANDES_*
> - functions: ax45mp_cpu_* -> andes_cpu_*
>
> Update the Kconfig prompt and help text to match, and re-align the
> continuation lines affected by the shorter function names.
>
> Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>

>  drivers/soc/renesas/Kconfig  |   2 +-

Acked-by: Geert Uytterhoeven <geert+renesas@glider.be> # renesas

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
