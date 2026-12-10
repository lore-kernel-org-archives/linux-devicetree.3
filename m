Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881685;
	b=Qu70GcwafaIxrZIhdw7/PAZ0lPFkHu+KHFnDeAbhtl3J+bWpTBy2EaVhVSDj80sMtOi9
	 s/9qhygNr8ayRevTB9D/76GhTY8cNvbbAnmM9CkP4QLjhRDVJFPuUCpentMoa7Qe+YIf2
	 Ob/Y8YRj1gjNYqKHU8SnaZeuuid65ggmnFZl3rSgVkQjuIJE90Lp4FHoiN5NZ0HH+BBi/
	 /buHpHGyK0soGHsMvNNO2/zvyWXetMXAjqLGlSPT/CFpCa9/3sgk3d4GqQgfXQQHX7kyA
	 Uq6l/cbvWBOyNDbbWoXFrlit67fCcAAdMgO5iAzLlKneNiHveYUOccqc4bnJJa+RsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
	b=4oIfdSOz0dUn8+xCBRMcAn6ggMG99nRWWX9d1MTnbEKkP/rmzkHiOCCvVzLaFZwcjCVn
	 lpXFY+oGiWnk8RApSgqfDCK9rRbEgPv8nSXR3tS+Ny2ifwG5uWgim69exV9aPFkwWK8yU
	 Vtl+s79jhgQ0CSX9He23Nt9fDL7JM7MHdRsKxrFAyfsTJRfiPOqtDKlcSc+Sz/EkIXCgt
	 zBLN4HkAthccSLxOSBjaofzm4l45t4E8atXeCboHp9p5sczrpsUrvu1PjMM9SmIp+0RYv
	 sU+3BS4KWLJiwTfhCh270fYtLA5xXHslxaEPQ3Z7R4J6mIuNpeaVvTg2Q+wvLKm0PEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSB8Z6gY;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F302606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F302606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSB8Z6gY
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02ee04378so2259845ad.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 21:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881685; x=1797486485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=dSB8Z6gYLEfOJvQtuTUDBNvkkQibIrtsjSbuSjfRK8D+1MHQpSdxlCzxcyO2j77KLK
         /NeLVGj//kJgxDV40NRe+YUlHNU7CGdieNVE+ZdzZ0qa/A8IuXuzmalAsO44wKnzd7Xl
         byzEBZTtlhmj6cy1jDQmErJm/UquCdlbb7xXmN2svORgyU+z4Y6TiZLYMyL2u4XnyLcB
         d0bFuIIpEFS5oeEPTtx0vXZ+bQP3v4B8X/+Eb7rJioFcv/LpD5UWqnSkKwV+6tRORAKp
         zAueoC54q/mx6zQm5ZimFVmxhkBPsxs5G+/EUMKp9qlzc+cAwtsUYGoYkjeO0Nu9PMBe
         Bmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881685; x=1797486485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=zYNfpELe8k577c0dDDCsiG0B8nNAsQdn2pzy807NoRpR0S/SplsuVjfP/nGnzcTNHc
         CM0FjirgM+kqYSvbcTaOt+i3PMS84yDcoDnExcmiqg7OoK9dcDsro59OPoNe49OPeQ3v
         xXIXIxRLmkShEmSL8YNi6GlfSKmkwbTF9Ti7ctoiZ4YqYVrgB2nNS5DmnCxBUzXrcgMC
         h24vHV0GsKLOjg2pY+wwEdkXjG3ToDlw/JcF6pMdVEV7iKZrznWwV0Rp9iDthhJe7TuT
         txAKLbvCn0484oNeN13NUckshCjO3QcH+LINpsOp3SyGDXevBEGi5y2EMjy9xiXEEZ7d
         4ieQ==
X-Forwarded-Encrypted: i=1; AL+hErEMdlIxvRxe2K0gRUkx/fopVf117LTDTZBYd8iMOFiObbsVkjHAbk0ae1+bnE00hQVvo20HZoyozwnz@vger.kernel.org
X-Gm-Message-State: AB4q+uFiUfHqINV35BSfHk2FyBEfjdQdYKTpVp9JbWxleMIWXEm+/IHW
	Qi9oI+dg/BWkosuvi9Mx2YwHcr1HAS8u5j2afVII+GFyEwkGEND/JzTz
