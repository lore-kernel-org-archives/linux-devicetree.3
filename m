Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204063;
	b=s+8j8f6tuO2HvIdgtcN9dKFTb8iXTBfuFmlMHcfoKcSCjuCklun2sQIM6YQtQGKl6Tr/
	 7zPLI66/Rxcp83CGnxRg48Q2908TNOkSvOIW4VIilV0AHiov16J4MxnVjTbId4JB6TPK0
	 XNMN3H0gBcr6nzF26wLEKfL1J1n3cYujKj7rUAUhuWxq+j6mz7r2Vgj39nkj007XHXR4m
	 s/+hYF8hSvi/rrRF8XIktzf9+vnx1raKOQprFcjOwg26i1RzxNVaxD9f57GvdXTzSvXuK
	 XOKHBaF16ez2QAxdUPP1jyh4swlfsFtsEuexWctTENeWGdWsNEIr6eMe1fSs0aRGG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0PGnyP/+jE2q9PopFSsnYebnEzoWs7jK3x/nqZCVizk=;
	b=2S96REDXFgp1QPjNobBFhVBpbdYazfXLf8GU2k+8XSLC2Yvp3vZ029ub9d1FtrcDKHEU
	 ZUvcFViHnvPEuO1qYvvMWn6m9gfNZ+PLsTWD4Odjf9SXg4MjiA8UU3hUd0F0gZ0g5n6S+
	 /ZkAfvK5VUpVlDbq/s9dLN1KjDLAt6LZd9w1mtgSy0oves1kAfICudk8sQSLL6kQy3bbx
	 Lj2nUPIzz9f0OISBu5h6DKva3dH0KZhaQz5uNQnq8TUeFNnlkaBuKV+ai6/IKcc7dxuEi
	 GLIhn4gCeKZDsJbiOyY7rNoYtDFL2Eum1jcndSAnfuEiyOFAlR1jmyojHj7HGM6nkzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV46WghT;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26604606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26604606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV46WghT
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dee593f18so12207817f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204062; x=1796808862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0PGnyP/+jE2q9PopFSsnYebnEzoWs7jK3x/nqZCVizk=;
        b=BV46WghTViLzrt6SYy+GYvdPs2E2W3SbIWv1Psc/fhK2Abtqc92T7vHn0o8IhmIVUv
         BLv+dxlGyG8djFdxh79KRAjxUshCwGGdj0saQ3ary7qMvfSqPapmDhIabhz4/2kvv+nx
         Wzb9KEVwbAddTqFgazbWKgwhVhdXFb1QXKOBdgecNeNOI89fWd4sQpaNGUdG9Fu9rhPr
         bAnBbuvCe5db3cRXW+wsuEx7ihwghmvwZRbZDb278om5G+PDlD3SdU21f9nc9DRJPkWN
         BJfuxGWMPcAoys3Fe33b1diYHxr1ndbDrYKw/8WrFBbx7YiDL6R0BG/qwWcXURhBDFzM
         v+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204062; x=1796808862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0PGnyP/+jE2q9PopFSsnYebnEzoWs7jK3x/nqZCVizk=;
        b=JmpSnZ3/cSIuztJ8z6LKVN9v8/0lFf7ftqDR9VXr6jIZ6Wvwr0Up6mQA+PSYeadRf9
         D06B5zCV7HCrr9ruaSpDXTAMGP5qCGDEGX9KBeeQq8+AMx/8ZhncrlOXQHqTX0CU7Jrj
         Ijt7AtGytgJZE3ZO0xgxCp9Ts1RKmODx5nxZXcGjAKjKLTJdhpxozAUXNcm9B3EUrTNA
         7KPKtwX5G7M0eB8R2DY1d3x/8WsVhq+h9uiLdElFLB9CbtpY6O0ZOtrNxzaU54BiHyVq
         re+9UsE4FtLo5+tiViiSSWay0e+wqEyjNSmJ5580SGbUgIm9YNSS1wvzZOUuIfMz+AZf
         wSYA==
