Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833539;
	b=rdh6CrYp1CMEczDRBZPnBW2831maTE43PbYUw6uAYGwMl9HIXa0F6js9mVavkAVccnB+
	 AhqyFirWhBzxIbNg6Fynqx2jxNf1kk9jYGoBB89zs0d5+JHrjLJqVkVfYJAPL7PnGgxgk
	 LhrpLXxdWdblmqWsP4SRP2c4YSSvEmsItFdHx2EVo2Yk9eiXLIqc0AulKi4htRbJJ231u
	 ZdwCf+OmhfHoJodelhfDtT4QdE8w3gHyQOTrFZQhBb4tbJ9jnk6wSyAZnjk4cbD5mQX8c
	 6jfjgMgjwEMJHnFHbunxp458MVdwzN0htC8IBDUxifMFqzKakdoHszA343vHxzETzNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j+BG//f37/gZEsCgTohdK0jxRpAUc07Zq5di5YDLGg8=;
	b=imXmQ+sDpmNZN4T8IpJ7ilrHN9EXe6gf5fuNw1LbQq6oEej8BUfSCGYKcs4Wg3GQJJPU
	 /8PFpHAhOof6aniMuBlKkwU0ErxpaOFYO29WOaQc2txZHTpuJGWndTEdLOBC1n+kg9bbx
	 NjKjVX+n6ojMScId95X6pe/KBUw/HQGqBAVyfBiM1zpsC41wNTqWz6NPfBg0lqTIzEESJ
	 rHUmvCasc9HsbX5gJp+b/zU86HDLBhdUSyKkZFBjJd1RwGOhgvdnpNATWTMTuD+Bf99um
	 fPMrLFmcnlLky07vik52x7tGfgPnOch/5Dopnfm1Jlavp0Bu4FYJxJivWwL+Z+xX8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NE3Ghj74;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B084606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B084606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NE3Ghj74
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8451a619da7so741175a34.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796833538; x=1797438338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+BG//f37/gZEsCgTohdK0jxRpAUc07Zq5di5YDLGg8=;
        b=NE3Ghj74DCJbLeg0NpHZsD+HMVwJL0FjZqx8PrZeU/iXVu9UBfVsiOUxZyTmgkIZ5s
         SSibg9OJu0rPAqehPM3velck3pAjAwtp1GWfi25XaVJIXPzMA9UP4mUAb/esiPhHRSlb
         ko6Hj2gOaKyNvpXcol2BhwbNAnzZA1743f1BByNZk0LI3tRdJ8ekf22NJipDYKNUo3FA
         z4cmj2Y0KdCXCLt0gQoyoH2odk0/Etis5DrTkm2V/H+VDmKAqdncII9E96Fdifx9hZbJ
         1ygiq/y8z+TVx2swnw4yudgxoiiw2rGhDJ68HlC0pfTaZ4jwK7QszV5+5YA2icAhgi8R
         aaQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833538; x=1797438338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+BG//f37/gZEsCgTohdK0jxRpAUc07Zq5di5YDLGg8=;
        b=G37z3xw1d0RSnRJ/gAnio6ceazew+KLZk5HPzEcEAtcGAlakJcX4VL1Bt6NHEPuOIu
         Z/LMS9QNx54fWMasdGuZYUJ/cBf3RcoAwO5f5O2XakH84KxNFP2g0Aju5FYW+ChhCAOy
         4Zg+aDxc+zLyBM0wZHMMiR2z7DNOy4ocMtvmth5ZGfdRKThVg2iDnp5owOBbzldDDzzr
         e8oWg2FIVOZjPO4PT+xZU4hT/YDG3x77XykkpMmsGRTSXlD+YCBWjQnhld7OS+9XKPsl
         rfNoJnOlsftYLW68ENmhAFE0bB8zvWSv4dyyU/RE1L+1cohNEM7E7BnakMe4762AOVCn
         559Q==
X-Forwarded-Encrypted: i=1; AL+hErFTyoUYBAt2HmBXwe9Wn6ONIl6f8AjCyRm5rfyS95Yp3za9k2Vb3VHQiRXgt+qbSSSFnbxmZjzXbZX3@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mbs9Cw34QcuiMOgnFLOGu+vf5/COLrUYroHhl2vljDJyH9cjT
	dF7nD7l9W0WR2+m6z/Mre2GPEPJ1CRmlg7DX0N5K13Rs/FWSc0bMDPDegoB3gU2vQJg=
X-Gm-Gg: AZFdTZfTq54yEJYp+h4RJoU+r9I9i2YDkhuNFb8Rouer84HYrGeVlqbhElUs0r6Z+qO
	fgWgcgxdQWlu4CTcU4vWIw1s0jjE09ljK+dphJhQxxEwjy8HlTvE2aG443zY+rOd1nYdirDL3u6
	VRzyTLGj0XowA7/Lt1xw1TP1E21KpyOdHTIKmPfQH2pt/mdECdbuFERt0ooz/accAtMWWV9U8cr
	DRLIymNt+0ke/a+9meUgIpX94n8nWsKs7VDudo3IGOEoWBqv1BohW+gx25k56Qrp9zMPNE2TRUi
	RM2ntjLDXGtsFGK2IJGC3W37PPjP80kMYAyLgeOY95KY+wesrO9PzxJgmWlbwn0e5OMyytnLi1m
	Pgo72rsDfQkzTf17uTfHYDHV3QMMAZe2hVvFhshKXaNlnRI2dxVED0E6xWEkA3U8C3fW6SCaVXu
	XGpavzQbIsh9a0cuOQmXhkfhuWy8yHphL8PxT8G5GCwdbCTt4TGcnZlwUXg9td4IU6XWeZtRYwC
	sYjKF9e4PKw799JjiJNxYdG/64HgH/O602Jall4fTZwVVIIzGl9qZ2bXW+dsoyOYsq+oIDvEy3b
	+Ww6s+pNmeMeV7pCAHH9PU5dvvSfLxY=
