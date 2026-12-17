Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512169;
	b=QIAnz7Yl1ExLOfS9m1fuv2sBn4jkf2sj9PhO2La5npP2AJa1PIC1BAtuuRbWmpFS5G/8
	 64qvqBR3zHi0vYSG6Uih9Keb+qC3xyB6BXYhp3bB/IWhPH+KotE7ecYYwPH5SwbEBftvO
	 sr4C+MiZac3Qi5DqNSt84n733hdOXpTzyhO/QifS1UMnImsrTr5A3OP2dO7VC7q0U8Mjq
	 dgcUEMfljU9cRctsc934kb+ZwtZFmqkxcHUGBM4iu3uBMeL9SUEN0Xl0JvjdpuzK37iO7
	 R2HS1UwrebEG2WWKmBPCNBDKI3Q6Ytfn7MDUaW8IzWF6/BQRLnfXBBW2NU3cpWmAC3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
	b=HvLeM6beZ7kIIYeb1A4YqSXNlB3ZxEsscACDKOtsSALWnuawebA7FGZ+CJlb7uyYjb5Y
	 1yuR2385j0VR3iuktVWZEhfJhu6wck2+MHAiGusG6Cs4akji2DdTF5cbY/bFrOaolGzg3
	 +CEZcvjiHd/3eI4E/szZTYeM1XfJwcCT2MSvo3BTrg8NDIZ/jxVzPUs7OksXiSDkiaF38
	 bZQ++K+YGHDgZUjJXDWkiFg9uTMfN1vam3+dHJ1nQvy5coCPb1R3xo3/9hVFSO0Sg/c3T
	 tWVCfuGhu2RqXlhmiu9OMBVuEzLrxIBTZx4wrnc7E2enSVHajlFT8uF0lzMmtYC9Aqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSOQQWv+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81417606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81417606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSOQQWv+
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so7662551fa.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512168; cv=none;
        d=google.com; s=arc-20260327;
        b=aS0TFQh3NF1z0dUhC7v8pidetqPZ2IF6eZso65I2jebfuUAzXHfyXHx/ewgS04I9Dc
         6IUFbdqaOX/a00Wq3FDVHdoMzp9riaaZxZhmcng5vCQakl+AS65nnLAAfTEqz7Mn1nc9
         9v6AOvf9cej0NksedDjf+jXwlbgpkah+ZbWJe7MsNR8PPPM6aXXCh/SyfSUIwHAXGE28
         hMu7JIir2x8ICuX+OsONEQ4Xrpdi03AvHeksj1GDtgpG7eQuWcVOOkIaEOoPDnBq/5I2
         lqKmiF/tF0VjvBQN69JnWEpQj42Y5NYewz5et4P0tApKIee32MGz6Vh1JWxIOV/AetTp
         EY3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        fh=oUIG1OvT+zhAIUSIH6/hCDyegw9IkzNuQ3vPvN4qsXk=;
        b=dVt3QULSz15yI51lRJZesV5x3iQ9ZwC24b/ehYYnfLQatz6LEM/2SfHdmtEVpT+JP+
         lb5aSZStxFcdXNaG4puWS+KElR4XjGeLqtH73/6IWoo3gXC/R0lWGyWXRODdRMjgJCEC
         VpmJq/40HPlREsbq2opdY7SpIROmuxR2X3OOe0UDW8904Q3MIh6YigxJqx8RGyCbzawX
         6S8z1weJ59+LOgM0ULNLpR+m4k9Z7xmHNS7Pc63YJfqOzevY3Dj4uPg9Qoqla5sf1yjY
         PC/W/gnkYqxS4CWN9Cff/SCk9Hg99B968HXM/4+asVqit8wqduNsSx8A9YUW9V3ffXWB
         0Ykg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512168; x=1798116968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=PSOQQWv+l11+dQ8kEjt+GxczVi80Sw7SbNOKMT/4DE3BitkE0vpLhfmXi4RRQmeH5Z
         g/eroRyPq+GS6Rc0uWCAFV4EbtrjOcuQfu1Rl83jYMnatS0vacDg2Cc9p1iWZESzNBed
         V0k5j4BjRVZ5B/4/Dyv1Smzb4AMzGnkIPfKqb86evqG8nlkpglz3qkkdqA/2C4AO/sbz
         3hDop4U1iMg2LSyYUwf+IorjnVeHt3sMFkf4eRlK5y6DCuyY0u1b6i+3E8pmMo37t+va
         n9tPhYba2aPwGl2bRnOh6dntIzAMey06eLQXhshrwUeMIOUvPJxDxGuCPfNYlBxX03WH
         GTjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512168; x=1798116968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=NMf/zSVsxDydDa2gDY3qx1KMz82CK8nz/E7l4WcW1GpASoUTj0SbDGXvj6gv8GNmPo
         UYjmA5iDzk9fdqZVBEFkSb55ouYX3GacAJCa/ws+7RFnMfihb5ljlC9eGRTwtLiIqKQl
         T+Ccxcc5JpmLPs+v5/81eTuvuIBd6T9gfP73OKxhPHOBuzJfetztmpRri+62YIeNfDPU
         Q17/CPKwhEu8knM3c1KMBSSnGtB6RzizQRtW0IlBxu1MVP6hd3LmA8d/K7Jz/opFpWHn
         6x6M/N0K6AVxXk8TFcov4kmv1leCa9Wd3j7TY2qJeviSkGbgg2G9zLM+HbOcrRg+o5yj
         aoXA==
