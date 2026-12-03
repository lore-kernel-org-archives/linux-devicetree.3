Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311876;
	b=oduJN6xLS88A+GmVxn+8jnKXAEtOC6nZi8ZEyzNPvfpomzZmctaD29glH0Y4YGcKlJdW
	 sWONJgfh/rDrvSybui3Bmwdf3GnzNoV4KkNdhmk87XM57LV0RucV5krl5aRKxWxycq2KL
	 PMBnTer0jNBueXg4or/EO7GJ5qbhUZpsJAx5+qqPPsA5BXCKXba8EMrUDGLDZl+ZBKIwj
	 cZwYjjcWZSDkagqz1KYXNxLKQ2P3qokXRRoXPE1qXI6H0iBuWRtVcNMLQzRe5K9iFWtse
	 R+k3tdHjCZ+Qd25jXK1AgeVUq3NMwPRHCmFIld0UGSJ75GfQs5Y6T2lh9sHMgbeV8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
	b=dqp6Roxjren9pf1oETR2IOKBg+kMZmUWyFSL60wDIvBZv0/Y9ssQlckVhlNGODyeeyrI
	 YWzJ8LdZX3EgMp4W0tDMM8FuF8BDqMXxNLPEIac8D9Y0EzMdDPzNx0r/qMT03luvNTOH9
	 jGSegepg23rAuelUDDUS2ENMW2mIoWpmgl7iiDDydd50tp7CEQ5SNbUtfpatDLXlPZFL5
	 oPi4L/ujPjBi5xzeUxeVQxcwdPh8sP8fZBvS51IjaFupNb8fbUdI0cd/hQ8gQYAnpkH4a
	 hP4Zli/J+QrLXMeW+U+HLBxZBVrP16mPWLnGoXdE9bDrvTHd9q4uNy8xytTk0wqkx3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WxgQsjes;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73E6606A6B4
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73E6606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WxgQsjes
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so133585975e9.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311874; x=1796916674; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=WxgQsjesFJKmhtrEJfDTd56qol1HckJpjDGRfnHBlPYgiACc9ZCN2egc0zw2D8iqgw
         l3p7J+QwNWGBeecuzJODWrHcZPoZy6nDLynTVo6UaEhAZFUdo82JJFhwdx814sjtLqpH
         1/mWhMTB7m23hbIvSLI8bEvttaB5DVAzf4zd40qA5/A2CP/JfHcCzM+q+RbDJRB+BFJZ
         MdsQ620QmahC3vtIU7zLFRMB/LO/W9sIBSf8HUlpaLSO8JGONYhblMhUh/sRdoadfMOL
         IjA7epnTGb74muCUveNPNT9ahyjjkk+R0JTJuz+peE4dmPSncDEuz39N+qajIyTy08jK
         gPEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311874; x=1796916674;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=s5rdjAzSHORRQGZlt0AQpHecN/Jb/sCYZCUqas+/618fLZjC8SSLg6PXa1ePsys+lR
         HMFkIrW2H/hqj0gtI2XJ5Ew1ync4TUIeBC6UNvjLhZ613QO4yvy88Vo4hUWJW+g7vSMx
         rlsG8iZF1BRhWDlWWTv7rO1vMWLRF6MT92dVpznyc9A/oakvdfJtgrdtZ1ATq1cllKFy
         90825b5ldm9UDe8bpZG8fe9kqHPKgS6ThYSrmYCBNBRzaAU5Twcy2IhrFun+dJfSFaN3
         2GCqyncDXA3isURwhqk9m2YoS5WSfgDvLuoYxwOzeK+P1hEJgxHzsAk2b3eE/8uC6f9H
         tLHw==
X-Forwarded-Encrypted: i=1; AL+hErH07IshImwtvLf3LGNJ6kUcTdR6eSYATU4BK4MF25CwdyhvyObebRCuWjEhajwG34cb3zyjgZDIaVUL@vger.kernel.org
X-Gm-Message-State: APuU4Z/UEnlxAWsbChpJ6u0Qr1WG+/pVjQU24WLeoClDKDXt3Vbpc+jK
	2FHy9CoB+qkXokV/VQBvfbZ9Bu5geA1raf/TzlNTWLjbxVG/b6s1iKQ9s7clGBsFVc8=
X-Gm-Gg: AZFdTZe60526p1+BAC8oXDJmF3U3ghJ8xI31VzlMhpojupj0HQIWt+jbp3vmq9EBv8+
	1AhXyl3tAy0DFGCeFj0wk6dnag7zJF7LdeOgmv9wAq15E/77Xd0C/L0Gf6UP3p3Ik++cPV72KdG
	2vISMPu9V2Uf2glLC5GmTEjE+0onGqq3XRcMrAC/ig1jObCfCqqyDHR7YTGNRbUNfS58igvUHZc
	lOVesiXUtH8i2HHCDWd9oSZ2Qippx5o8xV1Qt3HPuewxBYUCq86gQxLtlVd0g5RT2Rgetbc/3mS
	stYyp+yXxZXpvS87L5NtyfQj5/gbceBE9Znig1l7/vsNbHA8wEw87oWEBCx1o8Q4nZGEFRG7gin
	Hbs2TxavTLWr0xvCLZxFwTRcNGcHYgruI4nM6wjWwWlfYQs7m4o0/h4LY6GxenbgqxC0erl09gD
	Q6h6zFlKR5pK1w5JnniYTIZR8BcijtSkqwqargk48BwZhkAfKoYZRUmo0sx8d5qUi8PY/SLOes6
	gjwsFvxhZWmqhhMNxQgPRHIVWFxgFJoE+JsrFj7i3N20jGm3Lat1SWCB9/u6KwtLmaz+XOuUdNs
	lCM34V5T6pkBwMKYJXI1ffkENcK7JTnQA65OhdjWYFW0/8q5
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr866236955e9.24.1796311874327;
        Thu, 03 Dec 2026 07:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00664e8sm81718435e9.12.2026.12.03.07.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:13 -0800 (PST)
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
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.16469582315273042322.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=iJ3lBBGABd6jTFFiK4t+j78iQqBVJBVdvmrPlO7U0Rc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3Vacd5UTVOpLbaomz0its5hc3D9VZJ1P53bXbUmt6
 btvrBHqKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQE+Bj+l3/UWHo948GPixPO
 bNfI3TDh1IurX65t2Sn2oLtba/nP09cZGY4meRp3uZtcuf69mVXJpnN9ylzhtoaZHfMsTOzUV6w
 RYQYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP0 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/gxbb.c | 260 ++++++++++++++++++++++++++++-------------------
>  1 file changed, 158 insertions(+), 102 deletions(-)
>
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 2d5128c0bf9e..b7350788b73e 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -115,6 +115,29 @@
>  #define HHI_BT656_CLK_CNTL		0x3d4
>  #define HHI_SAR_CLK_CNTL		0x3d8
>  
> +static struct clk_regmap gxbb_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 3 gives a divisor of 3.
> +		 * The hardware design sets the division factor of this prescaler
> +		 * to 3 to produce a 2G output.
> +		 */

Again paraphrasing doc.

-- 
Jerome

