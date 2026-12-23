Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039178;
	b=ehXiOYdrPlQQ2IT8QhvJJGO9PD1bVqFGpS2efRYIyaGcK2otaUAnod/cJlnhoDtxDCYq
	 V7WE2eAtJzYjwpLAoWj4nZAk69aiFgER+VmZsc0ZrbRgG1s0AjZX2KtgI49eU8nsUlrPJ
	 Bi5Ck4npUbGhJWEBlzLMtlyaC75hgdNh61c3IPYxsvttr694PRiP6u22xVOyOzc5KaCcs
	 bgjQR6dBAd79y2RKIixV/7OLBdRMCUTVV3w3yacZpZgOjl1MB7nUSr47gDF7Xj43EwUUB
	 OZP4U9ZrDUYUl5Ga6v1SWATu+tyOn6/W3dLt+0yJVhGqbdV/MUD7lCPLTlQ89ICnqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039178;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tfjzPKizjAx1zj4SsOkMy2x88ml4jzdFbYbuwGUCFNI=;
	b=k8/TwXdhGRXO6Wi6l/V+3UzTNCst90mGn3drxhyp8yDgsOJhMC3mf3T0K03nCV7lgcJa
	 wz2+QsbCzAwViPOxx0vgBwFCShypGu6STf/EYMy/g1jgdbmTR7i/AS5oDSs5e+nd5Mnqv
	 yFpNe/2tdRNRVETC2cBmvxU3VGXKYJ0tPASxKGTfLq1HaFx6gSg1LA1VRqjnk66q4hXTI
	 MNXY8Za1dvYasbuqtMsfEZSrTC7M4dLm7l8qSILFwIGAVnhnVeyXj7NOsNIG7yESrd6Mm
	 gbcvF48heoujT8o+QWmVpLNOxRBpvq7Olrd7o0eI+kQlsThqlCzEsFkul2Cylnc40Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wYQFASNB;
	arc=none smtp.remote-ip=95.215.58.150
Received: from mta1.migadu.com (out-150.mta1.migadu.com [95.215.58.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE23606A31F
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 15:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wYQFASNB
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sFFiAz9MGussUPmwk6iDOFazc5Pkplryyw2J6GlLTl8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798039175; v=1; x=1798643975;
 b=wYQFASNBUIp7VmoJ4Vk/Vs2PG5Z6hLfLYBMnVlWHiB75SzRX0E3CVtCgKJ01tCTwGhTREr+s
 gEtOXPdr5/Fsi1mlF5k0V0mvmzZJZIbh2eIV4UNyrHkjekiSKmtSFVzcJA0gOLSPGjeCiAxiAhu
 r0RiEOtLQuVNCFCrXhdZ8KoU=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b9a136418cbd8ff1;
	Wed, 23 Dec 2026 15:19:34 +0000
X-Mizu-Trace-ID: b9a136418cbd8ff1
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 23:19:22 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Phil Elwell <phil@raspberrypi.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Stanimir Varbanov <svarbanov@suse.de>, Andrea della Porta <andrea.porta@suse.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261223231641.573e@ccyhp.duckdns.org>
References: <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
 <20261217001506.fa77@ccyhp.duckdns.org>
 <20261223222405.d56e@ccyhp.duckdns.org>
 <36ac6bcb-bec7-4c37-8f9e-7b0345ae40d4@gmx.net>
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
In-Reply-To: <36ac6bcb-bec7-4c37-8f9e-7b0345ae40d4@gmx.net>

Hi Stefan,

On Wed, Dec 23, 2026 at 04:09:01PM +0100, Stefan Wahren wrote:
[...]
> > I looked into what ain0 - ain3 are on my RPi 5 (8 GB):
> > 
> > - ain0: steady at 1.467 V. That matches a 10K pull-up to 3.3 V and an
> >    8K resistor to ground. A reverse engineered CM5 schematic [1] uses 8K
> >    to mark 8 GB of RAM, so I think this is the RAM size resistor.
> > - ain1: steady at 2.59 V. Probably another configuration resistor, but
> >    not sure.
> > - ain2, ain3: drift between about 1.4 V and 0.9 V, depending on how
> >    often they are read. The CM5 schematic only has two ADC inputs wired,
> >    so I think these two are not connected.
> > 
> > Phil, does this look right to you? No worries if you can't share the
> > details.
> > 
> >  From what I see, only the die temperature is useful for monitoring on
> > this board. I would keep the hwmon driver, add the channel sub-nodes,
> > and disable all four inputs in the rpi-5 dts.
> Thanks for the investigation. I mostly agree with your suggestion, but I
> would enable the first 2 analog pins for RPI 5.

No strong opinion on this, will keep ain0 and ain1 enabled in v4.

> > Guenter, Stefan, does that sound good to you, or would you prefer an
> > IIO driver? I'll hold v4 until this is settled.
> IMO, please stick with hwmon.
> 

Will do, thanks.

> Best regards
> > 
> > [1] https://github.com/schlae/cm5-reveng/blob/7fe61ca84dcf674cf672bb0abd472722dad6702e/CM5RevEng.pdf (page 11, top left)
> > 
> > Thanks
> > 
> 

-- 
Cheers,
Cheng-Yang
