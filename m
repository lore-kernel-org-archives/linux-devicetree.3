Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545440;
	b=i0i3SSUXVpwHtyXJZZ14NDAoaLnE1L1EQFL1Ds0SaVvIRSKcF7jCMuMJrelCuKP5nRKt
	 4p1K+9PWGqU2DheH/I2Z7oeR4UB0tFf9HCjSmSKspSeCSBbXxZyZ+/l9yT8dOE4BQQOPR
	 SSWkIpG/5WPDMpmwxU0ar2Yluvex2i+ISe4oA0xHSdAHs9U4e8J27GFC4ZZR6hCW8Awro
	 PkwcPUGG5lceOSA+KAD9W67tvTM464lfoXxno0vav5XlZug79nTjMf5yqpXt9KZcdm5S3
	 GYQEN4DJKoRwIxUjJzgRxmycGpzeRZ04OqjKLeRQLfvtHpnI1pmDWLZDi+ylWeNAr7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4b7inFfnAAWgxZuZz+hTavqamBDVfN/hii5StfYm8P0=;
	b=RMSQrbWQS6Couh7rjYgU6F1dT2CTH5LQkg0Kh+WZ2lW23348X9hTiEdrrKc9Wa24wffa
	 VICwUk5W9uCTDzS67zXc/xecZuqY76VZrSMbSHEIhMmSdbQxNTo/2DJpODkFI6+rh/MBO
	 K88G00NWZWE4ZGtCbytFXABzWf7x1JYhGCDuuEN9uX1Dc5DDRhbW1x3O18mKiVfcHDK6d
	 ZoT9bWZACMks5hb0xV33aiWf+x7TZQ2wBTsnX7bP6nXim93/tS2AhRkipqJzPDuwnek5t
	 0HNDjcBd7Kx884b3EMhUt+2gZt5qQbbtFAHEHKV3jSRDUr9tfWJJlBlHzJ1yIjYdx0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kTPZ2R9R;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7998F606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7998F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kTPZ2R9R
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-717080a2d50so1302723eaf.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545439; x=1798150239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4b7inFfnAAWgxZuZz+hTavqamBDVfN/hii5StfYm8P0=;
        b=kTPZ2R9RQBtD5GtH02GVkivdtd/lLJoKu/xii9vyhJH+dL6sH5hMsCiXHyu6RmVZxl
         eHStTSRPTeeabXxAljvlYRIpJoGxbSQYzpwmbYuovn0BOtTEvRtgheRAfu8N1WIcGbES
         2a+Y9rAKYoEP0IfsLXqBCLUTGtKn1Q1bTRXhtR7VXXi5/Vh7Is/wV8ODWG0otaolIxMd
         2jcNwNmv3bH5jNXicjqi2zSBi/PAG76QbHF0i20IcTZ3GdG3iHNWbCQcaHv7bhDpihTO
         IUGg7FjZfEmtMqQh/cMnthIERr4OnZoa27XMg1T7jUCHdWcgRqw8QWYS+QmmQ89381X7
         pIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545439; x=1798150239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4b7inFfnAAWgxZuZz+hTavqamBDVfN/hii5StfYm8P0=;
        b=oKHuk8TdJ8p+DQCTpwFiwjM95rk1zuvaO8leFWCzqiLKVNXil3dOwv/HE6SKeytbQ2
         XxoPntsXVjpHkYLSDuK9fqfV8QIWkbKTOQltjzm20ELAzAETDfwt7afzKkvoEZRrHOJl
         VAZwOSqghze6zSQhF/AGZDOHmhSxjb4GWdR05cMi0gGZSUI/mk2XytZwnDsqlf747mr5
         i7iq+toF8iktNVqawq1zlzfQNl515V0hgw3bGDSL9t7Qi5YXKGPnW6Er8vXoAGjxstZI
         X5HEYGhwvOXhO7Oxu1FIkLtPPrITStaosKeZG86zsNg8xfB2EbsaFQxKHnvbEIsvrncD
         hthA==
X-Gm-Message-State: AB4q+uGamJ/aaUPwKn24dKohgICKxcrqFk0cLRFH0wGi6+cXiXWSnWDY
	fcOIcDHuIK0vVa8DoJz6VPvW9umNNC0o7CnVsFQduETT5i8Rp4A5s4MvaZ6OWhOJn0U=
X-Gm-Gg: AZFdTZeYrqO992JakQIrVKmrdEeJRCBQoO6DDMNUM0qTBFhHGKpge4Y+8WCpiKmdbPN
	G/iekMsElWLKQy0P6rsttGRXcM+xdDaRmpAAoq8wm1wAyCJfS0NC+cMduT6YyWYr0Asy3X6dxzK
	j0zb4/HatXVXovkxvicSm7sWbUqkIdaiariseTbhioNyG7thcgYPk5HSoP6/KC/imjODc4xcXHF
	QF3Qjw3b90bz5YeMwSR3xNHeLKviO/HcbdCRzSfNEODLg8v1eH7hmkGSKEFkwZhfO2WrhcgHKOA
	3xLQeWBUadoVv//Nng/khgjj1YHe/NeyG0sq+r6GHJ6aqvj3v0N7OkC2riVZHx0xFpKVUzBFBKK
	vdSF6vlprpfE/wAVs7vu8rcuFHKAoRlTRUaKqJtWs5kgumpk3pRKjR3th1k8BIzxZpw8PDOoY/X
	zI0PDcWyesZ3SDPTofFgjaSGbNduslhaRCvjVDOg4qFmqTgfFPZ7b626aEuTgEiLBh9GeefJE8w
	i5NPpj/9y9ZpWimsvXZdYjk0NdQwYmoliAlo6c0gttG4rulSQTzHdlMzWGPrM7PqraDyMZA1C6o
	BMoRIlPuD5IkzarlQBeSOtdhfiIgcBffWmMUG9qunoMuVreGs+WDG3w=
