Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320550;
	b=jSjuUoIvHYcrOTImWihgeXGWw/rzYxaMwk2KITiF6505nsxeTbO1tyeg9yRyEDEtDWF0
	 KsbFNG07hgRG26T4KwGhoTbL28xdZPhzR7ku7mRH/0uN+LxyZWlMQN0ZV18wBaKYhCXrF
	 ahkGO6KGnwA+F6PJNrrXu2xTosggVNRHwblAvq/pz2VDS8C3nZnwd3/pmaxKG4WHp4FYg
	 y8N1+0Gnr1miIqNaFpDlbzmXTVIWSy+OeVR3wyKpPHdzH/53dYuY1yVWZc2MVLtDIQC+S
	 ym24XVb74tr5don8T42x6MAZZ145iPrHCez0LdnJeXTOp5slCG7rt5nBZIdYXEQSeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320550;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=9VBNfk/OR8xNljplGXuk+KCLpdI96lyvwduaBtuKSDk=;
	b=qMENdoXxEqgZv30v/2Ncq/hKCiay7MKWksVPvtIij/SBPPnDXkJTQ208fApcDHpDCcQk
	 DmUzvobFPeXNvqXOck03W33daNq2xiX5dXgWpMTRGtO8sREQstyElSo3ys2XkS8X5DQO1
	 RdnH7ZApF6Pks7A3ZpiwgIxIjz0RJzDfZf9wDonjRCES6/pCDu25IJKnrAl2svO4PoDM6
	 96w8WYHeJhY5q2XETMLk/dHYqJZBlbJfGAwAa1pkWXNXGexidFpBsQCi3AJn3eyTBhwSi
	 RNt06uHymaWcN0G7Apge6F6cyEW6LvBA422aO6YjKHfJ3V1roqaY5dExkkInsIbGe0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="GXO/DPL4";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8172E606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8172E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GXO/DPL4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BBC131A1AC7;
	Tue, 15 Dec 2026 07:42:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C56E60080;
	Tue, 15 Dec 2026 07:42:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E0A1E103C19D3;
	Tue, 15 Dec 2026 08:42:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797320545; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=9VBNfk/OR8xNljplGXuk+KCLpdI96lyvwduaBtuKSDk=;
	b=GXO/DPL44+J6QBa4XRNt3tT65bwYm+AzjfwZs2fzDsGDWZA3mxyriUiDCjSNii7gqiF+fJ
	fcsD5z8R5Q2flJkaZnxSFblwypHSZeqf880EQEG/LhMOSPb/htwvex/J//qsIXWURNxGeF
	LOVDzQKAO8V7r0navCauk+rh7hHKfBwUBWPqCfF7G0I+roKsaarGFIrvv16LtR5P34VVem
	jPK5hXj25pqbWdjlLp9klUxais3tjdpq0DToGavErahKHI2mgzXPRzbbb50cZF4RIlhH8K
	lsaLYRayoayzj+tIOO0YO9VWfcKNO7ErO/5oBSblViNghE/hBc468rJL9FckLw==
Message-ID: <85ebeb5e-c8a4-4a8e-8083-4d3ec44720d3@bootlin.com>
Date: Tue, 15 Dec 2026 08:42:13 +0100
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
Subject: Re: [PATCH net-next 02/12] net: phy: Introduce phy_mux, a MII
 multiplexer representation
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, =?UTF-8?Q?Marek_Beh=C3=BAn?=
 <kabel@kernel.org>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Christophe Leroy <christophe.leroy@csgroup.eu>,
 Herve Codina <herve.codina@bootlin.com>,
 Florian Fainelli <f.fainelli@gmail.com>,
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>,
 Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
 Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <ayAX7Ez3dl1UGSiH@lxl00025.wbi.nxp.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <ayAX7Ez3dl1UGSiH@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Vladimir,

On 12/14/26 17:28, Vladimir Oltean wrote:

> This isn't really a comment about the code, but I'm preemptively worried
> about a naming clash with the Generic PHY subsystem. A problem which,
> AFAIK, exists there, is that a Generic PHY (like SerDes lane) can be
> connected to one of several consumers in the same SoC. When that is
> addressed, I suspect the "phy_mux" name will also come up there :)
> 
> Could your data structure be renamed mii_mux without losing any of its
> intended scope?

Sure, this would make more sense :) I have no problem with that

Thanks,

Maxime
