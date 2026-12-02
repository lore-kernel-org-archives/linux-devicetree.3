Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187695;
	b=c8I6AL75J51eFGfT8ojwtKfTwyBBU1OldAvKZpA845S5wbNwix5UOEeDz6bm6EGev2tP
	 q1Yipp5/M+GiZupACEnQfTi+uZc3U1EEHkx9ffCMYHCUMmPtaYVnwy01P1jrY5LP/UDq/
	 5TOjHhclujmiyWA6L+9axmVBmSyrz7MSNAgGJNvgDe6CSJGsZIjevgMBEaMBpOhSjUBcv
	 JCdxUdNJXH5WSTomFOgiKI0L7AoXdlDxZ2rtIV01NLjRnCzNUv0Mw83RiGsJDi5rgA0Dj
	 oIYKebtb0TzS4s0K5gDuAzQ1OTiBoChvZ15vxP8Agc6yLV1lDD6WH8lcMY3P4SZh+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187695;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=NnqPZP4yp8S/00x2mxEHFAbFFwkrKWl8tT79pS8PqQQ=;
	b=eo9dDNH/gpKLdiZ7zhx5j7Vse0Qo1/KBVWY4FbSOkteev7ZmxgjtBJ0ryKb8D2+XWpoR
	 SucZfOWk9UXLqt8BuEHA9QgAENHEGzd7kIx68DVzifsD8gDVlXM6jFaz2rRsdl4AfNoXO
	 syiAMqtv/wmgKpIWGdgbqZlaaRcg1eD4ZBbaKA2/iUVv2Cypux3E7IlT7tAzl9ntmbAQ5
	 4/wCDVWZAE6/pM9SZ5nUl2C4ryXEKkvMnlZubx3Xg03uIs38JEJlZxUHTUSr3S90MK2Da
	 WWR/CFvByRkVWdBOZPyFhKd8gK/3WNWChdErlEOPABOBP+FwF0F1gJUjw2ZYgYiX3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="cr/Fd3p8";
	arc=none smtp.remote-ip=209.85.217.100
Received: from mail-vs1-f100.google.com (mail-vs1-f100.google.com [209.85.217.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6621606A682
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6621606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cr/Fd3p8
Received: by mail-vs1-f100.google.com with SMTP id ada2fe7eead31-7d6a6776719so7713011137.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187692; x=1796792492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NnqPZP4yp8S/00x2mxEHFAbFFwkrKWl8tT79pS8PqQQ=;
        b=N00Fcq2WGdohOBdnSnQWohFjrciYAuPL2qoWYwvbqwizyAdLCLx4OpRGKd0prkQ0TF
         0gZEhzqm8tigqJ5sxtEE7mmHSKTDHYAACqp/j4qiinpb5yL5PhGUOKGR4S7tjEC41HYr
         FqElWVz6RcYCnna5bv74l+/meoktbYu6w4XmSOofKnfAwnxh4Qub+SGKm6sSi4CdKREE
         O8EaOTLgoUDqL8hyOQs5f6tBsVnpva0TE9bmqZx1N9LIfVUjH0Rlt3pt2BDvfHGq43Y8
         KFvS7WDXSUdlLxjCDFCLR+DGJoNg190GYXZW6ms6miVeo+fhq/znI282+w34N19aqqDZ
         k5Bw==
X-Forwarded-Encrypted: i=1; AL+hErEqgo8+ResC4UBYO5l4W4EPAP3ZYnEndmNL/WLInsxaS/IJRGPlFwX4fjdXFejQELW3RMq3L6qcijuU@vger.kernel.org
X-Gm-Message-State: APuU4Z/2Q6juPfKHemAfhkutY4xSwZW63q1OuK9FTQkny/xwm90kK+kZ
	+A6HJ0/Jhfz3pXtAQgxvfPuLe0xE/Wxw23q3skVjbHn5OvjUCWkFYH6WnvAdf3yrLgrGbivAT1k
	U342LSRCUQFiHSxcWeGiCPPCjTPskZUgYgXqKh0WQ8+c1tky6nLe5xc9SjpnsutXaS8mO9as/m0
	XM2ZCghgHi2+AADLmfZ4Y1HAgajbEzyP3BKkoF/ENE3XzUdXAIcFcFRBcQbgiM3i4o+C7TarMZX
	HMCHkbmkLB9JTf799DR8g==
X-Gm-Gg: AZFdTZf7VDiIFeJAddELsaXKgbbB6qfWouqCBOdq4ivZvvFNdB3bLmsB2vdmxsurrbX
	t8PCdet6abfLcjWAZz3HgejNjW+D0LCPeBW/69FxK0iY7p/FXZ1rp1JcZUcFELRu/771NBLiXkH
	ym5M81B6FvRcIweDy3/Yf1rljYoHyD+XHvjKueWpRAjYA/Qr23ujR/moHm/CPq88pbVofVZkvJE
	jdpgK/2JXSSLI/ooJO4hjLPRySgufbTaxdveFjeIEL8oZpc5rO2bGU22ZRCT1ODydrtnxynVsCI
	r3iSNs1z1usOdSreMjtgdOgP8OOynqmQgkqKfuDk3whFbD/57zI3fIDuWjCsqLGNNu9UnxYlwpi
	zs41/EWOjVZDu4AK0LbHJrAyLHMp6cXBnfyqSqKtfVnnS4asvV7qfiJSioicqjxXf/2ksUe7t9u
	ksFhHRhPZAh7/8o58O3sOcK0+TfnTJKKk4KrCgsgiP
X-Received: by 2002:a05:6102:3f13:b0:7b4:879c:bb76 with SMTP id ada2fe7eead31-7d739582ee2mr26830647137.21.1796187691968;
        Tue, 01 Dec 2026 21:01:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e11ebabsm2973717241.7.2026.12.01.21.01.31
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso176667331cf.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187691; x=1796792491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnqPZP4yp8S/00x2mxEHFAbFFwkrKWl8tT79pS8PqQQ=;
        b=cr/Fd3p8IQQIbVXA1aoFylD15h4LKyMgcWVzviK9BBdi7yuhVi2+vGQA7X4DQoOCiP
         l6QE+/mq05BBpHgdqQrs1NIFJPdO5fd9phEp2cEqSBMLO6cPzWLCLdQqBed6jRRkZ1Kv
         QlhJwRFlJckrRGJeqAlN/uvd9dhkvN94+ZHA0=
X-Forwarded-Encrypted: i=1; AL+hErEdsp65qQIHVk3GWBFHJSJ7RtdkbYztYYushX+NtvMxB3ZM8tHXvUXXiK7fBi6jEKa6KS3JekD2Zs1y@vger.kernel.org
X-Received: by 2002:a05:622a:5a1b:b0:55b:8632:6d42 with SMTP id d75a77b69052e-55d769ea681mr742857471cf.23.1796187691240;
        Tue, 01 Dec 2026 21:01:31 -0800 (PST)
X-Received: by 2002:a05:622a:5a1b:b0:55b:8632:6d42 with SMTP id d75a77b69052e-55d769ea681mr742857251cf.23.1796187690848;
        Tue, 01 Dec 2026 21:01:30 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm186555006d6.21.2026.12.01.21.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 19/22] ARM: dts: BCM5301X: Archer C9 v1: specify switch
Date: Tue,  1 Dec 2026 21:01:28 -0800
Message-ID: <20261202050128.4064007-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-20-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-20-rosenp@gmail.com>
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

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:59 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
