Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827082;
	b=X1zmbCtOxdJJzwVKay+ofmLgaiuJyKMj2tUWKR0Xq+kYfk6ZO1RJiqUrkQ93PueR30s/
	 EcpuSE3clOxtK6SJM3yc8kHv1yObTXktXQfk4I5SDhYvX7v6tG2reZ0A29IR91skRVPSr
	 +SHlgFNizZDhGcEqcAMsxX+RNELeg2dLTpovmxgBKBqY1YKljksfiFUqfqM43XAd7ti66
	 KAg4hi3S5osDMarZKbuICzxkmM5nN5e6wdDb81qXL2M+t8D+uDx367QW8aPbqwfn8jraU
	 0ADoYIpvVT6YfOkCg3D0eFEsXpq8/WPj8vlT3s3hy4ssMEEgD0gfXCNgt1uaBjd7vvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NqileCynsqksEiIbdr/GVW/pEk4zxpUiabICjrGtE2M=;
	b=af/IbRGj+/dPlLBW1cCse0Qo+rYAZ67hmLKwNYQBrA/Ljy+13a+/2K3epCyDufyU1rDA
	 g8xwb52/aAhWfQg3c4cRDYayM3wzYu9Z03nZWDf6x6tKFF2xndTHWWpI5gw5ptQNO2067
	 Pm437zplz8qBswRPMaBKb+p7XeuCEyLAeMCWxH5EM7Mx7D9zTGmkRg5d1u6fvIsUxbTSb
	 562ZFlzfiNmdgGaHrWUqJVFo+I7XynNktyNFeGcgvYrwTEX+VlzWxLIUl20/PiUL4IVy5
	 d+glbUo1PTV0WKSJHG+QFRARm4fU3sh5VrFK+/dq3D5ehiebdY9XWPxtjB0P5h8tmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoMDfvpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FCA606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoMDfvpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D42C1F00A18;
	Wed,  9 Dec 2026 14:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827082;
	bh=NqileCynsqksEiIbdr/GVW/pEk4zxpUiabICjrGtE2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CoMDfvpf3FR2ei5OYpj6QAVQ14KjNmq60MtH0cVf6IUhB57N++BXkIYCQeiu3ZfCi
	 oKRlUvfy4PNOrYKEAE4R64C0MUBoiehg43cMGTLxLcPD1n9yGfF95kq3Pr33/7uKpl
	 c4RpPcZ++0h2ag8xf+6izyI4vASJmtvdSnyOVKaXhPLcY0FubrA+oN0GSKxyejksOD
	 Y5Liha1GeH2pgwyrU1bl1y+SQ/N+YzQQgVKZT6Qhs57WSuey57ZFCs3t4MTfLC4JxM
	 VhreO6JddazHIe/ba5OGA5FlCSpwBRpJ7eiTWnJUyQ2pn/4Y7/389XkiCBWaCG3X6s
	 L3TDKTZOC98lA==
Message-ID: <sashiko-outbox-258940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 10/15] net: Document PCS subsystem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-11-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-11-ansuelsmth@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:38:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: doc: pcs.rst example calls dev_fwnode() on netdev->dev
--

commit a9cbc3f32c2c57405ab42887452fe70432fcd36e
Author: Christian Marangi <ansuelsmth@gmail.com>

net: Document PCS subsystem

This commit adds documentation for the PCS subsystem and its fwnode
producer/consumer API, and updates the sfp-phylink porting guide.

> diff --git a/Documentation/networking/pcs.rst b/Documentation/networking/=
pcs.rst
> new file mode 100644
> index 0000000000000..a933a674f38c7
> --- /dev/null
> +++ b/Documentation/networking/pcs.rst
> @@ -0,0 +1,263 @@

[ ... ]

> +   static int mac_fill_available_pcs(struct phylink_config *config,
> +                                     struct phylink_pcs **available_pcs,
> +                                     unsigned int num_possible_pcs)
> +   {
> +        struct device *dev =3D config->dev;
> +
> +        return fwnode_phylink_pcs_parse(dev_fwnode(dev), available_pcs,
> +                                        num_possible_pcs);
> +   }
> +
> +   static int mac_setup_phylink(struct net_device *netdev)
> +   {
> +      struct phylink_config *config;
> +
> +      // ...
> +
> +      config->dev =3D &netdev->dev;
> +
> +      // ...
> +
> +      __set_bit(PHY_INTERFACE_MODE_INTERNAL, config->supported_interface=
s);
> +      __set_bit(PHY_INTERFACE_MODE_SGMII, config->supported_interfaces);
> +      __set_bit(PHY_INTERFACE_MODE_1000BASEX, config->supported_interfac=
es);
> +
> +      config->num_possible_pcs =3D fwnode_phylink_pcs_count(dev_fwnode(c=
onfig->dev));
> +      if (config->num_possible_pcs) {
> +          config->fill_available_pcs =3D mac_fill_available_pcs;
> +          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->supported_interf=
aces);
> +          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->pcs_interfaces);
> +      }
> +
> +      phylink =3D phylink_create(config, //...

[Severity: Low]
As reported by Jakub Kicinski on v22 [1], does this example pass a NULL
fwnode to fwnode_phylink_pcs_count() and fwnode_phylink_pcs_parse()?

SET_NETDEV_DEV() only sets net->dev.parent and leaves netdev->dev.of_node
and netdev->dev.fwnode unset, and dev_fwnode() does not fall back to
dev->parent.  Drivers following this example will get 0 from
fwnode_phylink_pcs_count() or -ENODEV from fwnode_phylink_pcs_parse().

Using the backing hardware device's fwnode (such as
dev_fwnode(netdev->dev.parent)) or a port fwnode stored in driver private
data would avoid skipping PCS setup.

[1] https://lore.kernel.org/r/20261121232652.1365578-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D10
