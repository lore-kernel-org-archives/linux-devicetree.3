Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310612;
	b=ooVBdxciVI6r+oANDOelVveQ5cCQHjvTzN4Zb6Rc1DtsIgHF5QvHI88DZ5GWMBbPCWa9
	 eGwi5msNCBrLF+GpsDTEiY/r//YnDOwjYeRpbw3mf7X0qoiJeKF5mEgI++J1gxenFgnGz
	 /QWAUlkfY7ouBsjvAgcCF2wL59YwHNJMUma/v1qVwprlrsxOBaWO0acCLYUM+8+Xp1Det
	 WLTRG/o/JCmJd4NplSPCPqZP+zK5lrV/qmlD3m7dnutk38gKyGXMV4szXzBcMw7FTt9bE
	 MFEcn1hXjUspF/dbUcxsJXfl8cFYcnpkiXNQAClfzgILkLCxj2kyEhXHTRg9JTWEAmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
	b=q+vp30bakLFmrNckfE+Ya6d6+E42LUqSIaNNE+WTIxYw9kXbJ1sDoSla6fnRPARNr9Qa
	 bQBOxwEPFcFRYg6TWrnIRpdV5ypBe7ASNc1fX5Hhb0EWZYvcVgNrrUzCfGZsNKu1XZxqY
	 h9xYj95CreOqHrI1R+kxMR8S5SB/tRLYdxNdj/3QcEkzCFTqu+v/a3sjhzEMWMKpfW8zg
	 69k9iSP5D7lCdcLXnx9o6HyBk+3/7oCOA+3o0ZiwRMeDp/z2QE/9tlAOkz7r4e64nrqkl
	 JQsPQcH2+zBE7Mh5SiD1kkBCmUXhAgC/GD3HHtmQ09KwfnL3su3LWia8k+hzPs3Enyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C0XcdrrG;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C646C606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C646C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C0XcdrrG
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a1623d0so1906541966b.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796310610; x=1796915410; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=C0XcdrrGecs6RgiPQTR9+R0vYa+vml5/3tK/mnrHv6flv+Uskf+frpboGm/K0anSa4
         CGMnGh8zGeKRCO/tYu/NwbmUVjrMEFVBF0ox2+wItfDzuhkG9uW0Gc9s0DuJCEoDgi8+
         7Hi8zkDtenMq2kuPdViv8ybHLDALk/Q1H0trAG2JO+KWGWitRK5lilr2HPvopWyhLZwR
         Xv+rwZ51C9Vv67Q2PfNVcdfxLGdcLzKbBlClCaQ/cton+FOEfINt4mtyyc6gYbam+Gqm
         a4quleqUrcEH46i7MHe/9pQyvXzaFhHQYwDZpJeKONFTMNAJD/CBAxzuyHbF9Z02uIu2
         Ni7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310610; x=1796915410;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=PgT4heiNHbsCWrw31BHUrRJDZZMrYZiWiJwq8S4YYu6/Uma2vSQj65dKRx6nsmnr2V
         73XBU11MHw6a5hLUBXIo9bjhR1If9b7oxoqaViNL4JoP6rp9xpYk9xpkzjmRt1GkiJHn
         kG1D8IIdd7/716OZiYrjXJzPDZx4vdCZLHefvLME/X00yN8QkNXLC3f4DoXYn5srZ9qV
         WCxWg8aA9KLziAjUYE3+WUuUPZltwF3JpruiBDe/xmZAPYL4/dhpVS9dtNDKJmy6PyL5
         35XTBEdB879rQBmVVMDwZHu0bko089YtO52qs/ZgZT64tiOKGxquysgrnbuB9nkKQENE
         bhnw==
X-Forwarded-Encrypted: i=1; AL+hErHjEcTnVAmvfnK2HzTHWtSdaVKKLSN4KKVNr8P4A2XA0IxPDuOWmJjPXLVSa+hSBxnA4xHTFxb0Xwrn@vger.kernel.org
X-Gm-Message-State: APuU4Z9F7mqEMHYP5hVoo8VlMDPwj8qd95HkXWlFaTzDEYKhAKAhOT3O
	mAZDIt6ZbuB4Z5uPS+GzVuuTHNpwGTFkcEkqynloX+8o96K7zxzzdNsjyga7D8+Lozc=
