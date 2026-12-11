Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951277;
	b=KbqICI/VzaG2gHaDxRVsvUlLeHG76me/sfuXRK9gVQ5vjeLoZhanPmV2xhcwllAGVwic
	 5WTNBL41TVl0nwYh2EpHn2PMLgadKt1N/NgdtzJ02EQ+4d5aP2Yhmd1OWSQwB/FLLX1Uv
	 hfGaegBX1zQWb8fYUFSRiZSg4thNG0tnG0YdTqlEln6YMUJh/WEjaSw7ZQc5yMpHCt9Uf
	 gXcsK49kaPKbfsAazjFi7qcvYrh3ahTER384L9Wv8z5TNxFc6kY64Uo/M+AJUiOQxVBuN
	 Wh8hpAKM+CEQbgcY1DU56PIfVCV8s46dAb1bxyj0tu31iLx/AZ6Zhm7eK9uJWykKWmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=WS+h67Z7vATkVoUB286botssPVJUKtLIS1Gewo4ZbHY=;
	b=1xf3p6XAdsr3fsaKM0tkgimSQ2wR8u6yev4nhbUGgXrhEeA39b8karpkv0naoLU4H9yQ
	 8FvBGhIImu3USCCyEyrXRTpnh9PCTM/28WvDzrrtUiA11/Do2cK/nFuDmO0bhVtE92eMR
	 LoGNnIqHbtoYRcS3Wo0nNOuwUHCSFCjyGlYZacCJ6pSyR21JjKw6xKGOnPz2ZPvdqo9+J
	 b9y1qyhxEEHF84tpKnOORj5a4HEmsaRKJc+/7IoqHAFxEzWtSeZE42iUNxt4wWCpbrRkr
	 aTBLgNEobglPHFE2aCVmZ/FXGr/diCcRJc8R+nS/6h/nXVJ3LSouowQ2b5ET8L9QMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0E6606A685
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0E6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b360828905so3275107b3.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:07:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951276; x=1797556076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS+h67Z7vATkVoUB286botssPVJUKtLIS1Gewo4ZbHY=;
        b=n4P2TpqBZZHGOzECZ2rhdPlTFMfSNwWHzWGA8HblvFD2+Gu+mtX5EcCCg/3EA2lsDD
         ssejVoxTj3CZIwt4S/7pV5mRr+m8wG5ls7AlaH1eJi75n0ew4uTSd3DgJ1+AxpaORoR2
         cEsdqbHOpMKYlEyll+X2bXi7gsecuNrX6wlcGHHfnQaOaiKB9ygkqRtgQYd+o9M8As/8
         XH0L3ccljuwoX4M4m/nDZEdq1DTt2W/SPlw7DqhFUKfgmXOKezCw+t7iCleX2kzi7wVi
         rqnfUTaAuY7rbOJ8hcf58si02OUNATyxKph9i1ZDFbLLLES469Qhbrkv8opSlAhBw6QR
         isSQ==
X-Forwarded-Encrypted: i=1; AL+hErHibNzhSEjzBV5vrkGFlb5sT7MMWZjSQ6q92szkMGjOvmeSqujH8Ni40O8ROUUzJcC3TmunWDHKI5Du@vger.kernel.org
X-Gm-Message-State: APuU4Z/sQQkrVotiwnXHjM1iRanee9SWxEbhRWMKFBspfqVQz5BLrEN5
	UXjMYNYzlKNXox2YIfioLKBLencQ+/9lELZeladOHQeQd6IqSEUpEwvZ
X-Gm-Gg: AZFdTZeuYlTZgP/+zngE9jEcIMF9PDMuWpCu1cVUHe3iTxWItn9Io+RN26QTrJTbgHq
	fP0lwweIAWypsbe9ZHrnzBbnYktaIaczR0JqJhxBEa3B5SFwxCr98Be1YMqHVWdJ8HNwCvPfBYb
	XWl8vG3B1ZXHL2rMY2YBhppc2sZGvno1H1S4ZY40nKIVXRxzmy0ycPUouI5jGHej2O9hTQxNykq
	q1AHly094s128DY+QjbLnrtci9mq0275PlNYKCJDo0xqQ49d54qnyuqc7Obp23L3oQwtzM31uJV
	8M2A2tn4/cwzwGVbUn+Vb/SiczFD9M/C+x8ouLzQnmYsBXrlW7P5oixX38TCGzSf5b1XT2MTwAH
	1v7OtHxJsRLdebgEjfp2lTSPyWu5dyy9hUFY7e4aQRsINan+ALDAaqRdzxWfKXQv5NxlRtqwubM
	OVNyoNpk+UOymcPWaqNNTlZGaszhyaucY4P66T5Gfaxd7sCP+AGey8ExmyuH/Yq3PTyQQirNqEI
	HdxaqhdIW/Ztz27Kes46SdpECDKKTWaUHyQTRKysDIgElWbQdlS00FAxvDLs+9W1HL03YZOgAHD
	PA8na33YSwTZM3rd6DVQ27j2gcu3I2bEAHneB5ymJEj+4sqfPA2k2uACCfEPLVOwknvn+sOrCRD
	IGNlF4FglAx1jQjSjClZKgwB4sUBBkPmTQpOdd6k92yxUa2BfrX2SRLgdimhqH5mrjD6lvlUVx+
	+YIvFEG4bAfhE22PzGt7rxCO2+
