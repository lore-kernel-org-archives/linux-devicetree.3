Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998953;
	b=28VdV5y4pWDN5oSFuygSAN3KNpnSfeUrXis/K/yL9O1UFjR9C4/29XOG4KYV1SXm38pL
	 4HTYovrV+i73gKKzApeeBl/OcZ0SgpT8G4d66L8/ZCNQUGVpn5X2n0eJGkUpyC/Ecn/ZD
	 bur5BEvduu0TLwtKqUovc3kHVP2qrI2OPQHomekGdl0wCpq+RstQSeEQuJ23otsO15NYa
	 9NMe+BzP4ZopPZhxyESMWqDd77VCeXdaSDFwSc8BoSWDF71A4k8YhR/1TRm5yW5JQImkG
	 ySLOFUodL2srq5Fe8huVzniyp3gpmV7FRny81zTJtp4NkH2yWocX8PJbL+b9kV++FIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/9AVGpnFrdLgyy4SCgmnYsBz0dYHnTbToO2KCbSkMM0=;
	b=mcKbJkebdcyPvluWqR53c6tI8sNfFRusjOc5azCm7Qp28UTqz984j0LgRQE2rlsdNaSk
	 du0zEoagseXJjoV+U9Qz+D3bW/pKfT6YOuGIaVK/+ilyL9Jxakg+nhDTZDBS0M+Qx/CjS
	 JIXZR1OGkmTadYdssEVADMja+MrbW79vusPRzKmr/6w2L2KqT5nkJFWmawsSQjjtorwPd
	 Le7CRk0xbyj9fuPBytLyuRwzSze7TE1oi85uUouAkbXM1uKOTOAznkoLWD4EvjkVT7dUC
	 QyYS+VVivAAXMkATWnvezISSGf9j2uEBIo4HNCzseHumcT3zRNumPAVY0UMdJJ1NtpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Ze6G7OhH;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0622E606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 04:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0622E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Ze6G7OhH
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866530caba5so955857a34.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 20:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797998951; x=1798603751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9AVGpnFrdLgyy4SCgmnYsBz0dYHnTbToO2KCbSkMM0=;
        b=Ze6G7OhH7+UjorfNIwtyBisk1i3E6TTse3sDswzofkED+ZOihBUv2SN2WTkegO4vht
         uWZHgtIuxqiZEdF1QkUT5YiUAd6M6z0io6b15YpUzTcmzqsFfmVfM7gYksSO24R/6M/x
         FbZLxKRoL4ept4KQOH49n6q7AXnf3t7BCoW6lrKg72SaCuDn2tHvqg0f4Ic9STRuiaQP
         GXkLZ6LukzbuPKgxZ7ZAhSR/X6tCaJSwj2ZUR1LUnkMx4mXUwett+o0fc635hj5/SoF6
         CXfZ+U6Ah0ilfP+m18co3xyea4BK/AUDN0DRHqeN0BMS+Kx8yiIxGCU0PtpObipfTmT+
         JSLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998951; x=1798603751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9AVGpnFrdLgyy4SCgmnYsBz0dYHnTbToO2KCbSkMM0=;
        b=pKL4fehcI6h89V9wBmq5/MCYhMDgDbFl/28j3UAwfPkheuvs2g1wehqhK6c4Mwa7PF
         v8sXca6ycC5KpD8l0AjveVY6SS0JjFFKBCNjiwbtI4Srncv9WIC6K2kWWLFQrdIzf8vF
         wCxeF9SZUl1SjXq8BpFRnMQ51MXAYZvW+EnoTt9+evDisu6QZVP7A/8uQS2H3f/Wmggk
         1RzVxGwvuC2BzxEge2pBw9R3RQMENeJ6gC5dlcCP7VrY92jxTiQvlefDxntoMekYV0v/
         RZFYmC4O/zf1COQBui1JFVCbZjVgR9sk3FdQ6/gzHv5XfF2LokVnfrdN+SPDAVDJRAID
         Zv9A==
X-Gm-Message-State: AB4q+uHIZ4TBd2iRIDyeuE8ZV+XsXNo8y3yxAcG9uO9QGyjecHK9RjD2
	5+QcaoJa3TgaIGkoKe1Y33UK8OZirNrJihvykxj30mZjTRKLZ9QEQ4DZH44uEBwkbkE=
X-Gm-Gg: AZFdTZcNcAuNmXCY6CGzazhanQiKh+5oDas5EGP8HzYzsz0Kf/WkeVClqBMok4IS0ko
	nG22IGbeNvHvnXD8HtwECBLgfob9JN9JjRrAdpfgfALrsQvI9O73hco04ZDcM/8Dyh+zkC1KxF4
	UHhIJEI920fglRPBdkjfEObksRe5XxAZJaAMkFzVmnl08eDvL6YEmgl/YBpkiHR3sOgGKSQSZqw
	NApT3jzUzfIE5anJFv+/ZnAEC4Gwtg5jbgbkI4xZZcJNbOlUa1FADpWb1KJufWs6S/pClLI9PGa
	IcT0fQHKOcrg+yOzCYysPGV2b4bLmqJWncf9ZOeqef9y3vZIpaGdkW0x9gBJBIaOZAW0Hd3+9mg
	9BEWyrIhoKIQPFgX0NvFfkLmDuhclrSuPBOVkRqWkcRYSXFXMHdufnj281p/vHtut0DVJtJ59zm
	hCl5DzVYI+xOjM5okQnRSVCIRa2FBgfiiTXpGWRxT+4Sx97j7V1NR0GxkXHL8WhNr6UIliana0G
	kICYQOaDY9w1pKzKJA7IiACR09CaZHKGMw2pWZibLPmzYNSrGRhkZ6+Kstq9fAvfHoB6k0bqsnn
	2RZBXd5oRoTWmItP0lIVf6rlFTKebSh3MewNcGQxqx4M6Lhd3OCKbQ==
