Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938522;
	b=0BPVedpJoJ2MbUcTd8mW4FG5Jq2ihn2SeGLm+lGqNvg0TfHFZOYE9LTPo0V08F6qBLdT
	 2bXmND0VnjOS4Yg22LQkZBYiZJgOlapb6o0BtoJ3BlpPu7GKN0HsQ1UQ+l4VJH1ZdnRah
	 075gq4RMWzBqvFG6P9OoxFD3x7F0LGlVXmpTPzy60IuStvYxa+YASlBj5coVxLEO2GQpn
	 N4oCkHUeyo7Ozv393Tuh4AcNUvAr9cl9X2R8gueh4AenYs/vzUaac/Uh11nVXyadEwmzr
	 BtQoN9i6O02OF571oWbXWFN+VSVsSIac+dlt7mgJ8+iDbdBjKz8v9E6jkAED4biNS1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
	b=xgtd9B31Z9YS7D1gOZCpsmYmg4tTw4D2NWsTNvfh/+FgvZRsCP6cRptBi7vmkO2GHfc8
	 sLkPsAy7iG9v3w7ajNbi/aCg8JFe+4Lf99JHwVZUugeBblaGGeaHHSN8vst89ArLty8UL
	 cXxJboTYz+fUhPLAr3iJMHLqUR3Dy6i0Bfu7m3NFnZYkxNEGK83OItAO3AB2z/LCQJhr0
	 LbjbUb7ExYccAm7I/H+vRwCJzOAGSK5txLIL7a9bgVVjapbCfoJi4RZZ9vaONh5euoivA
	 saT6X1EkDnBzniSifZ4g7ksFv4fo1VY3pnQLRSdarfY53xA1N6rH6WwOBMBJ+ET3pJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O8mly+bR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CEB606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CEB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O8mly+bR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso2414125e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796938520; x=1797543320; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
        b=O8mly+bR477FZhY8CeW4XHmWHlhaGiy9VYelpadNg26Xp2JYI1tTBmS2eBECgxTEE7
         16do1iWhEAb7WsqG96OO5BaYv1LYzVbucJuOCGe0v6bFwEADbnRkZRI2a37bkhstJOGz
         z+gza4kD60KH1DGBcgAZ1CG2epa02nyQ77r5ABiO49LRq2TepREdVlRGXDVm2muS2FY3
         aXz1t4tVvgWBNtrKoasiGOvIcuaNJA5bUxTbtUEcNWXxOJxz28Squ+HjmikvhgbRYHUE
         lgmKMMwhqTRWP7jt5mOe/B0SOc1f4nm6ESLKLcX9VTUViuiAWlYg9446ebvPFSmeM2Rx
         VVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938520; x=1797543320;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
        b=s7xl9o4X8ScsLHDF0L8N4eaxj1K5djdjqtZ90fgVz8YfrjSUwN3YbPK8pOUOLzuGvV
         HEOSPLrXJfMi9SGW6FFKq39AD6BSADCJK59xK1RwVgAke2r7xsXV9ud28x0q9LsGmMfP
         GGpuk8S349rDX/6VEenFYLWd0k4De5uKAgRBSYcmtbpgIIcGfYMxGf4S2X3x0W8QB5P3
         Qt8KAncZ9H3BhjJ3kiJZcnZROUglIGT9XteCy1y22i6BEGPJCwQeNLS1BUCb83vOdXve
         PG4ZT+kEsdCPPxRY+VBiAZ7azD4N5BgvTUJz2IiOSvlV583pCRcLJRP5H/hnWCoh93xV
         AAyg==
X-Forwarded-Encrypted: i=1; AL+hErFI33doWF5f/43SZJbTCmpyMWii1lwwCuLuVE7dLTxzntklsokiBV+lDFEHstVaCr8XAAFD0F6hLdNc@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xnf27fcdWByO05Gmh7Zf5yMaIUy8kXgBPng+SOFub/qWTWIJ0
	aAuqQRqIdiTM9y/MZGwX+wvLgF9iN6vRU9tJsCTFBEZ8zFwRWRvGTsx2rmZPzEF5cr9eN2iFx0L
	0fzuWN6A=
