Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398785;
	b=LOCyDzSi0Budaj/t5axB+787D7chud5tQQ3sZNRlqDXx81N5k+FzTvA2o6iGXDNQSlEQ
	 SiPUB3BCsljhnYXk5Ug4wNojUmoIO9niHv+SNSIUpxHuuC7oMmEf2k2vhcJBDuuy0D3hQ
	 Po/SUOW0jlXQsTNwHY9X26EqjKtvoQvv3rWg2AmLH48zKO47sNE5LDI1IHo1n2v9XxZJX
	 ivS/aWBcxtcZOoMNVW0EKg5RUOtwzvXm+bPMnjWzqwZ8A2l5x8Y46ju/dyjSXl5RIeaFi
	 qberOwyZl+r0c890Wnf91MZq2y/jiQwEwCWj53VEKH/8VGRaW2h58CN3FoQbAhFgd/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
	b=oblCBB1nxUeeATEdf9gtIY06U4CsLH2oGVqomYPPZ0jFsmEWm7gfYOaljuqwZiwkhh18
	 RduNPqbHALn21ZyoPPRAAZIt/KKF+RtBppP3gOW2AAgTWBnxDicJxygYoR2NRFPY8+1xP
	 UXEQnbiJkaqGXnL+omumMMlN60VsnW9zwSMcpnqyhXyS2qZFwXu2DRkG6JZdXFzLymEEp
	 EcMs6w1URyqaAtPtW2Sjr1sSuKVWRhSarLgavoymWyoloDjXNUACIj0KLd2av8ZAH0ft+
	 JgZHt4z2xUsrim18i/ZaljUC7AanmX9gE136mBiCg210FSx72xF91eOlbrY/qUL7Ing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AywE7Yoq;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD104606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD104606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AywE7Yoq
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1169444a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797398784; x=1798003584; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
        b=AywE7YoqIronrL1P6snftsDuquT2wW8VlrKR2JW27PEsk5Mv8tqTFyAPzHrv5/+SnU
         HeLdUg7+aYyzVizRt0vAVhvdlgQDPii/O8jUD5KEH79WMeWsk9xHf//j5pYAg8V+1h43
         BqJy/NrwPzfguWidgWZ4tUsauJTNax9L5uKU9ec2S8mT7GE75SyVIKrTlygjwIZBS/2Z
         ARlwlBGLt9E3EJTIWNxGNfsk0oXuEcZi2INlo3IjwUVL9TsL31OLouP4RcHq+OLsCIyB
         9KQE6R4GoNtvFUYw44tqC9Kxe5LaSWYW0xkpmHjEzsSfgLW/RyWdUX8yfOUDn6nyBuAo
         OCvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398784; x=1798003584;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
        b=De2PLCwT5sO6Fv29Jd8qrcjXuMRzeoqgSOINjGNYYsrF3x1v6DNhLF20djFViPoF9A
         EA9HbarD2M2QBG5ynw2FvoY/uNtU5RbDlO8gJ5p0jIG7iydQ5/SWRWjwDbqYHe97CWDa
         5eNjbYZuQFnjWa/vg1frhBixDSPLdsd5XkW9QNlTKeELO0GMUYfBGjIzfu80gsdQPH6N
         tz6I90HH3KeC4J3ZTiWMFpl4UjeoYJDv0E31zo5UOSgGimDRpGQ+kx75fOWASjvfDSwE
         mGXSmOboY2TYRUCqXnN3QfIgvKovCOM5GltS1lfRklOnSuHO4Xg1tW6EeVJ/OYIf03MV
         aMHA==
X-Forwarded-Encrypted: i=1; AL+hErEzuuV3L8NrtcFWuLKHazYGY0T16IFR4rT41SOgh4eDb2ISQLsq5ZPoGpMLfMsf7i6lzy6HnhR9EVpj@vger.kernel.org
X-Gm-Message-State: AB4q+uHiVK7ngKY9K/cFdE6HdasLgODUTRwQT0pRamuAr27iLkfjB2CG
	08CIlEtAb9aDJeb4SIzrMLbFcoQ0rpukQ9QNBhGqkKjfiFJzxWvtOM/jjCXYGafKaXM=
