Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857294;
	b=U16y76Bz5hXOZqhcEek5fCItlpk28YjEx0ATugoMGZjnFQ8YnxTKClByY3240LMgOmKe
	 1m9xjggr5w+NC5Y1yd+qVAyyC6slXARTnzxeYoe+dCYpEuJo7VPAJ6uVnvOLbaGkM1uXA
	 bPDJISCGoRU6og45JHHA3zuYNSviHWv1NddLCTL0lJSGsLJwdmV46TDYmV9HuOJO2kxg9
	 iE7UD7tpab1TeiXpCFI2v6nPbkFxvj0v90msmY9Sg98OU3xSH+zwrGNICpajFlY+aebOZ
	 pFtLJziCDFs1+I7u9rgXz1qZpzC8vnBFouWZreVYfRENwYvS/TIIj6dyMQyWdhlYIfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
	b=I36jD0TzCMd5fs3sbZfJpWyf3DckOXS11P8OKrClNhaCIZI2HHklj4r722H3FlGDnHj5
	 QW1MeOo6UCAh2kB+uBn1Sye/IPaY1Dm3jybKhJeopL+HOgomaEX/cYG5yxF0e90qEzIjD
	 1qyrk4v5FkBWPfVfVmfVVZXbQAb4LnfLEnkwsIf1qzJExsEScSxG1NNTyVqfOOhoj7uw+
	 SKzZqwoYcZ3wyOfd8Yoli60XvvqspaDaX6CQC419wTVXQJ7vjrPQBsOiZx4zR/2QAX+dx
	 /sGPBQgImzHh/yCDBli4G6uYju8vUbrEQnFSNJ7XmG3Ayoi1GaYqRqe6EsjqYG8/Wag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=aIcJObkE;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B35D606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 23:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B35D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=aIcJObkE
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso536666fac.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 15:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796857293; x=1797462093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
        b=aIcJObkESU+ZIQyxINYryHBUM+ecIzrDUwDw786d2JbmwWxNx6s1XxsFnFJwwH3U+9
         A5tvUhPnh02WOoyXPWG3QYHLuEWE+BXg8MtTZXNnEj6w1WC8l95e1eCu1llkSpi4h7P/
         QJI1HnNtjYIgEmTs5NqEZHVC6BrrW5XHKktiRRVlKOswlQXGDyr5G9/4DIief0ujAweJ
         fJaTafVlQSEuq9XT8j4ywg6llbxDKsG7F+TsaNrA63841wS7csgGsrbQAf8/q46yERGb
         4EoqyvKvDyIhEyE0/KOYQyC1yoIAckvy/3Vebw4Cfr2sdel0I5S/EPkX6rUF4fZYVnjd
         +uXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857293; x=1797462093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
        b=2sSI0q93QbdPsgrz39rRFPkJbzU9qqwGjzL7dZh6UAK5MY2jYe5FzyU3mLfWL6Ye5j
         gMyMnBU48vRr5PnssTU1RW9MFxIBKfuWbISE9NKsYj7wTBi7wBfss3ac58QBh8xJLCgi
         tjjREIcSQ8OOPZhvANYKYDrenoh6WFJ3d5/vhXZZqxTDcHRtRKJaVgBuo15uI4iR41lf
         oXmu4/1S7Q/mn0BeS3UApxxUJbErdHFUj35y9plo1Pa2yiKxwoxBZBwBFFvfsbZLaua5
         BI0jJVMYp1ymCJZC0rRL/Q/n5jS1aYE2CPxMEjUTAmPaPfzcQRSI6fEvT7gHgH4r6PkE
         4heQ==
X-Forwarded-Encrypted: i=1; AL+hErH7SSZCIdB4fuiTVREqBCQg/0ZKHoqvOaX5VHjF8sv/HRjBDnkl/P+XHOEnUPxonQ2yMc+NjZ4C7X9c@vger.kernel.org
X-Gm-Message-State: AB4q+uHOxoFV48Rf5XuGndK7pJqZ58yhaQ0oLxavZrfwOVqpBRh21NMZ
	yJWBHDfK0yjaw2uLENHCHopPS7IMFfSsus92mPq/DV+0j9UUaCXBr/ulrYK9xhcKm6g=
