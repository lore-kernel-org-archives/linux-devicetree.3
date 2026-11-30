Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081158;
	b=bNnRbKtOjD+cOenZY1zn79au6uKv73EaH8yKUgPZmUFwrrurP0qqogNyggWBFKhq791i
	 PhMY0auExT18orR22REbJoRSnbiQryP2a56FxRQRxbYqxhfM9KO4JdGfXZexuelIu1bEk
	 72I4yOBi3ZBiAH/G/K7qVSDJq0eE7Vm889yMq+SjAe0j0Su0Wfa4QCQz6NuqSN5IxXoZ/
	 wJgXK5CQAXhxfddr1Jfwjl62IuPBqYdKU5HEU/uSEZePshzkVoGDg6iknp5XbuCUrdo8L
	 SIMEnisgwB4Q8r9O0Zd+1GWgwaERJJcjEupKIyVkLeqFKFKKS02mJkujA5PJbb1N2xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mnJlyDGgvmNA7G2UcRUnNspX+XN4k1YBDHfEb2Fx6jE=;
	b=piLiO0y3E0Tbopy1Gm7bnfErNDiIfDlyjufF871Ra1cwH0p443GqZwaDMJ0JA2arYIAe
	 pUMnbDlZiFrDYFLEXgWUm1TYFzw1NJjNOk9anqLmy6TaxmsDkYemo1hGDVQ8ZzUIpTLBU
	 gDMIbrWK278CxGtm6kzL4CK7PaRknT0nTs/g2Ha9NletMAU/C2TTQdWDElGzUH1akThw1
	 60smpA4lwH0Z9kZO8gACm4NMD+zwqi5W6rJXt8knORIs+pfQlOWZucPrUZlmwPR6WwOhz
	 kMnSiqA6A4xFxzLXt88HlslmL8oHkcE6aLTj+EvJYxegaMMAQEuIQ37Ra0H++Ef38Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brCLYIzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59E6606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brCLYIzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26F751F00A02;
	Mon, 30 Nov 2026 23:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796081158;
	bh=mnJlyDGgvmNA7G2UcRUnNspX+XN4k1YBDHfEb2Fx6jE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brCLYIzZzqW4kEGkK9sfW0slxbxCzUh1s/jx4xK2HcwR21tgrgmqig8T/uYmYJrQy
	 LE2xzNH9++B9guPjinKElHfIaWPm4/ZxbNRPh0rYh/xkkWdom0PlFZebn1i9jBg9yM
	 FgJjA3/8FD7DFvUbrX04poUeBAMpTTpBg7cS6deqDpAJfOJudyszFYXBNiLHTJ+980
	 TEDV6LP/At71lRkeI1KlXnRFBCCeNFN9rz+VQY4G9K6GobW8+2a6ImW8kwhsYOR13S
	 DqYNkYi8GnBGthJcZ0cSC3l9bGj2/lwwE1TsSwm3Yf2fhm9ygrjq/RNyfy4nyfyChf
	 YyJ7adMYvv1qA==
Message-ID: <sashiko-outbox-242238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v23 15/15] net: airoha: add phylink support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261129230558.612526-16-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
 <20261129230558.612526-16-ansuelsmth@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 23:25:57 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: airoha: unsupported half-duplex and 10M USXGMII
  capabilities in airoha_setup_phylink()
--

commit cbb7b148a4891f014071b8c3855dd3b0536ac77a
Author: Christian Marangi <ansuelsmth@gmail.com>

net: airoha: add phylink support

This commit adds phylink and PCS support for the Airoha GDM ports and
wires up the phylink ethtool link ksettings callbacks.

> diff --git a/drivers/net/ethernet/airoha/airoha_eth.c b/drivers/net/ether=
net/airoha/airoha_eth.c
> index 044ad0302ef35..e41dfad58b258 100644
> --- a/drivers/net/ethernet/airoha/airoha_eth.c
> +++ b/drivers/net/ethernet/airoha/airoha_eth.c

[ ... ]

