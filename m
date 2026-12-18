Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562435;
	b=bAneycEnGuJ+j5qEFoviMBQ//G88T/qY1anJKlLfzCRzweicptZ44r5ag3wRV3UyvI9q
	 2m5F6574uc3xgmSN58QCCqJfGtxz6al8YjPycNWf5S1nYF7lcN9HvjPFFsnFebIMuSBzx
	 39GbIdP7/bvSSF9eEuh1smu2dH5UnRbkVcnq/ckknMyLgzcLK7rcfym/jdGV6QVifG1QE
	 yQAkTWEhSkL9k37zeV7YbYRfOwdCgNHtMI8Sq1Ox6JFaFi5Wd99N+TMCqB0/qmW8o7Byc
	 9UauWcUQqIUGoXw1dqfM2gZTlubU82HNuY9v+JElHCuNy0rijq8iDOXWshlxi5h2eLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Tt6cK7pEMzCZFKyMiRcVdrpJYUiYv01cwM+MF8VivDU=;
	b=HehNYhrxpvy/PUPGhAMk6ySMHwI/q6i0IFc2LWpy0AWRBKYzPO2o2zw/+PnPoVbCsoD3
	 l8Bic28wrXHgT3xY26XW+A2g/QVnBjfb7oMiL0DHXVQdkGFdFFqzOELFpthf6WQ3nVWGj
	 dtM3zWJwJhCPldsdGbYU3srkVKFc/VIO5AoVV1HT5Rv2JeE9wurgBKL8Ko0TZLZykE5kh
	 Z1odHv8fecwFlv8ErP21Jlf04JayTbnymYJ/KS3No88sBMN71Hlco8CFHw0NG3ce9byN8
	 mW8Z4F255xFaKyYP/0y/BJVsXYnapFAn1NNIZw6DRHR6jOrwhfO8GMylPklNZyufr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iRAQ2KcV;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAA0606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAA0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iRAQ2KcV
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-864b9111becso968032a34.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797562434; x=1798167234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tt6cK7pEMzCZFKyMiRcVdrpJYUiYv01cwM+MF8VivDU=;
        b=iRAQ2KcVUwuIlflQDa7EOYFos6XpmFSG0he9Kswzo7XLvKNuiPqGW3Oi5omtV2jFgh
         S0pNLk3PJclJrPv9Wltku+TknasSGd97MQpwEXS+W61Ft3ZZlpQwajIUc98vZ/jc73DT
         NTFZv3kvRD2NSc9FxapB630gD8ADooyGIx7VPq68NvRtOar3lO/b9gYs8nvV44Vo+u2J
         KUmfl/fwcuhxHClKKxlRpSwO+inXayfCocjevpUvsUXZXjHPZeyvIymActVp2tCGm3H8
         hiBGkLwhy4RgLk9017wstNFCwYIoxb+R+esNr+8YKDC3sfPm3GCW2L+Vx/80+8CC60LB
         0Q2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562434; x=1798167234;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt6cK7pEMzCZFKyMiRcVdrpJYUiYv01cwM+MF8VivDU=;
        b=s2KK1ANLPcCkZW6UZa4lFMEgPRos2OpobamDl2DuwIbI6Ef38BI4lJ5SXbhw1knCjP
         tSkHdfAg6pDCi+W58TN3VoxhaC7RKEGes/NwJM4HNe23CEwtYG4uN1VX/bVQAXDaI4+O
         L78XB0HnLkydBT2B5cOygURwL2iEFKzjs8A2g0hA4TSHI//VGGDJy/Tq0Wg2R6o7c6Z1
         FwbX0n5Q3aGNVzbnHptvJ2awka5ozgcgD78mG1vAsFOaSsmEPQWTq91+gCjtHDV+E2DH
         rgktCmPjiu1LtiFa9dTcA6moCXst7prea21jjm6MFRqPJVNbA1piIfA4O8cuPnDoq33y
         ozUA==
X-Gm-Message-State: AB4q+uGDl0YqppMUMFLcg9WIULR1NkfxVm+uf8KW/F1t8FOX+daNjtsy
	yrelKoJVWVUSzJJQgezgWYLlMEApdyqJv8bLOmTVMqpAierzmOqJPnLEKmytUNgsHts=