X-Forwarded-Encrypted: i=1; AL+hErHwSKCVdWxjlrPqinT3rDA8lR8ARGeNo2C23ks8m/9+qdIBd8gTKvOm9C6aCvM2PJ3K3hbSf4fwo/Br@vger.kernel.org
X-Gm-Message-State: APuU4Z+nPSyfJ66wuHYSWODUf8Tx+bZcJiVRN7+VupTVG1T04dyM5HzC
	2Ija6Z+lA+1laEWL+E7DQBv+wEOrfHelHySS3QNsRyO2DrKjA+S/oQlwNr6Ge7eq1As=
X-Gm-Gg: AZFdTZf62vugdfQqgKUIsXLDDVBunShUBAFVe2HlV36COJeIyV8L670KTouD2Ai5Vm7
	RS2mR8b55ouIh9nKYOP6zrP55WSM26zdhpFUTyW6HVXp5PeGCVlWBcROZSsVVyCxntUcevYf3lO
	taDmaFcZC5cQ9BKf+/NEKQh4MIO1EZKcy5m0SVzL/PgE2Smm5lGg9SeSSJRO58yGiN5hCtwH8l7
	OFBJCkrmM/gAslTfv8QkKxrbsO1kiHc9x7UlV6x/rp+0HB+aJGDgxZ0f6v93/S2X+LmlWs5HZxn
	xSEJSgGRhVNCQyA6Z6L0cekrmien0wguDJGob7pXeKNtrvB/01YY2ByfnljWuC9zM85f8NnaIsK
	pmF49hoi/t0/AioU6nfCReMBgdr0xsMTCWJRFz8vK4LeL7zAL0yJu2OohTV/phNpzZpYelHokHb
	AqP3LPEfeQB7VXzZB1kBvQIwVhatoexGKIL9QBLqv/AYwpvcXH1Z73xtQXiVQ/GvXfqkd4htQjS
	GWs/9D+R+rsV6rKTjrle4dAYWO4lBrXgOhFmZnSZr68w6pUJUlXw3Jvc1pqKeTGkbe8o8niH2+a
	a0HDS+zF+ZyNOyQe4ctAelFmC83Y5D+sT8FrS1e+X5exQL2wXxpWEno0d1M2v6MTfP96LFgX//V
	P0PCYEdjTnTUBtB3WUgtiNg6LUYlLG4yY9FDrHFIKI0sr0IGmvDqMNJezxIORDyp06TwiuirhVa
	jxCAuPcwm3gaWeXzhH4/RI
X-Received: by 2002:a5d:5d0d:0:b0:4b7:66fb:b098 with SMTP id ffacd0b85a97d-4b766fbb5abmr59189117f8f.20.1796204061515;
        Wed, 02 Dec 2026 01:34:21 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:21 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 14/15] net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
Date: Wed,  2 Dec 2026 09:33:55 +0000
Message-ID: <20261202093357.15693-15-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The RZ/T2H and RZ/N2H hardware manual requires
COMMAND_CONFIG_Pn.TX_ENA to remain set. Clearing this bit during
link-down handling or indirectly through CMD_CFG.SW_RESET during
setup violates this restriction.

Keep the MAC TX enable bit set and use PORT_ENA.TXENA to gate port
transmission instead. During setup, explicitly set TX_ENA while
disabling RX_ENA, so the invariant does not depend on the hardware
reset value. Account for both the administrative/STP state and link
state when updating PORT_ENA.TXENA, so that a link-up event does not
re-enable transmission on a port blocked by STP. Keep the CPU port
independent of link state.

Avoid CMD_CFG.SW_RESET during setup, as it also clears TX_ENA.
Since SW_RESET is also responsible for clearing the statistics
counters, pulse the switch reset line during probe to ensure the
hardware starts from a clean state.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Added comment about TX_ENA being kept set on RZ/T2H
    of patches
  - In a5psw_setup, explicitly set TX_ENA while disabling RX_ENA
v5: https://lore.kernel.org/all/20261120002549.1908299-23-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 87 +++++++++++++++++++++++++++++++-----
 drivers/net/dsa/rzn1_a5psw.h |  8 ++++
 2 files changed, 83 insertions(+), 12 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 03d7f928e3e6..e4fd4425f52e 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -133,11 +133,20 @@ static void a5psw_set_learncount(struct a5psw *a5psw, u32 mode)
 			 FIELD_PREP(A5PSW_LK_LEARNCOUNT_MODE, mode));
 }
 
