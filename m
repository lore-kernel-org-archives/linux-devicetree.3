Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359257;
	b=LQw+WLEKgxVAl13dEpSyfahS1afNxjKRFnbBOIao1Bf7Ikxw24Dm+acrKK+Hovxbrg2U
	 gALe/On9FHOegnHYVfPnjA259Q4oVglEcQqXpaMqgrJYI0dfZaqS4PZsWhQY1LRfJf9uo
	 oqoBR/1LsmpKQe54k25a7nK+byHg0ZJyTjJ1WzH6ihevHRLUAi3hWWP5JFFNhp3gx7c0Z
	 6YFt39+mAwN1MiAkrDacRjskAsFhme2fFiX7wLR5o1Kn0Mpl2KDKvFgtpm896E77V15bV
	 mpbj5/8rIadWYVzhLTK6VGeOvKJHHETQuJURtb1+ZswwAVSAT8Qn++GnBukJeXatTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
	b=uWwNMXoBcxuoGFIdMy+FTBpw6WXl4gjrIX9c3UTF1mHdzHHJzXq6kbhQWfR5RGopbWmE
	 LvrOUOjZagYn+8OdozZE9UErfhTcmJpcez08ymA0Fd6yeeHGUiLJCkfGAQD6zT8yZwvfC
	 7UCPD2louRyNbSAHBy6UzfOWbIAGk3yRR2vWa6PiA+iU1ViVeOmkRsbxwEKih0vca0rXi
	 VjPM+lzrJAkt1r8IHKe2a8NIJnVBWJphyv7PoRcXhXvMRDnCsjJqr/U02Jmkac1nV2qgB
	 z2Int+0cG2OqTJzIIT922pH/S8yBvTiq+jDXOwXRKbc0kTUwT3RAu3Xu1jz6c+v3HtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WyyWptTm;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4C7606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WyyWptTm
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-483c607ccb4so575899fac.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797359256; x=1797964056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
        b=WyyWptTm43eiv4ywFwKRxUajQI7G5gEeiHGRLyoNssYC4jNLIojCJFQnbSuagO2aR2
         MSUoUoKjPM7S4I9NENHak7qk+hxNtd8bGvahRv8xXEiVzAHVsH+RpNqXLAZg0tr/c7E7
         EnIoLD7NMDpbkiRzFmimnrOQ/PIQYMbtPUPCdOplY1EERUZCfXP8iq5iJP4789h78I5d
         txdD82diwr8i99tzTjvEAH2ujKuEKqW4yoUqHspvlxmYitqcyi/edRcmdp3S6J//B4wy
         6sxFfIiDmXKwPbTa8c+yGBjlywaBxo6vZIUIAw0sfzJZKJJ4ARfbpCOjGdD2/XHKMxw6
         iQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359256; x=1797964056;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
        b=hdX+Fj+3PY9veIINJ5EfVBwW8I2Q6g7cWVzw+QgETja9SeDAhuCuRMZPz/+7dkrhIc
         /p13fYwnFedfh5YUcjgRkw7DZNgfm4G5eldpbeCCtWHWRkjt0yju1z3IQpcDc3CcLCNs
         N8FQaCzmXxrPz/OBkJTi+qYCVxG8iaYbaa8cibOVClhB5XUwLzZpUFnR8Hko8WuYkrGh
         Uxa4zn+zwuR7UIWLZ8Upo6dlDBKDoXj9ddc4bwl0ACRYP47oOm1fbZec07iFDJbtbFLu
         ao/F/ycz1GTYAYpbFgL7+YGFpUTGt9EPoAz70nb47JhC2wCFkLPew9+v6ibB+7A32h3v
         1QrA==
X-Forwarded-Encrypted: i=1; AL+hErG7d+lY59SXrNDulMWS/pRedfu4aXlsm3wY9DhZWW3W3BG2V+YaqZVudUL3Mz4W7yZ14Y2a5VNcHQUm@vger.kernel.org
X-Gm-Message-State: AB4q+uGl+o4yH70HS+S1Ppfyz0vz4R5g/J05L4xGuBHzPKZN8B5pFLwP
	rgrPNoyJZ32d6xtX5jOK9GDmfUulWhm4AwK9ggTQHy+eVBSBZ73XR/Iy5Rd/MSLfuU8=
X-Gm-Gg: AZFdTZcuoqHC4E8o0tBGV749yKF6J0LvSKqeAjHlo2Z5cXF5/hPK9aWxSP2fLbatBbh
	UUYE32a1SPT5fCds0GxkICgWQ+S9d0ysB7x9M7Lbdwo7pANZkqHXRdciyWIRjBcBJoAAO9H46zf
	N7jocvI9qzTWgsCm0ByesOT0Yn7yN+k6ZdP15ZBQxJbgqDaDa109O0ihQo/F1H8LIu1o4h4dQaf
	eX2ktuqcYGtTBcQmKTYOMUHJMMTJjzaDLx+8u3NBBnLVGXBL5WhMoHpYPx85J9Whu3kKOhmtr/m
	TSwYMdUyG6R5BUevR5nzs8X2IkVkNnVdJJtatmSoyZPv0ixlt6A2ZfA4NVf9C+z72Bxrl72OrQy
	nGRK6AA6IHAj2qQR0A278FeyLjsc+DurZVcnxoUN4ONl7FnHI3MuK4RbTC82ozyiHHsk6ZErTQ1
	NqQCwhQjSADSQukGHqO1ivTjnAbwqiEmUX3Ghwo2aHUsLcXDBH3fL7/Trv+KKDfS6gsst+cg+qD
	Cocp3eLZd7nU7C1DwWNfm+OeSiRKyvfaheumVgc/Nj3z9K7KMFOckNGhZP2BRSLfGoSQx82td+C
	ofZbCX0rz0Am0s7t4fSBsYHbUP0cTWsIzvU411rRvnBNBKRcyzAmFnvn9VFX9DFgZUcpuYZZA/Q
	=