X-Received: by 2002:a05:6808:319b:b0:53f:4cb6:cda8 with SMTP id 5614622812f47-57f93e2dc85mr2553756b6e.23.1796833538054;
        Wed, 09 Dec 2026 08:25:38 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609542dsm1928570b6e.12.2026.12.09.08.25.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:25:37 -0800 (PST)
Message-ID: <1c471d35-24fc-442e-b5a2-52ab03e90296@riscstar.com>
Date: Wed, 9 Dec 2026 10:25:36 -0600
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
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
To: Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <helgaas@kernel.org>
Cc: bhelgaas@google.com, krzk+dt@kernel.org, conor+dt@kernel.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Andrea della Porta <andrea.porta@suse.com>, Rob Herring <robh@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
References: <465a7126-ecd8-4bf7-ac8e-acdc068176aa@riscstar.com>
 <20261208001221.GA1519947@bhelgaas> <axeedeKSr-6sZ45M@debian>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axeedeKSr-6sZ45M@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:16 AM, Manivannan Sadhasivam wrote:
> On Mon, Dec 07, 2026 at 06:12:21PM -0600, Bjorn Helgaas wrote:
>> [+cc Ilpo, resource assignment expert; thread at
>> https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com]
>>
>> On Mon, Dec 07, 2026 at 02:56:51PM -0600, Alex Elder wrote:
>>> On 12/5/26 5:34 PM, Bjorn Helgaas wrote:
>>>> On Thu, Nov 05, 2026 at 03:24:12PM -0600, Alex Elder wrote:
>>>>> Commit 407d1a51921e9 ("PCI: Create device tree node for bridge")
>>>>> introduced the PCI_DYNAMIC_OF_NODES Kconfig option, which creates
>>>>> a devicetree node for a PCI bridge as part of pci_bus_add_device().
>>>>> Its successor commit ae9813db1dc5a ("PCI: Add quirks to generate
>>>>> device tree node for Xilinx Alveo U50") shows how to use a PCI final
>>>>> fixup quirk to also create a devicetree node for a non-bridge PCI
>>>>> device.  In both cases, of_pci_make_dev_node() uses an OF changeset
>>>>> to dynamically create a node populated with appropriate properties
>>>>> and apply it to the live devicetree.
>>>>>
>>>>> The dynamic devicetree node for a PCI device will include a "ranges"
>>>>> property, and a new type of 3-cell address is introduced for use
>>>>> within an endpoint.  The endpoint's ranges property will contain a
>>>>> range entry for each of the endpoint's BARs.  The "child address"
>>>>> portion of each range will use the BAR number in the "flags" (first)
>>>>> cell in the address.  This allows addresses within the endpoint to
>>>>> be expressed relative to whatever address gets assigned to each BAR.
>>>>>
>>>>> Unfortunately, if a PCI endpoint device had a devicetree node set
>>>>> up statically, its "ranges" property (if present) will be static,
>>>>> and it cannot contain the addresses assigned to the endpoint's BARs
>>>>> during enumeration.
>>>>
>>>> It looks like this can update the DT "ranges" at the time of
>>>> pci_bus_add_device(), but what about BARs assigned by
>>>> pci_assign_unassigned_resources() and other later changes like ReBAR?
>>>
>>> This is something maybe you can help me with.  I was quite a lot
>>> for me just to track down why things weren't working for the
>>> system we were using.  I don't really have knowledge about when
>>> BARs have been assigned at different times than this, and if
>>> they are, whether this issue would arise.  The code I wrote
>>> makes this apply *only* to PCIe endpoints, and *only* if they
>>> have a "pci-ep-bus" sub-node.
>>
>> The pci_bus_address() in of_pci_build_prop_ranges() (previous patch)
>> computes the bus address, i.e., the value in a BAR, from the CPU
>> address in pdev->resource[n].  pci_update_resource() is where I would
>> start looking -- if we change BAR values, I think that's where we
>> eventually end up.
>>
> 
> pci_assign_unassigned_resources() assigns the unassigned resources for each Root
> bus hierarchy and it not called directly for DT platforms this series targets.
> But for DT platforms, pci_host_probe() is already calling
> pci_assign_unassigned_root_bus_resources() directly for each Root bus during
> host bridge probe and it assigns addresses for each device's BAR. And once
> address for BAR has been assigned properly, it is not updated without ReBAR
> dynamically. But none of the PCI Endpoint devices supporting this pci-ep-bus
> topology has ReBAR capability I believe. Atleast I can confirm for TC9563 which
> is targeted by this series.
> 
> So IMO, we do not need to worry about BAR address getting updated dynamically
> for this series. Maybe worth adding a TODO to fix it in future, if we ever end
> up supporting an Endpoint that exposes its internal peripherals over pci-ep-bus
> and also supports ReBAR capability (can't imagine why someone would do that
> though).

I know Bjorn offered a place to go start digging in to this.  But
based on Mani's assessment here I'm not going to do that (at least
not right now).

If I had hardware on which I could test further modifications
(e.g., related to ReBAR) I'd be much more comfortable working
on generalizing this.

But maybe that can be addressed whenever the need actually
presents itself?

					-Alex

> 
> - Mani
> 

