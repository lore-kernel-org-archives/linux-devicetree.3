Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346183;
	b=BEQCvoZjCFTU1oKmyr3MTh1Qnsn6NHiDHK6jGo9H62fkx2CiPKp1G7N+8iaDjwA+3j/u
	 5gPkXMLg4OPhOlFwFBo+uxt5sdc5Bqgh2bp1nNVj+2tIfeT2d5VQWNPlFDIdDiNGxSfMh
	 L//dmLKqXZayisW2vUsiZR7FXjJFfCb34BHIhtS8Aoz/nDu6QA/DNfUfJV47//cHH196L
	 r2NrhOu+Kl7dQ4Swh73tg9JD+BIyCH/XxL1sIN8Aplh1z1ExO0BCJA22T877Vq5RCOXbo
	 1Q/jkSzJ8oUM9AW+V60T2A4oxfH67ujHDfOLQNh7VS15eeif2YOOAHPF0PtXL8O/01A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e+AN8f3GgrAZw37SoKf45XDhP8SDQcw61UvNKc+hBZE=;
	b=N81KvES7wRv6zD8xj1WgyNwnZOwtH0FVRT8N08hC6dUrFnzQUEjzZnDWN4gxtYmII4jo
	 tv+gB+D8+PDoFxK+3Z6yQW75XH54OkOjBhJvuOWIi4zNVUpKDukr2cHIYJCoOixcWC5hG
	 3Ift7e01tu/ZBlEW6USAApTAE370RFgZp8mPW6BxRxzeCfPoHbpjecG7p4/CuorUWMhRw
	 m2/5e5tHjbBUYgno+WShsoJw/pZ+rshdt2NfHX+QzTTyVbVVmP3ROVs6zyWeKX/QMjy/S
	 EDhk2ymRKY7Dp9O5DJTJ/r7G3vOQOjQZglcAYVKB7XLA2gnIsR8b8coOWKCMpK4iZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PeGCSYsC;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3796C606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3796C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PeGCSYsC
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-57e4bd7fb1eso321608b6e.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797346181; x=1797950981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+AN8f3GgrAZw37SoKf45XDhP8SDQcw61UvNKc+hBZE=;
        b=PeGCSYsCwT4F3W1X1L5LUhV6w4WI/F3seA/V7JFDC2hOHMYX8ztHUpmQt0ZeBSX5Gr
         MWu09If/x7hg5WacRb/U2XpEZcaoYY0owJlqFx7e9tuLYGNvtw4PqXMAZ/t4PyTE3cvc
         158rPP8/2JAMJes4xp0tGrhYYnNuzuBYm8tjsAaPb/DeSqoWe+RKdWdklCWuGicmdaMg
         PgCpOcKBEt2WxpmhXIQJGNzpl4mrSh/JzoYSsyDOMHBU5bZ6fNfTCdshemxNPOdQ2J8m
         CDqW26AOJ9N/1vRlPX8JX4qTn0pMGXSdq8ZMAbncBvyFXLz7B+36UEDHUCMz7fVBtJtU
         2bFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346181; x=1797950981;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+AN8f3GgrAZw37SoKf45XDhP8SDQcw61UvNKc+hBZE=;
        b=dNueTZHjEAMVGqAaU9B/U23/cutn4Cw6QJiCkRnzRvnTNFDg8HE76BXRjj86L4T6rs
         Abeo8nMdlbmZwnulxdm9D+Vk2k2RqkgBk6OCslstxHvS62KdnCEMBUtc5eaPAWqpIc4e
         64u4AHtxeYhXi+pnsPHGgRxmhdSMn7/BSWXdhrDKYdpQRBLoxrzxaW1FHcMFIPwaLy5L
         NBX3VmowrjkkFgG6UPkuzEaf7LShVdohpbpTVpE1YJ8pLzLtN01azaz+JtKFTga9cRf6
         xjSL5/H3agDS4SnoyupzL4JTUcPsbqSqvkAsve5S/a90xuw7UsggKzn5rEsT1vByPkrE
         vjPA==
X-Forwarded-Encrypted: i=1; AL+hErG7tdqUL6UeCTkuWn6BzDOGDJM6KWJkLd0ujiu+WNdaOYcjm3j7mf6WNuXLXWCnoEoHeMq/n5D9LLEY@vger.kernel.org
X-Gm-Message-State: AB4q+uEbYfnkv8Ni9VH1SPoFF70b4KS0w4oYSYY6Gi23o0/hZisKAstX
	CzmEBd83QMFdECF0QJr3CUZ3L4eyuFzywGMFSpx6zh7TGkieIfuQo/VWLHrId63pAQM=