X-Received: by 2002:a05:6871:4143:b0:47c:2737:edd0 with SMTP id 586e51a60fabf-508bd783ef2mr479983fac.1.1797359255766;
        Tue, 15 Dec 2026 10:27:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm2159065fac.6.2026.12.15.10.27.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:27:35 -0800 (PST)
Message-ID: <9649e9e3-62e8-4c8f-a9fb-0a9830f7bf6b@riscstar.com>
Date: Tue, 15 Dec 2026 12:27:34 -0600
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

I'm responding here so it shows up related to *this* series, but
parts of what's stated below is sort of independent of the code.
(Some of what follows comes from private conversations I've had
with Rob Herring.)


What we need for the TC9564 (which uses pci-ep-bus) is to have the
assigned PCI addresses for function BARs be accounted for, such that
the address translation specified by devicetree works correctly.
What I proposed works, but I think Rob isn't convinced it's being
done in a properly constrained way.


My conclusion is (aside from the points Rob makes) that the approach
used in the current series could work, but it would be modified so
it replaces the "ranges" property for *all* PCI function nodes
using pci-ep-bus, without attempting to preserve any existing
values.  In this case there would be no special handling for an
empty (or non-existent) "ranges" property.


I'm going to review below key points related to this issue
(in no particular order) to provide context, and I'd welcome
feedback/suggestions/discussion.


First, for devicetree address translation (for MMIO in particular)
to work, all buses up to the root must define a "ranges" property
to define the mapping between child bus address space and parent
bus address space at each level.

If a PCI function has a devicetree node, a pci-ep-bus sub-node
represents a bus, so therefore both the PCI function node and
the pci-ep-bus sub-node(s) *must* define "ranges" properties.

--> This is contrary to something proposed in this series.
     From here forward we will not accept a PCI function node
     having no "ranges" property if it has a pci-ep-bus sub-node.


Second, a devicetree node representing a PCI function with a
pci-ep-bus sub-node has a "ranges" property that has from 1 to
6 items, each of which consists of 8 cells.  Each item has:
     <child_base  parent_base  size>

The child_base field has three cells:
     <BAR_number  0x0  0x0>
The parent_base is a 3-cell PCI address:
     <PCI_flags  0xUpper32  0xLower32>
And the size is 2 cells, defining the size of the mapping
     <0xUpper32  0xLower32>

Both 3-cell addresses consist of an upper cell (BAR number
or flags) and two lower cells that define a 64-bit base
address.

The parent base address is a PCI function BAR address.  A
PCI function can have up to 6 BARs, so the "ranges" property
can have up to 6 items defining how each BAR is mapped.


Third, PCI BAR addresses are assigned at runtime during PCI
enumeration.  In general, it is impossible to know what address
will be assigned to a given function's BAR before its bus
hierarchy has been enumerated.

--> This means a DTS file defining a pci-ep-bus node *cannot*
     in general specify a correct "ranges" property in the node
     representing the PCI function that contains it.

--> Note that there are static platform configurations in which
     the BAR addresses could be deduced.


Fourth, Rob says it is not strictly necessary to preserve a
"ranges" property value that is already there.  But if we
*needed* to preserve an existing value, there's no good way
to indicate it's required.

--> It shouldn't be necessary to preserve an existing "ranges"
     property value, unless an existing devicetree defines one
     using a strange address mapping.

--> I thought it would be best to preserve what's defined
     already (and known working).  I proposed using an empty
     property ("ranges;") to signal that one should be created
     dynamically.  But this differs from the normal meaning of
     an empty "ranges" property.


Fifth, we should not allow devicetree properties to be arbitrarily
changed without having a policy that explains when and why it's OK
to do so.  (Rob made this point, and I'm trying to capture it but
I might be missing or wrong about what he's looking for.)

I suggested that the "ranges" property update could be wrapped in a
"real" devicetree overlay, which got applied when (after) a PCI
domain got enumerated.  It could then be un-done and redone if
the domain needed to be re-enumerated.  (Note that I don't know
PCI well enough to understand what would trigger such an event.)

Rob says there should be a policy, for example, which indicates
where in a devicetree an overlay can be applied.  There should
also be a way to know *when* an overlay should be applied.  And
the kernel should enforce these restrictions.


Rob mentioned three more things.

First, there is an expectation that (most of?) a devicetree
won't ever change.  The kernel might have already read/used
something (*anything*) from a devicetree, and if what was
read *changes*, there is no way to go back and fix things
up to reflect the change.

Second, he suggested that it might be possible to have a given
PCI function *require* being assigned specific BAR addresses.
The DTS file would specify such an address, and the host would
be required to use it.  This might be similar to Open Firmware
doing PCI enumeration and programming BARs.

Another suggestion was that a devicetree overlay could be used
for each BAR (or perhaps each pci-ep-bus?).  Then the BAR
addresses (and "ranges" property value) could be defined/updated
at the time the overlay is applied.


I'd really like to get this series merged, but not if doing
so introduces future problems.  Does this issue suggest future
changes to improve how updates to a devicetree can be supported?

					-Alex
