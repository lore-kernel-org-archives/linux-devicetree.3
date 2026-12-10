Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911498;
	b=BE5jf9QWzNMKGjxrfNJvgeEJAmT9cPNLNMHPMFt4sFBQNKF0DTNl5SaQCVOAru10kJE2
	 nFyWFv+W5lMk9nUDK4xCaL4Cd4qnZqmq4FycdKPE6/Cin3Z86J1leb+TXunWmZ/c+R3p+
	 m1Z1+pU6ufkNphqGQj3CKIdudH3/y+p47WWmWa61Vu2Tem+Tc7uyz52MztgJGjr6SydHp
	 z43/FSmU2BdxdGPeJPY+QVY7iIehKmWI4bKCSPSp4x2RNHsQc5bsDvXCwurl2Yenfe3R2
	 xGa84bjKegN9E15kSvdYMA5jcPnDwZwxAxD7C+Zq7YFq7pMR1s0YCf1QLFMGQsXO1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nFNLCYN14ud6/2Tb3MXp9HA0KKLK/KYXArq67pDv7tc=;
	b=rKjDr6ynfdNeO9h4HU+7HDyDsNfBCOA+UcMoo58Bz2b1yzU0TCYRLzG6qKCERxU0o28s
	 QPi0dGVGng8k2SqMxZgMVYodfV9m0+hxjNvJ5RsevWUcTm8sK8ZtQQ6Yr7IFkku0hhoPr
	 sjkOCTeUAv2chURWF60ZihiTDzrahGkfR/qPPCqmzTtMRLyNf/D0HEzmh+AY0h3nyEww0
	 +M6UDq2pTlMDTCK/sQrVAHdZNS+lH1t6H7D/+zfwgq8Jw8BeKMtCcgOsEQQenhQTkNBnL
	 ebVIeB5YKwv9W/znbB38z7oVD9Ax1ZN6YhOgWOz67k8Mm+rvVYvjyp1LtuY5ohbCpKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+dUYitu;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E2160A5BCE
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E2160A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+dUYitu
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1339976f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911496; x=1797516296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFNLCYN14ud6/2Tb3MXp9HA0KKLK/KYXArq67pDv7tc=;
        b=B+dUYitu0UTbQo/kyxlNuGU4qLJ+qKaUJ5x5UPBi6+nXvVvnxUtRlGQZaxFXBMvHyW
         Ol04UiZzO6/wKB9hSyb0JiUi3m/HG8702+cbs3uKJB3wCUSAy9VSsgj0lMdVk0hbd1Re
         xuz49wNr1bzlD/0+Prb6o5+FscA2D6cT2n7dNYG4Lot7M1iwwgT5D8pj6TbNupJz8YLk
         cBBDC1xiB5izSEmXIFgbryDXYrgW326/iuowzp7Jr8q3SZ4Grp69pzyKFhfQMTdASCrb
         DFXMtz1tckvRvBBZYzksfOVVwmWIDWpkzA9S/IrsG19FtSGu6unxCff+9G9FV8XnDTJL
         CJPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911496; x=1797516296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFNLCYN14ud6/2Tb3MXp9HA0KKLK/KYXArq67pDv7tc=;
        b=Qf8LfawmAfPo9a6nivoI6WvdmdPJAJK5G+0k/rAC647YzRdphWmTyB/vb2bBIQHTH0
         jddGIYmffuiKjkfSmkQ/B31oLO6LQIZjDhS5eOhAYJ/8R5HpkQxO6trfSPQbhsjPBfmz
         WdibUBJHRcaHhpGN2HXI3brvDHrZlyTLAJKSN01gT5nVr9gU6aMJKYS4Io8Y6PkB5D6X
         eKMof+fyrKSw6e5madrhoxAArRg31UYdwI4s7RAh6BQAslOPbAlOwmf36myb28xLm5js
         ExpdXDAx3uJo3CrzG2pW+Jz4MQ7HKBHrR6bHHydoFjhklX8WVr/+8FZVAZYsrjAUcMEu
         aXRg==
X-Forwarded-Encrypted: i=1; AL+hErFuPabCYrUMc//mErWhk8pY8w6IBJ+yQUQXwNbgiqGfstiFX0KQ33J4RpfEuxL3RsASHw6jqLZgUa9K@vger.kernel.org
X-Gm-Message-State: APuU4Z9oRhZkA694m0gdAh55HM4qECCW9iVBL7E32pxqBVKnFF6xy84e
	S+j3nF44Y0jO1VRO+fOKTKc66LruT1RVlMdiQuvqZBZWTStR1dOXirLF