> @@ -3752,6 +3790,155 @@ bool airoha_is_valid_gdm_dev(struct airoha_eth *e=
th,
>  	return false;
>  }
> =20
> +/* Nothing to do in MAC, everything is handled in PCS */
> +static void airoha_mac_config(struct phylink_config *config, unsigned in=
t mode,
> +			      const struct phylink_link_state *state)
> +{
> +}
> +
> +static void airoha_mac_link_up(struct phylink_config *config, struct phy=
_device *phy,
> +			       unsigned int mode, phy_interface_t interface,
> +			       int speed, int duplex, bool tx_pause, bool rx_pause)
> +{

[ ... ]

> +static int airoha_setup_phylink(struct net_device *netdev)
> +{
> +	struct airoha_gdm_dev *dev =3D netdev_priv(netdev);
> +	struct device_node *np =3D netdev->dev.of_node;
> +	struct airoha_gdm_port *port =3D dev->port;
> +	struct phylink_config *config;
> +	phy_interface_t phy_mode;
> +	struct phylink *phylink;
> +	int err;
> +
> +	err =3D of_get_phy_mode(np, &phy_mode);
> +	if (err) {
> +		dev_err(&netdev->dev, "incorrect phy-mode\n");
> +		return err;
> +	}
> +
> +	config =3D &dev->phylink_config;
> +	config->dev =3D &netdev->dev;
> +	config->type =3D PHYLINK_NETDEV;
> +
> +	/*
> +	 * GDM1 only supports internal for Embedded Switch
> +	 * and doesn't require a PCS.
> +	 */
> +	if (port->id =3D=3D AIROHA_GDM1_IDX) {
> +		config->mac_capabilities =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +					   MAC_10000FD;
> +
> +		__set_bit(PHY_INTERFACE_MODE_INTERNAL,
> +			  config->supported_interfaces);
> +	} else {
> +		config->mac_capabilities =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +					   MAC_10 | MAC_100 | MAC_1000 |
> +					   MAC_2500FD | MAC_5000FD | MAC_10000FD;
> +
> +		config->num_possible_pcs =3D fwnode_phylink_pcs_count(dev_fwnode(confi=
g->dev));
> +		config->fill_available_pcs =3D airoha_fill_available_pcs;
> +
> +		__set_bit(PHY_INTERFACE_MODE_SGMII,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_1000BASEX,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_10GBASER,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_USXGMII,
> +			  config->supported_interfaces);

[Severity: Medium]
As reported by Jakub Kicinski on v22 [1], should config->mac_capabilities
advertise MAC_10FD | MAC_100FD | MAC_1000FD instead of MAC_10 | MAC_100 |
MAC_1000, and should 10M be excluded when using PHY_INTERFACE_MODE_USXGMII?

MAC_10, MAC_100, and MAC_1000 include MAC_10HD, MAC_100HD, and MAC_1000HD,
but neither airoha_mac_link_up() nor airoha_pcs_link_up() configures
duplex, and neither airoha_phylink_ops nor airoha_pcs_ops filters out
half-duplex modes.  If a PHY negotiates half duplex, the MAC and PCS are
left running in full duplex.

In addition, advertising MAC_10 together with PHY_INTERFACE_MODE_USXGMII
allows an out-of-band USXGMII PHY to link at SPEED_10, where
airoha_pcs_link_up() hits the default case and returns early before
calling data->link_up() or clearing the AIROHA_PCS_XFI_*_STOP bits in
AIROHA_PCS_XFI_MAC_XFI_GIB_CFG:

drivers/net/pcs/airoha/pcs-airoha-common.c:airoha_pcs_link_up() {
	...
			case SPEED_100:
				rate_adapt =3D AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE_100;
				mode =3D AIROHA_PCS_USXGMII_MODE_100;
				break;
			default:
				/* Not supported */
				return;
			}
	...
}

Phylink then reports the carrier as up while the XFI datapath remains
stopped.

[1] https://lore.kernel.org/r/20261121232656.1365664-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129230558.6125=
26-1-ansuelsmth@gmail.com?part=3D15