X-Gm-Gg: AZFdTZcsEkDmD2OppgAis9np/d10TNyesETSYB4KvFe05VZJFsnLmveiNXyIIkCj+Zy
	X4e7MslDbxLa0vnHOQ3enQrfBepYbRqKa7HFxa1qAZqWMxYL7LFS6OhE4XfqZd0cFqXrigqyI/8
	3qdd966KB5qeSMCSSM/U7Dchoj9QV988RzevrJ6c4zkc5pM9JCMAIT/isVRjrjeunkctOOHLd89
	S9OLBGPQkJNP4/zgaQrTlaFHlWIHH/2gmUIgWrs8GXACMQDRaCo4U7eptpKQbCegspHGOFvErZX
	qxdpLl1BMZZ25/M5eIlJfPpeOOsEUEJw4jnXE7zXA7tKpZID6d+kGWtfTjvoroTIGcaTIebmpm1
	TSFdOoNScNJ4Dy6SB5De9hJohrLrALuLIZaj276cgs0ANHNj0yQb9aM/BD5jT0Z4eitNPpOs8qY
	WgSlNHgAV4MysWjb1tbXcpoDoe9B6mOQBBalHIb9CWMXdy4zi4g6yaY33VDzxpcx1X0t0Z10rzV
	L9rw8L0M6AGKMlleii0DE8WMYjkS9KNFLcj7V4vEsfajTn7UrcLD+JGecNDE2Qdi2N2XYzeNWiq
	KERF6P8hC7Nw4l3yhLeUY6u4IM12OyR7vqcEGVWV3lGz5a9EBNexMJVfUZUrlVc9SzS48g==
X-Received: by 2002:a17:906:115a:b0:c3e:ee86:d2c with SMTP id a640c23a62f3a-c513a866684mr3062993466b.27.1796310610250;
        Thu, 03 Dec 2026 07:10:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm839554466b.14.2026.12.03.07.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:10:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242942@kernel.org>
 <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
Date: Thu, 03 Dec 2026 16:10:08 +0100
Message-Id: <179631060852.3767986.14591587256472203348.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1631; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=axFR7zdkciRRa1Ocm0N02zwQSIR694+00B+fL7uNq3Q=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCbQFVf/4dCJHj/vRzx7crMXneUsyP0oPX6AhkVyy+c
 /J+UvG1jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwkK5CR4VnrX/3uuPSZwa7/
 N7gbeV6yLIx+UZ07qUlVKPb1Vc11HQz/gzbdN9v7802Ntk6nMEcXg+qkh49zViZFJW7jz7tXwr6
 LGQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-02 17:19:31+08:00, Jian Hu wrote:
> On 12/1/2026 5:16 PM, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] clk: meson: gxbb: accidental revert of gxbb_cts_encp_sel mux
> >    shift to 20
> > - [Medium] clk: meson: gxbb: missing zero-divisor flag on gxbb and gxl
> >    hdmi_prediv
> > --
> >
> > commit 3ea24038e4185d59261a086515637e35e0fcb1ea
> > Author: Jian Hu <jian.hu@amlogic.com>
> >
> > clk: meson: gxbb: Model the PLL pre-divider as a divider clock
> >
> > This commit models the GXBB and GXL PLL pre-dividers as separate divider
> > clocks parenting the DCOs and replaces the GP0 PLL parameter tables with
> > multiplier ranges.
> >
> > [ ... ]
> > [ ... ]
> > [Severity: Medium]
> > Should gxbb_hdmi_prediv and gxl_hdmi_prediv also set
> > CLK_DIVIDER_INVALID_ZERO?
> >
> > Previously, meson_clk_pll_recalc_rate() returned 0 when the pre-divider n
> > field read 0.  With only CLK_DIVIDER_ONE_BASED, if HHI_HDMI_PLL_CNTL[13:9]
> > is 0 at boot before the display driver initializes the HDMI PLL,
> > divider_recalc_rate() triggers a WARN() during clock registration and
> > returns the parent rate instead of 0 Hz.
> 
> Unlike G12A, the HDMI PLL on GXL and GXBB is pre-initialized by firmware.
> The divider register reads back as 1 rather than 0 at clock registration 
> time,
> so we do not need `CLK_DIVIDER_INVALID_ZERO` and no WARN will be triggered.
> 
> 
> I will add comment for hdmi_prediv in v3.

I think it is safer to follow sashiko advice on this

-- 
Jerome

