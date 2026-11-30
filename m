Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064565;
	b=HLBXKvX7PBm7BG9yQJD7NOxnRb7xPWgIVBfQGTqNITSl2zXjfIygnhBxZYZl3WnnaDAg
	 sd9I+ZSKIPcXxV8myWcwW9L2I9YhKaBArFBrKHW2O2Q6kO22EVVgqGaSX2H5MeeqXQRYh
	 mmGR66pCUTUkndDbcGFqsn54gbfTXK+DCuigLNZGkPZ32jGeoBB1GOJ0y/RD/08KX1Cos
	 kYTrhCFzGon1aSw9FU5ahcbcCfgaxfKsAAMsCJ9As3Y7yBthh2nBPZNAyoH6VOP6BivQp
	 U0u7CVMYNweRn2GRBIgoDn6GGUwZHj8VO9OrncGTWv12TMBZ6I/sZx+1HbDnDYmbevQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064565;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=x4+jz3ZjmNXRn6zuWFB/kmhgWyxPkf2fzpKHkCO4OgU=;
	b=V2XrUYAl9JavjvoahqUfTlt8WvRVnVfFhHSu2j5vOYlGlNuxnlBxM6IDWQ5YtmY4nhPO
	 Wn6PS/pTCaBIhzDZjzZGvFY+I3vAeHZ1AkQm3a1lk06zB68gVou7Maf8ZdAI+xLhVtbxe
	 +suRXetrdKHtzCz67p7by4WPHu+SgshcBFH6gI0GZ0SsnNLg+g//PkHSWdG5yCIHkJ9mt
	 +rzIk4PqC8E7cXN1jhVjvqPvfBjyTn1OfqO3qc+wGOFQxLvlZPEis78C27NnbbiGihL2b
	 4USRB1PC1lmlaX6Eg7ujeB/jKZopik3U+2bD0tHoMg7ZTFCwly2+HEGLf0NRjgI4EGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XeaN8SLh;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69B2606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69B2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XeaN8SLh
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6425289a91.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:49:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064564; x=1796669364;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x4+jz3ZjmNXRn6zuWFB/kmhgWyxPkf2fzpKHkCO4OgU=;
        b=XO6et2VBR8wZUzqH2fI/mKbG8Xc5H2XV/IZW3Zp7fCyKyatJe3onQxU5v+vardAW6i
         B4F1EP/zV7oNKfZAYnPE3CWd328xC1f/0j6lTiDB+ETGaLSGTfapb90Agf9B6nHk0vRK
         PiEKSLKdNz4cFF8gz9uH0S+5ll5bCWLmNHthCE/9HMBIV05vqaQUWX8GTaJyKp54WGXf
         BCoyVoXf6ZQxnx5BHf13icGTacNjA3nen3eLnzn2S3BhiOoCggNjLlddMG/q9HWCse9C
         deBbMRcoBswjMe8V8uBncjqrWgW94ZKkOBuTCcOXvmaGzDVxlRFmvgdrEK+/k9ntefnZ
         IFww==
X-Forwarded-Encrypted: i=1; AL+hErGivk2kvAXMOx2s4qN28HMhwmP3fcavudXR3A/kYmBAuOzfPJXUJLHoSjrtkQniFev4J4y4pFpCIlwT@vger.kernel.org
X-Gm-Message-State: APuU4Z/26Dk2BBpEOHF2St2DZvFoIFKqdCPA3mFYJhh0nSJnhYF/x/hX
	UeQuL7ZyiGzvHt2kPMBZabEMTZi/VBDVLI1be8Zb0Hf25n27yNAXmvKSdKG47p+Squ3+GCsndoy
	qRLiyvALDtcdja1h5eyE6HmoC2VVtOtifkYD9Nrs+n+qiA0xAXUEu47c1FOlWNi34aKFr/ehUtn
	+d7y0HuKPOKX4a6yfmiOb+ZfE0GVT6Quybtssy2mBZxT+xezhDiHc2r9rIjFCvZo+JRGOFdiF+i
	vai22bFOQRdQ8rGFZ/c0Q==
X-Gm-Gg: AZFdTZfTWUzNIpaqiQFdsqdAUY561sKP0CwDREDpT+AbVfmBQlJb2T/DO0rAG0lEvDC
	2kgAst0Qe0eXPAEod8rn4Xzml6WKKRhWNaN1Muf1OE0zhD91Czu2v3oflp1s/f7WIn/VJjFDSpi
	FFTyFuJsDXAej40ac4h073s39Z02ztlWhHLag7FP5vi6L94jzbrVMfXsO5i/xmf7Eib60d2HRSX
	aEH/f71qfvvNsqazGtRDrHPpniIJnrjn2uVRIUWJTjGXHy5K5BDQBC+u/s/vDISrKyRinGv7iX/
	k9jwjUr48+TB8JNwwRcHPKjtk2b4YhDR+KbgsK9q1Bbnb9T7gd1csjttNeSY0hUL/zzf4UZt2zB
	QziWxb1wHd8XbDoxQ7bGhkAwWt4yeubH3EzWLyb6dm5b6wb+pwr6hwrMwr47tNlRmAxxY28qtdu
	HSTYTzYpBkBCnDRJ8sdX45pHIuvrqJWW6qlKUUTzXvGY8=