X-Gm-Gg: AZFdTZfm275cEdW9VUsrmytZR+hpk6cVkWGLfxtryy05sTS9AcresHchQJW/NPYbWQi
	dEzFqggzsxuI33DOtskKHryl1mZPIH0qnRzFTZ6z6pjE6cbn/A+YXJMWW0d2H85jQvbjD7/gVts
	SShihW1UAjoZpQk7uopPmHPM6yB0jhXxuNv52+uZa0fkJR+g7OtFlpElToIF3irmTJTS8TH6YIx
	tqj2NeMC+Byk+iNDmf3zXIciTDwDGHcAvZlQj9dSBhRH1bZ554Gcx3muj41dKip7Z17Fu3JCgs4
	uU8AOxNaP6r0j/rGxrbnfzerXOjY4CUCAAcJr0QISNjeCa7Ef0S3upQewXrG+6/V4SZprHBeMdi
	8yMlH6Ujo4oaBdezc/in7KADxTkiyIVi+QGIZoUWAD/tMQlc/aLvT0JZv9oLQCEYbA7g9WXQUvS
	Fw5vyNv5kx/RbKbezYVIcc+OFAGg09KNtsgmw+Jex5R5/8Lr6+aqTKnkF+uUhdFhwisJTg+42/D
	MQhnG02zxp5O238mNixWq2zZpds6JRS7gvkmr92t3cpOPwUCLWxWWgd0vsVt1MxH+vGNhqY3DkL
	KuaSiC/PMl3hXCUXLjnwvi2RGwiyWuyiGaoJ4ppLoMtcv01nnGE78A==
X-Received: by 2002:a05:6808:c3c8:b0:4f4:b5ba:a241 with SMTP id 5614622812f47-57fedc6e53emr10188200b6e.39.1797346181053;
        Tue, 15 Dec 2026 06:49:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d4c39bsm1368712b6e.9.2026.12.15.06.49.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:49:40 -0800 (PST)
Message-ID: <c326408f-3e88-4824-952b-7b8e3e0a460a@riscstar.com>
Date: Tue, 15 Dec 2026 08:49:39 -0600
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
Subject: Re: [PATCH v5 0/2] PCI: of: update endpoint ranges dynamically
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
Content-Language: en-US
In-Reply-To: <20261209191511.2042230-1-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:15 PM, Alex Elder wrote:
> This series fixes a bug in PCI devicetree handling code.
> 
> If a PCI endpoint function is represented in devicetree, and it
> implements a PCI endpoint bus, its ranges property must be created
> dynamically.  This is because the PCI function's BAR addresses are
> assigned during PCI enumeration, and a static ranges property cannot
> assume a particular static BAR address matches what was assigned.
> 
> The solution is to dynamically generate a ranges property for PCI
> functions defined in devicetree that implement a PCI endpoint bus.
> 
> 					-Alex

There was some discussion on version 4 that affects how this
series should be resolved.  I'm going to summarize the status
here.  I'll then mention the comments from Sashiko on v5 that
I intend to address.

There remain some fundamental issues about when/whether/how
the ranges property can or even should be updated dynamically.
I'm going to discuss that in a separate message.


First, the discussion from v4:

Documentation of the 3-cell "BAR address" format (patch 1)
- Mani felt that the format of "BAR addresses" (in particular, the
   encoding of the first cell as the BAR number) wasn't adequately
   documented.  He suggested updating the documentation for the
   ranges property in "pci-ep-bus.yaml".  (He later said he didn't
   feel strongly about doing this.)
- Rob pointed out that "pci-ep-bus.yaml" defines the format with
   the constraints already:
     - the endpoint specifies #address-cells 3, #size-cells 2
     - the endpoint specifies one or more pci-ep-bus properties
       compatible with "simple-bus"
     - the endpoint must have a ranges property
     - the ranges property value must have 1-6 items
     - each item has up to 8 cells
     - the BAR number is the first cell in the first item
     - the second and third cells in the first item are 0x0
- I agreed with Mani that the first field of a PCI address was
   better documented than the first field of a BAR address (and I
   I got a little confused about it initially).  But I proposed we
   defer working on changing any documentation about this, and I
   agreed to take responsibility for that.
     - Rob and Mani both agreed to that.
