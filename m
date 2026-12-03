Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278439;
	b=MAGDxmXXd6bDz7xUSDhkCqSbkRoOjWj8dLbexntNjz6AD1/habvDGFeqh+0UxQh8vDQh
	 FGID/Yh8JSxm6lMBHe7NwdoROTkvrRckRuUUbJAWlgFNQYUVgf/G82+7gwerbLVbVsWkJ
	 YvJ+SSsEQ70nyc9W53AX7Klffew7Qt0m2lbPHYpE+CJHB2ceUFm4/rFcvsjiLDfVD/p8Z
	 whiyC35IxFJQ52Ea8O6cmAwzsSpwqN6Qm4+PIoDs6tJPN+m4vsypi5sVfqPXDhXEj9Wx7
	 FJQuCwmQ6sKO+PFwGWGaFqiouknOaATeCJ4kuiL+pSOO7oXX/20y/6nZzeJOdV/0vdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278439;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fvdTz3MyFg/Ftt/i49alKqetlPP8YLRxx5BcRUo0sBw=;
	b=OSAgz8wnCLOtQ7C7ghX2EsWdfSlx1EI6O9IqxE9FB99GZLpbMZm2uKHJvC94RTqDEkx/
	 EvgNN9d8h48XE/wL50+LSag3dZCcJahxBS7P88PZ88n9djlyxT1wm9rVqTUEuMMNFc87c
	 mYRr11MigCVOB4/mMhp5thGaOxroYPm73iIqnh/da76w9IEs0WBhSQMjAnUF99PoB+5tY
	 pWb0pLrh0Ae/K7VVrRqoN0ZYHyrBMco+hmZ1ZwIWka253NaHLwTrVYuiAYjRZi68pbXxn
	 gFMOKzp1QugZHyAypGK4Yisv+Fvrn112Cf13ftbtzvcFDu0wEUFjtjnZJeD1WJZPh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7193606A6AE
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7193606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94999a08973so1266735585a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:13:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278438; x=1796883238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvdTz3MyFg/Ftt/i49alKqetlPP8YLRxx5BcRUo0sBw=;
        b=lbhCdCJmLEKJ643wWZZari3PXLy1ZH0Jmu73mSvQbInwIN6DeH9ssPeJRU+42bVe1B
         SMJxkXj1UptqWoxyOWkxBWbAwlBNPr4Eih4XT39D8AetsC94jr6/wzMN+HwcRRXF+HUJ
         RZjgGBR8VX6ow/4SegWAeagcfl8SLONy5EzIWsiWukrZYSgbEagcP92VX0Wre8Wq7GgW
         IXsBQo3RvhDsFYgh6LU2aVmjh5zlfZdhXvvsNJcQ99O5uuprxilFlHJ8fVCUs9ICEbBd
         C0kZ01NZUsSQRSmd4hsTr7EhRHj3OPdYfGnfuS7XvcKdBwFPcWGtONET/Uoq82pSrhBD
         LX0Q==
X-Forwarded-Encrypted: i=1; AL+hErHdvmTDt8Wn15UnOwLi6i4LuM6RMmxWnr0DqKb5kZEKrAhOGqos69wjK3gCqREzVVNr6p8W2h4jDo94@vger.kernel.org
X-Gm-Message-State: APuU4Z8BTpCKpcZotry8S7cRsCD1q7iB6mTGUIQFTqjlg2tkuyFvTiNX
	EZB67E1/TsI9GAg1CDaN5pQ3J6JZemXkab+bAHKSnSxUX78hlXP4oBZU
X-Gm-Gg: AZFdTZfno3lUXpdpC1cgVbRxO2oDmcRcTa2Fa2YYb9gTqZwu/9ejB7zDT+fJwwGjdlQ
	hZjnWF1kfg44MVMyhGTXgEG9y6aKaGTsWnnmMvABFimcoETKLu+3y/pcIFkVC1DGVBWMyroS/ah
	Ltr3GAMbfyVajGokSJiASDFwIx7GYPCB6oea9Kif2A2v2LXJL4WeLXs62XvLjJRu0KO6G2R8Ou+
	SwSyp5rLjLcWqDCUv11Bzc1gLSGcabsY/f8+3/ycK43mA95qyGZ6r75KkyH++Ai3ruM8s5Q8oU+
	/o7ty0gxpEVNjDX/Dy7sxJ0rRJmTaITpJkmVadmVvQFam10+dnUG2Sq4aIuJjG+GihHM1F6kbSZ
	vii/ucBVO9n1wgJbWLvRIZMfoxX/AFsJRKRKmixzkOqFXC/ffp3mhngAAKbHcYGMB2t3YzfeIEe
	cdkPdbiUC/VeeVOsTo7hhwhu3LHCyJcQdveAOfGpwrXQsqpHwUBbs1fVbnuLPR+T5kFOcczW+g8
	rpMij6wH9TN6nzzSAaFmLBg8lPLyUYvnFuyqH7YbTLqrBPH8RS3wmBbJXdkGTXOQAnUHnHMun+e
	P6LGdojA8m/kA5YdhY3T08zmxZtymiftACgNHYYdq9oLNujCVpXZ79R+5cR7TERGrTN22VokNom
	1Uh47GsmwrUqkf7vtiZmSsQbWawyNUtVvN0maLZieWDzn8szRiDXcZpsl7u/hCaT4H7AJk1QSEh
	Xr346PqErHYs0X7l2X30KfacIA
X-Received: by 2002:a05:620a:4606:b0:93f:22af:cce7 with SMTP id af79cd13be357-949ba7cbc42mr8041798685a.12.1796278437957;
        Wed, 02 Dec 2026 22:13:57 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:13:57 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 01:13:50 -0500
Subject: [PATCH iwl-next v2 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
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
Message-Id: <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
In-Reply-To: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 1ac21f2c18b8..a8ca9bb95a8e 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

