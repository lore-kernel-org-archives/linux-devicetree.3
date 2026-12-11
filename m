Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995590;
	b=DuITDjeI5ivfpEKgkMOy3C+gs9jiwAs9QutEYNcw9ADQZJeHDqCMPJlPDY59xH55avbs
	 tGSXwyi+loaXPF4UVwW9b33D5tNw5gCBMAuuz34/t3pxX7K7WpscdwBLfzMTmG8vIlkTj
	 ni1kP1bW0jcgKRdxiWHoLYQgctJcRtqE+CEeGeLT10IA+6iCIeKWPblVjEMyZCIGmey0I
	 25VEn5gkPv6tohumDuspKxjNFv1BB7haypWLpTuxVXvYUnHSoMB+9VhQYG2eXuwXhCREn
	 sH+Lai5MJF6lqXlumzzGjAzmBg0jaVnDGlFK6DEUrMU3sxCvPjx7HWFhp8HLwr9k/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qQCRMr0de8wJI8/N/l9HHH0MeLTsmAL897yc8kuG080=;
	b=ARv27moCzei9r7/fMibqFYwiCFnm36/Erl5Zre/Ex01givHxRGeAaOkHB/TsnULIFqv1
	 xvqDaCIJH7qH6HS93d9QZlT9q4JKkBNSYyDEbZk9kwqN/ey+xQpaqexFkR+gz7zgOEWBq
	 V/PdVu4DCtV/UIFf/hfq1zpbymG7do/jrEwCEzQNUYyb25p+Hgt+uQe/AOTY52gKD4alZ
	 nIgHUphw1sc6zMhloUoRpKfk4WX7W3KEu2utwmlZPePBzytsRkbv199GDdP+ZAVyjGhH5
	 TtbOHZzdMlUStJerJ/Gg9FtXH6/sx67fUtIj01OlJO+fXYS3AYzQMYOR0ki3eNpWyWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=U3CBhk8L;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A16C606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A16C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=U3CBhk8L
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b76e3c8cso504482a34.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796995588; x=1797600388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQCRMr0de8wJI8/N/l9HHH0MeLTsmAL897yc8kuG080=;
        b=U3CBhk8LM33zUKD1fVg78hV/NI3XTvTs1Vp6uTUB0hwemUfGcecBWkjo9xWpHN04Ox
         waGbsPbsFqSmKr8zOkujsfcUsu8GPCQcglHcZBFz1Pr6cP+Vqk3FoEEZFwdlDVfpROPj
         53DG0ib6nHYuUKTTCjXABII9EKl/VkpXz0PY+OrHCiLzC6/D1TePqH0QkAjUBGhTWTz4
         7R8aU6Yj+R24VS7EdsfXpK57X1g07HmmBeN1lvwgXiTpxLt0iEkJUPUiWG8HokEWdHmZ
         i9LnHYAOnsPdyKx30dBY7avvuBwxSe0qar+B1tOuV87nx34Get6ZgCEZS2J5hroJ7Fqj
         CkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995588; x=1797600388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQCRMr0de8wJI8/N/l9HHH0MeLTsmAL897yc8kuG080=;
        b=HTIxvzMKjuDe4TUnrj68nflD3aFhvi3e3Bex9zqO3D/cym4nkzYSjd4RcTRPVoiX91
         rx86zjbdYb0MFP+UywFNImOJ7wJnuwArR5Enrr/VBNKRnA5MUruJrpwI6tXrjM57/5+o
         X6fXenkUDaW2m4Wi3o8UO+1n9gpEZ0Nv7xjMpe6fwRvTASFZ+PbB9LtS0iJfgCfjddCm
         mkKsLQEUwH6EDsfaUj7Fq3vh+ZuSlQe1AXjJg+9rLf/Am1PbOh+fRXaqCt0l7obzax8S
         zUiS99R0UJyZeaSg+DOJFV+skGuZeWLL55JjEgYvTGFWxXbpvyJU3v4jGi2m+05bCocl
         N14Q==
