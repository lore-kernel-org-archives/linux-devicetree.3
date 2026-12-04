Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419862;
	b=Ib2BTYSKPCzot8cytPbA2WXZrTaBDJ3rysQAj8tMu2f2u0DGFTMdCiPMmYJQPYVDPsvs
	 ysX6IaY3FgoAGz9Qxhv5IushxgI/olXlYqMjYuRNfAaP5lJepax3C7JURwe5DzrARrCx9
	 gbi+DTMN4U/DpPDCbFhIxWBMioHKKEUI5kdzh2aI5bOk8egdSUdKU7V5WcFVXDSg7qd23
	 SuwsnyYXFkxN2EdSa7GAt4TI3OHb84U8344pv4tHOh6Nzd8L0MGDD2GnkZSlShZfY+Rpw
	 ynlkB5vQwd/R0RJV+wwmk2vI0Mx8+Iogg0md8sq/qSySvLiN74rliQ2lLH+LOvqRClw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419862;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P0ygMc0FRxWLS+U9OTImBkRcvfrtgUEZynEr7L2CZ6A=;
	b=fUVQG17ivUKQL0wD1xJFRk95lRGfExGH7Y4orQ1dmTw0aYmu8i+jPnHgDmMfi40KbZBi
	 VKJa3O+HjFTa/VGI6DDQvpN+fci38m9AZTxqkPuOCrqZDOs38Lil0o3wobvfqDeUenTG5
	 FU59IsONn6FtP+7fgcOvNtWkQmTnOHUsL4g4T2uis+ih9C8Ub7M0wig5M/PerV5DM4hMK
	 5yJVOMMSoXLa/7b3TWpDG8Eluf6Zu8VkqQEu9Idu5kk0TxMELlurII0FJo7x8XZvrdP/s
	 NquBTFKikWU8Rtjf7hiZpX4Vl6d8mobQMVSukWZCtEZR+9XqDpJj7e7qWoV5E67sqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=VqgodvOP;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A2F606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 21:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=VqgodvOP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=P0ygMc0FRxWLS+U9OTImBkRcvfrtgUEZynEr7L2CZ6A=; t=1796419860; x=2111779860; 
	b=VqgodvOPUU6g6JkpX2D9nxJbyRVXGf5uv3qVFsAEK0X5PvRM37K1mJCdNB4NAAz2p/zWK07y+uh
	oQQn9gGZq7Mk5XxBF7msJjvloqoWJwSJFIwKk3hTkDDcgJsS10v02OOsIAOnJ34FC1h7M+GAaEZEG
	g/H3AMSJeWgiZ9ARqUrp/DW5vcZ/BlF7KcEo75slEG9SAxLq+8dTVG0icudfQl1ifwS+OUVg9p8ky
	aa8wTro6dGoU5lDNYSCC8dL/GsWdS3FM7PlmPyjLzOY5Z2ZyKRmmHRmAngpC/h6/h0XA7bVG0VJnn
	pyLHpAO76ojTwaG49MxBLUO2D+QDNY/k/8/Q==;
Received: from [179.105.94.163] (helo=[192.168.0.6])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xZari-00000002G5O-2tiW;
	Fri, 04 Dec 2026 22:30:50 +0100
Message-ID: <461549ea-5b5b-4333-81e3-e12da8142805@igalia.com>
Date: Fri, 4 Dec 2026 18:30:45 -0300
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
Subject: Re: [PATCH 1/2] dt-bindings: gpu: v3d: Require resets for BCM2711 and
 BCM2712
To: Rob Herring <robh@kernel.org>
Cc: Iago Toral <itoral@igalia.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Nicolas Saenz Julienne <nsaenz@kernel.org>, kernel-dev@igalia.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
References: <20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com>
 <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
 <20261204204446.GA1192239-robh@kernel.org>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <20261204204446.GA1192239-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Rob,

On 04/12/26 17:44, Rob Herring wrote:
> On Sun, Nov 22, 2026 at 12:47:23PM -0300, Maíra Canal wrote:
>> BCM2711 and BCM2712 reset V3D through the reset controller and have no
>> bridge registers to fall back on. Make "resets" required for them.
>>
>> BCM7268 and BCM7278 have a register set for bridge resets, so "resets"
>> remains optional for them.
> 
> What does making resets required have to do with removing these 2
> chips? No need for that to be in this series. Why don't you just remove
> these 2 chips?
> 

This is something I also asked about in the cover letter: is it allowed
to remove compatibles from bindings? I wasn't sure about this due to
backward compatibility concerns, so your input would be really valuable.

If it's possible to remove those compatibles, I'll do so and make
'resets' required for the remaining SoCs (BCM2711 and BCM2712), since
all existing users already have resets.

Best regards,
- Maíra

> Do all the users have 'resets' already? If not, add resets to users,
> wait, and then make it required in the binding.
> 
> Rob

