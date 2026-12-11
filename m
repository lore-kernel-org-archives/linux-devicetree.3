Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955791;
	b=cSZeUrWjKCUbbcndQcqkjZsuN1rP5Q7E7cei9eXI/eGx1IyRZ8WZboYPdxCS41rxLt8Y
	 wel0wuddrmONG4x/Rq7HoyEGZx0tQ4vSGE9EKxO77fGOt6yWmlgLWNO13JhzQqQVF5FE2
	 5eHORyUlCY5Tdx1ks4up5oxRzH2limZQF8jBuoTzjhsm+4uV16rQg6COS2Dnjhyak0bpz
	 eQzW7H13iCwPp61ovHB4TvdAimWtquX2mQGuhr6nkf66mHmRPcuYrnF3pYhdCNXGOExKj
	 MUjKLjcSxjiTULKANgx6RfecX6qFj0jUQ+t7m3bsp8JyLHEx7IjEUKMlDuTEHX57eDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EGITtWXn19dJvxOdc434WvbZxLXO5LL71umItyW/AqE=;
	b=I+z88d8YanI0awfoCnRh6i6n1Q/7xNuVOazNrmEez/mAZP+wHXOGRtjaHZ7kyyCZpsj3
	 2OAjTwslbj23NXd9YPHuLulz1Ak43amWIJU/CD7EdyzqAp3ccAg6fl3a8fOnZZPUDG9fT
	 z06C1YltXDQczXEEvxa5dOFAGypognZ1xUMi4w5pWymOr1CjBw8h4PDBD1AkkUmRSowIr
	 ecAv/gdrJV4lwWCu0HG48ire/x/c9IrWzgqBJhckE7SKdL9Hs6YoxCemTsn9BdDKvKZ2r
	 g7XTU3vowcC6EU/PwFdviePdNckPqTeSdQAQZMwLwXO4tonq4XYmIH/KEtcrfUZKqTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cu7X0+xl;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF71606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF71606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cu7X0+xl
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so40662485a.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955790; x=1797560590; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGITtWXn19dJvxOdc434WvbZxLXO5LL71umItyW/AqE=;
        b=cu7X0+xlKJ4ILbGR9RdnSNal3f1TvGJ73/xzS8rVjYyGm3y3VHF1VZIrC7b8Z5iZqp
         dOrn0uwL/9hR6l8eBXVUNgnNEjdDK2xHcKGhigEIpYdMhDS848dXe0+HsxAdMoN/Gxzj
         qckcZQv3C7iGiFF/HII0UNFiD4c3eTwHISl8Q+noFmOD+iQhsuKIU1dapSiT360uCFN0
         W0+qkcURmklfyP4tPu+P5sLkNUIwC/vjo8XLD+4x45MHFAfm17GRv7Cpm2PA/L7mTQU1
         P0Sk49zxYy77vwUpKVoy0qFPw0nTJPwT8aZ/jAj88vZhS5aQAouJfy6LRd/sm2W0rXOH
         Cx6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955790; x=1797560590;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGITtWXn19dJvxOdc434WvbZxLXO5LL71umItyW/AqE=;
        b=mzaUhtnEPXrfbLZzwB0HobnCwW95O1hJjdYsP+bZbK45o9P0HICQ0MTtng6r7KsECx
         5KdN49QCveGbqX5avaySYWESV35rtFXvugZ8bezrOdf6Hf5VWUcQ/gD/ITSdYLE5WKpt
         UfvSZVveuY9MYbyiF9w0w5/Yu6X4bdnO+WOj2Pg1Zm5ee8P7AYGOrhTJmKSuCzXxk+lx
         p/hVKQ6HLzOIzL3Ebwg4wSieyGz44Vx7WSEBDAtFwBnIiRICCLbF8r27JkzZGU/PvBZ8
         FaW7UeobeIcMbgyCs9WVL7AW0orebWAnovPWwQ3hsiNshoIoPtEc1u51c+tiguLBYizC
         1e9Q==
