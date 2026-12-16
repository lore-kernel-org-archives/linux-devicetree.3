Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456003;
	b=HbEciGbj/OJB76KDcuDbRX6Ya9W3vTWKpiZH+IyqWM1yDLHdCLY0GMJvaUPGd+4AVTjT
	 py5ZU4T7bpRPCkkfJ5rxdG+DV09A6MvAEX0+E5TKVSafWyXcgMUlcvie6VcE//b9ADWyj
	 0ORQPUVXDrXPlTAO2ih6UwUUDOaKeyqYsXwT9GLRYxE9LA4beJrDu8KCpbVU4WhHC0xTW
	 FQv72pi5lSWaaLa/YRx038zhfEaZ8aopbgotuhjxUMtm4891pmmUzjNMEbJpGBw+RK1lu
	 4RWnF6GbKgCg/VgNC61NjoOuWj7BmGw+qL3vlQXut1qZDcA80BoIxEFmPIC/c81Yh1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GU44Pv5UuM/z8/d1LTyejf3Gk4Zyr/P96XrH0mIM9Mg=;
	b=Db8EziOZBzzMD6rgbcfk0QH3ywFE6/O3WaSf8BMzwseMv9r3bkJwC0FI1bYtAu5dU/WL
	 rU5s+UUGIoa2vPHsPmHIrgPe7arDJ5i5FuSTFl0mcmKCo4NFzbieGxZ6Dix6uQgHDNqOA
	 eDgWBTz8blhts14d0pUq+dSyvinzadSXpBYQNGDk16RMs/jfBDhJAEd6dGltSzoC0ibsW
	 6YPgIfGvDskU2UYPS/hLnplyXhbVRQXabnRKn0F0no0mDpOmrHwoT4nzwkt2y0uvSudiA
	 z5lo81hJaLoj8vk/0aNB8FSDitxkRqlvsoFP0mAWD/Cu21aKi9WddyVoroZdCZEkdhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=QYCIJaHC;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B444606A681
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B444606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=QYCIJaHC
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8654b652538so1610434a34.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797456000; x=1798060800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GU44Pv5UuM/z8/d1LTyejf3Gk4Zyr/P96XrH0mIM9Mg=;
        b=QYCIJaHCaWNuqH5PkgSzEfpp/SVpQOzx48/PrmR88m7Eu6mHCtMo4MmKYgcdqJOOnT
         yAnwlw0Wl9CAr408j6HSv9cRrbubYPMehEkhM0W1k8GUGXR9p5/ub5SLGH/c6nounc7Q
         mGNxLgXllTuGlUDTbz9wKTxSGtBrpn6yr9sOM4mKj7pND3AApBQHqCAN1tkM/xtpRvEe
         /qKZObBIepe8XF+5Ff/lAKCrXmWKkfOc+/AKTwphHV4zit172YxMU7SpICQboxKJH/b7
         noBwA5dq7/7NhBDeMVEoMw7drj26IPMjrmtF+yrv/OqOIZxYSRdVETULh7qTsFQ5ubWG
         n8Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456000; x=1798060800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GU44Pv5UuM/z8/d1LTyejf3Gk4Zyr/P96XrH0mIM9Mg=;
        b=QtvGu5cW+eLzZUNlU65B64YsCl753jdF4u1/wqplVeOO3MX73QQtHLwLbT5n23Hz1J
         2dcE33SUAs93cHRcgoOK6+HIb4nKnXGoplKMpwkArlxtg17yoQ6Fm5VYYHz3jlCIyxbk
         Ge17vJW60GBJjWpC21E4pdsvVQtsl7nJFNJQ7fGlUeuFz3V+JTw+gB9NO8KcC3Us8eJO
         +qJKvvjpx7YdIK+n/9QO9K9F+ZsZH2rR7L0wJowciqXe9fO4MSEMjO6XivT2Y9lOIuNc
         OCCtqqzsyl4D0LsnaNO7Knj23INTB6XphWyrRF03Iklwd2Xb2s4HAsyQo65FzOF5XDLj
         jsaA==
X-Forwarded-Encrypted: i=1; AL+hErGjLbmLduniQnbaPcGjPsYh55prsPJm2EPJLQB+VYLeu55U6iiGc2zzJuZ3PvnSbM65lq8r193fXbaO@vger.kernel.org
X-Gm-Message-State: AB4q+uEhAn3K0Wwp5jC836WbFlzpq/xl7rMwKvCMXcWD5R5enzY+d2/v
	+l0/y3srKPZO9hY+cXlN8I03+rSfUsupS2hqF0vem+NWWB7ynJT6KxN9BURv1GzvQwk=
X-Gm-Gg: AZFdTZdMmH9/OtuU0UljievfRcbyH4qF+M78+N2dQMSBf2dQsSa7lzcWBumEOijAyeA
	HAnaBL8xUIJQjWzmt1npev6IUCEHdH9MIsoo2H0aRA50vRRRIdwSDvYvR2a60C81tixmsMd3ybR
	U0CaTFYI5rpLdqNGjuUjx3rFLG5mAboNNVFU+DEa/fUrsO5egzINR4nrY5CCxO3FKbWehv3b43u
	+hjOFJuJV6Nb7hlxiIPMIyh9NQXpVl48bXKQeoylVGwr+6E1awvI52nuVxlW0LjmIFdCU7dbPBb
	68AtSuymcTs9ID6Qap6tGD78bO22HyNIwFDFkxomUKk6KrxwvNz+kA3bHfRaMXblkw3FmCTRPsK
	Eu9neM3B/eIbMMQ8Wqg2NcmrSh47UoiMyz9FNLO16HdxD1RthoXiXmH2Z3Nybw+aEZCG4Ceu9Am
	juyI2cFwl2SEDs91Elfd2hFmkOFht3GA31y0wOoQegNzNwz5ul+gZJLXoee8TJIKWXj88/HPSJy
	9DCPRia74fAvJginUrhM96rArCcuGGu8Ea5IkAjMs53WR2XwtinYMxvVw17tylwAdEbOWrb8CuB
	hlwN1zYqEfI+1iKTH6zl/4ptms9dR1aF36WZ03c7vqRDa0d0dQOBWQ==