-static void a5psw_port_tx_enable(struct a5psw *a5psw, int port, bool enable)
+/* Must be called with reg_lock held */
+static void a5psw_port_tx_update(struct a5psw *a5psw, int port)
 {
 	u32 mask = A5PSW_PORT_ENA_TX(port);
-	u32 reg = enable ? mask : 0;
+	u32 reg;
 
+	reg = a5psw_reg_readl(a5psw, A5PSW_PORT_ENA) & ~mask;
+	if (a5psw->tx_allowed & a5psw->link_up & BIT(port))
+		reg |= mask;
+	a5psw_reg_writel(a5psw, A5PSW_PORT_ENA, reg);
+}
+
+static void a5psw_port_tx_enable(struct a5psw *a5psw, int port, bool enable)
+{
 	/* Even though the port TX is disabled through TXENA bit in the
 	 * PORT_ENA register, it can still send BPDUs. This depends on the tag
 	 * configuration added when sending packets from the CPU port to the
@@ -146,18 +155,38 @@ static void a5psw_port_tx_enable(struct a5psw *a5psw, int port, bool enable)
 	 * This allows to implement STP support when ports are in a state where
 	 * forwarding traffic should be stopped but BPDUs should still be sent.
 	 */
-	a5psw_reg_rmw(a5psw, A5PSW_PORT_ENA, mask, reg);
+	spin_lock(&a5psw->reg_lock);
+
+	if (enable)
+		a5psw->tx_allowed |= BIT(port);
+	else
+		a5psw->tx_allowed &= ~BIT(port);
+
+	a5psw_port_tx_update(a5psw, port);
+
+	spin_unlock(&a5psw->reg_lock);
 }
 
-static void a5psw_port_enable_set(struct a5psw *a5psw, int port, bool enable)
+static void a5psw_port_link_set(struct a5psw *a5psw, int port, bool up)
 {
-	u32 port_ena = 0;
+	spin_lock(&a5psw->reg_lock);
 
-	if (enable)
-		port_ena |= A5PSW_PORT_ENA_TX_RX(port);
+	if (up)
+		a5psw->link_up |= BIT(port);
+	else
+		a5psw->link_up &= ~BIT(port);
+
+	a5psw_port_tx_update(a5psw, port);
 
-	a5psw_reg_rmw(a5psw, A5PSW_PORT_ENA, A5PSW_PORT_ENA_TX_RX(port),
-		      port_ena);
+	spin_unlock(&a5psw->reg_lock);
+}
+
+static void a5psw_port_enable_set(struct a5psw *a5psw, int port, bool enable)
+{
+	u32 rx_mask = BIT(port + A5PSW_PORT_ENA_RX_SHIFT);
+
+	a5psw_reg_rmw(a5psw, A5PSW_PORT_ENA, rx_mask, enable ? rx_mask : 0);
+	a5psw_port_tx_enable(a5psw, port, enable);
 }
 
 static int a5psw_lk_execute_ctrl(struct a5psw *a5psw, u32 *ctrl)
@@ -283,6 +312,15 @@ static void a5psw_phylink_mac_link_down(struct phylink_config *config,
 	int port = dp->index;
 	u32 cmd_cfg;
 
+	if (a5psw->of_data->keep_mac_tx_enabled) {
+		if (dsa_port_is_user(dp))
+			a5psw_port_link_set(a5psw, port, false);
+
+		a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
+			      A5PSW_CMD_CFG_RX_ENA, 0);
+		return;
+	}
+
 	cmd_cfg = a5psw_reg_readl(a5psw, A5PSW_CMD_CFG(port));
 	cmd_cfg &= ~(A5PSW_CMD_CFG_RX_ENA | A5PSW_CMD_CFG_TX_ENA);
 	a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port), cmd_cfg);
