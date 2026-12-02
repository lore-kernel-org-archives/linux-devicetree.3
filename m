Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188086;
	b=tpDpWtlgm8LPqgWDd/60J6o5gHzAi5I7ETEmHbOwmwEQa1wuKtiwzIcP30PVIR0Bqro0
	 4M7dI5o6oagfN73/pkitQZ+hp8tvpAzjjKIVrObzR6bYSzeGBpUJ7mtOrzfv61U59k0Tc
	 yHCNXzWKRX7gzmtTOYUZwBeMpXRNc77+eCVsFfvJQ5GV+k2hDBZDsqIgmXMovSvc5okQf
	 8v9RxJnDLsC6ZFL0JjokrULfNQ+W6zoCKDFh7AxPZxlv/KwLxzmXti1hrKBqd+HWSFMwV
	 MheAo7fOK7VLEht70bpD9D3ZJjAVEv49gvjxZiqZI6tvRMvweSADH2xShDJ9PuJLzpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188086;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
	b=KiF/pRnsj84LLEQkTAinmB8Lf2CE9/8eB2HZ3W5EJEdCRYkWx+vmzC+29W8StrR0DeK/
	 ii2sbMG9ubFhC9GCv2GzrxKAf9DNZmuOC341eRCymXTkXNKTGISvS67yN2zrEUM8VE7ba
	 P6e/G0o9roEUCOTIUJXrb0LuFBgKwxXm3VQ67rlapXtCzlUfu5x8uIXT+tC9khPTBXPY0
	 MC4PdQlgXqaR1c9DhrfuXGDk5UyTKOpYis3u5WKsQdRppdX1MZnhPypwpUoDHNfVI7QGt
	 xj4SfifniySu1NRTPnbux/6k5XuJQEa42MEDREoBUi3upcR+TY3eA8cSsCaeQN3t+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7kTQ14Y;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F41606A335
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7kTQ14Y
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso8407282a12.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:08:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188084; x=1796792884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
        b=w263QVdjRDL7JGL1d3ncKccmmjZypiTyMw7dZIzmKSMfXm7SYFmod/EAa8wUA0vfWJ
         u8VKZBVK9nIyMUeizWIgCBpNwqYemMBbR1qD7uprrXcyTZ9JLFL3kvQ3wbY6cwQoCY4p
         LTITXxtyJoqTjSaCrL1NXt7GPojotLvOX43543WH/8/7SOI+P4PKldMh9sl1mYhCX24b
         RlIdqZe1YFOAHi7WDxRCK019546RFEvdvIyZzf5aSkZhX6sUwXdpVaUSyo+ldyXHt8wk
         Y42CeqGJyU0ySwwsceQx1PNo2QG2tEriLmxNABDPMZuLLMmIcaX14CtIlZbaJ75ywLem
         dbAQ==
X-Forwarded-Encrypted: i=1; AL+hErFHSQl5y2iUK1hnHyzh4OpdYsGr1GxMQSaWuo4wtpf0u1E2UhzusO4WT9eq7dmFQemX0O8CjN3Zi03B@vger.kernel.org
X-Gm-Message-State: APuU4Z9qJ1DCZ6cMT5GTAPK3S2bBm1M1WmjuuuA7nKO4DFS6Jg4FmFnF
	VgEe1cmGBYaRQ7I4JU5Ysuy+Y+A+ZGwtlMT3pU12wNLIDI79w9JHp2AoV8rvwXWQVhTWt7a0fPJ
	5SnaLRImC9RF7Fd5S4DF1D6+CVrFHUYa+2E/lo6FdhPO5NCXZjpVph3ejEkgliVdBLmxRGca7ih
	Di+vOtIyIDmjDfuRN/zVwHlH+ezfUwCZ2lueAw48sUC/55h1LUEMshBtrJt/i7diO+L5JrquOO4
	1/ou+Fuokzgu3lPdco2kA==
X-Gm-Gg: AZFdTZcnlsPxLBWCrIp8GVOu8idQr+1jh4OD9d55mOhXw/nM11Bvl7+LdTPN6vB2wSS
	myxVYZ32w1y6Gmo72x2gRAC4j6J44ikY+Tcs2GSaqjXq3bmsmPUt7CCq+50ehtTUoN2v75Yf24y
	Z/gbIILOpt0mrW5H+uZ402xJif0zcfgl3WoPDH7X0xqOUcCs9SPKdkPDnYHeoJpF2pG4o2wpMet
	hdCSNJiSVIlZYOxW0hG/bV4acAkpVsIeJRJ+pNGZ93rgaGxqkoH/a078Z1Z4zwWE8Zi7c7/O7hM
	GyCVfYWgHHf/KedeDQJurxJbPNpfTok4wxNOZ4bL4qj3D4x6FTYKSf2PkpyLGKzhNScLzEMgWO6
	Uz1IxzsTGYsoSRCDbryMdDlMykxWFYlvn6r1KMLGZJRKqDj1nJEF+HsmdltOXDzMwz5+ugHNCZS
	5WPRrD/774GgdUk3o1lybLHoZUO3wSF0YGepllCRxdAEg=
X-Received: by 2002:a17:90b:4c07:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b41cb20eb8mr41652289a91.52.1796188083652;
        Tue, 01 Dec 2026 21:08:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062e6c29sm25634680a91.7.2026.12.01.21.08.03
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:08:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so16015007a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188082; x=1796792882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
        b=F7kTQ14Ydf7TNQ1rU8lesRgEkuu/CWrc5nULGyRY+/Ti6cgqnZcP61YXCxlaVLaFGd
         jUbQbjeOI4NuhAusWtVP+8pqwGDVs3VM6QBHnghbRMsw7oOOe+31iBJCm4kTZJWAh+hg
         r31C8M+EPErRcpFLI8IcMzMr3TMGMjmvDURew=
X-Forwarded-Encrypted: i=1; AL+hErFH1XxI4GahntsQrlhEzsQGNN0FUy4/W2ies/k4NxS+neO4nnEe8T/YBYAbXMr+563RBiPyNGitfn2C@vger.kernel.org
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b41c9e4290mr40727449a91.24.1796188082056;
        Tue, 01 Dec 2026 21:08:02 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b41c9e4290mr40727432a91.24.1796188081593;
        Tue, 01 Dec 2026 21:08:01 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm30335697a91.4.2026.12.01.21.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:08:00 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/2] ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Zero
Date: Tue,  1 Dec 2026 21:07:59 -0800
Message-ID: <20261202050759.4066012-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122101759.206056-2-artem122novak@gmail.com>
References: <20261122095225.200916-1-artem122novak@gmail.com> <20261122101759.206056-1-artem122novak@gmail.com> <20261122101759.206056-2-artem122novak@gmail.com>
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

On Sun, 22 Nov 2026 04:17:58 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> Preserve the leds and led_act labels when replacing the deprecated
> LED fragment with a board-local gpio-leds node.
> 
> These labels are exported as device tree symbols and may be referenced
> by overlays.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