X-Forwarded-Encrypted: i=1; AL+hErHNEG8W41Y2qiW5e7nLKZC2FhygHM/c4zvuEIqzwFtXI7jc8yHE5whQ6zP8F76DmC8qbsE2RRIuqfBn@vger.kernel.org
X-Gm-Message-State: APuU4Z/Uwe3Ee9GLaO0PLE1AcUX5PgPi3B/wrYDW1LnDppbfakDcX00j
	LboL2R52QsIXxCDWsoR9X2M6Yr1vRKS0SP/Gg/T1KoGjg79joFkX05216xuJFmk2OJ4/f2dQ8uO
	wvDhmafs/Cg==
X-Received: from qknrk3.prod.google.com ([2002:a05:620a:9003:b0:947:82e7:f23b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3949:b0:93f:5ac:14a0
 with SMTP id af79cd13be357-94ae6df54e4mr166529085a.67.1796955789996; Thu, 10
 Dec 2026 18:23:09 -0800 (PST)
Date: Thu, 10 Dec 2026 21:23:09 -0500
In-Reply-To: <CH0PR02MB78676D7838C3E2A07F368780834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202-s2500-mac-phy-support-v13-15-a2908fad2693@onsemi.com>
 <179631999583.3146.12032673410320909910@kernel.org> <CH0PR02MB78676D7838C3E2A07F368780834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
Message-ID: <willemb.1aa76eaa374e4@google.com>
Subject: RE: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
From: Willem de Bruijn <willemb@google.com>
To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
	"netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
Cc: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>, 
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"parthiban.veerasooran@microchip.com" <parthiban.veerasooran@microchip.com>, "horms@kernel.org" <horms@kernel.org>, 
	"corbet@lwn.net" <corbet@lwn.net>, "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>, 
	"rdunlap@infradead.org" <rdunlap@infradead.org>, 
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "andrew@lunn.ch" <andrew@lunn.ch>, 
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, 
	"piergiorgio.beruto@gmail.com" <piergiorgio.beruto@gmail.com>, "willemb@google.com" <willemb@google.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, 
	"jerry.ray@microchip.com" <jerry.ray@microchip.com>, 
	"ciprian.regus@analog.com" <ciprian.regus@analog.com>
Content-Type: text/plain; charset="utf-8"

Selvamani Rajagopal wrote:
> > -----Original Message-----
> > From: netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org>
> > Sent: Thursday, December 3, 2026 9:47 AM
> > Subject: Re: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add driver
> > support for S2500
> > 
> > > +
> > > + ret = s2500_set_mac_filter(ndev, addr->sa_data);
> > > + if (ret)
> > > + return ret;
> > 
> > [Severity: Medium]
> > What happens to unicast receive if one of the writes in
> > s2500_write_filter() fails here?
> 
> 
> The error is returned to the caller. Recovery requires further SPI transactions, 
> which may also fail, so we would prefer to keep the current implementation..

Not sure if too paranoid, but seemingly easy mitigation:

This holds only if the SPI bus has permanently failed, not for the
transient -EPROTO echo-mismatch case that oa_tc6_check_ctrl_write_reply()
is designed to detect. Because IFF_LIVE_ADDR_CHANGE is set and
s2500_set_mac_filter() disables slot 0 before issuing four separate writes
in s2500_write_filter(), a transient error on writes 2-5 leaves slot 0
disabled with ADRF still enabled while ndev->dev_addr stays at the old MAC.
Neither s2500_set_rx_mode() nor s2500_open() reprograms slot 0, so unicast
RX stays dead even across ifdown/ifup.

Attempting a best-effort restore of ndev->dev_addr on failure (as sibling
driver lan865x_set_hw_macaddr() already does) and/or programming slot 0 in
s2500_open() is a few lines and cleanly handles transient SPI errors. Note
also that S2500_REG_MAC_ADDRFILTL(0) and S2500_REG_MAC_ADDRFILTH(0) are
adjacent registers (16 and 17) and slot 0's mask never changes after
s2500_init(), so the live update doesn't even need four writes.
