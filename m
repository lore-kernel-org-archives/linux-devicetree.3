Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740827;
	b=pKV6qaLR8+/CyTmDwxiEHKZ3TCldgylBG6g/ESB7LcyGbfQPJomySj+/JWOoigSDoCnX
	 8VoGb1IKUXFa8TSduYpEP9jLRYlIoTwhl1dw2CKhzoraDTSKhGGA9kMcXdSfzShI3j/rP
	 XaX97sdWbdgA2SCaf9H3IHv/zgt+BLou3gUnfI+vG439o7XCgcmFG6HmuFh3tCFx+Yx7V
	 ItUiTQg7FfAD0M2kVzqqRiXOUy5bSlnIdg+/FWJ5HcUdWQQgtPe7f+ifjQO0eFdlDHJJ4
	 1NCCHnYZyIjWeMVaym1YrXlNLpYpTrvuo1LV1R4V6Ag6kToOEd0Wxon3z+EkNaRQk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740827;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=tEx1L2g5A3EO2QOVNay05lG1+ysLia3z5ml12i25Nwc=;
	b=WQsxSw2uGloX+mmOKmi3AymqcCPQk22NfhU0a6zthidwAIMPLoGY7jgfHKT0NJGObnf2
	 YAm1o9Raw5G0P7djKcNmiJkzPsifooLVPYSeCfO1P8XSA1B5Asu8MuAI9YiKAyBfuhvFf
	 3OlIFc/TOE8aD6tP5hKC1pds3QoJpozdTjR+OqIEBC1mt0Q1+/u3/YoGEVk3Qq6X5tpqW
	 7KiPC0khRgbIBmYLYrXk+OleAsqGVquNgZYjgWSTDSNCi5FHK1DumI7PYx7uTJPxLQfIe
	 0IaL9VOJzuODat6RbdeLo/RBztH230IyGLJTEPDx3UJJiCos5wp/QD7enheGk62WdwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xx5nyOkQ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B695606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B695606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xx5nyOkQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9ED1E1A1918;
	Tue,  8 Dec 2026 14:40:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 655A960259;
	Tue,  8 Dec 2026 14:40:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2B1511EA1618;
	Tue, 08 Dec 2026 15:40:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796740823; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tEx1L2g5A3EO2QOVNay05lG1+ysLia3z5ml12i25Nwc=;
	b=Xx5nyOkQ45VQeuVEgKjwtbbpq5yrGEY7Su75oEYknp/FRjz7HGVDji8pyDsh40cH/ADVDN
	eF+C7NINZS+g9He7wAM/vr1OOqItaF+E6ZO1c4IffpAGthMWWqkPzYMHU89yjxs/+zVQ32
	3/2YYiS2LY4OV3Fk2Bh0v4zuiyT55T/P1ImX5cqaJfE03qMgkYTXEprBBdgce9pZdokaDt
	iL/1JnMnzzMKaxK1EPYVOEAJs8mVLyTKkfwY8n3yUjWdwtr+HJF96POekkg3MNYgwzomP5
	jRrhhl2fTFeFg9YIfpn/4NOiYSAdw1DQnpD2IuA2kzMNz1YrQFlTOggXDCidQQ==
Message-ID: <3f4048a6-6a54-4f97-be54-2b7e225cc9ec@bootlin.com>
Date: Tue, 8 Dec 2026 15:40:08 +0100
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
Subject: Re: [PATCH net-next 06/12] net: phy: phy_mux: Support SFP cage ports
To: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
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
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Simon Horman <horms@kernel.org>,
 marcin.s.wojtas@gmail.com, Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
 <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/8/26 15:06, Nicolò Veronese wrote:
> Hi Maxime,
> 
> Thanks for the series. I have a design question on this patch.
> 
>> +static struct phy_mux_port *phy_mux_choose_port(struct phy_mux *mux)
>> +{
>> + struct phy_mux_port *port;
>> + unsigned long id;
>> +
>> + xa_for_each(&mux->ports, id, port)
>> + if (port->has_precedence && port->available)
>> + return port;
>> +
>> + xa_for_each(&mux->ports, id, port)
>> + if (port->available)
>> + return port;
>> +
>> + return NULL;
>> +}
> 
> I understand that the userspace API and active port selection will come
> in a later series, and I'm not asking for them here. My concern is that
> phy_mux_choose_port() and the workqueue state machine put the selection
> policy in the core now, and that policy is specific to the hardware-
> switched case. Software-controlled muxes will need different policies, so
> hardcoding this logic and planning to correct it later seems like the
> wrong direction. Changing the core's structure later would be harder than
> settling the structure now.
> 
> The example below is only meant to show the structure: the core keeps the
> port list, availability and activation, and each mux driver provides its
> policy and private state through a void *drvdata pointer. The
> hardware-switched mii-mux-auto driver would be the first user, and the
> later active-mux series would fill in the optional callbacks.
> 
> Here's a rough sketch of the interface, signatures only:
> 
> struct phy_mux_driver_ops {
> /* Called under RTNL when availability or mux state changes. */
> void (*update)(void *drvdata);
> 
> /* Optional: called before the netdev is attached. */
> int (*prepare_attach)(void *drvdata);
> 
> /* Optional, for active muxes: userspace asks for a port.
> * Return 0 to accept, or a negative error (e.g. -EOPNOTSUPP). */
> int (*request_port)(void *drvdata, struct phy_mux_port *port);
> 
> /* Optional, for active muxes: report whether the driver can
> * switch to this port. */
> bool (*can_select)(void *drvdata, struct phy_mux_port *port);
> };
> 
> struct phy_mux *phy_mux_register(struct device *dev, int max_n_ports,
> const struct phy_mux_driver_ops *ops,
> void *drvdata);
> int phy_mux_activate(struct phy_mux *mux, struct phy_mux_port *port);
> struct net_device *phy_mux_netdev(struct phy_mux *mux);
> 
> Would this structure fit your plans for the complex port MUX work? If you'd
> prefer to keep the current structure, I'd be happy to understand why.

This is more or less what I have in mind for the rest. The choose port
is really for hard muxes, and will be replaced with a real iteration
and more callbacks afterwards.

I didn't want to add unused ops at first.

The mux ops I'm planning are :

struct phy_mux_parent_ops {                                              
        void (*attach)(struct phy_mux *mux, void *priv);                 
        int (*select)(struct phy_mux *mux, struct phy_mux_port *port,    
                      void *priv);                                       
        void (*deselect)(struct phy_mux *mux, struct phy_mux_port *port, 
                         void *priv);                                    
        void (*detach)(struct phy_mux *mux, void *priv);                 
};                                                                       

The ports report their state to the mux core, which can then select/deselect.

it made no sense wiring that into this V1 though

Thanks a lot for taking a deep look,

Maxime
