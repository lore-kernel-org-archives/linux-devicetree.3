Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508676;
	b=qVmj4DymB3loS93586+Su4eSDyxUKAiWsba9jQU/WCvdZQhA1Mv97ngU/dBE9T6URsTO
	 b6zkdZujzruWJdUTMYIO6kzzeWJAgHtQnjkPX8aCDf+1pTfsxHeWb4oLstkAO8JTF43l4
	 L9V/El8IKVg6md8biXsuR44vhK752EzOUpnw8aHmbaXHBnoN+V0X5ykFifRQW/yAE/BCv
	 UF3CPNbaV1Q7yV60t4dXGPI2pgEx/OmJfRLhXz2SmM2qn0fRCbtzuR4pkqp4HK3GElDJi
	 Hql8ulI7+lqYe3/zn6e/dIZ3UMqq/2huT8JtmNz0xElHZRnyVQIsKcSegt8OBVyzL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508676;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Qz1UhejbNGXdDiTovxzdNH1OmcX/VfSPtO3qeVBk3H0=;
	b=lA3hU7sMxNu3v6DAenaQIcJ/j8P+jiAtiSa5uERRnTnTrwl85hMzHZENwp3qkUizrB9N
	 igU+EgJJRX8QZjvv891PCXxXJ6YsYBX3dNFl8JRquGCEyPmG8Wo2TxnNtNKeaurqHPKlN
	 KmoWJUyKB09CgkPIiWXU6cqsPLk0csWCnLzPIGjLiHdGYc8Gv06GeheV3PSQ4hDZ0s7aY
	 Hiz2HmI7KWgSptxOIpqdu4C029vyKDm9cNc3ackl3T9POGECAsmyRnlRYxCFxeTgjQVLd
	 R/uEsXK9STSWekL1xNU7ka8Z0YTXKYB/N5NYsnfqiZ2DRh45t0qcWn9ky4Lf+hwud2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EUM6HwJN;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0878606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0878606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EUM6HwJN
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DB3441476;
	Thu, 17 Dec 2026 03:57:50 -0800 (PST)
Received: from [10.41.4.145] (e142021.arm.com [10.41.4.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1AB803F86F;
	Thu, 17 Dec 2026 03:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797508673; bh=ak4nLFjnDbESbKdAUOsxd99oYxYPgxdlihCmCqVOsSc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=EUM6HwJN/4Q9xYAvShAQP/APEPIMT36bsn7VxCBqRCZnAI4rMeaT4denwzM8Ycjof
	 KnQBlVet2X8fA+twRLINKbkUgQTB6IJXG8oU8rjr+UnlMFlcl+Ud1IiyvVoECTPdMz
	 Q7sgcgHKNFHItE/opxqEKEpNqa3nlep6rRMq3Z8M=
Message-ID: <228b6779-9262-4b73-9864-d887da78fd0e@arm.com>
Date: Thu, 17 Dec 2026 12:57:49 +0100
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
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
To: Artem Martus <artemmartus2012@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren
 <wahrenst@gmx.net>, Gregor Herburger <gregor.herburger@linutronix.de>,
 =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Peter Waller <Peter.Waller@arm.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
 <20261214102017.132957-1-artemmartus2012@gmail.com>
 <20261214104358.138226-1-artemmartus2012@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261214104358.138226-1-artemmartus2012@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/14/26 11:43, Artem Martus wrote:
> Hi Peter,
> 
> On Mon, 14 Dec 2026 12:20:17 +0200, I wrote:
>> - The stock firmware (bootloader 2025/11/27) didn't start the kernel
>>    with my CM5 dtb until I set os_check=0 in config.txt. I haven't
>>    checked whether the 5B and 500 dtbs are affected too.
> 
> It looks like the check wants "brcm,bcm2712" in the root compatible.

It's not only the stock firmware, mainline U-Boot also looks for that 
specific SoC compatible string, to select the memmap (between 
RPi{2,3,4,5}. And it breaks with that commit (when the kernel DT gets 
imported into U-Boot) as Peter Waller reported.

> With os_check enabled, my CM5 dtb boots once "brcm,bcm2712" is added
> after "brcm,bcm2712-d0", and nothing else in the dtb changed. Without
> it the board doesn't come up and needs a power cycle. The vendor DT on
> this CM5 (D0) has "brcm,bcm2712" as its only SoC compatible.
> 
> The D0 5B and 500 dtbs in this series also end in "brcm,bcm2712-d0"
> alone, so I expect the stock firmware to refuse them in the same way,
> but I don't have those boards to check.
> 
> The binding doesn't allow "brcm,bcm2712" after "brcm,bcm2712-d0" at
> the moment. In next-20261211 the only kernel code that matches
> "brcm,bcm2712" but not "brcm,bcm2712-d0" is the broken EL2 virtual
> timer workaround in arm_arch_timer.c. My CM5 doesn't reach it with or
> without the extra string, because bcm2712.dtsi doesn't describe the
> EL2 virtual timer interrupt.
> 
> Dave, Phil: is the firmware meant to require "brcm,bcm2712" on D0
> boards? If so, should the mainline D0 dts files list it as a fallback,
> or is os_check=0 the intended setting for them?

I don't know what os_check is about, but changing the fallback 
compatible sounds like an ABI break to me. Apparently it worked with the 
old string before, so why do we need a new one? Who, apart from the 
bootloaders, looks at that string anyway? And do they need to behave 
differently on that generic level?
Aren't any differences between C and D steppings already covered by the 
DT nodes and properties being different? After all this is what DT is 
about, and not just machine ID in disguise.

So can we either drop the -d0 suffix, or at least use that *in addition* 
to the existing "brcm,bcm2712"?

Cheers,
Andre

> Best regards,
> Artem