X-Gm-Gg: AZFdTZfevhu/XxquNm9rbB+dDCNqTOIYDB817TSfAU966C3lbhVqqTmrVCUaGWaOu+L
	F3N4LzRtULFr3W/3eNhZ0QlkA4nDiyd1/rMSewZkkCVpCa0ZM60VbDyCp+E4LqYvARp2Gz5pmEf
	GuiwVKMOIqiG2sJ+IrRXQKWl5lC2ajqKnZdfDJ+Tco2wMHT3MIpgVZZ6vrs8Ly0byx24uFU7kuf
	EkHI3Lr1KGvHTWK/ir3moG7HRO2KJhU0dZkET32yqx+xfZ7fqBFCGtP4ISW24yvJ/CiIyR3Wi7V
	1s76JVXVd0TvbYPpfjPctWOjLQzjrRBI+M0qdl28cHhTMNeK1ZJ5/X/yOST3gqlrHbZq23O8Qki
	zwmMhxhucgxXQKH7UWa5gNIU4cFM8hbD2fLQXsrpJw1hUUwrDIpl4TRlSXvVN1iOG8F2KR9Ot2N
	ptuK45svqyRuc5Y99T9VECinSW/6xNQw0Y4nKT8fZEgsJvpbHrE87kLAuTvraRgICsUKUmhB6j5
	rm0LbPy+5zr0Gqn8UEtYBkb4VtzDh9P13r0SAF166u8M6q/IKuWZtC0Y9trz08nTE5PoAlM2wwP
	SviVGFKfLngDpTEmDI1PCEp7S7GNDDVgxfjGjvOyzZ/+MDGdfGia6VQ=
X-Received: by 2002:a05:6830:719b:b0:862:a901:21fe with SMTP id 46e09a7af769-86630507e3emr3072521a34.29.1797562434161;
        Thu, 17 Dec 2026 18:53:54 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm10772354a34.22.2026.12.17.18.53.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:53:53 -0800 (PST)
Message-ID: <f64d23ae-22b9-4e5b-adab-ccdaef7946e9@riscstar.com>
Date: Thu, 17 Dec 2026 20:53:52 -0600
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
Subject: Re: [PATCH net-next 5/5] net: stmmac: support the TC9564 SoC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <sashiko-outbox-178430@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-178430@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 10:01 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential issue(s) to consider:
> - [High] net: stmmac: tc9564_reset_names mismatch with DT binding reset-names
> - [High] net: stmmac: stmmac_get_platform_resources() zeroes DT MAC address
> - [Medium] net: stmmac: tc9564: unconditional reset and clock disable in suspend breaks WoL
> --
> 
> commit d94523eb7296bd3578512ea2f1d63c42d3751631
> Author: Daniel Thompson <daniel@riscstar.com>
> 
> net: stmmac: support the TC9564 SoC
> 
> This commit adds stmmac glue layer support for the Ethernet XGMAC
> functionality on the Toshiba TC9564 SoC via a platform driver bound to a PCI
> endpoint bus node.
> 
>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c
>> new file mode 100644
>> index 0000000000000..21098f91e3bbf
>> --- /dev/null
>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c
>> @@ -0,0 +1,590 @@
> 
> [ ... ]
> 
>> +enum {
>> +	RESET_ID_MAC,
>> +	RESET_ID_XPCS,
>> +	RESET_ID_PMA,
>> +};
>> +
>> +static const char * const tc9564_reset_names[] = {
>> +	[RESET_ID_MAC] = "mac",
>> +	[RESET_ID_XPCS] = "xpcs",
>> +	[RESET_ID_PMA] = "pma",
>> +};
> 
> [Severity: High]
> Should the entries in tc9564_reset_names include the "-reset" suffix?

Actually, no, I think it might be better to update the devicetree
binding to *drop* the "-reset" (and "-clock") suffix.

But regardless, the binding and the code (and DTS) need to be
consistent.


My recollection is that there was a preference to *not* include
such redundant information in symbol names (i.e., don't call a
reset "reset-foo", just call it "foo").

Rob, Conor, am I wrong about this?

