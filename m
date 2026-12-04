Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389333;
	b=KXCMI1pTY4Eoqx8fmRnDvCFhbsZHJz05tgv8RjRHHhf1qBVj3oq1VOOeWJSfI9FQKA0h
	 2FLlKxxFd7L1CDwPF17fQaqS/RRr4nXptNfx4VwMciiGYvO8h5p/wuQlhf0UQn4R4EFUA
	 X88TO74io8U5wjCbmJzKefi8vg3NbxX65plCvKUH9kGEd9Szoq3vDW99v1RYWPEdhsIEV
	 1mPGkuhnZfFrd2UMNyD324C4+WDxN2p7zfw/bodI2sVjK7rEbGynhlsbzLTeJbFpU+Bh5
	 AFCztGAMrfYTWpCso+YlODdeCGd3w2buxCbRv0Djqc16Kw6JAEsQWn7I0piaG4C5U7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+nDlhDIuu7xFc1MIHhcVNyFkxX/wjaSYEks0m6cZjVI=;
	b=xeW/OYMR8G+9Pc2hVqfjOrfBKaCLVwNOzsD95tSaWVBjULfZ8BEkBy8rbuvQ4GF4Prjj
	 rD0/ND9ZdY5cwCIqss3r3/FeUQaeaPV6G0ot9wg03/r40WB7W6u63PeV08CuBWPjUOKXN
	 H5hQWWVjVy3cBTRtYy79OC98TFZ8y6UIm1OP+uCRdOPocrKha7Hxv5l4f2RhEoHw+MCGs
	 zqVNAYUfFw2iXQ/oqkKkv2EpgVY4UtY6nkABOG23NqgJqNEpZ6rji6sXdE5UWsXoqJgYJ
	 hPJjH9tAYa2Xo4EYjd7t9vU2thLMnEj44SG/n01nhvtEwbB5svqOig3DbhDOyOpabhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=jZrUI7zT;
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAEA606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAEA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=jZrUI7zT
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so229938b6e.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796389331; x=1796994131; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+nDlhDIuu7xFc1MIHhcVNyFkxX/wjaSYEks0m6cZjVI=;
        b=jZrUI7zTzvOShEMKlqGi+ap9wrmcO98J3fjPVNn9XEhpKfkVq8nAX7oX+Jn7xuxmEG
         B+utpwhf5xvT/lITOyERchmtr2Xp2OzF//cYy4tmW6FWYqHmNoGXbGwCz7cAc2QqkQne
         zBFDxwzYJy7atGTl0/6tc0nUfoqQgghCQqDnddJ8d0UJRCj5Y+Ie237WgBmne2VpBKwv
         YFGHjv+tRdvWLPgYgBhIGvrQAB6D4YMmjV3SX69e06l9KjGiLmw8YJVfoIsT+HW1e6rR
         OurN8sTERqhKVlCSNDn7d+Z49fe4R/q63USJH+zDidXJytJbTDeF9dF6nS4tanoA47yP
         5vWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389331; x=1796994131;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+nDlhDIuu7xFc1MIHhcVNyFkxX/wjaSYEks0m6cZjVI=;
        b=s4mP2Ca9WGSsMAZ6eI667efk4ARg4wEo8OuEawpJRrl+qBpqDmQYternv7f83IIq37
         cmX76zL+6+VUPBlNER2Y1EYEY+HHvRzzLnzA+0zmhryAiylrU9Yfu18zzMoQl6b40n4u
         Jit6BlIipZeEgUcjOU6BkMtIkMWVktPpBxC2i93GfmA2nA/gx64dm7x417thwtU3Y5wi
         7wjh/aRUPPJKgbZDYa/jo3Vw06LzxQ/upgQ+5J1C+fUPjRxKs39vETsjLV8Zj+94jD+m
         4XYw59jlXSCOXbQY/Vf2nJZrB8pVQK5EGhLNTcy8F/qCUkp+v+lAbFwxOlzEg2kuozg6
         BPiQ==
X-Forwarded-Encrypted: i=1; AL+hErGLf+iYzGkTzc3yjGJszG9Ksbo8T5jUS+qrHK4Rd0Rf6GhNdw4eZk2ClU9kTjt/lvArVLZ4BWo2j6/n@vger.kernel.org
X-Gm-Message-State: APuU4Z/xv0k0EI3IbXFC8wXQCSNLF6wpJMcNG882ietJUYTshYz4XBYL
	xnBcvvYDFaO1eI9R2dGFVbzrUiDVFQm/0MRLlBsXRG7vXSW84KWe7lA5qlD1Zbg2N+M=
X-Gm-Gg: AZFdTZcKJ8sA4ZWhrwNH6cZ3ctj2sUvJama9tU8pys30f8n3urfwr1k9kBIRP9f02NY
	A/Ceae42F8ZaUhKWhffsS23cYURHUl7z01VdHgDZPLb1/wPQ0KZqdpJNiynZo5BSlVv5dmsPmoq
	rA4uQdFZzDsXlc2LISBuCoxabIVJ715tRjYZQ9yTwSaEHBsv9UERVEj+Sl4bpHqeLFZfGbtOpyv
	VhluO4yiC4o8tXZPAefbkrzf59p1Ybvi4G5D731HJX4XtGXddccoCxMqq92G41N3ThNJ1cjfDRJ
	TWNltwY15BGmFFekUMrvsLy5gB8YsGR7IlYhEBin3nvXh9wUvuGqOoJ2oC01yV0lOKfvVY4QeET
	j02+jTF3gHS52T5hphNUJ9zmcqGljGsvUKT7jco4e1kj5XoSiBZ2fgE8e6aswp+uWDFrb5PDS3f
	gT3wtmWtDtDscPCdADGv2a0OGwy2SePRCeGH4CJFV5GyQv3aGG360R8KsuNOVww2fl/BK9Aahgy
	i+JBVy5stnFkX6YHKkKvkINqw8wJ98HQ/BKx+pR6apgwJz9iel1t7jc+2SP/ZUMuGB2OXVeAR8p
	7DubEVG239U6EU66QVADIxZQovkloeZWVrv/DJ+Jkpf8XFkob6S6
