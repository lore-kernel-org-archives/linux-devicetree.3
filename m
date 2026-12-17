Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535534;
	b=dlnLBRibNBh/LqOZSI5HWftVVO4OYRg01QPDsVnU9yd/MIzVC6mG6EsoDmiRKmNtLfqa
	 +mgjcSgsDZt0aI/QKGtiLDyAfvgKvsoCat9dmh7UhkuEdxjcZOD0fqkgbCEK/toM29U8C
	 sklPVra5YY5dlTaWVcEx6P/dRSJfPlv5Xb4BXz/kwpur8uZdTSQ2wX7dwf7fF0BjOihxk
	 /AGOmQk/JL4NwE4SaiN2S5YyR9Ds/qfPfxWwrgxk6YoqwNbO5KK5iB9Y3tJARmFEB4k+e
	 hT857rYGUb7HU0kC8kshau3W40W1Miw8Dif7P4xE9vcFjiTwx6T87cheREJkLbYKqxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535534;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
	b=n96O9osFFSwz3MwMV4RqKhDk/P7Qsuw+K0wKGfXRXQBZFFnih8jmI6NVjOo+TtiADMIr
	 IWqpE4bx++eO00qsjE0FepuzuL7iZrinV0+d5GyhLhzlPd0IeoqAl1J+dtgpBmpq7xue/
	 5gfrQjrSzy4p0rhMbLEh4Xm698YI41lljWAuOdDmywG51qJwO9hRgp+hlIHK/UzvlGmNl
	 yPOj7wskjleJyHsJshzDY1GNH5OudxBNT3QMR0I5fn3rPzBwuyaZp2KiXn5PKiaHDOo81
	 G8iiBLr8uUB5gU5dd54RUYGtL+4hdY8CZSISAtDHLbOsTAqdgdS9gg1flb5HfW3QcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4A606A6AD
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE4A606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so793011a91.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:25:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535533; x=1798140333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=FTzjhqNwKeKgAZxm/zaXZAnjTHtQ8QRDS64FO2N6v4MeIRFusQoknpX1kLnTnb6K5k
         UKpMH6TShTmq564erUpecYkQpSvs6UqnnXM0/B2hbmGLn9vrWWSRXet9L7Izxb9HnpAd
         Kfl2DRvXacPvf+scDIohwyzAPu9vCrvSqhga5KCMk0tA938IZDihbZPJIJtCUbIEGLbD
         WHVISTBqNO+2xYponRScxGQJmoABQCzg+e9QbcBg3CPPsOS/hph4HiK5ZjY9SWlVJTiq
         sJK227sxAwjSaQPQ5TjwOC6omp5yJqyaKA8ww1tYvDwe468tWgX6pgL6QUKobfSEJw2b
         EftA==
X-Forwarded-Encrypted: i=1; AL+hErG0jHnkrq89rF2K210I1pPiecMVxVfZWB91YMXa6BOuokCpH7siAv85PGbFOQATuC2WLB83suxymlXO@vger.kernel.org
X-Gm-Message-State: AB4q+uEJQRIIx11fp4g4BGa/lGAxXD2FylZobnOMDH4+K7cQMqynka7B
	uf5TXqUBkas2cT2cfx7Se6jbZTBSiVSiAcPbGPZ33fM/UfUB6+it+3pRwqL+aBiz2quPv15mW0U
	aKQW+cFTVBIxqD0qN1Vc1B8PozC+/53ryVGdcjVG6vT2GLa7JSwMhPj/X1rxvcL47ZBNja/Zd46
	3zTQ+9Dy+1zY5X9hzsWkEFxm4bDD5muDjo2FmFcHZzEx+IBY86gu9elFNsfZ+xGOIbKMH00WnPu
	c9U1msdFZFtyyqs0Fe6hw==