X-Gm-Gg: AZFdTZdeTQMrAisGhatWJT0Le290voxedeLAiOrqifC55itbHqVfEmbd/S1huDfbXPH
	GAsoVd/ThvRL6Y4hKMdbvY4gOF08shcY1LwJF5InEojF/DFLxpkv72tyWvVsbGUNMXVZWOZn29D
	0wMDm7AhUXHq4o4b88w5iFaKQsqwVULwqAtnVnfphS9eIlmdzQFj5z2+vopTUKLgKpG6Djo2nLu
	BtadniDLUwo9m5gCLLCLb9vrcCPAF9OJkMccC44ult/scFVu4OBO2I2v6ggjOcVE19d27ID4yqf
	OdZ7d9EDx4k0vRrmB7o/r8YQmxZnM9nirIVMO5vzUj6R1Se8We9QV3yRFMLfKOcIKG7i4XfOJ+1
	FQXYu1ZMQC8F988rqsQBj3ZjfUR+Q4sAqcZtCahLKD52ARMQ2h+2KdxWX0eg0W3+EcUFkvo5sgB
	z8i3voKC8dK3FNza0UZHOlecZXpZXu+zckFfM6cQO5mv0LpkNGWvtqVddzFIpW4DuVpONGDSZQe
	k74r2Kyt8WWN8iMk+xSGVvAvbwdcjUMX4o28BAHeuPpgBeFGdzjyveVx5Rr409EYjQ/kRf3X7cC
	gKCe3sBCHK0ek8RIJF2FFrSePrjI0Cjvn+5nFrP+KmEv2AG/gnkJ+XHPT5HVrtUyffI/
X-Received: by 2002:a17:90b:1350:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b94c94c14fmr568556a91.0.1797398783912;
        Tue, 15 Dec 2026 21:26:23 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.190])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm7747705a91.13.2026.12.15.21.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:23 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:15 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Conor Dooley <conor@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linmin@eswincomputing.com,
	vincent.chen@sifive.com, luyulin@eswincomputing.com,
	pritesh.patel@einfochips.com, ganboing@gmail.com,
	dongxuyang@eswincomputing.com, pinkesh.vaghela@einfochips.com,
	nick.hu@sifive.com, eric.lin@sifive.com,
	huangyifeng@eswincomputing.com, darshan.prajapati@einfochips.com
Subject: Re: [PATCH 01/10] dt-bindings: riscv: Add SiFive pre-ratified trace
 components
Message-ID: <ayIg9_pWkuGSOi_E@lliang-1876.localdomain>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
 <20261207173107.GA1256361-robh@kernel.org>
 <20261207-hardened-crane-6b0c585493e4@spud>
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
In-Reply-To: <20261207-hardened-crane-6b0c585493e4@spud>

On Mon, Dec 07, 2026 at 06:45:52PM +0000, Conor Dooley wrote:
> On Mon, Dec 07, 2026 at 11:31:07AM -0600, Rob Herring wrote:
> > On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> > > From: Eric Lin <eric.lin@sifive.com>
> > > 
> > > Add compatible strings for the SiFive pre-ratified encoder and funnel
> > > trace components. These implement version 0.x of the RISC-V trace
> > > specification and do not support the generic riscv,trace-component
> > > fallback.
> > > 
> > > A pre-ratified component with an embedded RAM sink can use a reserved
> > > memory region for its trace buffer, as the sink registers restrict the
> > > buffer to a single 4GB window. Add an optional memory-region property
> > > for this.
> > > 
> > > Co-developed-by: Nick Hu <nick.hu@sifive.com>
> > > Signed-off-by: Nick Hu <nick.hu@sifive.com>
> > > Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> > > Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> > > Signed-off-by: Eric Lin <eric.lin@sifive.com>
> > > Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> > > ---
> > >  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++++++++--
> > >  1 file changed, 89 insertions(+), 7 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > index bb519bc4a163..10660b8ce071 100644
> > > --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > @@ -16,16 +16,23 @@ description:
> > >    The RISC-V trace components have implementation specific directed acyclic
> > >    graph style interdependency where output of one component serves as input
> > >    to another component and certain components (such as funnel) can take inputs
> > > -  from multiple components. The type and version of a RISC-V trace component
> > > -  can be discovered from it's IMPL memory mapped register hence component
> > > -  specific compatible strings are not needed.
> > > +  from multiple components. While the type and version of a RISC-V trace component
> > > +  can be discovered from it's IMPL memory mapped register, specific compatible strings
> > > +  are used for pre-ratified trace components.
> 
> I don't love this rewording, it now reads like specific compatibles are
> not needed at all for spec compliant devices. The old wording mentions
> that component specific compatibles are not required, but device
> specific ones still are, hence the qemu compatible rather than
> "riscv,trace-component" in isolation. The new wording sounds like
> specific compatibles of any kind are required only for pre-ratified
> components. I think the SiFive stuff should come as an additional
> sentence here, rather than rewording of anything related to the ratified
> stuff.

Hi Conor,

Thanks for the review! I understand what you mean.
I will fix the wording in the next revision.

Best regards,
Leo

> Cheers,
> Conor.
> 
> > >  
> > >  properties:
> > >    compatible:
> > > -    items:
> > > -      - enum:
> > > -          - qemu,trace-component
> > > -      - const: riscv,trace-component
> > > +    oneOf:
> > > +      - items:
> > > +          - enum:
> > > +              - qemu,trace-component
> > > +          - const: riscv,trace-component
> > > +      - items:
> > > +          - const: sifive,trace-encoder0
> > > +        description: SiFive Pre-ratified Encoder Trace Component
> > > +      - items:
> > > +          - const: sifive,trace-funnel0
> > > +        description: SiFive Pre-ratified Funnel Trace Component


