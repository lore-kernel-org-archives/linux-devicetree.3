Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705870;
	b=SlfmiiKVkocbWWRKzTm+qBxS/u8+fwJ6Rjpv3TmfvnpCANSlgGzQtaaOovg6CP3ESzb/
	 8czbIfoUV/JIAfolmyTsNWOaRmGVodGrvxJAPGCSq3aY6WsjFDV1R01g2zGJ+6oq0vdJc
	 8Gzwg9q3EwB2M7eOc1oE2fRe305fDBZOpRXrcSXEAj+vPvs7DPUBYxgVT9wDrZs5GebuB
	 mgMEVZSPOwM45pLc84irkCEW26mXaKCp85SwVvJ2cdgiyQu/4TsFICEvIDWQwcupyWbNK
	 ULtzyPXyDrjNyVGXU+i0dHjamDQSOGloJBWHN3AwBux/bpSj3v+AgcVj0h1LwaXGxuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
	b=bXFarVuLOq1sYVg0Sok+8giCL3jiukkiA6hnd7xiIO8S1OMtfR+V5/AvFVjxeLxoNpqJ
	 Z3fMWcktw0WrBj9SxQT4PGKMXVmcyTqyb/kuvVSgJ0tXYPecTyY9a4eci1mRfpKR+2Jt7
	 8FkX060H5SBa9hXj1ZixYbmZzxjkJUK4MKMdX/kXhwoTKVJSc6loAKl+UxiAdjy8fV+ek
	 qBHGB27emC7oixT0ecp98lY8kmMtixj/AnJraBLBZXMNsWv40oXP424VBG+mvhaRoIZDv
	 Pt2VE5zXC60uI84l6nAoYC1jinuo5RsATmtjTQe/tenuseXCnUd5CHWv9XNnTqbe0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhlcYSHE;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AC8606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AC8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhlcYSHE
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4294735b3a.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798705870; x=1799310670; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=AhlcYSHEAKPdoTIRi3rRKQ5zBnuJYi4GGhyR8BcPcX1vbY6PjIeiYY9GWSOuDVvFUS
         rVKq6EZPdP9BW5ISr5cMaBdK8zdL7zGAvWrTs9MxCEz9Zm/J2y7fBxp9FSlb0aCepH81
         eSqAm+zcl0nDuk3aiR5op5ZExHfr2ThMD1PELE+1Hspzb8Q2ErKaYVFwrFZf6QJZj3DD
         Crblh9KnRQAEQUSvT6tA87/2TKcQSWAskD1JRnUHtoLO0INg2Td216QMDsdY3kGysucq
         lQh4ElTZJSig4sHXmXQ3DFyUe8idtCane3aDAFeehkcLl5ON+C+XqjyNIkOXqzGnCkcr
         NW9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798705870; x=1799310670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=euakMOwgjZwn3ilsIjEHj5RvX2VR/YYHPd0aWbY1LnX+3o0ph0pklfjPij2Cx31wt+
         PKrxMa9bknIn88TFrOSCK6eFe0YQhlSItj84DQ001qflUHL5YfWCtiEybOS4bHqqPjbc
         +CGmCVhYMsPFz+rh+Ixqpb1Ux4OpkYOehRFjvbI8kxk2yHcLITsuD66bzAHOKd1l0qGu
         ZTpcv7vAo949b7//oaL/Q/J/PugGoFy1SuqiUGJ+ZKdMgpaGXaxExa1UiuXZX49LSEkG
         TmKLD4L3kMn/NNgC6Hqsdp8w4bSBD+HkmiBlu6ZsRS238yqjLLId9P+gyXJgKI6LH2Gu
         svJA==
X-Forwarded-Encrypted: i=1; AL+hErFCJK5QbAK5pwP30/QlYIIpMgO7a2vOU5X12hD+05Cg+oOvDgvCGg1Fw1s9VT8PmbPzvmZ6sg2f54hx@vger.kernel.org
X-Gm-Message-State: AB4q+uHBveP7/O9ipoxunf+ac6Eerankz/lInjjfB4WkULZARnhlAH2a
	lDtUmugE7decS9avWxW80D3ZpoGooZT2ChNYtKcB15s7GoiU7gft0eOQ