X-Received: by 2002:a05:6820:5585:b0:71a:fa12:497d with SMTP id 006d021491bc7-73ac8df12b9mr2612930eaf.80.1797998951520;
        Tue, 22 Dec 2026 20:09:11 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512097ae65asm11372148fac.6.2026.12.22.20.09.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:09:11 -0800 (PST)
Message-ID: <b10cd4f5-f9a3-4c71-b59d-4285d0003252@riscstar.com>
Date: Tue, 22 Dec 2026 22:09:10 -0600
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
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
 <sashiko-outbox-276467@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-276467@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 6:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] net: phy: qca808x: power rails enabled after reset deassert
>    without reset pulse
> - [High] net: phy: qca808x: misuse of mdio.reset_assert_delay for
>    power-on settling
> - [Low] net: phy: qca808x: unconditional fsleep() in qca808x_power_on()
>    if !REGULATOR
> --
> 
> commit 945537feeab7add9d38ac402f715f09e816c410e
> Author: Daniel Thompson <daniel@riscstar.com>
> 
> net: phy: qcom: qca808x: Add regulator management
> 
> This commit adds optional regulator enablement to qca808x_probe() so
> board-controlled power rails for QCA808x PHYs are turned on during probe.
> 
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index 59084c03e7a95..ec05b77b99542 100644
>> --- a/drivers/net/phy/qcom/qca808x.c
>> +++ b/drivers/net/phy/qcom/qca808x.c
> 
> [ ... ]
> 
>> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>>   		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>>   }
>>   
>> +static int qca808x_power_on(struct phy_device *phydev)
>> +{
>> +	static const char * const regulator_names[] = {
>> +		"avdd18", "vdd", "vdd18", "vdd125"
>> +	};
>> +	struct device *dev = &phydev->mdio.dev;
>> +	u32 count = 0;
>> +	int ret;
>> +
>> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
>> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
>> +		if (!ret)
>> +			count++;
>> +		else if (ret != -ENODEV)
>> +			return ret;
>> +	}
> 
> [Severity: Low]
> Will count always reach 4 when CONFIG_REGULATOR is disabled?
> 
> QCA808X_PHY does not depend on CONFIG_REGULATOR, and the stub for
> devm_regulator_get_enable_optional() returns 0 instead of -ENODEV.  That
> defeats the if (count) guard and runs the delay on every probe even when no
> regulators are present.

Because there is a stub, there is not strictly a need to
make QCA808X_PHY depend on REGULATOR.

I would argue that a 23 millisecond delay isn't a big
deal, but in that case there's no point in making it
be conditional at all.

So instead, I'll insert this at the top of the function:

         if (!IS_ENABLED(CONFIG_REGULATOR))
                 return 0;

> 
>> +
>> +	if (count)
>> +		fsleep(phydev->mdio.reset_assert_delay);
> 
> [Severity: High]
> As reported by Lorenzo Bianconi on v2 [1], is phydev->mdio.reset_assert_delay
> the right delay to use for post-power-on settling?
> 
> reset_assert_delay is an internal mdio_device field holding the optional
> reset-assert-us pulse duration (0 when omitted, as in the qca,qca808x.yaml
> binding example, or 11 ms on in-tree QCA8081 DTs compared to 70 ms for
> reset-deassert-us).

I previously responded to Ayaan, who also mentioned this:
  
https://lore.kernel.org/all/56330ef2-be6c-4aa9-aa54-81378dde10db@riscstar.com/

I'll be implementing it this way:

#define QCA808X_PHY_POWER_ON_DELAY	23000	/* usec */

	if (count)
		fsleep(QCA808X_PHY_POWER_ON_DELAY);

> Right after qca808x_probe() returns, phy_probe() issues MDIO reads in
> phy_disable_interrupts() and qca808x_get_features() -> qca808x_is_1g_only().
> If the PHY is not yet ready, an MDIO error or 0xffff read makes
> qca808x_is_1g_only() return true and silently downgrades a 2.5G PHY to 1G.

Yes, forcing a fixed delay derived from the PHY datasheet should
avoid this.

>> +
>> +	return 0;
>> +}
> 
> [Severity: High]
> Should qca808x_power_on() pulse the hardware reset after enabling the
> regulators?

Yes, I think it should.  qca808x_power_on() is called near the
top of qca808x_probe(), and phy_probe() will have *just*
deasserted resets prior to the call.  We can reassert it
with phy_device_reset(), then enable regulators, then
deassert it again with phy_device_reset() before returning
(but after the delay).

A further improvement would get the regulators first, and
only reassert reset if any regulators were found.  If so,
reset would be asserted, regulators enabled, and reset
deasserted again.  This would complicate the code though,
so I think I'll hold off on that unless a human specifically
requests it.

					-Alex


> 
> phy_device_register() and phy_probe() call phy_device_reset(phydev, 0) before
> qca808x_probe() runs, so the regulators are enabled while reset is already
> deasserted.  Because mdio_device_reset() returns early when reset_state
> already matches, later calls such as phy_init_hw() never toggle reset either.
> 
> On boards with both regulator supplies and a hardware reset line, the PHY
> powers up with reset deasserted (risking back-powering through the reset pin
> and invalid strapping) and never receives a reset pulse after the rails
> stabilize, which can cause initialization failure or a dead link.
> 
> [1] https://lore.kernel.org/r/atDz2hJ6xpA3p5y7@lore-desk
> 