X-Gm-Gg: AZFdTZfb4WkNqHxFDat5d5sYcSEqWizcF8CSv4bRYOv4+xrmkEauTz40i3dmuORJ08+
	w2QERS1FFiwW+Pq8badksl1lJb3i5wa+ZNkyEuiyqArsc4FoAG/3tna8tCNZqfoz4aiT5QpNjT0
	ZK6v+PANKgHkIUv1VfvfIvy96QaepezC9WWNKjf/cj8FFCfWTbApqPUa0r6vKz4USMp0ZHmu4ur
	pFPLt0g6ltrj7GrlQfcWFuks/cc3WzD68Auhe6UULbBSA4WISlnTQUf0oj78pKogeEQJ/o6gXUb
	fCZyKHSamLCZ1VpHHnRQZgO0X0WMzays5Umi9an5fslXsfME2I8/SPCmhjX+6wPUfGLbtYdEaPC
	nSZ7VlqI0MLJEFmHIfo/5ytzr9HOLGaVzXoTXFA1a50r8WTiRc7iDQ6OeVdwk5r1FE5d/WtqCTc
	pwi2DyG0tMH7yqe2Fr48gNMqCKMLo1j4xkgLEv6u4tZYlojwaxy7loi9YLS9wBdIp2Z9A2fGxMZ
	sPFcgRmvv7/QO4Igx8eq8Y+ZfDuHmp2LXXKKo5Zp2O8vnsYU0LTn/Tw2n9vDXJLUJpfeHcciW6/
	nrZaQ/SJ3i5miO8bJeECc4jwiT7GKgY=
X-Received: by 2002:a05:6870:b013:b0:4da:8fb9:1e75 with SMTP id 586e51a60fabf-4f514878981mr3489425fac.16.1796857293006;
        Wed, 09 Dec 2026 15:01:33 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm3091694fac.10.2026.12.09.15.01.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:01:32 -0800 (PST)
Message-ID: <57d03d0b-7518-4a74-87ef-4396758cb03d@riscstar.com>
Date: Wed, 9 Dec 2026 17:01:31 -0600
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
Subject: Re: [PATCH v5 2/2] PCI: of: update PCI function ranges dynamically
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
 <20261209191511.2042230-3-elder@riscstar.com>
 <sashiko-outbox-259508@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-259508@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] PCI: of: string literal in prop->name causes invalid kfree() on