X-Gm-Gg: AZFdTZfcmO4123N9GLYgs3YdTK9EINDz9/0n44bWW1+0biONLshK5fJujpvCUbjCBTz
	rgA1OKB3oTTAenK2xIM8pbFiDe+FMXrVgEJbYNAQ9Wj92DU2bpeq+pcccf7E/ym45gMAxpt9ae6
	DSDb13PfGaNUOvk63oqdeW0c3BRmS8NMuZDMTSFqXOzTDA8shE3Y6BgO8JIO1FMlWW7Q/tWnj1L
	BcvznyioebMzgw7G5panQ36hL/FmW16+izxtaV4KROGBv6v/cGSEKNhkrSJjiQ5gQrNXbjOgep7
	byokuCcLM1I6ReMGBhAiTpjoDgQhzK1D0DQTURGXRf6wRgbORftSVa/Sb4NVN6B7+E1GzgChu0p
	Rp6hjwzyl1LIppCWhp5zAqkXf8HshQoXosgqoyNli9I2G1ZC9brc8q3EZYk6GLRcYxl4ngpfT0Z
	CrL1uWUkohDuzyK7jpkoSyiOBTjlPDhutW4+PhukR4CySLeHV/4r0vWti/az3aAglpbHwU/wojj
	jZNc7+svBSBKC5vQjAeO4a+7DV6Y4HChvZ0CxOrRh1tTHWN/8/cxVBiG9U8u54xC+Ek/m0Cwq1F
	fQDHOw2RbtToqTIE8VICfi+HctxAKTbVCgNswxCH/ly3dcIxckEoXcJ6u+zMyVoW2QIhtSFCxE+
	haruC4V+YF7qNseWc74VkKC22oXHjvv59/A==
X-Received: by 2002:a05:600c:c096:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc0ed36f93mr89309545e9.29.1796911495953;
        Thu, 10 Dec 2026 06:04:55 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:55 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:26 +0100
Subject: [PATCH net-next v26 09/15] net: phylink: support late PCS provider
 attach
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
Message-Id: <20261210-phylink-generic-pcs-v26-9-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8188; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=pqhzLHbQBB29NeamBfWs1FUetmZ0IV5cF8LXANjE480=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFx1jpF/IAjX/nERFAvxOZ68JdMOVEVzIbME
 U7rEG6Za1aJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 1/3VCACa9R0ycMoQJl+f0xnDlWwQWnN+Xk0lMbzYVPfXI0TJSb5dlS1/I2nkV6sDXeFwsIxPKIk
 rMRkcuhqvj75MS9D0cMmwTmHTB4MXHJXQa/K0vKxLlqiqyrLEorSPEVu7+BggW1xIFxaD+YbDGX
 AzpdsfSZW5Fsl8BPvgTPm9iLT5nXwWoI/X8dkN1dNGAOJpVYk60EyQwTT6rizlcJzZ4mI5+UqpA
 iDh8LAV32Qyz1d+qeSRtgLEij4i4ZREiiBuCCOFDufNzZ06NqCmRHHsBUNifUKY7OcOBLFQa0sx
 nOSzZoqYVFx7vIk/QWCUcUnxUYzNc8OI1A1jU+rwPKjX/f9T
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Add support for late PCS provider attachment to a phylink instance. Add
FWNODE_PCS_PROVIDER_ADD to handle the case where a PCS provider becomes
available after a phylink instance has been created.

The PCS notifier emits FWNODE_PCS_PROVIDER_ADD after registering a provider
and releasing the provider mutex. Call fwnode_pcs_add_provider() and its
devm variant with RTNL unlocked since the notifier can take RTNL.

On the add event, refresh the phylink PCS list through
fill_available_pcs(). Attach newly available PCS to the phylink instance
and refresh supported_interfaces and link capabilities when the list
changes. If the PCS list changes during creation, finish any pending
capability updates and SFP retries at the end of phylink_create().

Defer optical SFP insertion with -EAGAIN when none of the module's
interfaces is currently usable and at least one requires a PCS. Retry
deferred insertion when a PCS is added to the phylink instance.

If major_config_failed is set on a running instance, the next phylink
resolve retries interface configuration and reevaluates the autonegotiation
mode for the selected PCS. A follow-up resolve checks the link state with
the new configuration, allowing a link torn down by PCS removal to come
back up.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/pcs.c            |  4 +++
 drivers/net/phy/phylink.c        | 64 +++++++++++++++++++++++++++++++++++-----
 include/linux/pcs/pcs-provider.h |  4 +++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index bddb08adcbac..b18ced144c22 100644
--- a/drivers/net/pcs/pcs.c
+++ b/drivers/net/pcs/pcs.c
@@ -71,6 +71,10 @@ fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
 
 	mutex_unlock(&fwnode_pcs_mutex);
 
