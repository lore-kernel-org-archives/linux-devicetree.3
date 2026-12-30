Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615168;
	b=stejT1bYGLYeSGTa49/IqyQcM46QhSMMLUg72zv6QyDy/1fRtksgCHVQ4DUmlkZoLLDH
	 1cvDslf1yy1+3FLqToYVSqzZBdZOadMQ8kjcxjceVCBrI8j1V6CsVnD5K3XeA4oKxiDNb
	 k6TMEyRWxa9a7QclqeFsBso8JSsC2IpJRK875CK4ywF8b/uS4FYPAhFxajjB7G/G7D+FY
	 Tk8lJIGfyAe2ns+5dUoBBHSSUb41UB14cN3udHyz9pkmuNFTjLjAVAjI89GNOZiDYm04q
	 30IYrBnLyg2xADZcF6e8m1ryM+ikselOwEMBs28RZGlHF4qpJ6mn+VjABLaCxYAdQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=YSd/dLjM1AamiVXdgFvq9DWzrmAnhmkTwJJgXpOhW/A=;
	b=LOYQiadg2wQTD5ucFL1ljfPHiCKogB6gisxKZgwZcvx0VtLBAQN3l5kK4cF/NCRpetcX
	 42ZL6Gw21qIUM6f4AWC+ixEFR6zW6hFvJkQ7qTj183V0p5tLraANbnj6zMJe4P3fd13H8
	 r4tGBh3MP4i9pyx2O3jS8Zx1PW+lj3JK3XdHR7u33q1rGs+aP7xP9tlCoKDqS05dSXIqV
	 A3+WdTysjhDnI0dkYh/iHdkA4zvdzfWmt0tnaJzfQyFpq8MhXZZqlGZSzsyhvy9lHLOH8
	 Z6JKof9fuNRpiRx29m3VknpwPYrfBEAIwkjcJt1DKthv6Kp0z0dfRGnwfz5Aq3yVLWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=amzLrndR;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A63606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A63606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=amzLrndR
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce4b60621f4so279960a12.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 23:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798615168; x=1799219968; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSd/dLjM1AamiVXdgFvq9DWzrmAnhmkTwJJgXpOhW/A=;
        b=amzLrndRT8oFmykz/wrfGqgc/zKIFFNmSnM90C4lpcS/IM7mBqb1dCKIWoBAxIzOdV
         6A9VjB6wCxyH3faPy/BC/3FJdYrTYfAzZGLLrC3LyaTx+g8bghJT+jCcbdqbCMwxaY01
         4szxwR4NI1ROn5bZvEXTolyP+4I5uiZEwsSGDKSezxGjb/CJF7RkBvpxMWQfL3MmS9io
         RXK5aKlccwWZ78lkRX6rtpayh8GwB4lkOdl3MctYoU20RthcIuA5grtoI7lR3XCveARK
         jrmF111nxp81CrJ+Nm+9rXpYj6XoYTlUST1IeI5+olBwbB9hRIuY1/YBKdLFXXHVkx/H
         6Aww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615168; x=1799219968;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YSd/dLjM1AamiVXdgFvq9DWzrmAnhmkTwJJgXpOhW/A=;
        b=0AzqgDMDEANupC01zzJyig3KhifkCaQX7uCnHqBLzQhqhK3LHeMH093XFTjeggm6yz
         E6ZngR+oIubWhFyaS7xT0j3hOaw/W0jfu4io86SiKND81DNgyn1VxSiac9I1uFfpu3j8
         dlzHudJ19ezMY6j+z0zoNSHDMheBOH5RwpszegeWH5rbzJm2xHdGiJT320f/JMAgN39i
         N3b+Q7WY0X7TNddDJ/5Qoi1H0pXrqI3QjhSbQ6fVehmARc27MSm5HGO3WNyct142YGf5
         Ck2pC8eCqv4UD301blBTG+ExwFJwb1bvZtX4HdfEoRfDNPddvBgM1Oj38YWhjmqpeWpZ
         u0OA==
X-Gm-Message-State: AB4q+uGNvvZpBEwgPLKwxTnivLqmHL/mA8bCHOZhPhlkaeOergQTUjTV
	g5L4H9T8TROxo/nofCTMCEncyt2FDYkRsnM0g8OIDd9FAnVfHtbPPeCGZjnxHOUnuz4=