X-Received: by 2002:a05:6830:3916:b0:864:4c58:7c97 with SMTP id 46e09a7af769-8661c7f34e2mr3038583a34.0.1797456000400;
        Wed, 16 Dec 2026 13:20:00 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c87esm6807309a34.11.2026.12.16.13.19.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 13:20:00 -0800 (PST)
Message-ID: <08675199-6bd7-466d-9671-3664fac5b018@riscstar.com>
Date: Wed, 16 Dec 2026 15:19:59 -0600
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
Subject: Re: [PATCH v6 2/2] PCI: of: update PCI function ranges dynamically
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261216205544.2437831-1-elder@riscstar.com>
 <20261216205544.2437831-3-elder@riscstar.com>
 <sashiko-outbox-273897@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-273897@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 3:09 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] PCI: of: commit message contradicts unconditional ranges
>    overwrite
> - [Medium] PCI: of: zero usable BARs installs empty 1:1 ranges property
> - [Medium] PCI: of: of_update_property() leaks deadprops and breaks
>    node/overlay teardown

Summary on this is that I'd prefer respond to all three
of these reports, but not until *after* this series
is accepted.

The first is a minor update to a patch header (and could be fixed
by the maintainer).  The second is a scenario I do not expect to
occur, and the third is likely to not matter.

> --
> 
> commit e2a1185fc03225ae76c6bfde36d502530f6b1091
> Author: Alex Elder <elder@kernel.org>
> 
> PCI: of: update PCI function ranges dynamically
> 
> This commit updates of_pci_make_dev_node() so that a PCI endpoint with a
> pre-existing devicetree node and a "pci-ep-bus" child gets its ranges
> property dynamically populated from the assigned BAR resources.
> 
>> The exception is that if a PCI function's ranges property already
>> specifies a value (i.e., it's not just "ranges;"), that value
>> is preserved rather than being updated.
> 
> [Severity: Medium]
> Does this paragraph still match the code?
> 
> of_pci_make_dev_node() does not check whether ranges already has a value
> and unconditionally calls of_pci_update_endpoint_node_ranges(),
> overwriting any existing ranges property.  The leftover "Otherwise" in the
> comment above that call has the same mismatch.

I agree, this paragraph no longer matches the code and it should
be removed.

> 
>> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
>> index 03181e472f77b..48d2d249af8c9 100644
>> --- a/drivers/pci/of.c
>> +++ b/drivers/pci/of.c
> 
> [ ... ]
> 
>> @@ -742,20 +745,100 @@ void of_pci_remove_node(struct pci_dev *pdev)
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
>> +
>> +	prop = kzalloc_obj(*prop);
>> +	if (!prop)
>> +		return false;
>> +
>> +	value = of_pci_build_prop_ranges(pdev, &size);
>> +	if (!value)
>> +		goto err_free_prop;
>> +
>> +	prop->name = kstrdup("ranges", GFP_KERNEL);
>> +	if (!prop->name)
>> +		goto err_free_value;
>> +	prop->length = size * sizeof(u32);
>> +	prop->value = value;
> 
> [Severity: Medium]
> What happens here if the endpoint has no usable BARs (for example, when
> BAR assignment fails and clears res->flags)?

I honestly did not expect to reach this point if the
endpoint has no usable BARs.

> of_pci_build_prop_ranges() still returns a non-NULL 192-byte buffer with
> *count set to 0, so this installs a zero-length ranges property.
> of_translate_one() treats empty ranges as a 1:1 identity mapping, silently
> producing bogus addresses for a pci-ep-bus child.
> 
> Checking for !size and jumping to err_free_value would avoid both the
> empty property and the unused allocation.

This is a simple and reasonable workaround for this
possibility.

>> +
>> +	/* The property value needs to be in big-endian byte order */
>> +	while (size--)
>> +		cpu_to_be32s(value++);
>> +
>> +	/* of_update_property() consumes the allocated property */
>> +	of_update_property(np, prop);
> 
> [Severity: Medium]
> Does calling of_update_property() directly leak the previous ranges
> property on PCI remove/rescan cycles?
> 
> of_pci_remove_node() returns early for static devicetree nodes without
> OF_DYNAMIC, leaving stale BAR ranges attached.  On each re-enumeration,
> __of_update_property() moves the prior ranges property onto np->deadprops,
> where it is never freed since of_node_release() skips static nodes.
> 
> If the pre-existing node came from a devicetree overlay, replacing ranges
> outside the overlay's changeset also breaks of_overlay_remove() (returning
> -ENODEV in __of_remove_property() if the overlay added ranges, or
> triggering unexpected-property errors in of_node_release()).

I do not expect this situation to occur on our target
RB3gen2 system.

I have prototyped wrapping the update to the devicetree
property in an overlay changeset.  I am prepared to send
that for review at some point soon, but it intrudes on
the current series quite a bit, and I didn't want to
introduce it yet.

					-Alex