X-Gm-Gg: AZFdTZc3imKQg96xJbvmRorz10JvlzTid8djWscynM5NYEBa5J9WWKamF4qCneDKNhs
	BsTCiqPbl5YzNDD4nfai/jkOGt8J7cxcaN+S2ViSiOW8VrwitM92GIvdIhvYcS17L4SlaVGb/wm
	yWQYC+61Uoq+CzITka4oSjDJ92IWweoXpaYwd1eBStu+4GyW0mjuaLEMzbKAJrUNAZvfXIENqM/
	WpeRTvE5j1iaiDHIXHv3qJLYbdbJJhMWb0MSPHKtq7LqLTUhZjkEaSXSAZPiAWmQT2ZmPrd5ul4
	dqHnD0ZIle0G0DbBmsY0eqhTUnp7aAL62ZAj+W5b3RpAa+vBfGqXmzp/rniFxj9+ir2GSF6EVpK
	t3V1dhi4j+Zu6ib0tnm9e8ihq6rm3vyQU5bP/mNs2KgCIJ8IqTCveRpW4ItIO7MNS4+1GPhoDWU
	QcQocaydvh+pG7X3NHIp0aVcOi0qC3feArkfjcVct5e8Vk9iZ5WIg=
X-Received: by 2002:a17:90b:4f87:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b9700071f4mr1538332a91.7.1797535533466;
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b935089c5dsm3978385a91.3.2026.12.17.11.25.33
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so184240185a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535532; x=1798140332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=ONaFETyD7SMkdSYDlspYwIZKikTwMMOUuGhbe70vM8XwGEoAgURQThaYsUCeF/vxo7
         KZlgfA1B4RlcmmZ9eHZH3j4kJXzQhloZLO56X7vhaA3Ar2c8PznurRsIwVLrIQtq8Nue
         HSu42MGbUtKWU6v53coJwKV5duCD9AnIgv3RI=
X-Forwarded-Encrypted: i=1; AL+hErGduuv0GpIB84MjsRFZgWtYSliqL3Bq5gHRmFnMgG6YJbQuic10fNkpsOveibIoBiAwmoJuG1KVtBRg@vger.kernel.org
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837184785a.23.1797535531812;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837179085a.23.1797535531125;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 5/8] net: bridge: allow RCU readers of the port STP state
Date: Thu, 17 Dec 2026 11:24:54 -0800
Message-ID: <20261217192457.2164510-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The FA flowtable worker inspects bridge port state under RCU rather than
RTNL. Prepare the bridge accessor before introducing that caller.

Use br_port_get_rtnl_rcu() to accept either lock, read the state with
READ_ONCE(), and pair that read with WRITE_ONCE() in br_set_state().
Keep existing RTNL callers working and avoid taking RTNL from the
asynchronous flowtable offload worker.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase without changing the bridge STP accessor implementation.

Changes in v3:
  - Split the RCU STP accessor preparation out of v2 patch 3 and place it
    before its FA caller. Pair READ_ONCE() with WRITE_ONCE() in
    br_set_state(), as requested by Nikolay Aleksandrov.

 net/bridge/br_stp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f1557..e704d74e4f2b0 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -42,7 +42,7 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	if (test_bit(BR_MRP_AWARE_BIT, &p->flags))
 		return;
 
-	p->state = state;
+	WRITE_ONCE(p->state, state);
 	if (br_opt_get(p->br, BROPT_MST_ENABLED)) {
 		err = br_mst_set_state(p, 0, state, NULL);
 		if (err)
@@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	}
 }
 
+/* Caller holds RTNL or RCU. */
 u8 br_port_get_stp_state(const struct net_device *dev)
 {
 	struct net_bridge_port *p;
 
-	ASSERT_RTNL();
-
-	p = br_port_get_rtnl(dev);
+	p = br_port_get_rtnl_rcu(dev);
 	if (!p)
 		return BR_STATE_DISABLED;
 
-	return p->state;
+	return READ_ONCE(p->state);
 }
 EXPORT_SYMBOL_GPL(br_port_get_stp_state);
 
