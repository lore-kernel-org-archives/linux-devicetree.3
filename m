Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798516011;
	b=ZiWVyeY6uuSpe9CVBdLVPP5UzqowrnNBjz+zQvkZGRiPlwmklT7itKsut5vnxUdEhi+r
	 5tolf/aZRXIhNcX8tzH66pG3Fq4VH6thtBRG1asIvY6d3n4xJmrDSBnpWMIAZXZ8BZ+QK
	 FoTSsxTWNtgi2TYu7sertnGqWCkfxtUZuPxvdhtymJyQCrhZWZtFIcvqNthmlTk3OFU8L
	 AjJST81pAfSVid6tDdBHNWXTxCJ9HP62zLY5NlIRR4TT+HDkLO9TT7iL7AJkIL94zpyH8
	 yCT/lnco3xqC6PtXOIlI61vse6QglPO/o7YBmwZWp/Og7Q3VByS8CwQRSub7Oe5go5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
	b=ydyG4EspRvrqIGLNMD38mbx6Z6K/6UVYoLrDUUMaeUanns4kTE1Ydyn8xRvqA5WPJ4sb
	 Ucft4ZWSxmjxNAl3TUwW2N0+UXy5n8EzPMknFyriMbQycJ2EQj0Dp3F/0cyJM4ozWhYHL
	 W39pgCYFUYCppKydLhF3JtNoFaPMSYXNEJgjn6MmLUDsWnkbiY+voLDT8TxIzA+8l8aIq
	 wapcMEDGdAqmBX8+Vf1AXDiZ7Dsbzmk6I+i6KSKxazvWGnDukaNNbOwEVbjIKz9tggtGS
	 sd/zOxISk8hf6q8dVxBark5wrOhTU6ZY5TMy+rITwwk+Uz7SxcV80nBReoSBMi/Jkxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjo0qO2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904D8606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjo0qO2T
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-731620c118cso2060132eaf.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:46:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798516010; cv=none;
        d=google.com; s=arc-20260327;
        b=iHTQPzcH7G1nKOcFcE9sxcJAmTx2XBTup8ehuQhwa11M7MgBiuXVbvyAhhQ7NqrwRP
         2ZoMIrZDcpKEcXJ/ITpds+OE3MrLoUd3KIq/8YiArCLm1Igenyj/e4rtQChxWWAjA+my
         eHW0yDUSHvmiDEjkoMFZRyc4SMzGiBfQVMOUBmEvkNWw2MOPQsY3wZWOXY8ZEGhhbfFz
         eXQM7H93DnX1PFvSPjhCwXdonCtJVOdeLwVA6KuMxmYzpst3W3GDQ+zHtIql7R4Od77b
         ZRPkgob+aKS/A86FlC69OAabsXGdvsb2N2w7/l+8/608AO9mqrFsiWnp2EMOGAs+i8z6
         w/xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        fh=TD7WZkJfymOoYxmW1dAcC7xFAcfxk6o2X00L7hiHFM0=;
        b=IlCU0xIj7zIblJIPH7D74lyaARCwahGWGb4+9orymP608dkl3/Xd3ACVWg6JkyvHJ+
         XzovZjEs0aKja/So1o6OzyRUEKSqqg/dU5rQ6jKeIRTcSb0k2pksl23LsMFskjPFbqev
         InhRS1KxNkmuj14ozVjW4FkR8+cYvR9+8V/l+MHsB7A2kMA7YTH3iY0ue9MlRf7qT+cH
         bIfmxirCwto7FvKr1HbbMcJTLNs8G9/V/L6VCzF1tbaLxMoxgxLjx4jzEWWSbhk5rYub
         9ALY7R5yvQaDEtp89aUodPznu+FbIcCswzhLe8a7WcUf6LOpTDcWj7S34Wm/V1851VvF
         ZrMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516010; x=1799120810; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=Pjo0qO2T9gtdH00cUFW/lZ+hMsx/PZtUO8ufJDpGQ3XJ8ou2oy6d50PzI0/nTDF8Kx
         QtKew6VMByfaOsSiMABDZ0FUsbajB6+fo4pU6Dm43cX7/zRKoj0A5UXokKWBl7VP1Sg2
         Jc+9W2/ndH7UChzAdJyvQz16hTs/fNV2VAa4l7KAP6/9Vz1X/PmLqlBPSRvnudWHLAfj
         7HnuYS3alPa7uzCIZ8yXjVv3z6Cqu4BlNv9VRBJuG7JdP9XCmxG1X3v7Ntdw8ZOly9f0
         E7gMr9pNNOvLtSY1l/gyZPDDmNk/uHYpA73W3QlXhUeTLF0qeD+Jh2951cw6pArxG1XP
         GA6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516010; x=1799120810;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=XcgBHSBVePivroc8SxTKoVa/4arodsDdaSkp3wbXhphdp2pBtXuPGkOVmNq2lQbvC1
         K85Kyh7IMWZc3Kw01w+Vog3AULTVKVGCvKRVFInbasWSWNnrFjyp44BlnUhGel3EdwL0
         MESkEvFSqnY981vMFmyswe12dMe5nco3iR+8HNYOYZfeMG/3ruZyHFXkkg42TLJGIYBh
         MtjhHY9P2SpkiIs0EBzib9vlDXfDr5VD6Op+3Y6wRe5hKygcFjfaizs3cST36S0MgT3G
         cIPmmQse5pq8dqtBraHB9zFo23kU8/QeD6uU9WtOQAVsRGSgOViTzmQcC3xPU8MQ8CSj
         dtow==