X-Gm-Gg: AZFdTZfXFRsbz0C5XabMrA6iFcO1ewl/fF+c0rkb5o/QAj3h0QcshuY1bvtHkeB1Ui1
	e8Ht7+rKnPyeWBhgo5du05d0vKQBopiNagt378n8w2YELTbZA4MI8jG3nzYF9tw3yYNd/5QX+P/
	kGPW513biGrYFHox4oltSlWOufF0fldoTejagcpq1afaDGV8gEFrm1bP9SEDKMkJUlUQr2ksH9+
	5l7u6ccGdw8WVvUzqLpQZqgtEW+EhlEAFIuTQ2yv3sOL0+1xcQzVGBxsu/pXTxy8ZRv2b9lDOhl
	1mCZPuOBWexklrfuEJFbgqEfrfeFOnc7X56mmaL6cnLRYVZPGftB5OeJquVCqVy1MppBChzGvSM
	sNFOLyVS2pNrGdSdVyvUfZagxAJFHy20Qgmdb+Z3hwBq1RgVK4hOfUewKLonhoC1y5MxKwTow4P
	GrMZqc3rLxi57SmfrnEURg0iFgVctoQJnXE3XjX3gaeYU/+pg7KMuCSjmh8nfXzMNAK/SlY7Hmo
	+GaLVTXIQcxrcABD48bIcNSQJoCCS0djbQi5quf0qppWyNUkMtACjBRr9Gjp1D92ZhjxtsxjEmo
	oD8awk9rwldp815E4ODUTUugLvt69E1CRcuKu1d/RfNMDMyBmLfJLg4zkHevHRbd5AokHyAZf/W
	I2/9FQbdh4og=
X-Received: by 2002:a17:903:468d:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f42c438bffmr52645095ad.43.1796881684734;
        Wed, 09 Dec 2026 21:48:04 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm31014625ad.74.2026.12.09.21.47.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:48:03 -0800 (PST)
Message-ID: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
Date: Thu, 10 Dec 2026 13:47:56 +0800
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
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
 <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Andrew Jeffery 於 2026/12/10 上午 07:02 寫道:
> CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.
>
>
> On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
>> I am in possession of an MA35D1 NuMaker board. The SPI controller has
>> been contributed, but:
>> 1- it lacks a DT description
>> 2- it does not work with current clock driver
>>     [fixed]
>> 3- it can be improved
>>     [done]
>>
>> This series is addressing #1.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>> Changes in v3:
>> - No change, just resending the DT bits alone since the clock bits have
>>    been applied.
>> - Link to v2: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835527288%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=1fGPcjQdIdzUiFA8aY%2BFLuwjAW6MLpyVrw6SQ%2BsS%2B8I%3D&reserved=0
>>
>> Changes in v2:
>> - Edit the binding file to mention the new compatible.
>> - Add a model and a compatible for that board.
>> - Link to v1: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835542979%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=%2FIhVZ7TNgfLUueLPN3mBU93g2SC3FyXatmiBLnepG90%3D&reserved=0
>>
>> ---
>> Miquel Raynal (5):
>>        dt-bindings: nuvoton: Add NuMaker compatible
>>        arm64: dts: nuvoton: Add QSPI0 node
>>        arm64: dts: nuvoton: Add NuMaker board
>>        arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
>>        arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
> I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
> already provided tags for them. I've conservatively not applied 4 and 5
> for the moment, pending Jacky's review, though I have no concern with
> them myself.
>
> Thanks,
>
> Andrew

Hi Andrew and Miquel,

Andrew, thanks for picking up patches 1–3. Miquel, thanks for adding 
NuMaker support
and for working through the MA35D1 clock fixes.I appreciate the work 
you've put into
improving the platform.

I agree there's no need to respin just for the Fixes tag in patch 5.

I noticed one issue with the ordering of patches 4 and 5. With the 
updated clock driver
in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered 
clock name
"clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that 
output name
before patch 5 adds clock-names, so hxt_gate can be left without a 
parent at the
intermediate commit.

I'd suggest dropping patch 4 and applying patch 5 while keeping 
clock-output-names = "clk_hxt".
The controller can still find the crystal through its named "hxt" input; 
the output name doesn't
need to change.

Miquel, if you're fine with that, and Andrew, if you're happy to make 
the small adjustment
when applying patch 5, I'm happy for it to go in that way without a respin.

Thanks again,

Best regards,
Jacky Huang