X-Forwarded-Encrypted: i=1; AL+hErHImjOsSIlQBO5GNiT3INjCGBQmvdTFXi7mI4vi63ZvmeyroTZ0PQpoj5tmAsoOjL2Q780cJMMGmLCe@vger.kernel.org
X-Gm-Message-State: APuU4Z+hTSxa9zlNR4V2dw56AKghTOIayJg2cPV8Ng2AKyoyQ0qZ92k5
	y5dIazd3hHZKK/qWFR7UVxp82Ume93/DmbV+goFboDJCp2RkD3jHxUNZTHUl4lmbA4Q=
X-Gm-Gg: AZFdTZeig402QqvCdpGo1vSvVwJcwb4/3qEKd2Edz74sMvcZZNOCs+VzmHCPb/TYHPi
	k6IVyB/y9KYQAJPcweYKveS6RORw5Pl+BOM+g9+LKcyM3rG4eYUZfHkuEek6XgbJoNHbRg7+BAv
	HiCalztYnuPgopjcei2o+tRQJrDT3vJRN9Z5wBrR2Gp3TGzAsVfZJbdGH0/s9oHDGpDlsKsPoYd
	dIdw20Gcd0l0J6aeOTZjzFm+eYPys53U6Qtmar46H28xrkS015h5qXiOXv3+3eeQbuWLvC88AW8
	Hy6ToU6R83kxvvbKBvXThBlMHS+bq5MsIUelchijfbsRy3ZuzGFDMc7zAG+zyMYeXyQGWCY9E41
	qXO1KiWj7w1ZsCI30y3bLR/UsSl9DrlLArBgcGlAMV+xdVLUR5tCwSDZ9lc//ouChPJmvRlIAtu
	I4ZfMuHimsYMNushh36B531FILrK8ACI4LMjFjrtgqbB/Kd+RbZetyDdR+o7Tq2nnuUbWnVPWTh
	SBIUJBcN9PVN3h3pL0PCeF0p22R0ZwDH1Op2cH9HnA4KEcS+qqArITV6sCoNQTcgU94UpYMUxGW
	+HUlDhSm3cTGqzY4I/Xsgbz6BJwk2Dg/
X-Received: by 2002:a05:6830:640f:b0:861:69b7:9a2e with SMTP id 46e09a7af769-8645bf973edmr3018819a34.10.1796995588294;
        Fri, 11 Dec 2026 05:26:28 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d48378sm1503130a34.15.2026.12.11.05.26.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:26:27 -0800 (PST)