X-Received: by 2002:a05:6808:1207:b0:4f4:813c:6a21 with SMTP id 5614622812f47-57f205c3680mr1483593b6e.20.1796389330829;
        Fri, 04 Dec 2026 05:02:10 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f16740bsm1558479b6e.0.2026.12.04.05.02.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:02:10 -0800 (PST)
Message-ID: <178d9cfb-9078-420b-ac88-c06bdaa78d3a@riscstar.com>
Date: Fri, 4 Dec 2026 07:02:09 -0600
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
Subject: Re: [PATCH v4 0/2] PCI: of: update endpoint ranges dynamically
To: Alexander Stein <alexander.stein@ew.tq-group.com>, bhelgaas@google.com,
 robh@google.com, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-pci@vger.kernel.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261105212412.591931-1-elder@riscstar.com>
 <5372347.31r3eYUQgx@steina-w>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <5372347.31r3eYUQgx@steina-w>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 4:58 AM, Alexander Stein wrote:
> Hi Alex,
> 
> Am Donnerstag, 5. November 2026, 22:24:10 Mitteleuropäische Normalzeit schrieb Alex Elder:
>> This series fixes a bug in PCI devicetree handling code.
>>
>> If a PCI endpoint function is represented in devicetree, and it
>> implements a PCI endpoint bus, its ranges property must be created
>> dynamically.  This is because the PCI function's BAR addresses are
>> assigned during PCI enumeration, and a static ranges property cannot
>> assume a particular static BAR address matches what was assigned.
>>
>> The solution is to dynamically generate a ranges property for PCI
>> functions defined in devicetree that implement a PCI endpoint bus.
> 
> Thanks for the series. I've picked your dynamic_ranges-v4 branch and
> managed to create DT devices for BARs on a FPGA attached to
> an imx8mp, including the dynamic ranges.
> But I noticed I had to add my own PCIe fixup regarding
> of_pci_make_dev_node for it to take effect. Is this really necessary
> or can it be done automatically?

It is necessary.  A few months ago we talked about using a
different mechanism than the PCI quirks to handle this.
I offered to help on that, but I won't until I've got my
current work (including this series) accepted.

   https://lore.kernel.org/all/20260918173003.GA1166280@bhelgaas/


> FWIW:
> Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com>

I think this is extremely helpful and I really appreciate it.

					-Alex

> Best regards,
> Alexander
> 
>>
>> 					-Alex
>>
>> Note: this series depends on the patch "PCI: of: drop the reg_num
>> argument to of_pci_set_address()" found in this series:
>>    https://lore.kernel.org/lkml/20261105153801.435566-5-elder@riscstar.com/
>>
>> The entire series (based on v7.4-rc1 and including that series as
>> prerequisite) is available here:
>>    https://github.com/riscstar/linux/tree/outgoing/dynamic_ranges-v4
>>
>> Version 3 is available here:
>>    https://lore.kernel.org/lkml/20260924222444.1351466-1-elder@riscstar.com/
>>
>> Between version 3 and version 4:
>> - Dramatically simplified the description in this cover letter.  See
>>    earlier versions for a more lengthy explanation.
>> - Dropped the first patch, which allowed a null pointer for the flags
>>    argument to of_pci_get_addr_flags().  This wasn't really necessary
>>    and didn't really add value.
>> - Indicated clearly that Andrea della Porta has tested this series on
>>    the Raspberry Pi 5, which uses PCI endpoint bus for its RP1 chip.
>>    The current statically-defined ranges property works for this system,
>>    and when the necessary PCI quirk is enabled, the dynamically generated
>>    ranges property works correctly as well.
>>
>> Between version 2 and version 3:
>> - The ranges property for a PCI endpoint with an existing devicetree node
>>    is only updated if its ranges property has an empty value (i.e., it is
>>    "ranges;", or is not defined)
>>
>> Version 2 is available here:
>>    https://lore.kernel.org/lkml/20260910021919.3421449-1-elder@riscstar.com/
>>
>> Between version 1 and version 2:
>> - Included the first patch (which was previously posted in a different
>>    series)
>> - Modified the last patch so the ranges property is updated only for
>>    PCI endpoints having at least one "pci-ep-bus" node
>> - Rebased on v7.3-rc2 (and the prerequisite series)
>>
>> Version 1 is available here:
>>    https://lore.kernel.org/lkml/20260813220717.1394644-1-elder@riscstar.com/
>>
>>
>>
>> Alex Elder (2):
>>    PCI: of: introduce of_pci_build_prop_ranges()
>>    PCI: of: introduce of_pci_update_endpoint_node_ranges()
>>
>>   drivers/pci/of.c          |  97 ++++++++++++++++++++++++++---
>>   drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
>>   drivers/pci/pci.h         |   1 +
>>   3 files changed, 173 insertions(+), 51 deletions(-)
>>
>>
>> base-commit: 8c786803613eb0d3352417509611d1db877c65af
>>
> 
> 