X-Received: by 2002:a05:690c:a188:b0:8b5:a078:1ce8 with SMTP id 00721157ae682-8b75ead7826mr3567407b3.64.1796951275860;
        Thu, 10 Dec 2026 17:07:55 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:55 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:49 -0500
Subject: [PATCH iwl-next v4 3/4] e1000: attach a CE4100 PHY through phylink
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
Message-Id: <20261210-e1000-phylink-v4-3-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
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
 drivers/net/ethernet/intel/e1000/e1000_hw.c   |  63 +++++++++++++++
 drivers/net/ethernet/intel/e1000/e1000_hw.h   |   2 +
 drivers/net/ethernet/intel/e1000/e1000_main.c | 112 ++++++++++++++++++++++++--
 4 files changed, 172 insertions(+), 6 deletions(-)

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
index f367b87938f1..20130d576d40 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/iopoll.h>
 #include "e1000.h"
 
 static s32 e1000_check_downshift(struct e1000_hw *hw);
@@ -2837,6 +2838,68 @@ static u16 e1000_shift_in_mdi_bits(struct e1000_hw *hw)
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
+	ret = e1000_ce4100_mdio_cmd(hw, ((u32)reg << E1000_MDIC_REG_SHIFT) |
+				    ((u32)addr << E1000_MDIC_PHY_SHIFT) |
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
+	return e1000_ce4100_mdio_cmd(hw, val |
+				     ((u32)reg << E1000_MDIC_REG_SHIFT) |
+				     ((u32)addr << E1000_MDIC_PHY_SHIFT) |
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
index 9151f60e9f8d..3c4f6a097a1a 100644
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
@@ -1347,11 +1423,18 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	/* initialize the wol settings based on the eeprom settings */
 	adapter->wol = adapter->eeprom_wol;
 	device_set_wakeup_enable(&adapter->pdev->dev, adapter->wol);
+	/* phylib keeps a PHY up across suspend only if told of WoL */
+	netdev->ethtool->wol_enabled = adapter->wol &&
+				       device_can_wakeup(&pdev->dev);
 
 	if (hw->mac_type == e1000_ce4100) {
 		err = e1000_phylink_init(adapter);
 		if (err)
 			goto err_phylink;
+
+		err = e1000_mdio_register(adapter);
+		if (err)
+			goto err_phylink;
 	}
 
 	/* Auto detect PHY address */
@@ -1405,6 +1488,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	e1000_phy_hw_reset(hw);
 err_phylink:
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	if (hw->flash_address)
 		iounmap(hw->flash_address);
@@ -1454,6 +1538,7 @@ static void e1000_remove(struct pci_dev *pdev)
 
 	e1000_phy_hw_reset(hw);
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	kfree(adapter->tx_ring);
 	kfree(adapter->rx_ring);
@@ -1552,6 +1637,13 @@ int e1000_open(struct net_device *netdev)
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
@@ -1612,6 +1704,8 @@ int e1000_open(struct net_device *netdev)
 	e1000_free_all_tx_resources(adapter);
 err_setup_tx:
 	e1000_reset(adapter);
+	if (adapter->phylink)
+		phylink_disconnect_phy(adapter->phylink);
 
 	return err;
 }
@@ -1642,8 +1736,10 @@ int e1000_close(struct net_device *netdev)
 	set_bit(__E1000_DOWN, &adapter->flags);
 	clear_bit(__E1000_RESETTING, &adapter->flags);
 
-	if (adapter->phylink)
+	if (adapter->phylink) {
 		phylink_stop(adapter->phylink);
+		phylink_disconnect_phy(adapter->phylink);
+	}
 
 	e1000_down(adapter);
 	e1000_power_down_phy(adapter);
@@ -5420,8 +5516,12 @@ static int e1000_resume(struct device *dev)
 
 	if (netif_running(netdev)) {
 		e1000_up(adapter);
-		if (adapter->phylink)
+		if (adapter->phylink) {
+			/* phylib leaves the PHY's setup to us on resume */
+			if (netdev->phydev && phy_init_hw(netdev->phydev))
+				e_dev_warn("PHY setup failed on resume\n");
 			phylink_resume(adapter->phylink);
+		}
 	}
 	rtnl_unlock();
 

-- 
Git-155)