X-Received: by 2002:a05:6820:c83:b0:71b:187f:1d05 with SMTP id 006d021491bc7-725da69b9bamr2430190eaf.68.1797545439450;
        Thu, 17 Dec 2026 14:10:39 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm9468947a34.4.2026.12.17.14.10.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:39 -0800 (PST)
Message-ID: <ff8d1f99-17fe-46e3-b725-fa7cc92529ac@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:38 -0600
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
Subject: Re: [PATCH net-next 2/5] net: pcs: pcs-xpcs-regmap: support XPCS
 memory-mapped MDIO bus via regmap
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-3-elder@riscstar.com>
 <sashiko-outbox-178427@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-178427@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 10:01 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [Medium] net: pcs: MDIO bus ID collision in devm_xpcs_regmap_register()
> --
> 
> commit f4103deca1c1d0d48e4d0e095369247a1ba3779b
> Author: Daniel Thompson <daniel@riscstar.com>
> 
> net: pcs: pcs-xpcs-regmap: support XPCS memory-mapped MDIO bus via regmap
> 
> This commit introduces devm_xpcs_regmap_register() and indirect MDIO CSR
> access helpers so drivers can register a DesignWare XPCS instance backed by a
> regmap.
> 
>> diff --git a/drivers/net/pcs/pcs-xpcs-regmap.c b/drivers/net/pcs/pcs-xpcs-regmap.c
>> new file mode 100644
>> index 0000000000000..f3f3aaaf0b75a
>> --- /dev/null
>> +++ b/drivers/net/pcs/pcs-xpcs-regmap.c
>> @@ -0,0 +1,169 @@
> 
> [ ... ]
> 
>> +struct dw_xpcs *devm_xpcs_regmap_register(struct device *dev,
>> +					  struct regmap *regmap)
>> +{
>> +	static atomic_t id = ATOMIC_INIT(-1);
>> +	struct dw_xpcs *xpcs;
>> +	struct mii_bus *bus;
>> +	int ret;
>> +
>> +	bus = devm_mdiobus_alloc_size(dev, 0);
>> +	if (!bus)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	bus->name = "DW XPCS MCI/APB3";
>> +	bus->read = xpcs_regmap_read_c22;
>> +	bus->write = xpcs_regmap_write_c22;
>> +	bus->read_c45 = xpcs_regmap_read_c45;
>> +	bus->write_c45 = xpcs_regmap_write_c45;
>> +	bus->phy_mask = ~0;
>> +	bus->parent = dev;
>> +	bus->priv = regmap;
>> +
>> +	snprintf(bus->id, sizeof(bus->id), "dwxpcs-%x", atomic_inc_return(&id));
> 
> [Severity: Medium]
> Can bus->id collide with an existing platform DW XPCS bus here?
> 
> In drivers/net/pcs/pcs-xpcs-plat.c, xpcs_plat_init_bus() defines its own
> separate static atomic counter and uses the identical "dwxpcs-%x" format
> string:
> 
> drivers/net/pcs/pcs-xpcs-plat.c:xpcs_plat_init_bus() {
> 	static atomic_t id = ATOMIC_INIT(-1);
> 	...
> 	snprintf(pxpcs->bus->id, MII_BUS_ID_SIZE,
> 		 "dwxpcs-%x", atomic_inc_return(&id));
> }
> 
> If a system probes both a platform DW XPCS via xpcs_plat_probe() ->
> xpcs_plat_init_bus() and a regmap DW XPCS via devm_xpcs_regmap_register()
> (for example, an SoC with a platform XPCS and a PCIe Toshiba TC9564 card),
> both counters start at -1 and format their first bus->id as "dwxpcs-0".
> 
> When devm_mdiobus_register() calls __mdiobus_register() -> device_register(),
> device_add_class_symlinks() tries to create the class symlink under
> /sys/class/mdio_bus/dwxpcs-0, which fails with -EEXIST and causes
> __mdiobus_register() to fail with -EINVAL.
> 
> Should devm_xpcs_regmap_register() use a distinct prefix (such as
> "dwxpcs-regmap-%x") or share a common counter or IDA with
> xpcs_plat_init_bus()?

Yes, it probably should.

The easiest fix is to define the regmap bus name with a distinct
prefix, and "dwxpcs-regmap-%x" as suggested seems reasonable.

I will make this change for version 2 of this series.  I will also
add "REGMAP" to the name of the bus:
         bus->name = "DW XPCS REGMAP MCI/APB3";

					-Alex

> 
>> +
>> +	/* MDIO-bus here serves as just a back-end engine abstracting out
>> +	 * the MDIO and MCI/APB3 IO interfaces utilized for the DW XPCS CSRs
>> +	 * access.
>> +	 */
>> +	ret = devm_mdiobus_register(dev, bus);
> 
> [ ... ]
> 
>> +}
>> +EXPORT_SYMBOL_GPL(devm_xpcs_regmap_register);
> 
> [ ... ]
> 

