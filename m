Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354803;
	b=JFw5ezBtksBYqDDhSPnYmBJ/35C+xursOddq6ZsCmdzzvYMqwN9IKkF2EgNalCMpdRCj
	 ilXLSP3Jc5wqLfKrdVMNLyvSZH7Oozu8qffyeoOjvilQNz3T+WmUk61PboZjhWBj1f6BQ
	 vys6XJisNhBA8zBiSnzbCchdWpdHJEuU8janZXEKZpQudK1l1Ep0UxoV4nWvIfDGviK/i
	 4xHXM24y6mh/d4ZnEQo0p4GRg915Q8plJg8+LHxtqAHBqUl24Mwj+E4kC+MnEgu0zVfRX
	 hP20bdIMGo/bx/oyDkiWUwtobPPb/kNW24xKTbXSpW5iz/DjQLcLERxJJZSBGTdMAkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354803;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=s3nD5ycDXYvg2sN1qJvWNu4WQ3r5sjQUL7Zl2ZJJVUQ=;
	b=D04QlWY0X+kemwlFFgeU/AXJK7KKhDHkriS/6uxRCdWV3H1WH5hBWsZc0kzUGIBYEJUh
	 mQ2zx2m2o18k0Bh/76rvbK5iJ7+ujFMcS7quBhUl/deRBal+QhUi73sQU44/bti521LhC
	 AXGxfbeuk4T59h0YJVrI2O12vf4nXu4z17qme8gEQKoPS46EfasIUar/WZv9jv+yRs3RA
	 c1LmtNOPQjarIj+JxXvJeqRq7ESAPhHX8JkmCcET1c4VXRCzWCJsfF08MdqNfjdzA/oHJ
	 sgmMSdm+BOToKepxJJenj2oInf/aVYw3bRabkXfspCH3JQA9UmlMdf4IFyRhLSiTPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=meih9IPZ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F740606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F740606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=meih9IPZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7BB654E419CF;
	Tue, 15 Dec 2026 17:13:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4BF0C60498;
	Tue, 15 Dec 2026 17:13:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 62866103C1C06;
	Tue, 15 Dec 2026 18:13:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797354796; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=s3nD5ycDXYvg2sN1qJvWNu4WQ3r5sjQUL7Zl2ZJJVUQ=;
	b=meih9IPZzagPqyHtM+AdgSCCm5sB3EXrQzwMqlyzPqnti6JYQ56ZYtzIKN9N7TXzIcp3pP
	/nyTEdnPsyUDT8PAtxjIdowgst9htD0cBfciaUwI0CwxJRE0RE3OZUIPcpGozB1zFLdjbo
	iVHxEaJAohByupn43i+R9lpHBLSIqHn8jjYb4SEh0s76TBnPzHth7LwaCqLVr6vyr9oImY
	3mvsKFIyMr5DimrZjlYhJFSTtG2RUO3BDd0mCe/aV7wTLrjRYlG+aRFmPUXoyLXoP1Eptc
	U7Ehyq2vsNa/b3B8tuTfte4OGTRkAaekvjv9lkWzxRNC+bDt58MeyCghZ/+/9g==
Message-ID: <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>
Date: Tue, 15 Dec 2026 18:13:02 +0100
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
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
To: Michal Gorlas <michal.gorlas@9elements.com>,
 Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 Georg Hackel <georg.hackel@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215-umac-v3-4-8197af91cffb@9elements.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 14:56, Michal Gorlas wrote:
> Add the Ethernet MAC driver for the HPE GXP BMC SoC used in ProLiant
> Gen10/Gen11 servers. The GXP includes two UMAC instances: one for
> dedicated BMC management connected to an external PHY, and one for
> NC-SI communication. The UMAC driver supports:
> 
> - SGMII via internal SGMII PHY modelled as phylink PCS
> - NC-SI support for sideband management through host NIC
> - NAPI with page_pool based RX ring
> - Multicast hash filtering and promiscuous mode
> - Standard ethtool operations
> 
> Co-developed-by: Jean-Marie Verdun <verdun@hpe.com>
> Signed-off-by: Jean-Marie Verdun <verdun@hpe.com>
> Co-developed-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
> Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
> Signed-off-by: Georg Hackel <georg.hackel@9elements.com>
> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>

I mostly focused on the phylink part that looks good besides a
small nit:

> ---
>  drivers/net/ethernet/Kconfig        |    1 +
>  drivers/net/ethernet/Makefile       |    1 +
>  drivers/net/ethernet/hpe/Kconfig    |   37 +
>  drivers/net/ethernet/hpe/Makefile   |    6 +
>  drivers/net/ethernet/hpe/gxp_umac.c | 1407 +++++++++++++++++++++++++++++++++++
>  drivers/net/ethernet/hpe/gxp_umac.h |  117 +++
>  6 files changed, 1569 insertions(+)

[...]

> +static int umac_open(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	int err;
> +
> +	err = request_irq(ndev->irq, umac_interrupt, 0, ndev->name, ndev);
> +	if (err) {
> +		netdev_err(ndev, "failed to register irq\n");
> +		return err;
> +	}
> +
> +	err = umac_create_page_pool(umac);
> +	if (err) {
> +		free_irq(ndev->irq, ndev);
> +		return err;
> +	}
> +
> +	err = umac_alloc_rx_pages(umac);
> +	if (err) {
> +		umac_destroy_page_pool(umac);
> +		free_irq(ndev->irq, ndev);
> +		return err;
> +	}
> +
> +	umac_init_ring_descriptors(ndev);
> +	err = umac_init_hw(ndev);
> +	if (!err && umac->link)
> +		err = umac_set_link(umac);
> +	if (err) {
> +		free_irq(ndev->irq, ndev);
> +		umac_drop_tx(umac);
> +		umac_destroy_page_pool(umac);
> +		return err;
> +	}
> +
> +	napi_enable(&umac->napi);
> +	umac_irq_enable(umac);
> +	napi_schedule(&umac->napi);
> +
> +	netif_start_queue(ndev);
> +
> +	if (!umac->use_ncsi) {
> +		err = phylink_of_phy_connect(umac->phylink,
> +					     umac->pdev->dev.of_node, 0);
> +		if (err)
> +			goto cleanup;
> +		phylink_start(umac->phylink);
> +		return 0;
> +	}
> +
> +	netif_carrier_on(ndev);

If you use phylink, let phylink handle the carrier state, you
should only call that in the non-phylink state.

> +
> +	err = ncsi_start_dev(umac->ncsidev);
> +	if (err) {
> +		netdev_err(ndev, "failed to start ncsi\n");
> +		goto cleanup;
> +	}
> +
> +	return 0;
> +
> +cleanup:
> +	netif_tx_disable(ndev);
> +	netif_carrier_off(ndev);
> +	umac_channel_disable(umac);
> +	napi_disable(&umac->napi);
> +	umac_irq_disable(umac);
> +	free_irq(ndev->irq, ndev);
> +
> +	umac_drop_tx(umac);
> +	umac_destroy_page_pool(umac);
> +
> +	return err;
> +}
Maxime
