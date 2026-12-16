Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398642;
	b=MmR1X7ZQQRGlsCZkTpIRSwZCR+02bmvnwEy8SclLfVqhBcLuWOO1z9ZE6od6s2rf8bX+
	 VQgWItelmlrf14jjYgEAu74gprHkcRfsH9M3cYzqDaNSAdG/hoI4Cg4qXW0s27nruzxsM
	 1S7CfT5WylK3wm5t0MnI1DPLRnNwP1OgB9NNndWpxQtv+fYCEDAad91hjSIlHVNx8HvKR
	 btKKepeoAvqcF88ac9p6VTcNSIoRpN5ujKYK0WTxC9ulqtAtepFgYU9l2Xtaei05ST2zi
	 1j9CzFyTcB0YjvFNXC0LEju5ncrFDFrdolr4keOF3Lfpq4JBq2tMgTJGf997/Fr6j8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=86Z5dz1AVyENQtu6hrjyexpLLkwoUwkzJCtK7kV1NIU=;
	b=wRCx3E5sa6RFIfaGvNrHLEKGmnvm7aX/p0hr3umTEVb0XAILw72aoh/h/bVbOwBd1wgx
	 tuqUAxUUlFGgXjj/K5dgf7mbjDgx34Nu0fPyMCLs3cegf+YeJl1uPbE0q80FEi800ziWL
	 x04hGXecj4cpufA1vGjobdeTqXCAa2V9E3bRG+AbsCbfm+GrxSppkVRaKYnf0q+VnVdnl
	 C7JoLlMwqgR+EyrrZartLn0ImAfxBazzB4COHN0xNwYv9I1g0FX+uTUkloNhO28RuDeyC
	 2RIkqSIyJg29+hqwmgE99KK4Z10E6JlejXgh32uUQB2WaRcJV43HCxg74dggJyiC99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=esJLJqY2;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3A1606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=esJLJqY2
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b586179dso765353a12.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797398641; x=1798003441; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=86Z5dz1AVyENQtu6hrjyexpLLkwoUwkzJCtK7kV1NIU=;
        b=esJLJqY20lyPd8xWJK+HeRfEs8HpW4PULlE5SlD24MnWcwu8zYeRE8kIgeRdu4RVnv
         hLGkO15snaQeL+0Q+D2yRlHv40rFSEhlzH5uNUuEllCKe1bTh+EoLtvmcNIrANV9IeZU
         nGLGWvF2bVMPuGctTwFZ0OCWwT4u3kFqpntv9EG7vGElhKeN+VjZhF5rpXNjlnKGMK28
         TPhgUHnzJhOOKk8mce2dsjCs44XO6RU7Sv+ryOdD7C5tG5pJro9vPw9HyFbKP3N+fgm2
         QAGn3ijVdrOIBRfQzg0ZslVR4d+pLQMMTrW5kYxF9ssivy5jq++02ykmZI8aTJYEMASF
         /71g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398641; x=1798003441;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86Z5dz1AVyENQtu6hrjyexpLLkwoUwkzJCtK7kV1NIU=;
        b=XGFvSbVKZouILKl6pbRPsudhaLL8ABfX+9/itSU0b5RmDB8T/iaTj+ZyTf3+Q9zy3J
         6Suj43iLWy4IMEd3B9VYpZARuYJeliGKcz37qqaWf3ktY1qtTpjuoiIpA2yhCOs0eyeq
         0TfEKNJUt+FuX++0Br4fjhQZwZZAuMaKw3RSvqHs4/sEpVZCkG1CnOXUtQORbBneHzgK
         b/bPWYysi5U7bPkND7y8DOI+IX9Bti5CWqYitqDxs878PnUYE0FyV6ZNoDRV4uZelxGd
         J8yxitJxTlNf3EHvZ5gKShWXaeUGSUosBautTIM7M4Kjt25e1b4SBWJg/yvsnlqOsWHO
         dJpQ==
X-Forwarded-Encrypted: i=1; AL+hErGZbzjVYak3IOlDCj0NY7k2+bJSIeY/bVlbkSIeBMTCI99YN52pSjwHpH/SS6FFWic6AwUN01hRNyTj@vger.kernel.org
X-Gm-Message-State: AB4q+uGzC6c20DC50Cgsey1gSbue6EotcpHtBTJUDiTBwpHi1rskl71/
	KFWII1JrjEMG3wnk1xfT+CBc4hff8WWsYHYgkAXCAsKdeYSe3rbJVGJ+lPucvrcOIik=