X-Forwarded-Encrypted: i=1; AL+hErGLl7k7h0phy6hv5K9zucoOWfe+zJU2c57boX6Ji6lmZXedWKfw5g1BldIaLZp6prST+Ml+gZz6eMcx@vger.kernel.org
X-Gm-Message-State: AB4q+uHV8t5d9X1oCgtuQPoBY3Wmcwq29TmGsGFLlmNvly867jkBEdjC
	YtJohYDmXpP9tdwlaaGpeSQKeZ//3oIL1EUK73FMOzMNF1X1/rL8XgUJ2nECi6FUXo2UHRYZe3B
	Fe78qwu+/n4W+2B0P9HMuaJwvC9M/qEa/L89fKcg=
X-Gm-Gg: AZFdTZegmMv5Yx8rWvK80OGmqsVXM+qYroj3Ni+ODqxIC5HzcYoO9NLn4vTYjW9Vuok
	XdSj5l0Db4DK5la9ySffrz6OYLEIFkDFKJ7v9A+NUg7wBr2ZxUjnvdCbRBvTsLOB2syljV4h66v
	M1K93BxDislMffjCl/kA+30FOjo+kZNdYPFO7jkj5FWYCDijjNX8sHABRJenjFWxa+GJhF2Tj9c
	prAfjerSn3/ayBj25QlEhFwnwdIGNMP4U8sXfibf+7z1/VC2FT4k8rZKEmL/tC4E2RtsK32O5fa
	IBWeK+r8WK8O9yqRbh0BN+OreoFalhvONJ1+9vg74pmGz/u1B1pvXEV5hIRhedYMaaQJfOAjkYm
	2I/zT3X3nX9AkCUrohDv4KahhGhfz6tqTHK0o12x2GEntQ2MMXxrc0Ap/
X-Received: by 2002:a05:6820:5711:10b0:715:21d1:b81 with SMTP id
 006d021491bc7-73ac85476c4mr11736938eaf.80.1798516010464; Mon, 28 Dec 2026
 19:46:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:46:47 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
 <20261228-deft-neon-cuscus-84ef8c@quoll> <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Mon, 28 Dec 2026 22:46:47 -0500
X-Gm-Features: Aa3M54pyi9Q_50Gf2upS_IHq7WU9EAKoXHWSIvWXOl_AtxVaxSvtcyvee9YrL6Y
Message-ID: <CANiBRxc_UueC=EJP=eQG9c34b_+93MeO8+PVKJJoAhVvjZDvfA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
To: krzk@kernel.org
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

Sorry about the confusing wording in my previous replies. I didn't
review some of the AI-assisted text carefully enough before sending
it.

I've gone back to the stock G9209 kernel and DTBs. You're right that
the missing gate in the downstream clock driver doesn't tell us
whether SFR0 has its own clock.

I could identify the DMAC and SRAMC gates, but not the SFR0 clock. I
also found that the downstream driver enables DMAC before all three
resets (MEM, I2S and DMA), not just the DMA reset as described in v2.

Does anyone have an Exynos7420 TRM or a CMU_AUD/LPASS clock diagram
they can share? In particular, I'd like to find out which clock feeds
SFR0 and whether the LPASS reset logic itself needs the DMAC clock or
only the PL330 does.

I'll hold off on v3 until I can clarify these points.

Thanks,
Jiang Tianyou

On Mon, 28 Dec 2026 08:40:35 +0100, Krzysztof Kozlowski <krzk@kernel.org> wrote:
> On 28/12/2026 08:36, Krzysztof Kozlowski wrote:
> > On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
> >> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
> >> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
> >> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
> >> without reading a version register) retains both the LPASS TOP
> >> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
> >> exynos7420.dtsi and sound/soc/samsung/lpass.c.
> >>
> >> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
> >
> > I do not see how you kept sfr0_ctrl untouched. Or what is this even
> > about. Your new device does not have sfr0_ctrl, so are you speaking
> > about existing device? But how could you even touch existing binding?
> >
> > Sorry, this does not go to the right direction and LLM gives you all the
> > time wrong hints.
> >
> >> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
> >> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
> >> 3320-3332 declares the enum entry without a gate). For Exynos7420,
> >
> > Drivers are irrelevant. You describe here hardware.
> >
> >> describe the sramc clock and the reset-only dmac clock (briefly
> >> enabled around the DMA software reset pulse so ADMA can clock-gate
> >> independently afterward) and provide a full example with power-domains
> >> and child nodes. The example uses literal clock IDs corresponding to
> >> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
> >> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
> >> validates standalone.
> >
> > I understand nothing from entire commit msg.
>
> And to be clear: whatever you claim here that Exynos7420 does not have
> SFR0 is not true. It has. Its address space is almost the same as
> Exynos5433, so SFR exists and it has the same or almost the same
> register layout as Exynos5433. Exynos7420 comes additionally with two
> watchdogs, sysreg and VIC.
>
> Best regards,
> Krzysztof