X-Gm-Gg: AZFdTZfWu+gOsWoYsUw9J8xGVVkzdbJkDjg7qI8bq4/leP2EAPlgKTbgwsLoyFPwAE1
	RUkJyBjh5I7yGKmBz5SnQacs/4eWjJHaFzJM1p3Abz5d4vlY18n5FIQP7nG4nKz38CH8LLJEhL8
	ktEOcOvwxe13IpixkkRA6URK3l5/YPwhDhqmPtr4tIrgXBaXtsyeARO4d7rUwsq/ljWbtyMCGFF
	30fUCDv3nwHj0sI5vU1XIQpeLEz2GXFbLT2GiPbQm6EXuokTo6DCeFrmCh4UYBIXj2AlGHNUYDH
	W/ST8p7swdrj9e/ZRfmD+ZXCOXrCW15OQ/UQPjgP8o4OpY9AifY7lM8iQ/LM/lLZyJinnbWeJ7K
	wKwyADzIOc/DvF1f6+GhWRUVq71UKLw6GLjSUTuqfpNUVZ7zu5voMbpW+vj+AGJT7UYsQ5CmDVF
	Tfs5ywQEVZzUoExS/Ci4CCvOP5ABf2ZdnLaIDf9qJOAsgOkv7yZj41BJtxqG1rVHMLGpcbp9k8T
	EQp7vgStRrXSQUXH0Cy5LeIbWldwDqf3GbVkidmLw+C3WaGXgIZIS/grM0BcsEHaYd+mqwpOl4D
	6M/4EvKk+YEUuBdaFmuJECj46Zwv1Hht19ddu664joMAOd8v
X-Received: by 2002:a17:90b:17c2:b0:3bb:818d:35e8 with SMTP id 98e67ed59e1d1-3bbbb7c763bmr19037969a91.35.1798615167442;
        Tue, 29 Dec 2026 23:19:27 -0800 (PST)
Received: from plin-1878 ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm29031569a91.0.2026.12.29.23.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:19:27 -0800 (PST)
Date: Wed, 30 Dec 2026 15:19:20 +0800
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, pjw@kernel.org, samuel.holland@sifive.com,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	jim.shu@sifive.com, zong.li@sifive.com, greentime.hu@sifive.com,
	robin.randhawa@sifive.com, raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <azSweCrK4aRwHqi3@plin-1878>
References: <20261209104031.190581-1-peter.lin@sifive.com>
 <20261221-crazy-raven-of-gaiety-fabd6e@quoll>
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
In-Reply-To: <20261221-crazy-raven-of-gaiety-fabd6e@quoll>

Hi Krzysztof,

On Mon, Dec 21, 2026 at 11:36:54AM +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> > Add binding for the SiFive wgChecker, a programmable access controller
> > integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> > 
> > At this initial stage, the binding is designed for M-mode firmware
> > to configure wgChecker partitions during platform initialization.
> > Linux typically runs as an untrusted World and does not require a
> 
> "world", or is it some proper noun?

Yes, you're right. I'll reword it to “an untrusted world” and update
the commit message.

> 
> > wgChecker driver; instead, it operates within the constraints enforced
> > by firmware-configured partitions.
> > 
> > wgChecker acts as an access-controllers provider, with consumers
> > (protected devices) referencing it via the standard access-controllers
> > phandle to declare their access requirements.
> 
> Yeah, but where is the user of this binding?

The user of this binding is any trusted agent authorized to configure
wgChecker (holding the trusted WID), such as OpenSBI or a trusted S-mode
OS.

> 
> > 
> > Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> > Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> > ---
> > Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> > bindings series v3 [1]. It is submitted separately so that the pending
> > RV-Worlds ISA DT bindings do not block the review and integration of this
> > SiFive wgChecker binding.
> > 
> > [1] https://lore.kernel.org/linux-devicetree/20260812122131.1534906-1-peter.lin@sifive.com/
> > ---
> >  .../access-controllers/sifive,wgchecker2.yaml | 178 ++++++++++++++++++
> >  1 file changed, 178 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> > 
> > diff --git a/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> > new file mode 100644
> > index 000000000000..a43dc737bfeb
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> > @@ -0,0 +1,178 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +# Copyright (C) 2026 SiFive, Inc.
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/access-controllers/sifive,wgchecker2.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: SiFive WorldGuard Checker
> > +
> > +maintainers:
> > +  - Yu-Chien Peter Lin <peter.lin@sifive.com>
> > +
> > +description: |
> > +  The RISC-V Worlds ISA extension defines World IDs (WIDs) as architectural
> > +  identifiers that tag each system transaction with its originating context.
> > +  System integrators assign WIDs to execution contexts such as privilege
> > +  modes, trusted execution environments, or other isolation boundaries.
> > +
> > +  The SiFive WorldGuard Checker is a hardware firewall positioned in the
> > +  system interconnect fabric. It supports up to 32 WIDs and inspects every
> > +  transaction, evaluating the WID against access control policies encoded
> > +  in checker slots for each protected resource. Transactions from
> > +  unauthorized WIDs are blocked and reported as bus errors, interrupts, or
> > +  both.
> > +
> > +  This enables spatial partitioning of memory regions and memory-mapped
> > +  devices across execution contexts. Different address ranges can enforce
> > +  distinct policies, allowing isolated workloads to coexist with
> > +  hardware-enforced protection.
> > +
> > +  The wgChecker acts as an access-controller provider as defined in the
> > +  access-controllers framework. Protected devices are consumers that
> > +  declare their access policy via the access-controllers property.
> > +
> > +allOf:
> > +  - $ref: /schemas/access-controllers/access-controllers.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    items:
> > +      - enum:
> > +          - qemu,wgchecker2
> > +      - const: sifive,wgchecker2
> 
> Why isn't this SoC specific? And why QEMU implementation is compatible
> with sifive, not generic riscv one?

