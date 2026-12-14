Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270561;
	b=bhSt2bH7TIPC/mPkOk0LPiwVhD6lSZtGa7XfUaZSRptsRdmqqxq0cg8eE2mVflHZn+ii
	 0BdSsn2iEdTjhxSpJisKbFrqwlJlaKA4WlDpgepCp37BAkIFVOAyJnK+lYFIsi0kF2FZ5
	 U/WDhKdK0EjHNtPfVWcZyDOL7yJf43jwmVHX6cZxLixgVwfEg1PzMWuPlU8ZUPY+fBN0J
	 shDkbaoS5inYwV/EdKGGD/NOeT4Xoyr7luww0sfVmZ4nzv1ZvSEetiIh151pT+6bNXlZp
	 ez5oz+bcXsnzOehgR6zvs50wZbKJifUQdJ+8AI0QgdI7ZPdPTXO3L+B0TN5n4qO6lrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4WuhvZAne+bXZYYSuU5NCqITRYc8vDEOWFiPNE2NKLY=;
	b=bTnbsbG93emSvBQ8xgMjQDozvy2Zk74mxRl3Zw435uneZCMXCwePo/2zKfGozASvvJ+u
	 gTMXwqaO/06VDWcVgIFNWUSNPMFm4Sf2XJycKbA70eHCTpOZJKCEp2O2Cm3vEMeloVu7c
	 fY5zldD+lgXSmSEL5PG8raKqaYa0Y6ovQJ/plHPw9e6gJ0IV/q11XgHTFXAIddUb0CMcc
	 GRAFXc+NWJ4D0KhV8BngwcbUmwj8GOT9iIeBgwfIfS/PZMgLV1w0UxphaaleYyKtAgBaq
	 aydLKWGGtZHl28sXPBvoGnkWh5DW+mCK8Wqk7gJeiU+ROI44Y9AFO1s0qJjyKsqfGFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm1vjS22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E8A606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm1vjS22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0C51F01565;
	Mon, 14 Dec 2026 17:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270560;
	bh=4WuhvZAne+bXZYYSuU5NCqITRYc8vDEOWFiPNE2NKLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pm1vjS22dGxi+uQn6k8NJZaGkvMkB5bBN2mUAl7IzO+D0V471UdzJkoO8Oz8N+KVq
	 eKKJof6q0UfLHoPJrSOV73gH5hopLz+HiVSaZnuBoxE8foQ/Czy0TfEfdNKSmkeOyh
	 U/q94p47n6nx6cjlZ+Q4utYQbMbPMW+JCIt+N6F4TNNKtnEyqhtXah0jrT+VpgRZgg
	 TJT6jOk3OGMk/I47/cX72NpKN4OAUC4VfeL7lYJ9Ihw5pB3lMueWkmEdavpUEK8y7l
	 +wxasKB75hBG8qNtm8yPme+RMyySn5lnZeLkFTidJcU9XtMuZJC3oVLu2ugR8obRdx
	 kR7ScSpaBDRbg==
Message-ID: <sashiko-outbox-269197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 net-next 4/6] net: dsa: realtek: add support for
 RTL9607C switch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rustam Adilov" <adilov@disroot.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213174812.54542-5-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-5-adilov@disroot.org>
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
Date: Mon, 14 Dec 2026 17:49:20 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] net: dsa: realtek: missing comma in
  rtl9607c_get_chip_id_and_ver()
- [High] net: dsa: tag_rtl8_4: undefined macro and wrong
  rtl8_4ap_tag_rcv() signature
- [Medium] net: dsa: realtek: missing CPU tag overhead in
  rtl9607c_port_change_mtu()
- [Medium] net: dsa: realtek: duplicated ethtool -S stats and omitted
  rx_errors CRC
- [Medium] net: dsa: realtek: rtl9607c_dsa_setup() isolates user ports
  to all CPU ports
