Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053517;
	b=zQFtXCYQNM38Di3l+WlTnu/K2k/WwxmlIfyuqrgxGOfuKDS3q7QEI/FEnyhmNR7/7pTY
	 eh89+3z9I/fJxnASHwFWqPdv2OqERyaxuxffl1R2GZBVYBj4uteww4j7enEGUjcw3YPon
	 QYVuuNusXHv8NYDrGmG0Mc9ChAG7xWp+zKr9k6pu5U5SA9jQ2IXdXC3ykjMgjurs3uM6n
	 aaig2O+T8dye5ESW2g9dCN3qmMrj6+3hasOoOE1NQlNJUlHISZjemcvvOVp01Blm06xdt
	 JcxrHq3xAw7V0rB9o2ZZgrhqNBo/79xLqVIObESXpPkWgtKQdZ9DFyp9ykKbDuEziKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053517;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=csEuybKa+0CA6qQoULDiSZMbk0ytQ9pTY2m7USt/e+Q=;
	b=j/5YCcye4mYCsnpVjRd6RdEtnbaVqH5KdkjlHkkJYMX/HhVaTvM3mXkiAtHee+7+yr/v
	 NPGdFWlQozytFcz9AIu/t/DZKyjTZPoRRg9gp22EaP5Lx6+ZNFD+NOojeFigYGosHvnOp
	 ZgKuzcIc8qwtvw1iFNq3KOe32UkQijVIeRzguvWfz5TFmooJWUGfUPyVHOGG8FY4P400m
	 tvlr7XrzalLL/myV/nmdAWDfdRKWfa5jCWaRL5IU5WOeaYidac54pQtexTZ292zTZjsFb
	 uS5842eC1o4b85mzx8dO3xJ0KSZqI0CCUSzbb8Yu84Kd4EKIc20fliVOvxPYLz/A18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dfx1VRBf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AqhMCw0l;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A219606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A219606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dfx1VRBf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AqhMCw0l
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 68826138066A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:45:16 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 10:45:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796053511;
	 x=1796057111; bh=csEuybKa+0CA6qQoULDiSZMbk0ytQ9pTY2m7USt/e+Q=; b=
	dfx1VRBfFVb70t/ZH2H7dCV9soKyc0H7eFL52vrqmXJFl6JpOstD5MEw75cXwkdz
	T+IjHdNkYAPllnMRenPg/vFmoHczE15PCfJVWykOoOLvMxVXYgBkoOMwmNaURUKF
	k0mVoEvNZduUIlxTSJpfTZSSctzu9VdhkKNYcIk3/JtJF/8RBRP1VtGsAZ8DoI7T
	VyFGIxK/sdkTuMGG0MIoUZySxZezStDHHsI3XUmFsBX2taJtQ8c//bJWCdZLHw6n
	DjKHH27jMrGwK9tvPMh6LJ/GcjbSJSHqbSn8lVpFl6Eg8znPUfhPZgaU40FF3F/l
	ccYvb6jd2kViX3v543yYIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796053511; x=
	1796057111; bh=csEuybKa+0CA6qQoULDiSZMbk0ytQ9pTY2m7USt/e+Q=; b=A
	qhMCw0lkCpFF0o4Uazuwden5NqBHb2wD/ZmxtVaAo0bx0xvYgHwRUxPS5UkQxB53
	GITrDklYk/amxtKgSistDDPtfa/De6pIYZLNhiF8uYDAJ8G20/NYkiWktUkRq5w7
	nyFZkoVws+QAjjloqnWARbfY/XE3ZEQnn4ZL0RumTGiok4fUzZ2mFq7k3sJ0oVrb
	k70uUE8Yfv/uqgA1qvkhmzn6tQIDo3CTP3MBGlypwoNBCg/ZwxAvbAsMJ3zrwIyb
	AQuudMBiGFrQK9EE5RZewjcIM8ka97jGB6MSMSZcT8M9/RRMz+5WlvN3VSMxofKs
	OuZhukurK+rGD5PgyyODQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796053511; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:AyYSrk/9OBmXyjPeWTZDfjCwhscDeb9TU8nvwYsCuU2JvTq
	EbVSc4627ygmRpUwwKdSJNKFuvp6RDQ1niQA5xZwauTH5ulNY3e5FbNSazla98Z+
	1i5HYeljcae45b5zaFqU9sb4mo6jFf8mABBynCMAO9TXsw0XwC4MV1sEPYpcUq3K
	ec+T158hmIVR4Di0St1YrOLvDZmPjS9GmJY41Gki+lyuCEe+O7Ic93ejMTIP5gUb
	rTfTtjR9kiy4yGTOL40v7YrqgZMoLgX6Kh7C/tcqLr5bDJEAOsElnSRyH9cYK5v3
	SuAVdDsaWUzbZAT3yHONAwEPhqLxfjGtNMI53Eg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QQS7Vqji+HNAoyXqzWbOZpYhXQ8tjNiRR+mmPhTWlw0=:sokBWm+qjjCU1L0NRnFGjFhmyDWlO2Ra+m30ARMlz/4=;
