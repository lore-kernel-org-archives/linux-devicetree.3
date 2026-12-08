Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689417;
	b=k0/xqTe6fTflFNSG0d5XWXTISczGQhHRXVdsHpArJZG2/cSpLdq0X7cch2NtPXKreVgb
	 ZbZlNMIuabWfNJVB0kIQiy6TpQWLs3a0/t8DFEunzHT1hUdES3rKbhzsE/AiDFt77KyiS
	 4CerfDiZ0ae3chk4aUcbzLsTqcOUjyZ8VL7AdTq+F3w/xUeB9lCjqTCie5VMLcCsAOXAC
	 2bxmeC/+GxQygcHHycCRI0RhJxlzX1Ox2EWoL1svbEg9UnMpQHP9wIaBoxu0eIEDIF3k1
	 TPtbPPel6v0ihUJrM/O9+s6W6EE/+aMYpM1dNTCdNTL0jJaLwZa+AHyx1x924qI/Cug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
	b=EldV1EsycutV49TqHNOEB6KpS63wA4kK6d9ZiJfcHdFzMHsxPsOUD9I9+0h+SnwtLmAE
	 dFeX0fPvK135Lo6CI7fl8EycnBSVH1VVKxTipsAP/hEUoZRJXkS6F19AVjeTqZffIU3Dy
	 0jfAtiTefM80Pf5kwSWnR6BWejvTfN5YNxIeBM3JnqXVAe/j2tSW9S52pvGYS+zeu3eOP
	 COoytJIZ/ma4KJM+0qxYmHjSE+U8zAz9LWySHnDeKuK9fpKlheJDM94m6h6eN7hXZxW0C
	 B70wJUg2ABFCQK18glZvfM3T4uKtaDkzaCZd9CRmmVzpMEwEgINeCgsEv2c0rAbFBhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29166606A6AC
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 00:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29166606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949b0d32315so306497685a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:23:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689416; x=1797294216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
        b=x4bM4PDZHZgcStSAvOlObposgwlvvtumJQTUdZwdcMmMZQyWm4ZYxwOZX+W2SRqlSO
         n99KY01wjmnRiybvExhdltFqpnTg+jOWxeSlvunFsMGTCJpQOT+D3xWyXtcm1QVt1OVf
         qk469z/NvoLuH4+Zy9J5siJSkJXmPP9HLVQ/4pC5vTLVgldaJVBu1DCdre8a6g6r0fxg
         y8+9BcFdHHTmOzDyPMAxDoQpldJTR8WQ1GOp/XpSYiQzvkcWnPiv8eLcg7NKgTuumh2J
         Zl9iDDFaOk6FwgDTB6wYUBodT7o+aRvqblyORvkI1wEm/EeM1CA5l5sEtfKm818H4d4s
         up8g==
X-Forwarded-Encrypted: i=1; AL+hErEbuHVlRbD6McZi/HXORiv23kWBsA8UziSSMbaSp9PbUHJPpjiz4nNUKGUbhKuzwZKTQVcHLyeDXNwn@vger.kernel.org
X-Gm-Message-State: APuU4Z90uvtoF0vsHywJ2mLuyVzrrwzojhYcyteHeYf9S4WiF+9FMMXl
	CC4OPNRP7+ELdBM/sfeJQg/ILiwTJBKzTVmk3/dlJ0BMFnaIn18InAMf
X-Gm-Gg: AZFdTZcrfzg5KhnSRfVpc8DY5n0cZQTHk5zun7x1J5vUI+4SJ2bLTkb5gszzxMswy7s
	+H0Pw9uvzBoUmSOhf0TLA98WnRqeABO0AU88aY3g2DIHyUPgsb5DfoR1ev0nZHBaA3iPAVTxuRU
	AgdIqzlNht0JPclsW+sLHQugUGScob183PXSHezXiAbaHOWogM0W1TlTKIl6EBwlL9gfrC4Hanh
	bHlR50V8P/ZX14iWkP882pWPxhMicl0Xb1bzz+BQI9fb/6Wot63t18sU/CKppYL693wjvD6eaic
	Ea3THW98HPV19OeYoatvrIYFE0gHI+cil5ZXHjyN6akxxkbzKpjIoqU6OVTfFivFad/UEIrsG4z
	LuUHaNQrK2T6kKOj+bQM9hRzNva44EnxVPM2COAPJPPyeJ80PkBwWBpiSVEFKv4q0AubjkDaWBR
	Oo3ZjTzs4wgNdiO9zMRw+9o92M2wHwI0kVYb1yM7R6BsYaroE93vTfyZ+6Kpy+bXU99qRBEulnY
	YKKq1mZeDctaEs/FVjTsHKZ9uG5BqOhQNCuf/q+V6cq8bPMV6Ke8KazpSD6WwiCOHiS85fy8cdn
	XCKIKJLI/BAp99tXgMqJxINVhgdQX2bPaoSvdo+RiwFZaA52YKsjM2p6MAAoLEYm6QY3gHiXhdd
	UJWBBiiRhd56twZCAdynR3OxQ3t3Fx5dLl+hF/Cg4zCDlT7ZI0nSJMOqjkVFk2WN+wEc5JCqXq9
	A8mQddWc1ZpmxiMT2QEnvTsj/8ML+kv8pULRVrvQjurnYh
X-Received: by 2002:a05:620a:46a1:b0:94a:70bf:23a4 with SMTP id af79cd13be357-94a82807145mr1801123485a.50.1796689416216;
        Mon, 07 Dec 2026 16:23:36 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:35 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:23 -0500
Subject: [PATCH iwl-next v3 4/4] e1000: disable EEE on a CE4100 PHY under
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
Message-Id: <20261207-e1000-phylink-v3-4-c9976c2047b7@telaak.dev>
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

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 7a23cc77e230..6c8b47f04a32 100644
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