+	blocking_notifier_call_chain(&fwnode_pcs_notify_list,
+				     FWNODE_PCS_PROVIDER_ADD,
+				     pp);
+
 	pr_debug("Added pcs provider from %pfwf\n", fwnode);
 
 	return pp;
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 10484b865499..0991f0f718c7 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2720,6 +2720,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
 	return true;
 }
 
+static void phylink_sfp_retry_module(struct phylink *pl)
+{
+	struct sfp_bus *bus;
+
+	ASSERT_RTNL();
+
+	if (!pl->netdev)
+		return;
+
+	/* The SFP callbacks publish the attached bus under RTNL */
+	bus = pl->netdev->sfp_bus;
+	if (bus && bus == pl->sfp_bus)
+		sfp_upstream_retry_module(bus);
+}
+
 static int phylink_update_pcs(struct phylink *pl, bool rescan)
 {
 	struct phylink_config *config = pl->config;
@@ -2729,6 +2744,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2744,7 +2760,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2788,10 +2806,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	}
 
 	mutex_unlock(&pl->state_mutex);
-	if (rescan) {
+	if (resolve) {
 		if (phydev)
 			mutex_unlock(&phydev->lock);
 		mutex_unlock(&pl->phydev_mutex);
+		if (rescan && added && ret > 0)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
 	}
 
@@ -2861,13 +2881,15 @@ static int pcs_provider_notify(struct notifier_block *self,
 	bool skip;
 	int ret;
 
-	if (val != FWNODE_PCS_PROVIDER_DEL)
+	if (val != FWNODE_PCS_PROVIDER_ADD &&
+	    val != FWNODE_PCS_PROVIDER_DEL)
 		return NOTIFY_DONE;
 
 	mutex_lock(&pl->pcs_list_mutex);
 	mutex_lock(&pl->state_mutex);
 	skip = pl->pcs_state == PCS_STATE_DETACHING ||
-		 !phylink_has_provider_pcs(pl, provider);
+	       (val == FWNODE_PCS_PROVIDER_DEL &&
+		!phylink_has_provider_pcs(pl, provider));
 	mutex_unlock(&pl->state_mutex);
 
 	if (skip) {
@@ -2885,7 +2907,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2898,6 +2921,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2908,7 +2932,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending)
 		phylink_update_capabilities(pl, &pl->link_config);
 	pl->pcs_state = PCS_STATE_DOWN;
 
@@ -2916,8 +2941,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 	if (phy)
 		mutex_unlock(&phy->lock);
 	mutex_unlock(&pl->phydev_mutex);
-	if (pl->sfp_bus)
+	if (pl->sfp_bus) {
+		if (pending)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
+	}
 }
 
 static void phylink_detach_pcss(struct phylink *pl)
@@ -4964,6 +4992,7 @@ static int phylink_sfp_module_insert(void *upstream,
 {
 	const struct sfp_module_caps *caps;
 	struct phylink *pl = upstream;
+	bool defer = false;
 
 	ASSERT_RTNL();
 
@@ -4973,11 +5002,30 @@ static int phylink_sfp_module_insert(void *upstream,
 	phylink_sfp_clear_capabilities(pl);
 	/* Start each module with a fresh advertisement. */
 	linkmode_zero(pl->user_disabled_advertising);
+
+	if (!bitmap_intersects(caps->interfaces, pl->supported_interfaces,
+			       PHY_INTERFACE_MODE_MAX)) {
+		bool needs_pcs;
+
+		needs_pcs = bitmap_intersects(caps->interfaces,
+					      pl->config->pcs_interfaces,
+					      PHY_INTERFACE_MODE_MAX);
+
+		/* A late PCS may provide the module's only usable interface. */
+		if (needs_pcs)
+			defer = list_count_nodes(&pl->pcs_list) <
+				pl->config->num_possible_pcs;
+	}
+
 	/* Keep interface selection available while waiting for PHY probing. */
-	if (caps->may_have_phy)
+	if (!defer && caps->may_have_phy)
 		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+
 	mutex_unlock(&pl->state_mutex);
 
+	if (defer)
+		return -EAGAIN;
+
 	pl->sfp_may_have_phy = caps->may_have_phy;
 	pl->sfp_port = caps->port;
 
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
index 368c8bb1fd1a..78849209b1d1 100644
--- a/include/linux/pcs/pcs-provider.h
+++ b/include/linux/pcs/pcs-provider.h
@@ -35,6 +35,8 @@ struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspe
  * A PCS object belongs to one provider and must remain valid until that
  * provider is removed.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
@@ -76,6 +78,8 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
  * the PCS hardware inaccessible, use fwnode_pcs_add_provider() and call
  * fwnode_pcs_del_provider() before shutting down the hardware.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
index 67664b747842..ab327fbece07 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -6,6 +6,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 

-- 
2.55.0

