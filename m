Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689415;
	b=YG8PlrMF+gM9/p+R9p68G5B0N4fIZGkEKrGfFgpZbx6EwDv5LQavaHsPD+GIO10LG8js
	 eV4N52ErrvbI3bTVxzDY2rME2R3YtXMwTMWVgX8P7QZ617qbig728i1WKcHCZXPRCitOV
	 xJrNvFpMnZygjkIWUnwTH4MxVjM4xxxdfvr2x3YM8TRUwaXf/M8Bg9ET3PDiYfs+r17p0
	 X5noWD2lIBhaKEC8Wu93JR7yXi1PzmPKgYE/etu4UhBSm5KVQkN90C0r3AXA76/Ly86bP
	 aejQITcG2tZ8yKExlZQPhfQyiO3MnJAs3JM3F9Kg3fKaPf4cGRDItmkh6MYQ6s+HopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689415;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TGgXFweXZHyabCBnAcKfygRvnbBNpn4l4A0plaAQzoI=;
	b=QQ99v0GXaCfayWZXcKRNv/6XvulxICAuNRMP+2vnrodizmdzK4jq8b+7uryWCDQu6V9I
	 6pT142mn7ekrt+tfg5hY7CrhRtaz9um69vMUZmspcvcGiAfaglCiOTzwvU30Ic+R1gbHG
	 OzczbGwqgCY4xxgSPkqZVomghtTLPPelTaQos4Zi36g7OndOCmzL3tdrZfBzd+31PJBTH
	 fHRmfDeaDUCcJ7xK9yZ3MXoHjgc8h2EmtdZEyg1zjnNuVaO68mSGkMe0FsRJgaZZqGT/d
	 sBGZSmMVuQQ+MXZOQe25xR2MnZTIZVSURCRlugqsx7Hah+HnL786ezOt/dLDKnrM2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D88606A69C
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 00:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D88606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949dcf80821so359898785a.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:23:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689414; x=1797294214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGgXFweXZHyabCBnAcKfygRvnbBNpn4l4A0plaAQzoI=;
        b=0GYO+4VRizDEoJ18Kk6nHWoIScHBAoZZBI3w28BLBlBTeuHj8t3T7ZH8745lwTurMV
         PvaqZnGC96VNmFDIMAmcHIUHq0r7ZNeqLYXPlKjNmp43k1GsEMKx1iQ4ULkf8Hl7qNNQ
         cBodKOyUHPa9JLBsRPPhqE0MBEkZa889PCPyUeSqTE9M8pyfhpZ2br4D7b3XT7/Yakwx
         ehPcZWUZXnX5JP343dscCwwqBMJwnH+rIkTk9FdO1E0xqkHo4Ln+gH7HGYVaHuX/2c6F
         VRvdzgUzxNDa7LnV0JxNJRbUmeYL/pRB1c+teXgB3I1O9JyXkVKyAyal/DqcnVKbmjGu
         hZzg==
X-Forwarded-Encrypted: i=1; AL+hErGvFrfzJY6s+ia2BSBUu8rAvG83z0rvbcPbdligtU4cnVgGTDuNOm774e1PjZcMuCEa8X1e1oITE/Yg@vger.kernel.org
X-Gm-Message-State: APuU4Z8qqpq4ao7O5HmgUBMRxgRYBb7tO65nRvqWliFIzMWEud85Ehzq
	A7h8GMH//z7MWJNBKujOeMJEk8DhnylUuM9EqDCWTKUjnpNr7sQHhuan