> In Documentation/devicetree/bindings/net/toshiba,tc9564-xgmac.yaml, the
> required reset-names property items are defined as:
> 
>    reset-names:
>      items:
>        - const: mac-reset
>        - const: pma-reset
>        - const: xpcs-reset
> 
> When tc9564_dwmac_probe() calls tc9564_reset_init() ->
> devm_reset_control_bulk_get_exclusive(), the reset lookup matches each
> td->resets[i].id against the device tree node's reset-names property. With
> "mac", "xpcs", and "pma", won't reset lookup fail during probe on a
> binding-compliant device tree?
> 
> [ ... ]
> 
>> +static void tc9564_mac_disable(struct tc9564_data *td)
>> +{
>> +	WARN_ON(reset_control_bulk_assert(ARRAY_SIZE(td->resets), td->resets));
>> +
>> +	clk_bulk_disable_unprepare(td->clock_count, td->clocks);
>> +}
> 
> [ ... ]
> 
>> +static int tc9564_dwmac_suspend(struct device *dev, void *bsp_priv)
>> +{
>> +	struct tc9564_data *td = bsp_priv;
>> +
>> +	tc9564_mac_disable(td);
>> +
>> +	return 0;
>> +}
>> +
>> +static int tc9564_dwmac_resume(struct device *dev, void *bsp_priv)
>> +{
>> +	struct tc9564_data *td = bsp_priv;
>> +
>> +	tc9564_mac_enable(td);
>> +
>> +	return 0;
>> +}
>> +
>> +static int tc9564_probe_config_dt(struct tc9564_data *td)
>> +{
>> +	struct platform_device *pdev = to_platform_device(td->dev);
>> +	struct device_node *np = td->dev->of_node;
>> +	struct plat_stmmacenet_data *plat;
>> +	phy_interface_t phy_interface;
>> +	struct device *dev = td->dev;
>> +	int ret;
>> +
>> +	ret = device_get_phy_mode(dev);
>> +	if (ret < 0)
>> +		return -ENODEV;
>> +	phy_interface = ret;
>> +
>> +	/* The platform structure is allocated with devm_kzalloc() */
>> +	plat = devm_stmmac_probe_config_dt(pdev, td->res.mac);
>> +	if (IS_ERR(plat))
>> +		return PTR_ERR(plat);
>> +
>> +	/*
>> +	 * Core driver cannot deduce or validate fifo size because the bits
>> +	 * that provide FIFO size only worth in powers of two.
>> +	 */
>> +	if (plat->rx_fifo_size == 0 || plat->tx_fifo_size == 0)
>> +		return dev_err_probe(dev, -EINVAL, "fifo size is not set\n");
>> +	if (plat->rx_fifo_size > TC9564_RX_FIFO_SIZE ||
>> +	    plat->tx_fifo_size > TC9564_TX_FIFO_SIZE)
>> +		return dev_err_probe(dev, -EINVAL, "fifo size too big (%u/%u)\n",
>> +				     plat->rx_fifo_size, plat->tx_fifo_size);
>> +
>> +	/*
>> +	 * toshiba,tc9564-xgmac is *not* compatible with snps,dwxgmac because
>> +	 * generic drivers cannot possibly work on TC9564 (without clocks
>> +	 * reading registers wedges the bus). However, without snps,dwxgmac,
>> +	 * devm_stmmac_probe_config_dt(), can't figure of the core type and
>> +	 * won't parse a couple of extra properties. Let's handle that here!
>> +	 */
>> +	plat->core_type = DWMAC_CORE_XGMAC;
>> +	plat->pmt = true;
> 
> [Severity: Medium]
> Does calling tc9564_mac_disable() unconditionally in tc9564_dwmac_suspend()
> break Wake-on-LAN?

This is a good point.  I haven't personally tested WoL, so I don't
know the answer, but I also don't know what specifically must be
kept enabled for it to work.

> In tc9564_probe_config_dt(), plat->pmt is set to true. When Wake-on-LAN is
> enabled via ethtool and the system suspends, stmmac_suspend() programs the
> XGMAC receiver and PMT wakeup registers via stmmac_pmt() and keeps the link
> active via phylink_suspend(priv->phylink, true), before calling
> priv->plat->suspend().
> 
> Because tc9564_dwmac_suspend() unconditionally calls tc9564_mac_disable(),
> all three resets (RESET_ID_MAC, RESET_ID_XPCS, RESET_ID_PMA) are asserted
> and all clocks are disabled without checking device_may_wakeup(dev), which
> clears the programmed PMT state and shuts down the receive path.

I will investigate this further, and will find out what is required
for Wake on LAN to work.  For version 2 of this series, I will either
*not* set the "pmt" flag (for now), or will ensure that Wake-on-LAN
is working correctly (which might imply adjusting what happens to
clocks and resets on suspend).

> 
> [ ... ]
> 
>> +static int tc9564_dwmac_probe(struct platform_device *pdev)
>> +{
> 
> [ ... ]
> 
>> +	ret = tc9564_probe_config_dt(td);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = stmmac_get_platform_resources(pdev, &td->res);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to initialize stmmac resources\n");
> 
> [Severity: High]
> Does calling stmmac_get_platform_resources() after tc9564_probe_config_dt()
> wipe out the MAC address read from the device tree?
> 
> In tc9564_probe_config_dt(), devm_stmmac_probe_config_dt(pdev, td->res.mac)
> populates td->res.mac from the device tree. However,
> stmmac_get_platform_resources(pdev, &td->res) is called immediately
> afterward, and it begins with:
> 
> drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c:stmmac_get_platform_resources() {
> 	int ret;
> 
> 	memset(stmmac_res, 0, sizeof(*stmmac_res));
> 
> This zeroes the entire td->res structure, including td->res.mac, before it
> is passed to stmmac_dvr_probe(). Should stmmac_get_platform_resources() be
> called before tc9564_probe_config_dt()?

This is a good observation.  Yes, it would be best to have that
structure be zeroed *before* we fill in any of its sub-fields
(like the MAC address).

I'm going to have to review this more closely to make sure the
order of things gets done correctly.  It might be as simple
as reordering those calls, but I want to look in detail at
what these calls do to resolve this.

One way or another, I'll address this issue (and any similar
ones due to this ordering of things) for version 2 of the series.

					-Alex


> 
> [ ... ]
> 

