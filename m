Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405752;
	b=Z50qXGNSvZHeDm0sNmCQ/67Y+ITIwCYKT7KeOcTU0OzYxFcEKYAS2z+Rn1Q3X4CqYOTU
	 LlKeqBA4JfdRHq+sANBj16Ci+LIpBhYec7yxPt38xLoeDr5dgASK+valfSdTvWodrwsZ4
	 1MUgZNWalEnxt7Hzuq9+K1Y095+0SbIhIh1UbxvMBSkrxDM5L3lAcWNJmWpBXmdvBzBSc
	 nZnNYFF0Bs/nqxyPE/VkwTNAj/TG8VmfOa1nQWWGRmHILjCuEMpSQH2/Ni9q1ocG29R92
	 GJ1KAT8xcpFKmPq06zj2fkFsiMMhkhwA1CCSa+//GNO/udWg8dF1hczbb2b9OXLB5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405752;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
	b=3eVe9PJm1otfPa4UES06aMvg9vWXVa/9R2jLkw6wjXtCXDZfIpDJkyOwthzjGFo9ReYU
	 vWH0YDTkxBBWxQ+a1PC+PHh8X130n3GrSVHBhMbgDiXl2tpHF1gdSqtCBxbyc4pDyNuRB
	 qh2C40wp7I2k2B5YKm6De0furFdkNW5hOaipS/F4zzj2PRuf6T7KGuQLtul3w2XSbnTfx
	 ENJYhw5j1aGCd+tkkkVUvDWc0rYf4IkJ6PPGEDf9lmP4BWvKaqMU2LwOoRump53aKGF56
	 GEaguT3gNaZrix3d/5vtFFsFmpjYYVImTxCW+N0SZp8ertDg1mOGa2NBLYt87+jBEXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E659C606A68D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E659C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-924234c90b7so14848986d6.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:22:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405751; x=1798010551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
        b=NV1wHJEkQMkuXuOwp05xGQDGOJ7gTIxYhzw+cNcogHnRfeI/MPOH1geELWWD355MZD
         84fzd/ERB/ZJMf6G9yiGpRik8ZhV6Snn0RKl5VoanjnHS9S+/Q5RO8xLG7T8A24/ri7k
         u/AtfXN3A5a8W5NjPXfuKNrrfxZNA5aqZKfsWUsykkU11qyIuJ7UgPDlKy3zkmqE8/w9
         y6Jtn+N/Ui+3fVMGRP7vKWOII4Zyu1UVRJvBAgEtcFrzJbs4jjKrov8tWZS0xfu6AJft
         lJZ4kvcz2B4MOagVDZHuFkhteGPvqpFBEMISjDqO0mMBfKWAqDTl7rRwwv4prnxywRYi
         3Ukg==
X-Forwarded-Encrypted: i=1; AL+hErEs3LvHZ4VJOuPHOrQeNj3og8WhOOcXn/2toq2qbNNaEswoy/+MxKcxAzubMS030FOSJdp4npqQBaKU@vger.kernel.org
X-Gm-Message-State: AB4q+uFs2/zWh/OaYc8sdWTzl8sPatEMbEjF0UJFFLcYcCDNzcdgXsAQ
	xeusEtmyakJ2WYAL7GEELCVbw+jHdzetI/7EBcYLv9GuXYxGniNDa5Du
X-Gm-Gg: AZFdTZckEAl64NZUBE487s47H3R/cHS1hQrD7W2LNd010lv+ejuas4cQH/YmR150v98
	BZy4Uypd16zEbgCtfcwdtABpYQQSFSLqLoYJBV0G9iPWK2xOwgebCs2WIVZwuRMRy/0igOzA6Sw
	jm9SU+empRkXhD0Y9gH0I5PLrtbPCrAgmL7iiZPruFKWPkaM1i6T8RuaYdNO49XwI8zgW6xdVCH
	RQvvDTov7w1iPY6C0+lWuzj0ZONxGi4zba2P7ciFoH6G8ffTGhNqkfdQ37EFW+BtA+dAyQVBhJ/
	Hir2eKc3Sj5wcsTvPdxtLNpO7iuVuTmBUkU82lfNwd7i6cHlqXUSYHQGvsyiUGThQwgULVTaIYN
	wCL4cM90dREnVk6XBYd6cls+Gij9bchdjaS+J3tk/SGqw+nXVJFaPOSuSgi3Bo82YSmj2j3iFMN
	XVO0QhvGn9iM4gnWNqjXxB+w5I0tw5Me1IIr2ZIeKy9PCUEFVPCK4Yb9bDQAyqf3JYYvWcBCEhV
	jG0ioJNbmXwDfS0debVxyrRYJeZ+N92CaVr2NVs3f21guq6XvqAEprRh3rDtMy6ruKA9YaTE4LQ
	xNaEyVqdRG+UaK9oMqcgZhbLxv8f0tQp3ai9eB9bm3ouT2gWw5GTEHBolAAWauVL+pNBl0c00Tf
	f4OAR6jSxNM8y63eUOhkSz/kzAg2J+WPH7NajPOllMUu6AvJWwDH6TJyK0RfPsc5WkcK6jtVEx5
	BrKDo/DWSHcOTkCcpGabZ7Lhw9eQ/ePfxYD2TsX1vnWYbUQw==
X-Received: by 2002:a05:6214:451c:b0:921:227e:e2d7 with SMTP id 6a1803df08f44-924358a0480mr29904776d6.43.1797405750822;
        Tue, 15 Dec 2026 23:22:30 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:24 -0500
Subject: [PATCH iwl-next v5 4/4] e1000: disable EEE on a CE4100 PHY under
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
Message-Id: <20261216-e1000-phylink-v5-4-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
index e593a3a7ff7f7..bc80a5484ff98 100644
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