X-Gm-Gg: AZFdTZeSC56P7GNe9jfcXoefGAeDrkBlnfpdrHJvqtWO3rYpgRpfa7z/x0QqJ3rtHCd
	SGU7L0alVgLYQUzfBIJmk4iDJvimlqENKr7uP3IijYte6Uyp4TLURDxJzq/LOc0R/3SvfjuvBrc
	Rx5AsaabZPAEw9D39tKf6iQN9Q+Ut5aoaL9wJ8Gvr6L0Xx7T9ewmfz7Q+1f0DwwafFPIPlykvQY
	4obHMgaOVuIlm7BMUq+MwPxnL0G+22z7qhxvW5gEH4JZaYttLR2GdPDnJdZnXoj6k6+glU7Rnk6
	BEd4CqiL+PNoYzSbHfzp8towzt3htVCCzJ/T+gEnOS2iA0GZTFLJ+LcoEcq2CXKUyceEuVS50h5
	0ELtdMYpTDh4IPnrFLJI7xL4yO0jaAMUbDFAA1yKBDTcLwBoajrDa0DVXLrjXnW0qoWg0Redfqf
	V/XHnvk1MgsPgo9u7uOjSUXZ26lBtr/aOeCL1RcKM5obc+9BSI1HgGP0t6pcnUwB58/+I7hEYvO
	sHqi4FSl/pNsZffIDEORxb5IwwzxZarDI70+32biBZk2YVLaV75YeOjj855bdTm+1VcEVtIry4q
	2ASEz3yS8LTk97jCoy40sNvzGg3cqJYp2ueUyvZK2Or2HkiKCujnh+pbmb9xd7+YIpqNYEDXqCl
	milmcq4WDLUrg/PAygm9yK1UQV1m+GRXQPjVx
X-Received: by 2002:a05:600c:c173:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc27b8fcb2mr10198225e9.20.1796938520058;
        Thu, 10 Dec 2026 13:35:20 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm1169185f8f.39.2026.12.10.13.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:35:19 -0800 (PST)
Date: Thu, 10 Dec 2026 22:35:18 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware
 node
Message-ID: <axsaSV8hdzM9GJ9Z@macbook.tail959722.ts.net>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
 <sashiko-outbox-261409@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-261409@kernel.org>

On Thu, Dec 10, 2026 at 15:11:50 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: amlogic: s7: sram@50f6000 omits no-memory-wc in
>   secmon region
> --
> 
> commit 33cdd9c318a380e85f7da9f51a1cacb6be520d2a
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: add the SCMI firmware node
> 
> This commit adds the SCMI firmware node, its mmio-sram shared memory
> region, and the SCMI clock ID header for the Amlogic S7 SoC family.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index 64440df4f5426..69dec312e7d6e 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> 
> [ ... ]
> 
> > @@ -109,6 +110,34 @@ xtal: xtal-clk {
> >  		#clock-cells = <0>;
> >  	};
> >  
> > +	sram@50f6000 {
> > +		compatible = "mmio-sram";
> > +		reg = <0x0 0x050f6000 0x0 0x100>;
> > +		#address-cells = <1>;
> > +		#size-cells = <1>;
> > +		ranges = <0 0x0 0x050f6000 0x100>;
> > +
> > +		scmi_shmem: sram@0 {
> > +			compatible = "arm,scmi-shmem";
> > +			reg = <0x0 0x100>;
> > +		};
> > +	};
> 
> [Severity: Low]
> Should sram@50f6000 set no-memory-wc?

As long as Neil doesn't really want this I'm going to keep it as is:
this follows the existing Amlogic SCMI shmem nodes (C3, T7) and the
region is only accessed through the SCMI mapping.

Cheers,

--
Carlo Caione
