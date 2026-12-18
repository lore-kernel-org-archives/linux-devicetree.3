Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627512;
	b=E/vh36x9gut33YpoUPx32jjV5rB3ADlUM3lTJR0FsxzrYrRgVnuJt7HwACxE4KCsHEXk
	 HfuwNdm8z9RhLeruF1a0Sswy5eU7jZPMFxH9kxS/ofHryF5TDi5tx1c7LQHSlH3dXmLDZ
	 4jpFpN3JP9tLIeh1PzcfKxcORPzhxpuPO4qURI6YgO4HPpCUswMEdW4FPUNsuYEnYLGPl
	 0B8cEMJnxoi9hkSb9GNFJc37t4whWNMeoKYvOGq+UAibbXWje9yRmYnWfRpW45RkfuIjj
	 anbVavEsfy5c7q5yM7t2XfYMZYVOK4bIQBk1j3b5hKxDkykptszNRtSHgtxyYDHGRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627512;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=6BOACW5FnL0oIl8hc/Opv/taq4qtCgjfDCLpDLORmDA=;
	b=SEHTvxZYj+k4n1/H0u1Z0ZlxJel5bfCUxn5REfbaDTh31UzF9dm/AgtqYap1BT/QqcOO
	 49l+CFJF+CHbbNTkb53PdW9b3pJf7LpZBpTze+qJ/6h7ubbVEd0A3xf0kB5ugZfPNy2wh
	 Ak4A2CKAa0uH7Gg/cegAAtK3iHZO2T6mYpaqAEn5DDcNlxw8DIZElyM16KhkXlM7kqUVT
	 hje6Qx+6vpjMv87COus7kFdz6ZHMlUdXPYPnLCV6ehkuJh0bBaGh668vJEcSUbDBt1jbY
	 JbvoDPpQBxyq+a13v+pz0iUsNMnQEMZeS0o/WS8Sh0eb6SE4Sa5/5XpNi2oQydbZZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="wUTz/tyo";
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4186C606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4186C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wUTz/tyo
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id ecIGxOqtXX1kwef27xJkIj; Fri, 18 Dec 2026 20:58:31 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ef27xfdQJdTimef27x2uW3; Fri, 18 Dec 2026 20:58:31 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b259e77
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=XYAwZIGsAAAA:8
 a=vTVC2ZZ0ITcFUTlnZ6gA:9 a=QEXdDO2ut3YA:10 a=E8ToXWR_bxluHZ7gmE-Z:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=6BOACW5FnL0oIl8hc/Opv/taq4qtCgjfDCLpDLORmDA=; b=wUTz/tyowTQ/
	7OCma8mN4JGCJnJRDJDla5EE99Yrx/1sKXzkK48Cq3R3Epk0U7KJ8ZKqI9JQU/boGufagXG5FjSBe
	tFRBt1Q6aGfQgGZoTZkOBVG4u+FcuMOIEIm5bVH8QXxEB+AVu12SOLivi0nMFdtL5n9yDaq9ZedLd
	CoCCILgsSRK8vNi9U+c+vKLK1/PqDI99RmLRWahl9ygJWK+I7zSAYcL5H8K/tEGrvgocn6ntDkHxH
	jeHwMQriIi9ZpP0xmDcxQbEYXfzfA1xyAmn5e/w12h/PvVHrOy3gYrOwJrY7W2O5GI6fQRFklzoAv
	5hpOHQgdQQO8GgP/Ep2q/Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:37948)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xef26-00000002XS5-3VWW;
	Sat, 19 Dec 2026 02:28:30 +0530
Message-ID: <970d4e6c-7e83-4384-86ab-9f26d063911b@roeck-us.net>
Date: Fri, 18 Dec 2026 12:58:29 -0800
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
Subject: Re: [PATCH 4/6] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton
 NCT7719W
To: Conor Dooley <conor@kernel.org>
Cc: linux-hwmon@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Svyatoslav Ryhel <clamor95@gmail.com>,
 devicetree@vger.kernel.org, Sheng-Yuan Huang <syhuang3@nuvoton.com>
References: <20261217200924.989903-1-linux@roeck-us.net>
 <20261217200924.989903-5-linux@roeck-us.net>
 <20261217-supernova-matron-2e1f66459910@spud>
 <dd683bff-193f-4a5b-9bba-3f48e5575d8f@roeck-us.net>
 <7e6bb33d-ea84-4c8c-b696-fc84f88c1479@roeck-us.net>
 <20261218-acronym-plenty-0315b3e3f8c8@spud>
 <876ceb94-05de-4e89-a5be-25dc317a1574@roeck-us.net>
 <20261218-underrate-recolor-670719ed4418@spud>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261218-underrate-recolor-670719ed4418@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xef26-00000002XS5-3VWW
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:37948
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 20
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMUYopyrNsoVJfSBc6KO914DyKFM8L+FWdTBbUS+5XNaCccQfMW6M+uM2KxTG92gXcSuugOq4Ja94M2kDwQHSi40inp/oULDhf2m7ZaiEoo5bUj2s74P
 /rz8TrbmcCLi4tWKvuXDjpsCI8BU6TZbeVcXCaPBDhJnh3yicWAe61j7dJsycfNomtdjVuJMQ7jnEE80abdC0ngqVjYK4FfsLA/YRirqD7acNeGmamjNIJSE

On 12/18/26 10:40, Conor Dooley wrote:
> On Fri, Dec 18, 2026 at 10:38:40AM -0800, Guenter Roeck wrote:
>> On 12/18/26 10:22, Conor Dooley wrote:
>>> On Thu, Dec 17, 2026 at 02:38:58PM -0800, Guenter Roeck wrote:
>>>> On 12/17/26 14:17, Guenter Roeck wrote:
>>>>> On 12/17/26 12:31, Conor Dooley wrote:
>>>>>> On Thu, Dec 17, 2026 at 12:09:22PM -0800, Guenter Roeck wrote:
>>>>>>> Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
>>>>>>> (1 local, 2 remote) thermal sensor, which shares the EMC1403 register
>>>>>>> layout for temperature monitoring, limits, status, and fault reporting.
>>>>>>
>>>>>> Please note in your commit message why a fallback compatible is not
>>>>>> suitable, or use one.
>>>>>>
>>>>>> Perhaps this is obvious to you, as a hwmon expert, but not to me!
>>>>>>
>>>>>
>>>>> Sure, will do.
>>>>> Here is the updated (AI generated) commit description.
>>>>
>>>>       Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
>>>>       (1 local, 2 remote) thermal sensor, which shares much of the EMC1403
>>>>       register layout for temperature monitoring, limits, status, and fault
>>>>       reporting.
>>>>
>>>>       A fallback compatible such as smsc,emc1403 is not suitable because the
>>>>       NCT7719W has incompatible register access and data format differences:
>>>
>>> FWIW, you could just cut it here, the detail isn't required.
>>>
>>
>> I just wanted to avoid the "what differences ? Please explain" feedback.
>> But, sure, I'll drop the rest.
> 
> My (misguided?) policy is taking people at their word when they say it
> is different :)
> With the note (and with or without the added detail),
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> 

Added, and appreciate it.

Thanks,
Guenter