There is no generic RISC-V wgChecker spec. wgChecker is a SiFive IP
block, so the QEMU virt implementation ("qemu,wgchecker2") falls back
to "sifive,wgchecker2" rather than a "riscv,*" compatible.

No public SoC with this IP is upstream yet, so "qemu,wgchecker2" is the
initial concrete target [1]. Future SoCs will add
"<vendor>,<soc>-wgchecker" ahead of "sifive,wgchecker2".

> 
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  interrupts:
> > +    maxItems: 1
> > +    description:
> > +      Interrupt line asserted when a WID access violation is detected and
> > +      interrupt reporting is enabled in the slot configuration (IR or IW
> > +      bits set).
> > +
> > +  "#access-controller-cells":
> > +    const: 1
> > +    description:
> > +      Specifies the partition identifier to reference a partition child
> > +      node that defines the access control region, WID permissions, and
> > +      access failure configuration. The special ID 0xFFFFFFFF indicates
> > +      that the consumer is not associated with any partition. No partition
> > +      applies to it and no access is granted.
> > +
> > +  "#address-cells":
> > +    const: 1
> > +
> > +  "#size-cells":
> > +    const: 0
> > +
> > +patternProperties:
> > +  "^partition@[0-9a-f]+$":
> > +    type: object
> > +    additionalProperties: false
> > +
> > +    properties:
> > +      reg:
> > +        maximum: 0xFFFFFFFE
> > +        description:
> > +          Partition identifier. Must be unique within the wgChecker node.
> > +          The value 0xFFFFFFFF is reserved and must not be used.
> > +
> > +      sifive,wg-region:
> > +        $ref: /schemas/types.yaml#/definitions/uint32-array
> > +        description:
> > +          Protected memory region encoded as a base address and size.
> 
> Memory region of what?

Will refine wording:
System physical address range [base, base + size) of downstream
memory or MMIO covered by this partition. ...

> 
> > +        items:
> > +          - description: Upper 32 bits of the base address
> > +          - description: Lower 32 bits of the base address
> > +          - description: Upper 32 bits of the region size
> > +          - description: Lower 32 bits of the region size
> > +
> > +      sifive,slot-permissions:
> > +        $ref: /schemas/types.yaml#/definitions/uint64
> > +        description: |
> > +          64-bit WID permission bitmap. Each WID N uses two consecutive bits:
> > +            - bit[2*N]  : Read  permission for WID N
> > +            - bit[2*N+1]: Write permission for WID N
> > +          Set bits grant access.
> > +
> > +      sifive,slot-config:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        maximum: 0x1F
> 
> All numbers are lowercase hex
> 
> > +        description: |
> > +          Access failure configuration flags for this slot:
> > +            bit[0] (ER): report read  violations as bus errors
> > +            bit[1] (EW): report write violations as bus errors
> > +            bit[2] (IR): report read  violations via interrupt
> > +            bit[3] (IW): report write violations via interrupt
> > +            bit[4] (L) : lock this slot against further modification
> > +          Bits[5:31] are reserved and must be zero.
> 
> How binding can have reserved bits? For what and why would we even want
> to reserve something? Looks like you just put here hardware register
> stuff.

Will fix, sifive,slot-config is going to be replaced with semantic
properties sifive,bus-error-on, sifive,interrupt-on and sifive,lock 
in v2, e.g.:

  partition-dram-0 {
      sifive,wg-region = <0x0 0x80000000 0x0 0x40000000>;
      sifive,read-worlds = <0 1 3>;
      sifive,write-worlds = <0 1 3>;
      sifive,bus-error-on = "read", "write";
      sifive,interrupt-on = "write";
      sifive,lock;
  };

Thanks!
Peter Lin

> 
> Best regards,
> Krzysztof
> 