X-Gm-Gg: AZFdTZfqKSCoJWgTwN0Kic/puEumeDmcJIu0eYoxEKlLSM95NPOMx6Fuu4sRRTWP9PQ
	E9vCR2sGUX1vuBg1EUU08RzkfJbO/FQUhERqrxBL1TJWZImHIt6wLpcsaw7tIfU9Xsxz3xVer+u
	pZaXIJfyEGkabDgvvy3jo1UT66CtR0axENd3+zEKKDfyyirqJuk1g/NaVIWzHidW+O9akIw8XxM
	pKN5kbLQ7tyEmX+ubPHKjQpLZ/w/ft/jvP52FBjy1Hz7LXs3oAaqgUV6OV7C5HP/hL1jHGuOwCl
	YsuYcbQsRj6KZRE2wNq4pln4fWFaw1uPheBwMCQd5FurkWhgufbHJNX9VBSyGan0f/eknXs2lqa
	KuCQwb1QoXXpwbajsvracSzoTbg8vSEmyUXhk5cEqh9EAzmEqbDKgMbFo7Kmum8ZAwEf/m8FMIf
	XH5EqwZ8LpBnhSWoYNdpREKgAVNZu553bWDL85jaVSPt/EK+62ys9s3T0FvRMkoaCnLoGMmLcK6
	SbjOBRacsbG3wwombqlmYVFzqdmPhuWRZh1iN3D8v3h5QC5qUBvV53g41DNO6ZsFLrVlH11BArO
	8HChdkMwrPyJah7ON/PGOAAIrGxab2m+b1fpvHLJPvH2uYMBEh6WKnCwgzA2MDebyLjU7UDu9uM
	rS7GMGiRxxz5mXQ==
X-Received: by 2002:a17:90b:564c:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b94d0935c1mr549550a91.12.1797398641261;
        Tue, 15 Dec 2026 21:24:01 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.190])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94af106e7sm1023827a91.4.2026.12.15.21.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:24:00 -0800 (PST)
Date: Wed, 16 Dec 2026 13:23:53 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Rob Herring <robh@kernel.org>
Cc: Mayuresh Chitale <mchitale@gmail.com>, Anup Patel <anup@brainfault.org>,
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
Message-ID: <ayIgaWQ_9OCqpm9q@lliang-1876.localdomain>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
 <20261207173107.GA1256361-robh@kernel.org>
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
In-Reply-To: <20261207173107.GA1256361-robh@kernel.org>

Hi Rob,

Thanks for the review!

On Mon, Dec 07, 2026 at 11:31:07AM -0600, Rob Herring wrote:
> On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> > From: Eric Lin <eric.lin@sifive.com>
> > 
> > Add compatible strings for the SiFive pre-ratified encoder and funnel
> > trace components. These implement version 0.x of the RISC-V trace
> > specification and do not support the generic riscv,trace-component
> > fallback.
> > 
> > A pre-ratified component with an embedded RAM sink can use a reserved
> > memory region for its trace buffer, as the sink registers restrict the
> > buffer to a single 4GB window. Add an optional memory-region property
> > for this.
> > 
> > Co-developed-by: Nick Hu <nick.hu@sifive.com>
> > Signed-off-by: Nick Hu <nick.hu@sifive.com>
> > Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Eric Lin <eric.lin@sifive.com>
> > Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> > ---
> >  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++++++++--
> >  1 file changed, 89 insertions(+), 7 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > index bb519bc4a163..10660b8ce071 100644
> > --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > @@ -16,16 +16,23 @@ description:
> >    The RISC-V trace components have implementation specific directed acyclic
> >    graph style interdependency where output of one component serves as input
> >    to another component and certain components (such as funnel) can take inputs
> > -  from multiple components. The type and version of a RISC-V trace component
> > -  can be discovered from it's IMPL memory mapped register hence component
> > -  specific compatible strings are not needed.
> > +  from multiple components. While the type and version of a RISC-V trace component
> > +  can be discovered from it's IMPL memory mapped register, specific compatible strings
> > +  are used for pre-ratified trace components.
> >  
> >  properties:
> >    compatible:
> > -    items:
> > -      - enum:
> > -          - qemu,trace-component
> > -      - const: riscv,trace-component
> > +    oneOf:
> > +      - items:
> > +          - enum:
> > +              - qemu,trace-component
> > +          - const: riscv,trace-component
> > +      - items:
> > +          - const: sifive,trace-encoder0
> > +        description: SiFive Pre-ratified Encoder Trace Component
> > +      - items:
> > +          - const: sifive,trace-funnel0
> > +        description: SiFive Pre-ratified Funnel Trace Component
> >  
> >    reg:
> >      maxItems: 1
> > @@ -35,6 +42,16 @@ properties:
> >      description:
> >        phandle to the cpu to which the RISC-V trace component is bound.
> >  
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      phandle to a reserved memory region (shared-dma-pool) used for the
> > +      trace buffer of a pre-ratified trace component which has an embedded
> > +      RAM sink. The sink limit and write pointer registers of such a
> > +      component share their upper 32 bits with the sink base address
> > +      register, so the trace buffer must not cross a 4GB boundary. The
> > +      region must be aligned and sized accordingly.
> 
> Should this be restricted to only the sifive compatibles?

