Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348991;
	b=MHRYjMvOCsJFpRO01wqvHVmHWPHuTCMWyvUpk6cKUb1/UX/LIvK4Yp6ufjbsI7fqjjDk
	 YM2DyOj7bM96GISXhRTmevrikgQIElyUjY9+Lvyj7BzQRw6SeJSz2SuRJuLonCOC0TcMK
	 RtylOePAc95DzdxG0SpYFTyDDvc9uoonNag2lvwhEsBf3DF4dsECTxynS8tmx/jDnOhhq
	 98lbXQjY5mZwV7g8JTQkgl65+lX0Eod5eld3IkQgYZcystidNoc1JC4rJqOqdbXpiwC91
	 6ViVYLaKTeGCYvlR/50+xZ6ZsLJKxa747GsYmkqblQ9I3UDuW1Hle30gJQ3S/+T9a0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348991;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=iFoeGz2BIxgb0j4VzXixOvlH/oL2ivFgeQN8EP0UIOk=;
	b=vr7zTWRN4ebgBIKV9jDOhQrW/wOMZCGJUmBOERbCf++E6n6iTpVtdGaGGyYmGZsXUGwV
	 qv8VkAujVDv58Qn2f4RcRSGvm2USa7Nh8OuM3APgSaPfedohGZxYVuSH2AdX91ZAGVB5z
	 1H9PfZRUyLhuPe0oXh7lQdeO/OVoxu0Kwy7756ACUxR34nEJujOGdfGBtk/9BYn+Mxr5+
	 Sakea61wkVKWhzE+m3ZA3CiWmeEvHH5mZq0zSLpSSQUYaTOU49PK+a0qApjRt97MSdsOb
	 /CSluz7oOxjzSYLALxyPG/eravPnTYz8anRUUiKim8q5V8bY2tTgqj5YZnJ4pfuvPgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AHLS7UCZ;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDB6606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 01:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDB6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AHLS7UCZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796348988;
	bh=iFoeGz2BIxgb0j4VzXixOvlH/oL2ivFgeQN8EP0UIOk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AHLS7UCZI40r4docZuwTQp5zjbY9Hz/xJQ+GzbarYpDW2HO3t9c4g9zMJVRI/XiqY
	 OLEOmf6ZsIk97jyLhOg9jbJGW4+ffPNjVxLg0scjsTUmIy3CORYf6vkv9Mj7XcsT4i
	 lM3Yx+Rbl3V/leUkkO3u3Lu0WZctYEcrgyml5hpbFsln/PyeMLQwLfKLt3dToP700M
	 +Mq+W5FTis5a4fBjmo05axmvbchf3D7MYWQgRUF+EqZscYrzg7ZWLMi1vGEqNhSGKq
	 rG4+5L3NO2C08T/HNuy5W/8QlvWE9rH2BVdYgw+rAbFIKaP+PsvJMHUXcB4bOZLV2k
	 HKHeRm7KA+G6A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 2598D60284;
	Fri,  4 Dec 2026 09:49:47 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Tomer Maimon <tmaimon77@gmail.com>, 
 Arnd Bergmann <arnd@arndb.de>, 
 "William A. Kennington III" <william@wkennington.com>
Cc: Iwona Winiarska <iwona.winiarska@intel.com>, devicetree@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261128025219.2679805-1-william@wkennington.com>
References: <20261128025219.2679805-1-william@wkennington.com>
Subject: Re: [PATCH 0/2] ARM: dts: nuvoton: npcm7xx: Fix PECI reg offset
 and wire watchdog sysgcr
Message-Id: <179634898703.1989206.17045475804096717927.b4-ty@b4>
Date: Fri, 04 Dec 2026 12:19:47 +1030
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Sat, 28 Nov 2026 02:52:17 +0000, William A. Kennington III wrote:
> Two fixes for nuvoton-common-npcm7xx.dtsi found while bringing up Linux
> 7.3 on an NPCM730 BMC:
> 
> 1. The peci node under /ahb/apb uses an absolute address (0xf0100000)
>    instead of an APB-relative offset (0x100000), failing address
>    translation and causing peci-npcm to fail probe with -EINVAL.
> 2. watchdog0..2 omit nuvoton,sysgcr = <&gcr>, causing npcm_wdt to warn
>    that reset status is not supported since commit 7762911c0d8c.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