X-Gm-Gg: AZFdTZev9D2jGdheZ+NNuxV8JQ1rFZ0+fe5MgT6v0Sryku1CmXkRo+gP8sI2S+9odQW
	roN5pZENzyG/l7qV+2sHrkVeDcJAj4PDGYeyA3gnKRm0r8G9nt6/j1Ak5J6GMECAJy0/4Ks+7a5
	HCkf6/9PBHH57Mbzo0Ms7fIEvtKLD93+uN4COiUXjQI18R1eo2CkzysO7QRvUC5N0o+w/dZqsQA
	5FnN57jvkncsa9o/k11Y7GeB/lrx/AGdMopojgMuCBF0Mh3o1IOHMD4P3sLl0NmT5TMVjIjCpc9
	3lCQNkUeMwKlVaBEGG/n//YKNFltE/ldprK3zKEn7Xi6/zNG3f3kJZxEokbmOCJI3Ngx8pkcUhK
	MaafWc0IM0GxViOIZ+tvgemQhZz9K1f6zdx8bIvcmI4oVzoKp5AMpnBJUa6lyu2pLP8PtAnpxxV
	24Vu9gTsWiS11f8JIQzfATmc96OTvkVHUWh3axtGaWnU7r+8y+hQWSLylXjOJiyYFoonsXaJ0qs
	ItDZjP1kyJ417iC+LqmRQFPYdcNlY0x7n+2e2VOyREe3g8rqx6sfDSjIGua3zcAsEJs8aH3Wn95
	i1MlBN5SE2HhrPKG930oe8P0Awer4d30cBY4jjDj0/Fwu3cXo07RqvlN8oYCnZIGpGaYpeapllG
	A1CeXipJ7YvFuDSbLDUMbaXe1ugvhF59KhEMn/bCnaI++Y0hyC2szAfNW1rjC2SnU52xdpYYpaA
	lShhlQLMomzsIyl27rCXjLC4U=
X-Received: by 2002:a05:620a:2941:b0:949:6027:7580 with SMTP id af79cd13be357-94a82f6b5b5mr1789199385a.83.1796689414377;
        Mon, 07 Dec 2026 16:23:34 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:33 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:22 -0500
Subject: [PATCH iwl-next v3 3/4] e1000: attach a CE4100 PHY through phylink
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

If the device's OF node has a phy-handle, let phylink connect the PHY
when the interface is opened; the PHY can be on any bus. The MAC adds no
RGMII delays: phy-mode goes to the PHY as is, and the RTL8211E test
board runs 1G with rgmii-id.

If the node has an "mdio" child, register the MAC's MDIO bus with the
devices it describes, with a fixed-link as well as a phy-handle. phylink
is set up first: the bus is only registered with phylink, and a deferred
probe then doesn't register the bus and bind its devices on every retry.
An mdio child with neither property is refused: e1000's own PHY code,
which scans the bus for a PHY, would drive the bus too. With phylink,
e1000's own PHY accesses are refused, so the bus lock alone serializes
MDIO accesses and they can sleep while they wait. The bus is
unregistered before the MDIO registers are unmapped.

With Wake-on-LAN enabled through ethtool, phy_suspend() leaves the PHY
up when phylink stops, so it keeps its link for the MAC's wake filters.
As the MAC manages the PHY's power, resume initializes the PHY again
before phylink resumes, since the PHY may have lost power and with it
its setup.

Without an "mdio" child or a phy-handle, nothing changes.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000.h      |   1 +
 drivers/net/ethernet/intel/e1000/e1000_hw.c   |  62 +++++++++++++++
 drivers/net/ethernet/intel/e1000/e1000_hw.h   |   2 +
 drivers/net/ethernet/intel/e1000/e1000_main.c | 109 ++++++++++++++++++++++++--
 4 files changed, 168 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000.h b/drivers/net/ethernet/intel/e1000/e1000.h
index d01944eda1a1..9d98051a80a6 100644
--- a/drivers/net/ethernet/intel/e1000/e1000.h
+++ b/drivers/net/ethernet/intel/e1000/e1000.h
@@ -273,6 +273,7 @@ struct e1000_adapter {
 
 	/* structs defined in e1000_hw.h */
 	struct e1000_hw hw;
+	struct mii_bus *mii_bus;
 	struct phylink *phylink;
 	struct phylink_config phylink_config;
 	/* phylink's link state vs. MAC resets and TX enable */
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
index f367b87938f1..58a28a20391d 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/iopoll.h>
 #include "e1000.h"
 
 static s32 e1000_check_downshift(struct e1000_hw *hw);
@@ -2837,6 +2838,67 @@ static u16 e1000_shift_in_mdi_bits(struct e1000_hw *hw)
 	return data;
 }
 