Ah yes! will fix!

> 
> > +
> >    in-ports:
> >      $ref: /schemas/graph.yaml#/properties/ports
> >      patternProperties:
> > @@ -117,4 +134,69 @@ examples:
> >        };
> >      };
> 
> Looks like existing examples used 2 spaces and then you used 4. Be 
> consistent.

Roger! thanks for the catch!

> >  
> > +  - |
> > +    // Example 2: SiFive trace encoder and funnel connection
> > +    reserved-memory {
> > +        #address-cells = <1>;
> > +        #size-cells = <1>;
> > +        ranges;
> > +
> > +        trace_buf: trace@80000000 {
> > +            compatible = "shared-dma-pool";
> > +            reg = <0x80000000 0x1000000>;
> > +            reusable;
> > +        };
> > +    };
> 
> Don't show providers in examples.

Got it! will fix!
> 
> > +
> > +    encoder-0@2000000 {
> 
> Drop the '-0'.

Got it! will fix!

> 
> > +        compatible = "sifive,trace-encoder0";
> > +        reg = <0x2000000 0x1000>;
> > +        cpus = <&CPU0>;
> > +
> > +        out-ports {
> > +            port {
> > +                encoder0_out: endpoint {
> > +                  remote-endpoint = <&funnel_in0>;
> > +                };
> > +            };
> > +        };
> > +    };
> > +
> > +    encoder-1@2001000 {
> > +        compatible = "sifive,trace-encoder0";
> > +        reg = <0x2001000 0x1000>;
> > +        cpus = <&CPU1>;
> > +
> > +        out-ports {
> > +            port {
> > +                encoder1_out: endpoint {
> > +                  remote-endpoint = <&funnel_in1>;
> > +                };
> > +            };
> > +        };
> > +    };
> 
> This is pretty much the same as encoder-0, drop. Is encoder-0 really 
> that different from the existing examples? We generally only have 
> multiple examples if they are substantually different.

This is trying to demonstrate tha a funnel could have several input
nodes. Can this node stay if it serve such purpose?

> 
> > +
> > +    funnel-0@2002000 {
> 
> Drop '-0'.

Roger! will drop!

> 
> > +        compatible = "sifive,trace-funnel0";
> > +        reg = <0x2002000 0x1000>;
> > +        memory-region = <&trace_buf>;
> > +
> > +        in-ports {
> > +            #address-cells = <1>;
> > +            #size-cells = <0>;
> > +            port@0 {
> > +                reg = <0x0>;
> > +                funnel_in0: endpoint {
> > +                    remote-endpoint = <&encoder0_out>;
> > +                };
> > +            };
> > +
> > +            port@1 {
> > +                reg = <0x1>;
> > +                funnel_in1: endpoint {
> > +                    remote-endpoint = <&encoder1_out>;
> > +                };
> > +            };
> > +        };
> > +    };
> >  ...
> > 
> > -- 
> > 2.43.7
> > 

Best regards,
Leo