X-Gm-Gg: AZFdTZdgr1bycaS2Hka5jq7xDUCYDKMQdRtC5QvoiFt7u/TTxWKs5FCG8BLeV4hzQe9
	tFuGJiAMN6MvYvkk4sMRSE2/Wphx7kfuVTSzxY3ZfoaOVJrucK7d6+imdVSAhNdrvABFkRb361l
	tgWEusd7dIepC5CCCi/8exxqYxf43Npln2KjAMGumj8V2UBhUUG6bxHnsKowNDFdB1U2qG5rN8a
	HTaJpxSMYLaKyEwefhI3Di3CpYkm+a2qPbbQS8KtvnulMV3zF5Rx3NsQui1akcgUK/o9/OExdN7
	EXAAK2278qeFbmk997YDa2xn5mINGQaUGfRijmgAKVvjtHTIW3wXYztW6oM4D3R54yj/45O9HdY
	lnyfRNwrtW8vmolK0M9E+IitWhgFYbNfpLnsc5MZmaVVUE0kJ1tcvJnq0uqVAeMZCwSPNgdm/EU
	pXkK11SvQgNCq3SGQCdvkgIwyOw6iSXLHbiKnhEdPbyRWST41QEAhes6Ehv0oUWAmULlFLudLOV
	l2aV0ufuZ6loVdWrh6WvWihhLyKlzuuxAD2upwSKguUaeGAIdc1WkO6oGuiXtQPPJVyWSzdrNia
	PYust6q+2uZWEO+mO5Gp7zH3Wb01684DTUz98tMskwD5ycUY
X-Received: by 2002:a05:6a00:21d3:b0:8f2:2d39:683b with SMTP id d2e1a72fcca58-8f274dfc872mr16251254b3a.22.1798705869483;
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm26086899b3a.19.2026.12.31.00.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Date: Thu, 31 Dec 2026 16:30:31 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>, 
	Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azYSgIUtRkaLxS-K@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
 <azTyEARkeDs4jrC9@inochi.infowork>
 <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>

On Wed, Dec 30, 2026 at 02:59:08PM +0100, Iker Pedrosa wrote:
> On 30/12/26 13:02, Inochi Amaoto wrote:
> > On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
> >> On 28/12/26 23:17, Inochi Amaoto wrote:
> >> The phy_ops themselves cannot be reused directly, though. The common ops
> >> operate on a lane group (one mapped base with lane offsets inside the same
> >> region), whereas Port A has two independent register regions (two reg
> >> entries 0x10000 apart, 0x200 long each). 
> > 
> > IIRC, I have left the room for initing the type-C phy by registering
> > two groups. Is that possible for you?
> 
> No, that still does not fit the current model. Lane groups hang off one
> mapped base plus intra-region offsets, which works for the combo matrix
> because its reg covers the entire block, whereas Port A's copies are two
> independent reg regions with unrelated address space in between, so here
> is no single base to hang offsets from. On top of that, registering two
> lane groups exposes two separate PHYs, while dwc3 expects a single
> struct phy handle that initializes and powers both orientation copies
> together.
> 
> >> Additionally, the common ops only
> >> implement .init, while Port A also needs .exit and .power_on/.power_off
> >> to manage the power-down override and the LFPS RX filter via registers
> >> the combo driver never touches.
> >>
> >> Because of that, the driver keeps its own ops wrapping the shared init
> >> sequence.
> >>
> > 
> > Good, this is fine for me. According to my knowledge, the combo phy and
> > the type-C phy share the base things, maybe you code can go directly to
> > the common ops? So the common thing can also have this feature control.
> 
> I'd rather not add .exit/.power_on/.power_off to the common ops. Those
> ops also back the combo driver's USB3 lanes, so adding them there would
> cause dwc3's power-off path to touch the power-down override (0x18) and
> LFPS RX filter on combo matrix lanes that have never been programmed or
> tested that way.
> 
> Supporting Port A cleanly in phy-k3-common would require extending the
> group model to handle multiple independent MMIO regions and opting lanes
> into the power/exit register writes, which adds unnecessary risk to the
> existing combo driver. Keeping the ops local to phy-k3-usb3.c while
> sharing k3_usb3phy_init_port() avoids disturbing Ports B–D.
> 
> -- 
> Best regards,
> Iker Pedrosa

Good. So let's keep this thing in type C PHY only.

Regards,
Inochi
