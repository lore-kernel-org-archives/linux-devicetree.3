Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010001;
	b=OvE9pkKhlbCKhX977SNKHJGeFPoGi2P0np29h8UnQ1h0Dq0Lv9bRU/KiSZWt5e1WgECh
	 J7445+Po/gP1HFbLL4xbDJBAUDF9pOllJlfxQA32/WcfFXB9V1MFkKFw6mhS7C4IjKyrl
	 XiongMNk0ELn+XSwkvebSs9Rykf50C8FD7ZFM9xWH1jG6KQo9hs12GaxG+bsLcAc1OQxc
	 iwIMUz0rHM600K0LBk4W23r1kL9wCRMEmmApqn8PPYzjxKxgX+t9LgE3mPFIA1B+uBtej
	 5CwT4yYNBF70FV+T5NaJCoeW16xoDEO/6lvyJ8mg7GVABPfKZVukXFFs5mCCkRV9Mwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oIYdQXTzC2bYBVtjICRKzTeh27lVVGA/ej+GDZy/E40=;
	b=Q8fH4bQ/CzFCjskTlhx1WERCyKTR6xjwHaBiWPz7PpNE//XaD+mJyHRGSALdPDBUlCob
	 SpgBslbx4TyRPuZyf0ixuEyugJQ1UbtAGLvQ8zMNv613L9mHLhXhHgDlgJQXA14Jm9N43
	 Obec+a9f3XjAP2kU+0eUXGcgyKDTwhc0TibJYcMtnr8n/PLDwt6ayCkgoTr72ZZcYTLRp
	 oNTcb+YVqWZOPiNejFs3b6Yz73M7T+LuOmQLNCo2P3vqY14jf/ppEcZ0Avk+jKLbsFydH
	 2RqQHOYnH/0Y1RnHgjtHuKXgVpyqfR3UkntQ0aPhyWCJEejdr/z4kj7zgrRymOZwkhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Va4vp+rN;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11860606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11860606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Va4vp+rN
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923d6121736so23901436d6.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797010000; x=1797614800; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oIYdQXTzC2bYBVtjICRKzTeh27lVVGA/ej+GDZy/E40=;
        b=Va4vp+rN0d5wauJKwIGFq70OlJYwPeAJjP+9fRZjS73r2Xyzbf9+dO33X04X9Lk4AL
         +JfwALxvnyTfSUPYLYlBN/b63p+SQvUlADODUlJBrDnBJ/YiRyU1ErFPeFVgMjKpCslz
         aMw48mZ/6R7cPb0PAKM0mVkzPhRxjJLvEjluPUbUdXemol1pxl0qoRIGWaFHhCrjcoPg
         YfXtVh9EcirQsSOkkX0HcYdqPdIZb0vRhp3nTorHbJz0AX89kp9J2YRhFtDwlqjJFSmM
         OTOYY4NjzSP8W71f48RoWH+YTNA/CL0ucwbu/yUQRoFc0IhLrUYeVpwsIzhEQO/GAyyI
         IVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010000; x=1797614800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIYdQXTzC2bYBVtjICRKzTeh27lVVGA/ej+GDZy/E40=;
        b=FQMX68auokOXvJ5cLnMIr0wrHLgu9Lo1uXfTvoKcQjf6ckf7RXgEvnoH9fIbGt3NBi
         i3J5ntHf3aUodbzAhb9dZz06LGy+Yu6SA9N16nXa995Ife2ahzdZxYQO1+tAczhcnIxJ
         1rNDiFCYAZLwB6vDB88iGUFglzJb0yzS4tRqsHRBUDDy0oi9afaSDneV0Xwz92fQKRUA
         8WCtO+Br8fSB8P/Z5X1uIeRMgJkM7GIh3sl1U6qUSiNc/GS25D9h9OHTvfoPDKhVFUAA
         rItBss07zaNe2kUTGzTfWgTDb1X/Z8U/Td9E665OC1DKm3L7f1XiI48nfdAJ27sVd5eS
         vqdQ==