Message-ID: <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
Date: Fri, 11 Dec 2026 07:26:26 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
To: Thomas Gleixner <tglx@kernel.org>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-3-elder@riscstar.com> <87bj6ti456.ffs@fw13>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <87bj6ti456.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 8:47 AM, Thomas Gleixner wrote:
> On Wed, Dec 09 2026 at 14:23, Alex Elder wrote:
> 
>> +static void tc9564_msigen_irq_handler(struct irq_desc *desc)
>> +{
>> +	struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
>> +	struct irq_chip *chip = irq_desc_get_chip(desc);
>> +	struct irq_chip_generic *gc;
>> +	unsigned long status;
>> +	unsigned long hwirq;
>> +
>> +	gc = irq_get_domain_generic_chip(irq_domain, 0);
>> +
>> +	guard_chained_irq(chip, desc);
>> +
>> +	status = irq_reg_readl(gc, MSIGEN_INT_STS_OFFSET);
>> +	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
>> +		generic_handle_demux_domain_irq(irq_domain, hwirq);
>> +
>> +	/*
>> +	 * Unmask the MSI vector.  If any interrupts are still asserted
>> +	 * then this will cause the MSI to be regenerated.
>> +	 */
>> +	irq_reg_writel(gc, MSI_MASK_VALUE, MSIGEN_MSI_MASK_CLR_OFFSET);
> 
> This unmask comment is confusing vs. actual mask()/unmask(). That's more
> an EOI to the MSIGEN hardware, no?
The name of the register is MSI_MASK_CLR.  I think the
hardware people view it as the MSI vector being masked
when it sends an MSI to the host, and it stays that way
until the host unmasks the MSI by writing it.

But yes, this write is signaling that we are done handling
the current MSIGEN interrupt, so is basically EOI.

>> +static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
>> +{
>> +	struct tc9564_msigen *msigen = irq_domain->host_data;
>> +	unsigned int irq = msigen->irq;
>> +
>> +	irq_set_chained_handler_and_data(irq, NULL, NULL);
>> +	synchronize_irq(irq);
> 
> This synchronize_irq() is a NOOP and therefore wishful thinking.

Interesting.  I added this in response to a suggestion from
Sashiko.  Yet it seems to have triggered a "whole thing" in
your mind about chained handlers...

I read your description of the things that can happen.  But
for now I'm going to skip over that, because I think the main
point is that the chained handler infrastructure actually
gets in the way of correct behavior in (at least) our case.

. . .

> Sure we could make that chained thing more "robust", but then the
> "Faster" advantage will be even more diminished while many of the other
> down sides still persist.
> 
> So something like the incomplete and uncompiled below should just work
> and cure all of the above.
> 
> I hacked this up just to see how that works because after thinking about
> this I need to actually look at the other existing instances of modular
> drivers using chained handlers.

It looks like the main thing you're doing is using a "hard",
non-threaded IRQ handler rather than a chained IRQ handler.
It appears to have identical functionality, but is simpler
and avoids anything in the "chained" layer.

Your handler loop explicitly checks for a zero status to make
the point that we might not need to write the MSIGEN EOI.
I've looked at the documentation but so far haven't found
anything indicating whether we need to do that in that case.
If I can force the "0 set bits" condition somehow I can find
out emperically.

A few other things:
- The domain and generic chip are instantiated the same way,
   but we hang onto the domain pointer because we need it (in
   addition to the mapped registers address) in the interrupt
   handler.
- Because we need two fields saved in the msigen structure,
   the msigen pointer is passed to request_irq().  (Previously
   we passed to irq_set_chained_handler_and_data() just the
   irq_domain pointer.)
- The IRQ is set up in the irq_domain_info->init callback
   It is torn doen down in its ->exit callback.
- For that to to work, we stash the pci_dev pointer so it
   can be used in the domain init and exit functions to
   allocate/request and free the IRQ and vectors.
- Within the handler readl()/writel() are used rather than
   irq_reg_readl()/irq_reg_writel().  This is more direct
   (and doesn't need the generic chip structure).


I had to make a few small adjustments, but you're right, your
suggested approach "just works".  Yes, the irq_domain pointer
needs to be set before requesting the IRQ, so it's available
immediately for the handler to use if necessary.

I've been working on understanding more deeply what you said
about chained handlers, but I think I'm going to post the next
version of this code after I review it this morning, using
your suggested approach.

Thank you very much Thomas.

					-Alex

> Thanks,
> 
>          tglx
> ---
>   drivers/irqchip/irq-tc9564-msigen.c |   79 +++++++++++++++++-------------------
>   1 file changed, 38 insertions(+), 41 deletions(-)
> 
> --- a/drivers/irqchip/irq-tc9564-msigen.c
> +++ b/drivers/irqchip/irq-tc9564-msigen.c
> @@ -45,8 +45,10 @@
>    * @irq:	IRQ number for MSIGEN
>    */
>   struct tc9564_msigen {
> -	void __iomem	*ioaddr;
> -	unsigned int	irq;
> +	void __iomem		*ioaddr;
> +	struct irq_domain	*irq_domain;
> +	struct pci_dev		*pci_dev;
> +	unsigned int		irq;
>   };
>   
>   #ifdef CONFIG_SMP
> @@ -79,44 +81,53 @@ static void tc9564_msigen_irq_chip_exit(
>   	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
>   }
>   
> -static void tc9564_msigen_irq_handler(struct irq_desc *desc)
> +static irqreturn_t tc9564_msigen_irq_handler(int irq, void *data)
>   {
> -	struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
> -	struct irq_chip *chip = irq_desc_get_chip(desc);
> -	struct irq_chip_generic *gc;
> +	struct tc9564_msigen *msigen = data;
> +	irqreturn_t ret = IRQ_NONE;
>   	unsigned long status;
> -	unsigned long hwirq;
>   
> -	gc = irq_get_domain_generic_chip(irq_domain, 0);
> -
> -	guard_chained_irq(chip, desc);
> -
> -	status = irq_reg_readl(gc, MSIGEN_INT_STS_OFFSET);
> -	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
> -		generic_handle_demux_domain_irq(irq_domain, hwirq);
> +	status = readl(msigen->ioaddr + MSIGEN_INT_STS_OFFSET);
> +	// CHECKME: Does !status even need the EOI below?
> +	if (status) {
> +		struct irq_domain *irq_domain = msigen->irq_domain;
> +		unsigned long hwirq;
> +
> +		for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
> +			generic_handle_demux_domain_irq(irq_domain, hwirq);
> +		ret = IRQ_HANDLED;
> +	}
>   
>   	/*
> -	 * Unmask the MSI vector.  If any interrupts are still asserted
> -	 * then this will cause the MSI to be regenerated.
> +	 * EOI the MSIGEN chip. If any interrupts are still asserted then this
> +	 * will cause the MSI to be regenerated.
>   	 */
> -	irq_reg_writel(gc, MSI_MASK_VALUE, MSIGEN_MSI_MASK_CLR_OFFSET);
> +	writel(MSI_MASK_VALUE, msigen->ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
> +	return ret;
>   }
>   
>   static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
>   {
>   	struct tc9564_msigen *msigen = irq_domain->host_data;
> +	int ret;
>   
> -	irq_set_chained_handler_and_data(msigen->irq, tc9564_msigen_irq_handler, irq_domain);
> -	return 0;
> +	ret = pci_alloc_irq_vectors(msigen->pci_dev, 1, 1, PCI_IRQ_MSI);
> +	if (ret < 0)
> +		return ret;
> +
> +	msigen->irq = pci_irq_vector(pci_dev, 0);
> +	ret = request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD, msigen);
> +	if (ret < 0)
> +		pci_free_irq_vectors(msigen->pci_dev);
> +	return ret;
>   }
>   
>   static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
>   {
>   	struct tc9564_msigen *msigen = irq_domain->host_data;
> -	unsigned int irq = msigen->irq;
>   
> -	irq_set_chained_handler_and_data(irq, NULL, NULL);
> -	synchronize_irq(irq);
> +	free_irq(msigen->irq);
> +	pci_free_irq_vectors(msigen->pci_dev);
>   }
>   
>   /*
> @@ -142,11 +153,6 @@ static struct pci_dev *tc9564_msigen_fin
>   	return ERR_PTR(-ENXIO);
>   }
>   
> -static void tc9564_msigen_free_irq_vectors(void *pci_dev)
> -{
> -	pci_free_irq_vectors(pci_dev);
> -}
> -
>   static int tc9564_msigen_probe(struct platform_device *pdev)
>   {
>   	struct irq_domain_chip_generic_info dgc_info = {
> @@ -173,7 +179,6 @@ static int tc9564_msigen_probe(struct pl
>   	struct reset_control *reset;
>   	struct pci_dev *pci_dev;
>   	struct clk *clk;
> -	int ret;
>   
>   	pci_dev = tc9564_msigen_find_pci_dev(dev);
>   	if (IS_ERR(pci_dev))
> @@ -195,21 +200,13 @@ static int tc9564_msigen_probe(struct pl
>   	if (IS_ERR(reset))
>   		return dev_err_probe(dev, PTR_ERR(reset), "failed to get/deassert reset\n");
>   
> -	ret = pci_alloc_irq_vectors(pci_dev, 1, 1, PCI_IRQ_MSI);
> -	if (ret < 0)
> -		return dev_err_probe(dev, ret, "failed to alloc irq vector\n");
> -
> -	ret = devm_add_action_or_reset(dev, tc9564_msigen_free_irq_vectors, pci_dev);
> -	if (ret)
> -		return ret;
> -
> -	msigen->irq = pci_irq_vector(pci_dev, 0);
> +	msigen->pci_dev = pci_dev;
> +	msigen->dev = dev;
>   	info.host_data = msigen;
>   
> -	irq_domain = devm_irq_domain_instantiate(dev, &info);
> -	if (IS_ERR(irq_domain))
> -		return dev_err_probe(dev, PTR_ERR(irq_domain),
> -				     "failed to instantiate IRQ domain\n");
> +	msigen->irq_domain = devm_irq_domain_instantiate(dev, &info);
> +	if (IS_ERR(msigen->irq_domain))
> +		return dev_err_probe(dev, PTR_ERR(irq_domain), "failed to instantiate IRQ domain\n");
>   
>   	return 0;
>   }

