Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864687;
	b=t5sg1HmB1OX46BIgm3sioOVN6H0mB5ThOeViUtjFgkzM9rvzuM+7MgzoK9JOkmnOB7Mv
	 Ga9g1fLawDasFPu0XR74DngqQGCncr7/tTfnGD94/Ls18IhmXSQPJ9121ErNHZlhLAdNy
	 1awx7PjiqQna1azEhG4qNJyarxruX844GIDPcsBF12Mh+uxIU6nBDTh9HL59aToqzfYeg
	 t34gpn3DZUPQbQEb2GlJHtHskd89QzUlDgJa7YHNQnHI5m5KxSg7i9p4iX9HG0y/I5ZFe
	 UVD7MCUfKfl+0BfgZYSMziUdidGdJ52sM4gpQjAzuzH6TiBC2Sr/vVvAZhCJgkg2/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864687;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=0l/3Tt3b8i177teqWFZyPR9K5qRvU9YPQ2Wjx5p/j/I=;
	b=v5bx4pnVEezmTxM8je7ZiKzEIE0BIheg+umOvcpqj940RB323Lg7z9lF0I3SOrbvnVsC
	 pkLMW8yIgXDcskDQYiu21HS7n0KPn1XSBooUK3m5TeuJZ03UIN2mdkA366TK5+NYpzKe9
	 VlvO2Kpa6WinFBm8QTy2FygyE2E9WLy880nM3bt+b3LT5D/rEkP5HY22oMXuy6/xjNcyI
	 OIUm3vm3PMtLAo4dIDYihWuOsqHLyA+OPMTLF2Bh5j6iLjISxWU5QdISzZfYKiHgRjhJO
	 lhnMZz9iR8khHcpjNd1DYvyL1BYax8OcDQjfbbBJILQPlE9Sr864zWE8z/xxjBhPSzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IHNpXBfU;
	arc=none smtp.remote-ip=160.236.53.131
Received: from mail-m16023653131.xmail.ntesmail.com (mail-m16023653131.xmail.ntesmail.com [160.236.53.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD5E606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IHNpXBfU
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b5b5ff3;
	Mon, 21 Dec 2026 22:51:13 +0800 (GMT+08:00)
Message-ID: <91b819d7-dcc8-4c2c-85c8-db6058648fe5@rock-chips.com>
Date: Mon, 21 Dec 2026 22:51:11 +0800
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
Cc: shawn.lin@rock-chips.com, Vinod Koul <vkoul@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Heiko Stuebner
 <heiko@sntech.de>, Niklas Cassel <cassel@kernel.org>,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/3] Support using internal reference clk in SRNS mode
To: Manivannan Sadhasivam <mani@kernel.org>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <ayk1gZbpOxBW6bpg@debian>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <ayk1gZbpOxBW6bpg@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29915cf7303a4kunmca8082712b9d37
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGUkdSlZMGR8aTEJPHU
	pPGEtWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=IHNpXBfU2/ZFXzTyfCp0nN/zGvxkCHvZeOaQqd/nxOKxHWUFR/GuQO/REIKITnvE7Kr3QhSCtNhAGNOcFKR5CKpaIOkNDumGbSv35XL2XV2lf9ZvI16G/uWxYcUhQ9bvOXcNBS5+5Qv47Myo0R4Z/vP0kLFvZWeB0QNlE4eN/is=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=0l/3Tt3b8i177teqWFZyPR9K5qRvU9YPQ2Wjx5p/j/I=;
	h=date:mime-version:subject:message-id:from;

Hi Mani

在 2026/12/21 星期一 22:25, Manivannan Sadhasivam 写道:
> On Fri, Dec 11, 2026 at 04:03:08PM +0800, Shawn Lin wrote:
>>
>> On RK3588 a PCIe3 PHY port takes its reference clock either from the
>> external ref_pad_clk or from the internal ref_alt_clk derived from PPLL.
>> In separate-reference-clock (SRNS) mode, allow a port to select the
>> internal ref_alt_clk instead of the external pad clock.
>>
> 
> Can't you reuse the 'refclk-mode' property [1]? If SRIS/SRNS settings are needed
> on the PHY node also, we can define it in a common binding.
> 

In theory, yes. But there are a couple of practical concerns:

1) This PHY driver already has its own refclk settings [2]. If we now
    add 'refclk-mode' to the PCIe side, we'd end up with two properties
    describing the same thing -- something I already raised in [3].

2) If I read your suggestion correctly, the idea is to let the PHY
    driver honor 'refclk-mode' in addition to the existing
    'rockchip,rx-common-refclk-mode', keeping the DTB backward
    compatible. That could work, but the current 'refclk-mode'
    implementation still doesn't describe where the separate clock
    actually comes from, so it doesn't cover this use case yet.

So I've CCed Niklas on this series, since he introduced both
'rockchip,rx-common-refclk-mode' and 'refclk-mode'. I'd like us to
have a full discussion and take a holistic look at both before we
settle on one binding.


[2] 
https://elixir.bootlin.com/linux/v7.4-rc4/source/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml#L60 


[3] 
https://lore.kernel.org/linux-rockchip/77a2fa49-8404-4408-a0ca-c6f3548d39e9@rock-chips.com/

> - Mani
> 
> [1] https://lore.kernel.org/linux-pci/20261206222606.2922399-9-cassel@kernel.org/
> 