+/* The CE4100 MDIO bus is only registered along with phylink, and e1000's
+ * own PHY accesses are refused then: the bus lock serializes these.
+ */
+static int e1000_ce4100_mdio_cmd(struct e1000_hw *hw, u32 cmd)
+{
+	u32 val;
+
+	writel(cmd | INTEL_CE_GBE_MDIC_GO, E1000_MDIO_CMD);
+
+	return readl_poll_timeout(E1000_MDIO_CMD, val,
+				  !(val & INTEL_CE_GBE_MDIC_GO), 50, 3200);
+}
+
+/**
+ * e1000_ce4100_mdio_read - read a register of a PHY on the CE4100 MDIO bus
+ * @hw: Struct containing variables accessed by shared code
+ * @addr: PHY address
+ * @reg: register number
+ *
+ * Return: the register value, or a negative error code.
+ */
+int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg)
+{
+	int ret;
+	u32 sts;
+
+	if (reg > MAX_PHY_REG_ADDRESS)
+		return -EINVAL;
+
+	ret = e1000_ce4100_mdio_cmd(hw, (reg << E1000_MDIC_REG_SHIFT) |
+				    (addr << E1000_MDIC_PHY_SHIFT) |
+				    INTEL_CE_GBE_MDIC_OP_READ);
+	if (ret)
+		return ret;
+
+	sts = readl(E1000_MDIO_STS);
+	if (sts & INTEL_CE_GBE_MDIC_READ_ERROR)
+		return -EIO;
+
+	return sts & 0xffff;
+}
+
+/**
+ * e1000_ce4100_mdio_write - write a register of a PHY on the CE4100 MDIO bus
+ * @hw: Struct containing variables accessed by shared code
+ * @addr: PHY address
+ * @reg: register number
+ * @val: value to write
+ *
+ * Return: 0, or a negative error code.
+ */
+int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val)
+{
+	if (reg > MAX_PHY_REG_ADDRESS)
+		return -EINVAL;
+
+	return e1000_ce4100_mdio_cmd(hw, val | (reg << E1000_MDIC_REG_SHIFT) |
+				     (addr << E1000_MDIC_PHY_SHIFT) |
+				     INTEL_CE_GBE_MDIC_OP_WRITE);
+}
+
 /**
  * e1000_read_phy_reg - read a phy register
  * @hw: Struct containing variables accessed by shared code
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 31a916be4ec0..74fec6518818 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -273,6 +273,8 @@ void e1000_set_media_type(struct e1000_hw *hw);
 s32 e1000_setup_link(struct e1000_hw *hw);
 s32 e1000_setup_forced_link(struct e1000_hw *hw);
 void e1000_set_fc_watermarks(struct e1000_hw *hw);
+int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg);
+int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val);
 s32 e1000_phy_setup_autoneg(struct e1000_hw *hw);
 void e1000_config_collision_dist(struct e1000_hw *hw);
 s32 e1000_check_for_link(struct e1000_hw *hw);
diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index fed2c0738a93..7a23cc77e230 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -943,6 +943,80 @@ static int e1000_init_hw_struct(struct e1000_adapter *adapter,
 	return 0;
 }
 
+static int e1000_mdio_read(struct mii_bus *bus, int addr, int reg)
+{
+	return e1000_ce4100_mdio_read(bus->priv, addr, reg);
+}
+
+static int e1000_mdio_write(struct mii_bus *bus, int addr, int reg, u16 val)
+{
+	return e1000_ce4100_mdio_write(bus->priv, addr, reg, val);
+}
+
+/**
+ * e1000_mdio_register - register the CE4100 MDIO bus from the device tree
+ * @adapter: board private structure
+ *
+ * If the device's OF node has an "mdio" child, register the MAC's MDIO
+ * bus with the devices it describes, so that their drivers probe. That
+ * takes phylink, set up first: e1000's own PHY code stays off the bus
+ * then. The bus goes before the MAC's registers are unmapped, so it is not
+ * device-managed.
+ *
+ * Return: 0 if there is no bus to register or it is registered, else an
+ * error.
+ */
+static int e1000_mdio_register(struct e1000_adapter *adapter)
+{
+	struct device *dev = &adapter->pdev->dev;
+	struct device_node *np;
+	struct mii_bus *bus;
+	int err;
+
+	np = of_get_available_child_by_name(dev->of_node, "mdio");
+	if (!np)
+		return 0;
+
+	/* Without phylink, e1000's own PHY code would drive the bus too */
+	if (!adapter->phylink) {
+		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
+		err = -EINVAL;
+		goto out;
+	}
+
+	bus = mdiobus_alloc();
+	if (!bus) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	bus->name = "e1000 CE4100 MDIO";
+	strscpy(bus->id, pci_name(adapter->pdev), MII_BUS_ID_SIZE);
+	bus->priv = &adapter->hw;
+	bus->parent = dev;
+	bus->read = e1000_mdio_read;
+	bus->write = e1000_mdio_write;
+
+	err = of_mdiobus_register(bus, np);
+	if (err)
+		mdiobus_free(bus);
+	else
+		adapter->mii_bus = bus;
+out:
+	of_node_put(np);
+	return err;
+}
+
+static void e1000_mdio_unregister(struct e1000_adapter *adapter)
+{
+	if (!adapter->mii_bus)
+		return;
+
+	mdiobus_unregister(adapter->mii_bus);
+	mdiobus_free(adapter->mii_bus);
+	adapter->mii_bus = NULL;
+}
+
 static struct e1000_adapter *e1000_from_phylink(struct phylink_config *config)
 {
 	return netdev_priv(to_net_dev(config->dev));
@@ -1012,9 +1086,10 @@ static const struct phylink_mac_ops e1000_phylink_mac_ops = {
  * e1000_phylink_init - hand the link of a CE4100 to phylink
  * @adapter: board private structure
  *
- * If the device's OF node has a fixed-link, let phylink manage the link
- * and force the MAC to whatever it resolves. Without one, the MAC
- * manages its PHY itself as before.
+ * If the device's OF node has a fixed-link or a phy-handle, let phylink
+ * manage the link and force the MAC to whatever it resolves. The
+ * phy-handle may point to a PHY on any MDIO bus. Without either property,
+ * the MAC manages its PHY itself as before.
  *
  * Return: 0 if phylink is not used or is set up, else an error.
  */
@@ -1026,7 +1101,8 @@ static int e1000_phylink_init(struct e1000_adapter *adapter)
 	phy_interface_t interface;
 	struct phylink *phylink;
 
-	if (!np || !of_phy_is_fixed_link(np))
+	if (!np || (!of_phy_is_fixed_link(np) &&
+		    !of_property_present(np, "phy-handle")))
 		return 0;
 
 	if (of_get_phy_mode(np, &interface) ||
@@ -1352,6 +1428,10 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		err = e1000_phylink_init(adapter);
 		if (err)
 			goto err_phylink;
+
+		err = e1000_mdio_register(adapter);
+		if (err)
+			goto err_phylink;
 	}
 
 	/* Auto detect PHY address */
@@ -1405,6 +1485,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	e1000_phy_hw_reset(hw);
 err_phylink:
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	if (hw->flash_address)
 		iounmap(hw->flash_address);
@@ -1454,6 +1535,7 @@ static void e1000_remove(struct pci_dev *pdev)
 
 	e1000_phy_hw_reset(hw);
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	kfree(adapter->tx_ring);
 	kfree(adapter->rx_ring);
@@ -1552,6 +1634,13 @@ int e1000_open(struct net_device *netdev)
 	if (!adapter->phylink)
 		netif_carrier_off(netdev);
 
+	if (adapter->phylink) {
+		err = phylink_of_phy_connect(adapter->phylink,
+					     adapter->pdev->dev.of_node, 0);
+		if (err)
+			return err;
+	}
+
 	/* allocate transmit descriptors */
 	err = e1000_setup_all_tx_resources(adapter);
 	if (err)
@@ -1612,6 +1701,8 @@ int e1000_open(struct net_device *netdev)
 	e1000_free_all_tx_resources(adapter);
 err_setup_tx:
 	e1000_reset(adapter);
+	if (adapter->phylink)
+		phylink_disconnect_phy(adapter->phylink);
 
 	return err;
 }
@@ -1642,8 +1733,10 @@ int e1000_close(struct net_device *netdev)
 	set_bit(__E1000_DOWN, &adapter->flags);
 	clear_bit(__E1000_RESETTING, &adapter->flags);
 
-	if (adapter->phylink)
+	if (adapter->phylink) {
 		phylink_stop(adapter->phylink);
+		phylink_disconnect_phy(adapter->phylink);
+	}
 
 	e1000_down(adapter);
 	e1000_power_down_phy(adapter);
@@ -5416,8 +5509,12 @@ static int e1000_resume(struct device *dev)
 
 	if (netif_running(netdev)) {
 		e1000_up(adapter);
-		if (adapter->phylink)
+		if (adapter->phylink) {
+			/* phylib leaves the PHY's setup to us on resume */
+			if (netdev->phydev)
+				phy_init_hw(netdev->phydev);
 			phylink_resume(adapter->phylink);
+		}
 	}
 	rtnl_unlock();
 

-- 
Git-155)