X-Received: by 2002:a17:90b:380f:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b41c97c88cmr22378010a91.40.1796064563957;
        Mon, 30 Nov 2026 10:49:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b535eb5f06sm3468046a91.1.2026.11.30.10.49.23
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:49:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a05b68f851so8579292b3a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796064562; x=1796669362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4+jz3ZjmNXRn6zuWFB/kmhgWyxPkf2fzpKHkCO4OgU=;
        b=XeaN8SLhpDr1gKEsQwv+TrFOcCrEbuPRu1/MSD6xV+1f9+rPwQssIho+k2JtySi200
         BrK2HL+mPxqWcKiWBC91EQxQ6cvJldEdSkWwXQjJG+NWHqARM3qvCkeHdSI2d/ka5m1u
         GjXZ06GjmKAjpnQM5A15rMDjupkq1Da25+WpQ=
X-Forwarded-Encrypted: i=1; AL+hErGixg0gtJW1CRbuo4OM9OZWureRxFpUnji43LiesYXonsrXrOr9k4Ts8+lLWvmqYa4BVEDp0YacYOdg@vger.kernel.org
X-Received: by 2002:a05:6a21:7704:b0:3e1:1faf:eb73 with SMTP id adf61e73a8af0-4014ea4c67bmr24983845637.38.1796064561956;
        Mon, 30 Nov 2026 10:49:21 -0800 (PST)
X-Received: by 2002:a05:6a21:7704:b0:3e1:1faf:eb73 with SMTP id adf61e73a8af0-4014ea4c67bmr24983830637.38.1796064561444;
        Mon, 30 Nov 2026 10:49:21 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm17600165a12.24.2026.11.30.10.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:49:20 -0800 (PST)
Message-ID: <3ecb745f-1d81-4f8d-90bb-2af00c8a99ce@broadcom.com>
Date: Mon, 30 Nov 2026 10:49:19 -0800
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
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: Rosen Penev <rosenp@gmail.com>, Hauke Mehrtens <hauke@hauke-m.de>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261121002603.25254-1-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/20/26 16:25, Rosen Penev wrote:
> This series describes the switch on fourteen more BCM5301X boards, makes
> switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
> MAC address can be assigned to gmac2, and disables the GMACs that a
> board does not use.
> 
> Patches 1-8 describe the switch ports on the RT-AC56U, RT-AC68U, RT-N18U,
> R7000, EA6300 and Phicomm K3. They also set the WAN MAC address from
> nvram, so userspace doesn't have to. The EA6300 and K3 get an nvram node
> for that. The port mappings come from OpenWrt.
> 
> Patches 9-19 do the same for the R6300 v2, EA6500 v2, R8500, WZR-900DHP,
> WZR-1750DHP, WXR-1900DHP, Archer C5 v2 and Archer C9 v1. The R6300 v2,
> EA6500 v2 and R8500 get an nvram node and use port 8 (gmac2) with the
> MAC address from et0macaddr (et2macaddr on the R8500). The Buffalo and
> TP-Link boards have no MAC address described, so they use port 5
> (gmac0), which gets et0macaddr through the SPROM fallback.
> 
> Patch 20 is a fix: on the DIR-885L the nvram MAC address has been on
> gmac0 since port 8 became its only CPU port. It moves it to gmac2.
> 
> Patch 21 moves the CPU port from port 5 (gmac0), or port 7 (gmac1) on
> the RT-AC87U, to port 8 (gmac2) on the remaining single-CPU-port boards.
> Port 8 is the switch's IMP port, and gmac2 is present on all Northstar
> SoCs. The nvram MAC address moves to gmac2 as well, and the R6250 gets
> an nvram node for it. Boards whose MAC address only comes from the SPROM
> fallback (et0macaddr for gmac0) stay on port 5, since gmac2 would read
> et2macaddr instead.
> 
> Patch 22 disables all GMACs in bcm-ns.dtsi and enables only the ones each
> board uses. Boards with a switch node enable the GMACs behind their CPU
> ports. Boards without one keep gmac0-gmac2, because nothing configures
> their switch and which GMAC carries traffic depends on the bootloader.
> Boards with several CPU ports (RT-AC3100, RT-AC3200, RT-AC5300,
> RT-AC88U, WXR-1750DHP) keep them all.
> 
> Compile-tested only. Every patch builds, and dtbs_check output for all
> BCM5301X boards is unchanged by the series.
> 
> An AI coding assistant (Claude Code, Claude Opus 5.5) was used to review
> the series, write patches 9-21 and parts of 22, check the board
> descriptions against OpenWrt, and draft the commit messages and this
> cover letter.

Thanks, I applied those to my "next" branch which will get into 
linux-next, will monitor and submit that for v7.5 inclusion if all goes 
well.

-- 
Florian