@@ -312,6 +350,9 @@ static void a5psw_phylink_mac_link_up(struct phylink_config *config,
 		cmd_cfg &= ~A5PSW_CMD_CFG_PAUSE_IGNORE;
 
 	a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(dp->index), cmd_cfg);
+
+	if (a5psw->of_data->keep_mac_tx_enabled && dsa_port_is_user(dp))
+		a5psw_port_link_set(a5psw, dp->index, true);
 }
 
 static int a5psw_set_ageing_time(struct dsa_switch *ds, unsigned int msecs)
@@ -993,9 +1034,24 @@ static int a5psw_setup(struct dsa_switch *ds)
 	dsa_switch_for_each_port(dp, ds) {
 		port = dp->index;
 
-		/* Reset the port */
-		a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
-				 A5PSW_CMD_CFG_SW_RESET);
+		/* Gate TX on link state only for user ports */
+		if (!a5psw->of_data->keep_mac_tx_enabled || !dsa_port_is_user(dp))
+			a5psw->link_up |= BIT(port);
+
+		/*
+		 * Writing CMD_CFG = SW_RESET also writes TX_ENA as 0, which
+		 * must never happen on some SoCs. Their switch is reset through
+		 * its reset line in probe, so the statistics are already
+		 * cleared; only disable the MAC receive path and make sure
+		 * TX_ENA is set.
+		 */
+		if (a5psw->of_data->keep_mac_tx_enabled)
+			a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
+				      A5PSW_CMD_CFG_RX_ENA | A5PSW_CMD_CFG_TX_ENA,
+				      A5PSW_CMD_CFG_TX_ENA);
+		else
+			a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
+					 A5PSW_CMD_CFG_SW_RESET);
 
 		/* Enable only CPU port */
 		a5psw_port_enable_set(a5psw, port, dsa_port_is_cpu(dp));
@@ -1293,6 +1349,13 @@ static int a5psw_probe(struct platform_device *pdev)
 		goto free_pcs;
 	}
 
+	/* The bootloader may have used the switch, start from reset state */
+	ret = reset_control_reset(reset);
+	if (ret) {
+		dev_err(dev, "Failed to reset switch: %d\n", ret);
+		goto free_pcs;
+	}
+
 	mdio = of_get_available_child_by_name(dev->of_node, "mdio");
 	if (mdio) {
 		ret = a5psw_probe_mdio(a5psw, mdio);
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index fd523fe7bf47..3ff76c32e5a4 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -240,6 +240,9 @@ union lk_data {
  * @vlan_res_vlanid: VLANID field mask of the VLAN_RES registers
  * @vlan_res_portmask: PORTMASK field mask of the VLAN_RES registers
  * @lk_table_entries: Number of entries in the lookup table (power of 2)
+ * @keep_mac_tx_enabled: The MAC transmit path (CMD_CFG.TX_ENA) must never be
+ *   disabled, so ports are not reset with CMD_CFG.SW_RESET. Port transmission
+ *   is instead gated through PORT_ENA on link down.
  */
 struct a5psw_of_data {
 	unsigned int nports;
@@ -252,6 +255,7 @@ struct a5psw_of_data {
 	u32 vlan_res_vlanid;
 	u32 vlan_res_portmask;
 	unsigned int lk_table_entries;
+	bool keep_mac_tx_enabled;
 };
 
 /**
@@ -268,6 +272,8 @@ struct a5psw_of_data {
  * @stats_lock: lock to access statistics (shared HI counter)
  * @lk_lock: Lock for the lookup table
  * @reg_lock: Lock for register read-modify-write operation
+ * @tx_allowed: Mask of ports with TX allowed by the port and STP state
+ * @link_up: Mask of ports whose link is up, or which are not link gated
  * @bridged_ports: Mask of ports that are bridged and should be flooded
  * @br_dev: Bridge net device
  */
@@ -282,6 +288,8 @@ struct a5psw {
 	struct dsa_switch ds;
 	struct mutex lk_lock;
 	spinlock_t reg_lock;
+	u32 tx_allowed;
+	u32 link_up;
 	u32 bridged_ports;
 	struct net_device *br_dev;
 };
-- 
2.56.1