X-ME-Sender: <xms:BZoNazaPZOwzscnyt6JU0rHWa9CR_t97YdHgkM7Ji3JEtimVHI_1tg>
    <xme:BZoNa9NR0rQeYjHvCLt5sdoLzuJc8kyTBqFcJOvDhvCktF91RkKwSBIRpJzbMOpRG
    fFL8jAnyKbSCpPr4mRe1A1aACUe63M08CEe0ZnhPslzSit2jZSSAvk>
X-ME-Proxy-Cause: dmFkZTGwnQeQ4nOXXqtm3HWhR8CPn+F8++oYJ8M2287ULkS+j5K+D2MBCDwzNJknChAxVr
    l2cxiO3zEdDFexOU009JvoeyE6SC9jKoD0haEJuKjIgtzc24zN6j2j6TC3COpgnbBUgrFU
    mWy9hnyFJMcyhmrxV402eZ0iVRncVSt4HBP+ZJSR6DXQPEu1/uwOxqsoZICIrQw4SsOnlB
    98DXwI4YhWNLhusHTSalcT2klCvbuUq+Xn6UYNBc6vv2UkOkPi7TkFiifgBfGVkdHkXsIR
    JULmXHEg0NgwM9CLSnLQ0O4wt28IPRGkhcr9CYuK54mZcRc5Z7eaG9C+zm785VlaOWzyt3
    bS0Oq1A96rdeTxo3I+Tjw/1GlKCr5qqAsfeSp9nRbLt4sxbMhefmprxBYRsSxjFkV0Xe+r
    c3PV6MEaoqiq+Pg6/0Vz8T4QGG3wJO1lpiTJWiLpZyxUGvtS+o0TcytvJZLqs1UY1QgqT3
    BQmSu9CMYv7WCoJG4J5J6FJxJhZlm4fXbqrvmq+nZBnx6UXgrcKYCgwFn56WqMRhmFNbF0
    ZTNJxdC1CYu2jes8a/+RPiKni6yZ6MEaDnIJ9o0tsK6T86gWr29QmFjp3QqOTx2Hi7oSJm
    LN1J7y7ZFb91bUx4dxmOdsfis49SJXVfUVmU71XPCOtFuF9CRTKxVrmgHmSQ
X-ME-Proxy: <xmx:BpoNa1984aWV3u5ABKhy_lTBskl0p-sjGHOt_63I8RII5Y94Sh3bkg>
    <xmx:BpoNa7SLAXPvqRKhJ3rsbrOq7V4GxYGLKGyiBEyvIpoy86W1V1J3hw>
    <xmx:BpoNayTKpoP5SLw_CXIk37E1YGrXPyXayAU8apeP0kQQwF_YdWcT1Q>
    <xmx:BpoNa_46z6NY-8tiRPW5Zte2Jhx_Rr3uiLM5z-s_FEi3JOPviNA93Q>
    <xmx:B5oNa5D5FczUoY1hrnuEL1ZC0S_AHnJxxeM06FsBJcssDJNR1-9Vhyrj>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 07A67F8009C; Mon, 30 Nov 2026 10:45:09 -0500 (EST)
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
X-ThreadId: AfpHIwylh7nw
Date: Mon, 30 Nov 2026 16:44:48 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Fabrizio Castro" <fabrizio.castro.jz@renesas.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <4c5711c2-a048-4cd4-8b1e-3088cc308c01@app.fastmail.com>
In-Reply-To: 
 <20261130114635.2828952-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: 
 <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261130114635.2828952-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH v2 5/6] arm64: dts: renesas: r9a09g077: Drop GBETH filter
 properties
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 12:46, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
> discoverable from the MAC hardware feature registers of the GMAC IPs on
> RZ/T2H. The stmmac driver does not parse these properties for
> "snps,dwmac-5.20", and derives the number of perfect filter entries and
> hash table bins from the hardware feature registers instead.
>
> Drop the redundant properties. No functional change.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