X-Forwarded-Encrypted: i=1; AL+hErGpY+xkQLCQ6Hr68a74R5q4Z12oOHpDOw7rU0OeZo95R+1/moSpVk0ogQy8uX+Lqw7cY9yqU378+hkm@vger.kernel.org
X-Gm-Message-State: APuU4Z8x+PAPYd2GXT8j7danvDo0+sAzm8HvOO+SKgparIflpj82u8Wx
	/bIzOp9hMYVs9fPyTAu7OA5xCFoxwuEgIycUjf9yTMbxPDmM9MjVVij9yk/IRStCE9U+B6QlbKW
	/zAGmqt+k0A==
X-Received: from qkfv4.prod.google.com ([2002:ae9:e304:0:b0:947:82e7:f23b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3192:b0:94a:d07d:24e4
 with SMTP id af79cd13be357-94ae6cc1a42mr512424285a.26.1797009999689; Fri, 11
 Dec 2026 09:26:39 -0800 (PST)
Date: Fri, 11 Dec 2026 12:26:39 -0500
In-Reply-To: <CH0PR02MB7867340B2D16A419CDBA015483532@CH0PR02MB7867.namprd02.prod.outlook.com>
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
 <willemb.1aa76eaa374e4@google.com> <CH0PR02MB7867340B2D16A419CDBA015483532@CH0PR02MB7867.namprd02.prod.outlook.com>
Message-ID: <willemb.25acf6a5fafd@google.com>
Subject: RE: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
From: Willem de Bruijn <willemb@google.com>
To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>, Willem de Bruijn <willemb@google.com>, 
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
	"piergiorgio.beruto@gmail.com" <piergiorgio.beruto@gmail.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, 
	"jerry.ray@microchip.com" <jerry.ray@microchip.com>, 
	"ciprian.regus@analog.com" <ciprian.regus@analog.com>
Content-Type: text/plain; charset="utf-8"

Selvamani Rajagopal wrote:
> Willem,
> 
> Thank for your comments. First, let me acknowledge that SPI issue need not be
> major or permanent failure. There can be transient errors. 
> 
> And this issue has been raised pretty much consistently during the past few submissions. 
> I think we have given the same answer to push back. If SPI read/write fails, how do we 
> recover? How many time we want to try to recover? Should we re-try once? How about 
> for other SPI read/write calls elsewhere in the driver. These are the questions we 
> contemplated before pushing back.  
> 
> Hope this is ok. If not, certainly we can re-submit with the changes you suggested.

Can you review this part in particular:

Attempting a best-effort restore of ndev->dev_addr on failure (as sibling
driver lan865x_set_hw_macaddr() already does)

If that shows an easy path to resolving this, it is preferable as more
robust.

If not, fine to leave imho.

> Sincerely
> Selva
> 
> > -----Original Message-----
> > From: Willem de Bruijn <willemb@google.com>
> > Sent: Thursday, December 10, 2026 6:23 PM
> > To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>; netdev-
> > bot+sashiko@kernel.org
> > Subject: RE: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add driver
> > support for S2500
> > 
> > >
> > > The error is returned to the caller. Recovery requires further SPI transactions,
> > > which may also fail, so we would prefer to keep the current implementation..
> > 
> > Not sure if too paranoid, but seemingly easy mitigation:
> > 
> > This holds only if the SPI bus has permanently failed, not for the
> > transient -EPROTO echo-mismatch case that oa_tc6_check_ctrl_write_reply()
> > is designed to detect. Because IFF_LIVE_ADDR_CHANGE is set and
> > s2500_set_mac_filter() disables slot 0 before issuing four separate writes
> > in s2500_write_filter(), a transient error on writes 2-5 leaves slot 0
> > disabled with ADRF still enabled while ndev->dev_addr stays at the old MAC.
> > Neither s2500_set_rx_mode() nor s2500_open() reprograms slot 0, so unicast
> > RX stays dead even across ifdown/ifup.
> > 
> > Attempting a best-effort restore of ndev->dev_addr on failure (as sibling
> > driver lan865x_set_hw_macaddr() already does) and/or programming slot 0 in
> > s2500_open() is a few lines and cleanly handles transient SPI errors. Note
> > also that S2500_REG_MAC_ADDRFILTL(0) and S2500_REG_MAC_ADDRFILTH(0) are
> > adjacent registers (16 and 17) and slot 0's mask never changes after
> > s2500_init(), so the live update doesn't even need four writes.
> 


