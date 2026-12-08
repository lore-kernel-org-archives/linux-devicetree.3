Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752508;
	b=GACfW0fA5gZpyCfpwIxjJiPAG5eUnzvmJR9B6NdPFBZv1muKpANXG2rzk0tddAhnCi6k
	 NJionFftSpKrF4dx7FVx0idHI/fQN3hN3jHOCNxd8zjeQYvsgdNKmPo5kLEsfTy83LM7M
	 G/iOaTpdakLQIhyvc6WM/jD2A7ZuqIsi7/hMdWtIf5iGDo4sOwVhfUpVFUvw9kIfbQFkr
	 ALQ1XKdN5F0sfDKkOHpo7L6dZYRh8DZsvynHST+VByExnv4VentagnlMRM9oxsSdTuCL3
	 xEmoHc9VUTFymAjKsRqycFUufOXJP62fpCCCFQ6QXfXlFJLGQiSw96YDTAO0M7it+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752508;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pREi9WVcJnDDPpx5ZPuhMpNRLZTrWiHzS+cT5be+QVY=;
	b=YkxEDLfDc9ejuCIxcAvRourkfF1BktcdjlQycoBmrlrzAPn7ajYpPQgx1rcfAVcn0DBQ
	 pQdxWAmshLd+i51Yqac6jXO2jHVf4i0AokcXDND586cjvKTuxO6yO51teTbA0Q8zGQavT
	 hOBGLCp+GFSXqalTSAg/naazAiegYLuK/ETJ1xq945tg/jEUPblbNmBNF96DerI0PalZZ
	 TgM8THr6qdhAZuShv6qvnsUb/MIMK6lhREne4RHikd5hlXJLopiJ6mS3PU2udE6J5eKkm
	 troz/8arkjahgJd99fBS9mOkiRzPGRWHWJl1NpKeFfWjGjlRiEyx8CwRfdzBQkUiecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZQWLVgS4;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99BA606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZQWLVgS4
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id ayaVxC3NjV16IazP9xuw0P; Tue, 08 Dec 2026 17:55:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azP8xFB6ouGcDazP9xd8tw; Tue, 08 Dec 2026 17:55:07 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b18447b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Q-fNiiVtAAAA:8
 a=cLnqpbAJoEb431QjH4gA:9 a=CjuIK1q_8ugA:10 a=VCH6RX_xyMsh1vI9b2MT:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pREi9WVcJnDDPpx5ZPuhMpNRLZTrWiHzS+cT5be+QVY=; b=ZQWLVgS4nbN9f3KguUJtwgmkHO
	aRRBjnyS2DrLcrUjQ9j+iYOReEphtI6xRmXZqmY/yMQyRK9/evnWqvmFNgfGG8mRcgrcOpXdeKsGd
	BI2muMXfajxjFqyYhKUGJVeNuTPq5cCM75qoRGW5mXNuGBRQ7OqBLkpOvQnzYe7JJ2jtYxRcFz1yT
	g7hiY2FlWFb2Pl96R04/mgjlb+VyUC9HjnowUsSVLlN2++jWBm9wzX4wUpupcY5qrmQktYglw/w2a
	cFw+ew54mkjVS6KFfU+dll0Ey52viXkVExmALvUdMfepKZYmjnNU0+K2aVmBAnqjIikNALQ9xuHDK
	SjR1klvA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45122 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazP8-000000019I3-1uhR;
	Tue, 08 Dec 2026 23:25:06 +0530
Date: Tue, 8 Dec 2026 09:55:05 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-hwmon@vger.kernel.org, Yuval Raviv <yuval.raviv@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH v2 3/3] hwmon: ina2xx: add support for TI INA236 power
 monitor
Message-ID: <48271d11-51b6-4a91-a643-cab9657d8103@roeck-us.net>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
 <20261201174532.3114634-4-florian.fainelli@broadcom.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174532.3114634-4-florian.fainelli@broadcom.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazP8-000000019I3-1uhR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:45122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOxFzi/RlWpCzNhI0zSKrQ/AeNyssZkLerUWHCnBLmRZaB3MmrpZHAiuxSfHgcmeAS5SuX/R0DsJ9LN+tY+gcTOV+elqVJgVmaIUqke1BgkGnAoaIM+M
 X8GgqY9qsV0Xjox8EX9Od+tkTXM4pIrdNiS9y0YUj95ckBkI5pNR6YQRAUCll8Nm7QUUwnnXQYx2GiADM8Plu7wMmDFj+o6R02s91sqGZN0e32FPriiyAnDO

On Tue, Dec 01, 2026 at 09:45:32AM -0800, Florian Fainelli wrote:
> From: Yuval Raviv <yuval.raviv@broadcom.com>
> 
> The INA236 shares the same electrical characteristics as the already
> supported INA232 (calibration value, shunt/bus-voltage/power LSBs,
> alert support, update interval), and no code path in the driver needs
> to tell the two apart. Add it to the I2C device ID table and OF match
> table using the existing ina232 configuration, and list it in the Kconfig
> help text and in the driver documentation.
> 
> Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
> [florian: forward porting, commit message]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>

Applied.

Thanks,
Guenter
