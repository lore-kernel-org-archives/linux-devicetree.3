Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848483;
	b=Qyn+/Z8cUkBbe68vqwOuR4HReTLFV9E+zC+IY9z4FbP6QwzhyXG4KnMLu4wHb3tTU1Si
	 sw0rK3c2zUeHV0h2oydJMPgD9I7r7G3s4Jloucw4mt4Fpv15gAkhrBP1hDNvcCgkNJh4w
	 TsvTojEdVWAOfGjdxxg+yQiKXhPaSmY4Iz8/sTqUZQgcklrVKGUqrgM/HJhQ0DVx4uqqR
	 xeG82VG6cHAi9lX90eUm5d216QV39Xj3M4R/PufPIXpO84PMbxyXJw4S2110vp/WpBC5A
	 UhNbMplASwCJXYOniCHzbZqn3tczCi5IJRebFfiqH/Aqgq8XSXMmVTmVvDHUYXOJMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848483;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
	b=jqskkkBgPXN+HlPdHcLjNEU6vw2NKbA2tEvh70U5LtnGm9KrU2qsJr2SzrGDj6smXGki
	 +HuHPkIl1TKWfgKikGmw8aUTEX2QLdUN1NZUAD8WTQWwkQAKErQnYhDGdiyiBMD6NY8n4
	 zD7diqoTK1D9OSNSOKV3ZTOqoIXRH0PQdhpZ18w2bEAC7JaNgFW8GMu9WuJGg+IwbjS8h
	 MitWi3NcZ1qzYlAXHbIDw83PinWrv/+rd7hF9v/wfoW6imXGhRGsz/xNJNTijaG3jzcoN
	 UBjj7ZvLK5NWJTSt9Z7yQ6+aFY0MCIZBBXQJIKb9WaxVLZN8q1b5p4x2+6E68bSEmsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6207606A696
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6207606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso670159a91.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848482; x=1797453282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=F/6j7rGPl3+K1x5DtpWFMmekxTADWyVSRN3zo+O+hMNQgFu26JH/nW+SwN0vE0wFsj
         goHG5UBWdczrVufZLhbdy0tA9qEphRTWwVoDWdspduLaJ5LJss/YC9bH/LplTErTkk2G
         ZKMHFS86xhiAoYsWtRxAn7x5DEu4LoSCqmzUamakxeDFdZYA0COwjinL+YVZto8Mq4hi
         jKjGP/2je13WwNzu7PQkA4woWw1j04O+faiaK3ynHSZatZPQ2pyCN9u732/kZWUBgUco
         80OMYQZ6zARx4HO+V+t3dAuNHbazScUijcJiSudK3v3vOKI/2imEAJO5ixinWh4cewiV
         CAow==
X-Forwarded-Encrypted: i=1; AL+hErEITN3KPXWT87NRhs5pnoZ7C6S/14AvH41u7LRJgmvUuVLbVR6cBQ1WlEtzm7z5nFF4nfutJQp9NfMu@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ3reNMhDNHF9u8Wg3GWvJ/W5d8+gC9oY+B2xcfdpnGQd3zhdd
	AduwO0+1l7gUT9rBK9VRf9xlfV42CiijltTyyvq2/BRjKYo/aQrovHttI2DbMIADSKlRX/3O8UU
	kZ+hKCGZ1vIHK7nEGd/dh5LZX4PxKblhndx32zdQSFTPWCyq46eDqLjwNdY8fiBALwlE9V9CF1D
	Fvm6x50y96gMWOc8KgIGyS/84vaTijoDGZ+8TA4Wfz35gbL/AdOc3HQ5mQTW53EKYHlqDTmyr8n
	+A0WVSd4zcwIYm+r+Widw==
X-Gm-Gg: AZFdTZf9JjH125HvTwQVdNvkoL8r0fZJQLcQV5k/Sbs5Urqd34RWRu1praT8u3WNC/p
	g7HKx/xxG/drG9oYJVHkmrdiMGO9W/GknTRhvjeyyJFnlRMhN90BQIGNwyx3LZqHdbFT1LTkHKg
	mGzXeyeu57NqUcx/gStGph1bYEplKRoedzn/CEhJbQpCMO5bwbIRRfqDrLHM3QhUGkBFtmRNdZH
	QuHHE3S1eJ0hD/+0d4Up8BbIJ8C53/nzC7LZzwcCVCAvdboUi6MDlQcX1w+SrbSy7snh3M4kJYg
	9AF6/wNnB/Dugmwpl4WojcQzBbFSRJsRhO5LAekCpuY/+FR4sUc3WvninaEyhWaOExj7QtqC9Na
	+bLzWznQWgbPPBsvYPYVmo/g+r+FUq1FNNwtUleUNzqi3dKuh1VQ34DsGvq6MpF8HJdmQjI7nts
	ZNPmN8Zg3ADz1CJmhrttjDwV5TdOpYqfqsQWX7pddR
X-Received: by 2002:a17:90b:56cd:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b86f2f23b8mr4160274a91.19.1796848481897;
        Wed, 09 Dec 2026 12:34:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d642694sm265401a91.8.2026.12.09.12.34.41
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e6eed6e76so32068451cf.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848481; x=1797453281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=TNFd6oK2e2AVEjT1dvhu1TjAXDXENjWngIbHf/Wl4t+w52ox4VXyEytjcz9gUViIqb
         qEycOWol9+7vyyChs71bQd/yRFILRMZQHQsSsDAVPwxiWcjk4gSa6RYv7lg9398kyoxY
         77N6deu+gAzckQjBZ5BCtM33BbdJG+0hHqI/8=
X-Forwarded-Encrypted: i=1; AL+hErFGAvUvEHfB0Nvitt+eA33WDvXjIMQI3ILRIzUa3WxCVaBvuCola04DdOUjgKzEpa+Q9ZPjFxifsxNl@vger.kernel.org
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57654111cf.62.1796848480801;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57653571cf.62.1796848480248;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 5/8] net: bridge: allow RCU readers of the port STP state
Date: Wed,  9 Dec 2026 12:34:08 -0800
Message-ID: <20261209203411.1103378-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
 
