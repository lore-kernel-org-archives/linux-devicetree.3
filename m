Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287707;
	b=ntdNMgUOYKY/ulRZg5LVgxRt20AQJjZwe5eWbJu2vuEh/zKexswCeDMceCUVZsW5Juf6
	 6Bfx1tesEw9H+zTuzR2QhWMMQrSO82Esrv0S6ymq8+drhVaw9gcVhp/fVqaGesMIB4Qpc
	 HBD6oIby8v4cXUVqMXrKdYsI0VA7H0I6ZR5LWgQGErOp5KXKESwKZqpdXO1p5nTYAvWgH
	 pa7T8OfJfm96ZxFZcrY3PP4baTyWXnIA9zCZLlaSfHGt9TmJwKIiSBiJe0E2NmB5kpqaZ
	 isGmfssJtCCrWOuoq7C3c3c7NZ9WqO+ixGp5jMybh4pF1x8/gOQS7WwP/YSlYAL0sPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
	b=a5FIVPweKkD9N4sm0k9Zu3/h0wrmTtpSiuKwa24t/pVnes6b4kqgGDQSuWc1mI43eGW8
	 +qKN8inSqyN4kGIBi2rBH7tkSjDJX2ZpII8/GnQhjtXizIJ2QYNG+1CR2tXRVpXmAFgMu
	 qsSKJhAq5EpsIN8RHZXJ+xMp58dp5SJ5oeV0Mgww0ljdwyvWtn93PaHDJPVV2R7hDtin3
	 r03a93dzNJP1zrADmXJhOl8psD+nItsgo1YSEqOMlJVvsfAtwVYmPubDhlwz9E75lYsr/
	 ULb2RZ8MqY1Sneh4NiL9Nat7z3P15ozJBhPP0+5YNbpV4L/6ZcmBRNhcMUx2SwSmG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8z8qaCv;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D836606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D836606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8z8qaCv
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a07078200fso7466705b3a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796287706; x=1796892506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
        b=G8z8qaCvxHBvNkJ5CJfQNIjchkoy+IQzav3gVtIMX5pbx4/0jsC1gAuM+0CR4qmkrT
         Nud1MJdCcNIeH3f3w65dCP8P4RoWcE8G92J6wL/Qf38HVVjTYh0GyH3Wt7kHwh7z+miK
         1Q3fjjUpNIagI9YanWJeEV8//o80LdrYvBFgj2KhREmUrt9veDIrW8ffCH7EAeNBQatj
         oGey47Ss0wUx/wJtcDfxPtS1TrlrKI0o79S80UFP/hm/zLmWankDdcddhv7SC8MOy/D9
         5BNdTtj/9QI2OEsWvc38swwbbDxOMwawgHZHEthcgnJXAb8V5awE5qpUxLgH95QM5LlA
         wcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287706; x=1796892506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
        b=o2rBkp8Q0jgn/y/Y/5RKGIhnwJ7zf4WSxdJDF63wTIbe4jTs503E8/1jrgI4cV+05+
         qtRoNXUaVC2wCpQ+curS/w7UNTU9lBx+q56ndfuqXRKYcaL0ow9+6JsU2vbdId9Zb0uU
         wx+zXZVPJHDReaBEkfsSxNp13WaftuOr0ztGoWm9wuki3FTCPt9421bCO3KVcqGhi6mE
         5ZrS1jrbXPHQ9BVWXvwlRMHmCcgkSm9Qbo07jNkHmhz71UG5uB5+8OhWFJTrd2Fh4niK
         wPblp7UADQzOhe020QrJRcQDRnLqU3bWsaP9VdnwyNlSGlWAO7ydgl8BoEsGnAiBCBQQ
         vfxw==
X-Forwarded-Encrypted: i=1; AL+hErFQjB35M/XnGEakyu1OVJPbz5EQBNPa48fCad6ZAv08a10AS9MhEJ/cd+HppUxYxkzfmkzrGpMXT+np@vger.kernel.org
X-Gm-Message-State: APuU4Z8qm3xwt9GdVzSFInLbBjW+k3U2Wlu/n2kIMhu8jRY3wMwh75WF
	g4E67/bvp2xZ9/aGrUtmg1ZyiD2jun95Jqt+FFyaA/iBuCUvjNd/w0+EIynuQKQCfw==
X-Gm-Gg: AZFdTZdOz7aJLHyP6/iand1x+aOnjvhENwym5GUj+W/BQmMF7j0TvDDBp5bhtOkNnjl
	eOSUllS2XlkR/TdJiZ5SiGYM00ZpmlBi1Gz8TLI9b/yVNMpwOB6QSF90d1yNhjbzUQ+UI6cm+PS
	FE46HvQPHNDcPClFfCVbE9gNg/nh6hGxbDP07z6LRYWa1v9z0X08qJ+bPGqH5ItaTyLaE2yCfy7
	80r//zch6Dc1zWdOur/RwfeBpfRROaUTMFdQFicmpo3uGltJ+0++kRDBNv3Lt3gpaJu2+Rtyutt
	sDbPVCOcS1SEfXY/j9nVhRZyR7f+/hm5nZCKLXCJz0bpOu/y2+AyTb5xhFwGfANAmadZ9V2tK95
	cnBtxzDw6D9zollO7A2CTkAz/QogWmgWZ/a6PNMM6vrJ3rsg2Wv8KPQHLYLo1oq+nSTpVi6WO/x
	38siCl+cC5Ax0PxelKCLEzhw09OHP0gvhdocCh2Nx+2gKILZARzYbgYa1ePrS99T1sDWGcnxAB5
	fPVPEmd/WVPGY5y27rRMeMpImX95SxfrsTt0zzAY0j8rJiKkADGWN5Xz4Hz5eR+8Cxpg4bTzfhR
	fV4Eu4CfU0raICaHEfSv+rwIJiuxnjJPJ3fzPiMy3o6R50C9mbGazzpS/PxsGbUv3B0dVkdY2Ti
	OF85EE7EPda8WKi3qym8=
X-Received: by 2002:a05:6a20:430d:b0:3ef:ee8a:5201 with SMTP id adf61e73a8af0-4014a276b2amr46356764637.4.1796287706375;
        Thu, 03 Dec 2026 00:48:26 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14786418a12.20.2026.12.03.00.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:48:25 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Thu,  3 Dec 2026 15:48:19 +0700
Message-ID: <20261203084819.3973284-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179628657335.3146.8324183269390775648@kernel.org>
References: <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com> <179628657335.3146.8324183269390775648@kernel.org>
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

On Thu, 03 Dec 2026 08:29:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does the FPGA-to-EMAC interface gate also need to be opened when
> f2h_ptp_aux_trig is set?
[...]
> Take an Agilex 5 board with an RGMII or RMII PHY, no
> altr,f2h_ptp_ref_clk, and altr,f2h-ptp-aux-trig set.

The DE25-Nano is such a board. There fpgaintf_en_3 reads 0 through
/dev/mem, and events from the fabric still arrive. So no, fpgaintf_en_3
does not need to be set.

James