- [Medium] net: dsa: realtek: rtl9607c_irq_setup() publishes irqdomain
  before mb->irq
- [Medium] net: dsa: realtek: irqdomain torn down before devm user MDIO
  bus unregisters
- [Medium] net: dsa: realtek: unguarded 64-bit MIB reads in
  rtl9607c_mib_counter_read()
- [Medium] net: dsa: realtek: unchecked u64 counter subtractions can
  underflow stats
- [Medium] net: dsa: realtek: unchecked regmap_read() leaks stack val in
  MIB reads
- [Medium] net: dsa: realtek: non-forced regmap_set_bits() in
  rtl9607c_port_mib_reset()
- [Low] net: dsa: realtek: rtl9607c_irq_teardown() leaves hardware IRQs
  enabled
--

commit 7e1cc58626da96a289a258bb4545fc2e8899518b
Author: Rustam Adilov <adilov@disroot.org>

net: dsa: realtek: add support for RTL9607C switch

This commit adds a basic DSA driver for the MMIO-connected Realtek
RTL9607C embedded Ethernet switch, supporting MIB statistics, internal
MDIO, cascading IRQs, STP state, port isolation, MTU configuration, and
CPU port setup.

> diff --git a/drivers/net/dsa/realtek/rtl9607c_main.c b/drivers/net/dsa/re=
altek/rtl9607c_main.c
> new file mode 100644
> index 0000000000000..605df9f95fc36
> --- /dev/null
> +++ b/drivers/net/dsa/realtek/rtl9607c_main.c

[ ... ]