- I thought the address portion (second two cells) of the BAR
   address didn't need to always be 0x0.  Rob thought that could be
   true but it's best to leave it constrained at 64-bit 0x0 for now,
   and that's fine with me.

When the ranges update should be applied (patch 2)
- Bjorn asked about whether the ranges property should be updated
   within pci_assigned_unassigned_resources(), or in cases like
   ReBAR (Resizable BAR).
- I explained that I could make such changes, but that I don't
   know enough about whem pci_assigned_unassigned_resources()
   was used on a PCI device, and I was not familiar with ReBAR.
   The fix I created responded to a problem that I could test
   on hardware at my disposal.  It also reuses code that creates
   the ranges property for a "fully dynamic" PCI devicetree node.
- Mani answered that pci_assign_unassigned_resources() is not
   used on devicetree platforms (like the hardware this series
   targets).  In this case, once assigned, these BAR addresses
   are not updated dynamically without ReBAR.  But the target
   system in this case does not support ReBAR (and he suspects
   none of the devices using pci-ep-bus do).  Therefore Mani
   does not believe the questions Bjorn pointed out need to
   be addressed--not until we have hardware that needs it.
   Bjorn agreed with this.

Subject lines
- Bjorn wanted the subject lines in the patches to say more than
   "introduce X" without saying the purpose of X.  This was done
   in version 5 of the series.


Second, version 5 of this series was posted but got no comments
from humans.  Sashiko identified some issues and I plan to address
them in version 6:
- A memory leak in the new version of of_pci_prop_ranges()
- Assigning a static name rather than a dynamically allocated one
   to the name field of a property structure.
- A simple fix to preclude being affected if a PCI device's
   resources change between two consecutive scans through them
   (something I didn't realize could happen)
- A misstatement in a comment

I have a new version of this series that I'm ready to send, but
before doing so I'm going to send another separate message that
talks about some fundamental issues surrounding dynamically
updating the ranges property in the devicetree.

					-Alex

> 
> Version 4 is available here:
>    https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com/
> 
> Between version 4 and version 5:
> - Updated the subject lines for both patches
> - Reworded the second patch description.  It's still a bit long, but
>    it's much more direct in explaining its purpose.
> - Added Tested-by tag from Alexander Stein.
> - Added Reviewed-by tag from Mani.
> - Only one space (rather than two) follows a period in the source code
>    and patch header.
>    
> Version 3 is available here:
>    https://lore.kernel.org/lkml/20260924222444.1351466-1-elder@riscstar.com/
> 
> Between version 3 and version 4:
> - Dramatically simplified the description in this cover letter.  See
>    earlier versions for a more lengthy explanation.
> - Dropped the first patch, which allowed a null pointer for the flags
>    argument to of_pci_get_addr_flags().  This wasn't really necessary
>    and didn't really add value.
> - Indicated clearly that Andrea della Porta has tested this series on
>    the Raspberry Pi 5, which uses PCI endpoint bus for its RP1 chip.
>    The current statically-defined ranges property works for this system,
>    and when the necessary PCI quirk is enabled, the dynamically generated
>    ranges property works correctly as well.
> 
> Between version 2 and version 3:
> - The ranges property for a PCI endpoint with an existing devicetree node
>    is only updated if its ranges property has an empty value (i.e., it is
>    "ranges;", or is not defined)
> 
> Version 2 is available here:
>    https://lore.kernel.org/lkml/20260910021919.3421449-1-elder@riscstar.com/
> 
> Between version 1 and version 2:
> - Included the first patch (which was previously posted in a different
>    series)
> - Modified the last patch so the ranges property is updated only for
>    PCI endpoints having at least one "pci-ep-bus" node
> - Rebased on v7.3-rc2 (and the prerequisite series)
> 
> Version 1 is available here:
>    https://lore.kernel.org/lkml/20260813220717.1394644-1-elder@riscstar.com/
> 
> Alex Elder (2):
>    PCI: of: create a helper for building a ranges property
>    PCI: of: update PCI function ranges dynamically
> 
>   drivers/pci/of.c          |  97 ++++++++++++++++++++++++++---
>   drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
>   drivers/pci/pci.h         |   1 +
>   3 files changed, 173 insertions(+), 51 deletions(-)
> 
> 
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653