>    dynamic node
> - [High] PCI: of: memory leak in of_pci_prop_ranges()
> - [Medium] PCI: of: dynamically updated ranges not reverted on remove,
>    stale on rescan
> - [Medium] PCI: of: non-empty ranges check skips TC9564 DTS and
>    conflicts with binding
> --
> 
> commit 652dc41bc1e4be43d8a43ee8c23e79ae8a77f3df
> Author: Alex Elder <elder@kernel.org>
> 
> PCI: of: update PCI function ranges dynamically
> 
> This commit updates of_pci_make_dev_node() so that a PCI endpoint with a
> pre-existing devicetree node and a "pci-ep-bus" child gets a dynamically
> generated ranges property when its ranges property is absent or empty.
> 
>> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
>> index 03181e472f77b..a21a41877f3b3 100644
>> --- a/drivers/pci/of.c
>> +++ b/drivers/pci/of.c
> 
> [ ... ]
> 
>> @@ -742,20 +745,98 @@ void of_pci_remove_node(struct pci_dev *pdev)
>>   	of_node_put(np);
>>   }
>>   
>> +/* Returns true if the ranges property was added or updated successfully */
>> +static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
>> +{
>> +	struct device_node *np = pci_device_to_OF_node(pdev);
>> +	struct property *prop;
>> +	u32 *value;
>> +	u32 size;
> 
> [ ... ]
> 
>> +	prop->name = "ranges";
>> +	prop->length = size * sizeof(u32);
>> +	prop->value = value;
>> +
>> +	/* The property value needs to be in big-endian byte order */
>> +	while (size--)
>> +		cpu_to_be32s(value++);
>> +
>> +	/* of_update_property() consumes the allocated property */
>> +	of_update_property(np, prop);
> 
> [Severity: High]
> Can assigning a string literal to prop->name cause an invalid kfree() when
> np is released?

Yes it looks like it.  I tried finding where the property structure
(and its name and value) got released after it was passed to
of_update_property() but was not successful.  Now I know.

I will set the name using kstrdup("ranges", GFP_KERNEL), and
will free the allocated property and value if that fails.

> of_update_property() links prop directly into np->properties without copying
> it.  If np has OF_DYNAMIC set, such as a node created by a devicetree overlay
> via of_overlay_fdt_apply() -> add_changeset_node() -> __of_node_dup(),
> teardown runs of_node_release() -> property_list_free() -> __of_prop_free(),
> which unconditionally passes prop->name to kfree().  Freeing the static
> .rodata string literal corrupts the slab allocator or crashes the kernel.
> 
> Mutating an OF_OVERLAY node outside its changeset also leaves an unexpected
> property reported by of_node_release().  Duplicating prop->name with
> kstrdup("ranges", GFP_KERNEL) or applying the update through an of_changeset
> avoids this.
> 
> [ ... ]
> 
>> +		/* If the ranges property is non-empty, just keep it.*/
>> +		if (of_get_property(np, "ranges", &rlen) && rlen)
>> +			return;
> 
> [Severity: Medium]
> Does skipping non-empty ranges properties leave the Toshiba TC9564
> placeholder ranges untouched and conflict with the pci-ep-bus binding?

The intent of this series was to operate only on an empty or missing
ranges property, so that one or more existing in-tree DTS files would
that specified ranges would be unaffected by this change.

However "pci-ep-bus.yaml" *does* say that minItems for the ranges
property is 1, which is problematic.  It looks like ranges might be
an optional property, however, in which case we can use a *missing*
ranges property to signal that one should be generated dynamically.

I'll have to discuss this with devicetree maintainers.

> In arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts, the TC9564 dev@0,0 and
> dev@0,1 nodes define non-empty placeholder ranges annotated as being updated
> dynamically, so rlen is non-zero and of_pci_make_dev_node() returns early
> without updating them to the enumerated BAR addresses.

The above is a correct statement.  However my intent was to update
that so that the ranges property was empty (or perhaps, removed).
I wasn't going to make that change until *this* series was accepted
though.

> In addition, Documentation/devicetree/bindings/pci/pci-ep-bus.yaml requires
> at least one item in ranges and
> Documentation/devicetree/bindings/misc/pci1179,0220.yaml lists ranges as
> required, so neither an absent nor an empty "ranges;" property is currently
> valid under the schema.

I will need to update the example in "pci1179,0220.yaml" at least,
in the same update as mentioned above (for the same reason).

At that time I'll make the ranges property not required.

At this time, no real hardware uses this code yet, so I think
there's still time to tweak these bindings.

> 
>> +
>> +		/*
>> +		 * Otherwise create a ranges property, defining an entry for
>> +		 * each BAR, and map BAR offsets to the PCI bus address based
>> +		 * on the BAR's assigned range.
>> +		 */
>> +		if (!of_pci_update_endpoint_node_ranges(pdev))
>> +			dev_err(dev, "failed to update ranges property\n");
> 
> [Severity: Medium]
> Will this leave stale BAR mappings in ranges across a PCI device remove and
> rescan?

I honestly hadn't considered this case.

I will look at this a little more closely and will report back
with a plan of how to address it.

> When the device is removed, pci_stop_dev() calls of_pci_remove_node(), which
> returns early for static (non-OF_DYNAMIC) devicetree nodes without reverting
> the ranges property installed by of_update_property().  On a subsequent
> rescan or hot-replug, of_pci_make_dev_node() sees a non-zero rlen and keeps
> the old BAR addresses, so pci-ep-bus child devices can translate MMIO to
> unmapped or reassigned address space.
> 
> Recording the update in a reversible of_changeset and reverting it in
> of_pci_remove_node() would avoid preserving stale ranges across rescans.
> 
> [ ... ]
> 
>> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
>> index b6495e41d6684..56ed4daf97bb0 100644
>> --- a/drivers/pci/of_property.c
>> +++ b/drivers/pci/of_property.c
>> @@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>>    *
>>    * Caller is responsible for ensuring the returned pointer gets freed.
>>    */
>> -static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>> +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>>   {
> 
> [Severity: High]
> Does of_pci_prop_ranges() leak the buffer returned by
> of_pci_build_prop_ranges()?

This is a duplicate of what was reported on patch 1 of this series.

					-Alex

> In commit "PCI: of: create a helper for building a ranges property" earlier
> in this series, of_pci_prop_ranges() returns without freeing value:
> 
> drivers/pci/of_property.c:of_pci_prop_ranges() {
> 	...
> 	value = of_pci_build_prop_ranges(pdev, &count);
> 	if (!value)
> 		return -ENOMEM;
> 
> 	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
> }
> 
> of_changeset_add_prop_u32_array() copies array into its own temporary buffer
> and never frees the caller's pointer, so the ranges allocation is leaked on
> every dynamic PCI devicetree node creation.
> 