> +static const struct rtl9607c_mib_counter rtl9607c_mib_counters[] =3D {
> +	MIB_DESC(RTL9607C_ETHER_STATS_TX_MULTICAST_PKTS, 1, "etherStatsTxMultic=
astPkts"),
> +	MIB_DESC(RTL9607C_ETHER_STATS_TX_BROADCAST_PKTS, 1, "etherStatsTxBroadc=
astPkts"),
> +	MIB_DESC(RTL9607C_ETHER_STATS_TX_UNDERSIZE_PKTS, 1, "etherStatsTxUnders=
izePkts"),
> +	MIB_DESC(RTL9607C_ETHER_STATS_TX_OVERSIZE_PKTS, 1, "etherStatsTxOversiz=
ePkts"),
> +	MIB_DESC(RTL9607C_DOT1D_TP_PORT_IN_DISCARDS, 1, "dot1dTpPortInDiscards"=
),
> +	MIB_DESC(RTL9607C_ETHER_STATS_CRC_ALIGN_ERRORS, 1, "etherStatsCrcAlignE=
rrors"),
> +};

[Severity: Medium]
Should standard counters be exposed through ethtool -S in a new driver?
etherStatsTxMulticastPkts and etherStatsTxBroadcastPkts duplicate
MulticastFramesXmittedOK and BroadcastFramesXmittedOK already reported by
rtl9607c_get_mac_stats(), while dot1dTpPortInDiscards and
etherStatsCrcAlignErrors map to standard rtnl_link_stats64 counters.

Also, rtl9607c_get_stats64() sets s->rx_errors solely from
s->rx_length_errors and omits RTL9607C_ETHER_STATS_CRC_ALIGN_ERRORS.

[ ... ]

> +static enum dsa_tag_protocol
> +rtl9607c_dsa_get_tag_protocol(struct dsa_switch *ds, int port,
> +			      enum dsa_tag_protocol mp)
> +{
> +	return DSA_TAG_PROTO_RTL8_4AP;
> +}

[Severity: High]
Does the RTL8_4AP tagger selected by this driver compile?  In commit
"net: dsa: tag_rtl8_4: add support for RTL9607C tag variant",
rtl8_4ap_tag_rcv() in net/dsa/tag_rtl8_4.c references an undefined
RTL8_4_PROTOCOL_RTL9607C macro and is defined with the internal read_tag
signature (returning int and taking void *tag) instead of the
struct dsa_device_ops.rcv signature returning struct sk_buff *.

rtl8_4ap_tag_rcv() also omits pskb_may_pull(), skb_pull_rcsum(),
dsa_strip_etype_header(), and skb return or free handling on error.

[ ... ]

> +static int rtl9607c_port_change_mtu(struct dsa_switch *ds, int port,
> +				    int new_mtu)
> +{
> +	struct realtek_priv *priv =3D ds->priv;
> +	int frame_size;
> +
> +	frame_size =3D new_mtu + RTL9607C_FRAME_OVERHEAD;
> +
> +	dev_dbg(priv->dev, "port %d changing mtu to %d (frame size: %d)\n",
> +		port, new_mtu, frame_size);
> +
> +	return regmap_update_bits(priv->map, RTL9607C_ACCEPT_MAX_LEN_REG(port),
> +				  RTL9607C_ACCEPT_MAX_LEN_MASK,
> +				  FIELD_PREP(RTL9607C_ACCEPT_MAX_LEN_MASK,
> +					     frame_size));
> +}
> +
> +static int rtl9607c_port_max_mtu(struct dsa_switch *ds, int port)
> +{
> +	return RTL9607C_MAX_PACKET_LENGTH - RTL9607C_FRAME_OVERHEAD;
> +}

[Severity: Medium]
Does rtl9607c_port_change_mtu() account for the 8-byte RTL8_4AP DSA tag
on CPU ports?  dsa_user_change_mtu() passes largest_mtu without tagger
overhead to port_change_mtu() on the CPU port, so full-MTU 802.1Q or QinQ
frames from the CPU exceed RTL9607C_ACCEPT_MAX_LEN_REG and are dropped on
CPU port ingress.

rtl9607c_port_max_mtu() should also reserve the 8-byte tag length so
adding it for CPU ports cannot overflow the 14-bit
RTL9607C_ACCEPT_MAX_LEN_MASK field.

[ ... ]

> +static int rtl9607c_port_mib_reset(struct realtek_priv *priv, u32 pmask)
> +{
> +	u32 val;
> +	int ret;
> +
> +	ret =3D regmap_update_bits(priv->map, RTL9607C_STAT_PORT_RESET_REG,
> +				 RTL9607C_PORT_MASK, pmask);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_set_bits(priv->map, RTL9607C_STAT_RESET_CONFIG_REG,
> +			      RTL9607C_STAT_RESET_CMD_MASK);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_read_poll_timeout(priv->map, RTL9607C_STAT_RESET_REG, val,
> +					!FIELD_GET(RTL9607C_STAT_RESET_STATUS_MASK, val),
> +					10, 1000);
> +}

[Severity: Medium]
Can regmap_set_bits() skip writing RTL9607C_STAT_RESET_CMD_MASK here?
Because the syscon MMIO regmap leaves force_write_field false and
regmap_set_bits() passes force =3D false, _regmap_update_bits() elides the
write if the command bit already reads back as 1, leaving stale MIB
counters.  Write-1-to-trigger bits should use regmap_write_bits().

> +static void rtl9607c_mib_counter_read(struct realtek_priv *priv, int por=
t, u32 offset,
> +				      u32 length, u64 *mibvalue)
> +{
> +	u32 val, reg =3D RTL9607C_STAT_PORT_MIB_REG(port) + offset;
> +
> +	regmap_read(priv->map, reg, &val);
> +	*mibvalue =3D val;

[Severity: Medium]
Can ignoring the regmap_read() return values leak uninitialized stack
bytes into *mibvalue?  If regmap_read() fails before writing *val (for
instance if a syscon clock fails to enable in regmap_mmio_read() or the
register is outside the mapped range), val remains uninitialized on the
stack and is copied to userspace through the ethtool and rtnetlink stats
callbacks.

> +	if (length =3D=3D 2) {
> +		regmap_read(priv->map, reg + 4, &val);
> +		*mibvalue |=3D (u64)val << 32;
> +	}
> +}

[Severity: Medium]
Can the two separate 32-bit reads for 64-bit octet counters produce a
torn value?  Without a hardware snapshot latch or a hi-lo-hi rollover
retry loop, a low-word wrap between the two MMIO reads (every ~34 seconds
at 1 Gbps) produces a 4 GiB spike in rx_bytes, tx_bytes, OctetsReceivedOK,
and OctetsTransmittedOK.

[ ... ]

> +	rtl9607c_mib_counter_read(priv, port, RTL9607C_IF_OUT_DISCARDS, 1, &dat=
a);
> +	mac_stats->FramesTransmittedOK -=3D data;
> +
> +	rtl9607c_mib_counter_read(priv, port, RTL9607C_IF_OUT_OCTETS, 2,
> +				  &mac_stats->OctetsTransmittedOK);
> +	mac_stats->OctetsTransmittedOK -=3D 18 * mac_stats->FramesTransmittedOK;

[Severity: Medium]
Can these unchecked u64 subtractions underflow near U64_MAX?  In
rtl9607c_get_mac_stats(), RTL9607C_IF_OUT_DISCARDS is read several MMIO
reads after RTL9607C_IF_OUT_UCAST_PKTS without freezing counters, so a
discard in that window or on a blocked port underflows
FramesTransmittedOK and cascades into OctetsTransmittedOK.

The same unguarded subtraction can underflow OctetsReceivedOK in
rtl9607c_get_mac_stats() and rx_bytes/tx_bytes in rtl9607c_get_stats64()
when counters skew between reads.

[ ... ]

> +static void rtl9607c_irq_teardown(struct realtek_priv *priv)
> +{
> +	struct rtl9607c *mb =3D priv->chip_data;
> +	struct dsa_switch *ds =3D &priv->ds;
> +	struct dsa_port *dp;
> +	int virq;
> +
> +	if (mb->irq) {
> +		free_irq(mb->irq, priv);
> +		mb->irq =3D 0;
> +	}

[Severity: Low]
Should rtl9607c_irq_teardown() call rtl9607c_irq_disable(priv) before
free_irq()?  Otherwise RTL9607C_INTR_IMR_REG remains unmasked in hardware
across unbind or setup error unwind.

[ ... ]

> +	priv->irqdomain =3D irq_domain_create_linear(of_fwnode_handle(intc), RT=
L9607C_MAX_NUM_PORTS,
> +						   &rtl9607c_irqdomain_ops, priv);
> +	if (!priv->irqdomain) {
> +		dev_err(priv->dev, "failed to add irq domain\n");
> +		ret =3D -ENOMEM;
> +		goto out_put_node;
> +	}
> +
> +	dsa_switch_for_each_available_port(dp, ds) {
> +		virq =3D irq_create_mapping(priv->irqdomain, dp->index);
> +		if (!virq) {
> +			dev_err(priv->dev,
> +				"failed to create irq domain mapping\n");
> +			ret =3D -EINVAL;
> +			goto out_teardown_irq;
> +		}
> +
> +		irq_set_parent(virq, irq);
> +	}

[ ... ]

> +	/* Store the irq so that we know to map and free it during teardown */
> +	mb->irq =3D irq;

[Severity: Medium]
Does rtl9607c_irq_setup() publish priv->irqdomain before mb->irq is set?
rtl9607c_irq_map() calls irq_set_parent(irq, mb->irq) without
synchronization, so any mapping created before mb->irq is assigned sees 0:

CPU0                            CPU1
rtl9607c_irq_setup()
  irq_domain_create_linear(...)
                                of_irq_get()
                                  rtl9607c_irq_map()
                                    irq_set_parent(irq, 0)  <-- mb->irq is 0
  request_threaded_irq(...)
  mb->irq =3D irq;

A concurrent DT consumer resolving an IRQ in that window is permanently
left with parent IRQ 0, and any setup failure before
request_threaded_irq() tears down an already-published domain.  Setting
up the hardware IRQ and assigning mb->irq before registering
priv->irqdomain would avoid this.

[ ... ]

> +	/* Configure user ports */
> +	dsa_switch_for_each_user_port(dp, ds) {
> +		/* Forward only to the CPU */
> +		ret =3D rtl9607c_port_set_isolation(priv, dp->index, cpu_ports);
> +		if (ret)
> +			goto out_teardown_irq;
> +
> +		user_ports |=3D BIT(dp->index);
> +	}

[Severity: Medium]
Should each user port be isolated to BIT(dsa_upstream_port(ds, dp->index))
instead of cpu_ports?  When both CPU ports 9 and 10 are enabled in DT,
every user port ingress frame is flooded to both CPU ports, and because
dsa_conduit_find_user() does not filter by cpu_dp, every received packet
is delivered twice to the same user net_device.

[ ... ]

> +	ret =3D rtl83xx_setup_user_mdio(ds);
> +	if (ret) {
> +		dev_err(priv->dev, "could not set up MDIO bus\n");
> +		goto out_teardown_irq;
> +	}
> +
> +	ret =3D rtl9607c_port_mib_reset(priv, user_ports | cpu_ports);
> +	if (ret)
> +		goto out_teardown_irq;
> +
> +	return 0;
> +
> +out_teardown_irq:
> +	rtl9607c_irq_teardown(priv);
> +
> +	return ret;
> +}
> +
> +static void rtl9607c_teardown(struct dsa_switch *ds)
> +{
> +	struct realtek_priv *priv =3D ds->priv;
> +
> +	rtl9607c_irq_teardown(priv);
> +}

[Severity: Medium]
Is priv->irqdomain torn down while the user MDIO bus and its PHYs are
still registered?  rtl83xx_setup_user_mdio() uses
devm_of_mdiobus_register(), which is only unregistered in
devres_release_all() after realtek_mmio_remove() returns.

As a result, both a rtl9607c_port_mib_reset() failure and normal
rtl9607c_teardown() dispose the child IRQ mappings and remove
priv->irqdomain while priv->user_mii_bus and its PHYs still hold those
freed IRQ numbers.

> +static int rtl9607c_get_chip_id_and_ver(struct regmap *map, u32 *id, u32=
 *ver)
> +{
> +	u32 chip_info;
> +	int ret;
> +
> +	/* The CHIP_INFO_EN must be set to 0xa to enable chip information */
> +	ret =3D regmap_update_bits(map, RTL9607C_CHIP_INFO_REG,
> +				 RTL9607C_CHIP_INFO_EN_MASK
> +				 FIELD_PREP(RTL9607C_CHIP_INFO_EN_MASK,
> +					    RTL9607C_CHIP_INFO_EN_VALUE));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(map, RTL9607C_CHIP_INFO_REG, &chip_info);
> +	if (ret)
> +		return ret;
> +
> +	*id =3D FIELD_GET(RTL9607C_CHIP_INFO_ID_MASK, chip_info);
> +	*ver =3D FIELD_GET(RTL9607C_CHIP_INFO_VER_MASK, chip_info);
> +
> +	/* Reset CHIP_INFO_EN field */
> +	return regmap_clear_bits(map, RTL9607C_CHIP_INFO_REG,
> +				 RTL9607C_CHIP_INFO_EN_MASK);
> +}

[Severity: High]
There is a missing comma after RTL9607C_CHIP_INFO_EN_MASK in
regmap_update_bits(), which causes a compilation failure whenever
CONFIG_NET_DSA_REALTEK_RTL9607C is enabled.

Also, if regmap_read() fails, the early return leaves
RTL9607C_CHIP_INFO_EN_MASK set in hardware instead of clearing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213174812.5454=
2-1-adilov@disroot.org?part=3D4