X-Forwarded-Encrypted: i=1; AL+hErHv6aF6ru1l58PiGJM4V0deGIZKZRG70k8u0htOiH59DS04oYXtJ9gQwzls6BODosnGGLCwQ3yRO7za@vger.kernel.org
X-Gm-Message-State: AB4q+uGNbdLHGrmD3qthAWyhpag0Hnqvc03ePZ4lk/u6YxdpNGBhNZrw
	98SaZcxarYxuNBTb4Sy1MQJKMDXHwKjyibrFilCeMox8L8de2VHrKB0VACqj/wlZSLIfGdPGzP9
	xWJcL3Pz/QUEqhtvgCMOUxMXWdNZM99Y=
X-Gm-Gg: AZFdTZcicMYaSxwNN+jNm/HaxhfPMRSauBBN8Ml1uRkWuGppmSI02Ma3L2pyNmImMIt
	ICyx9up30cmNYwbtym4d47QRpiJBJQqHO4+ZQM1Wv8rAAbED/2yinERMNj9vR+MpCRISWkiImS0
	B+q/giz2LDcPrYe0HhCDkxrDPNcS5AJGZDPbtWrjhNQKbHSiL0v/1PkHvWNZBZ4UVGMzjIqDYrz
	KTOR+ikJ/45IMqUoMWqIUMU/ik6xTpv+0YPZO1uuhh+V9pnsgH/x/ETOLIIW6hkANkdYskzo7Tz
	SgTU5EDsuSdlQGBSU0WxrZDqTCIlw+Az86fP4voGHP6TbrTSLoysQcGTPvyrGuGrR1CUZ5YtTBE
	MAoZwpfv6WYUVB8YzQRSKAgSMeCKJnnol9olTsln1uU2xpQN0yqQUrX6rRnYjAafaUTtsIrV0G6
	zryLbsBxdwR4LOnTwbLyL4VYB+hv6pM0GxWaVb5KH8cey8FuI=
X-Received: by 2002:a05:651c:2546:20b0:3ae:6f2b:6caa with SMTP id
 38308e7fff4ca-3bba5b02ce1mr3542291fa.11.1797512167582; Thu, 17 Dec 2026
 04:56:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
In-Reply-To: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 09:55:56 -0300
X-Gm-Features: Aa3M54q1j3MA0yApAKKU03xTAeU0IuwqXqRelVgACOYIc7MXp4quI89XAMq9ESs
Message-ID: <CAOMZO5ACcjg67RScwkk4DCvG6mG79zhaEn8V4TCObcU5oCTMoA@mail.gmail.com>
Subject: Re: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset
 timing on Concerto
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The Concerto boards hold both PHYs in reset for 100 ms and access
> them as soon as reset is released. Use the timing validated by
> Variscite for both PHYs: assert reset for 10 ms and wait 100 ms

Instead of saying " Use the timing validated by Variscite", a stronger
justification would be to add the reset timing requirements stated in
the Ethernet PHY datasheet.
