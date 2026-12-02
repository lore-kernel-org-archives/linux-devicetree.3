Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187687;
	b=xbbW2wQGakCKMwWkugzFZglzcDboo+pmu0463fd/M7661nd1C1eNCKVL3VspGplhnVLF
	 pBmtA9NxHQXLaPJupliGYFV4GTHAJtblh1jFBb+sACZ4+gMrs5QbTVQy3gmjifSnfboQ2
	 G+UtUyoJGHhtMlQObnRFnu1DKaJk/eMu8uScbhcppiYzRts1/t7xD1BVY+WKPZzwVf3if
	 OyAkOTZK5DKWN8eDvBYcC8BXKrTFfcx1/7U9MML+laOfwZtGqHrqz9wsBdZCQZ/8zsbbN
	 FQokae1l9kQHvEp/zxgbAvLFRxPAZulDz80P3McaGZ+Lnh+HM2iORmDH+YraUllv+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187687;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=EF78F4Xell+Lj6rAUZLsyJmF0T143g7wxfgwBJ1I1U0=;
	b=oVn+wKD6a1eVL4LfD4g0hAgXkDi9zNrLAe2PG8H42RtSulnUSXDlQY/B2V3St6AJDkTu
	 WWsoYnBdTwhqR+Fan1YsQFsbcGY91aoBEoRyAGk/jmmlZRY/kK2d2mFPUehYaW5hSxS8p
	 xCd+2NBw/RpPEz4ZNWr2qRFjWz5u9HK8pf8lIQSRPvK34QO452p9CXRQibFpS9FF4jKWx
	 i8pogSPBgnldep+5HPmjyNAzTGjz5+wi5FK3uV6ppM5QAWcuhxuxVz0sY9eaFTyNZKOwV
	 3QbO6ZdGwoiyjVSEoUChgH4okq5k5aJ7xdiwxkJ1SEkhQH6JmOaTWh8HPJ1SBU352EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Jh3F9+rJ;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B00606A331
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B00606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Jh3F9+rJ
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so5961121a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187685; x=1796792485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EF78F4Xell+Lj6rAUZLsyJmF0T143g7wxfgwBJ1I1U0=;
        b=BKT1gH4ViXEfT5vhsLddOSoyM0qF4KSHzoIDRToKK71FogEE2R6h0/yAGiMX2omSQw
         PdsHEckAKJCX+jj5ixdqpdNLlF6RmPBpyLOo9ymk7SO5Kqk667sa8TqWY5Ry2zk72TV3
         KyqtstwlBh3RipNkznT3OMMHOpU5A8nRfgvO9D9bRLD45sEMXDzY0l0+4JDn8y6s096P
         Kqmqwg+5RXmsIhskgaDhSuKCKr2Vgc9mKHYHxK+ehJxxqRyZT0R5asTawNbDNsbNjnJi
         cA8JmvsvktDXCLX8V6Pmx1HqhIm8x+Of0A5zbZU/PDDPPXJmWMIvNpWFqkhiWdD6+TbH
         QPjQ==
X-Forwarded-Encrypted: i=1; AL+hErHwFpJqcyHbnF7UxwoFfskKR9QY9z+gJ2YtkkwQa7MMWIa7b54sm/nzfgP9L/4PQoGM5JrPvC2JDKon@vger.kernel.org
X-Gm-Message-State: APuU4Z/p2ersO1r1/IMQ/eZ+EcU1yS27FzdV4R6oFjNGWufQVbs6f1ip
	VzFDD3Lt0E6h3k8JZ577WbMj8+trm4rt0tk223A//8W/rndV1mMcnsa7jo4lPu3ibVMT2BQnChZ
	fPriOZBx8GohL8Y/SMkrOQn6GQcVcyh3MfUVp0/m0vsiK9hV+5d+gGVFGUxpeD4nNJy+lQgC8z2
	D/Acwn4XTz7r1Nfj4dO4R9bvkEWV/4qH4tQl2PdTGUCld5xUYOTZBxU9x9zHAezbb2C1jMzC/GS
	4woqC8hLjmdS2BYUqre4A==
X-Gm-Gg: AZFdTZeZH9C64ndp10IbQ8Xzusfayy58eJk4GVU8/k89gQLSWJD1tai6ZKzuFFTr0xL
	4lQdrQ33cHmwBNx2I8sG1p6Tf4PG5mOETsnYdKp4H+3gh0YekYqXugJVMP2j0XlHMqJNEPeB9UJ
	LHI0idRUzJi9evbMMZh9bAEBximafFb0IvtkgutMmzj6NeynvNlKW9Si69aDKA/0GU3mz1iqfud
	MMIWQdyzdCZN8M9JRhnDJtcetSt3Zro7WqUR2FwCf0d47uuGA6jarxG7OBpQIzO7QT48qbVJXV8
	zXDQkMEeOGdFQ2TLCsHKGd7c8XtIv0cXdVLKL2FE+PaCms1sU74aecUWfFz2/7nTJj1BEt8LM1W
	Y1NvgE36MTay8vmuidcGaJoZbR9PSW4wllTvUVHJ4uY9y6xlw2UuX/Jg78YKgMlAPrynlOm0abt
	XkZRkoRxPiasxksMNs0upPM/ExTdv6Jf/kHbMC5RgO6w8=
X-Received: by 2002:a17:90a:d2cf:b0:3ab:2737:3395 with SMTP id 98e67ed59e1d1-3b41cafd604mr35882336a91.42.1796187685357;
        Tue, 01 Dec 2026 21:01:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062a77f5sm25532460a91.6.2026.12.01.21.01.24
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210a12765eso224273976d6.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187684; x=1796792484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EF78F4Xell+Lj6rAUZLsyJmF0T143g7wxfgwBJ1I1U0=;
        b=Jh3F9+rJfIMgF7XHrbMJumpUpqziPx4APVHQaqd8bTqb7WL02mfq3XfcMz9o83ZNX+
         GPns/ILetk+XHxxzvrwGHn9MGTDRvLqH+ewIGM6AR4/1gRtVEtXrvEmpX1a9LDzjHCwr
         NaNGY/HovmYwDanuB7M/QwHhh1TzGdeNi6y5U=
X-Forwarded-Encrypted: i=1; AL+hErFy/Hs1FIT4rTPMBo1B5SXUUT6BpvTEczQPh2LVnX23q9GOah+q5h4lAg1NgI0DrqzicljijYg8lfWO@vger.kernel.org
X-Received: by 2002:a05:6214:85c4:20b0:921:1c48:d6b0 with SMTP id 6a1803df08f44-92134b13890mr526439056d6.31.1796187683880;
        Tue, 01 Dec 2026 21:01:23 -0800 (PST)
X-Received: by 2002:a05:6214:85c4:20b0:921:1c48:d6b0 with SMTP id 6a1803df08f44-92134b13890mr526438796d6.31.1796187683263;
        Tue, 01 Dec 2026 21:01:23 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm185529886d6.42.2026.12.01.21.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:22 -0800 (PST)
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
Subject: Re: [PATCH v3 17/22] ARM: dts: BCM5301X: WXR-1900DHP: specify switch
Date: Tue,  1 Dec 2026 21:01:20 -0800
Message-ID: <20261202050120.4063837-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-18-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-18-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:57 -0800, Rosen Penev <rosenp@gmail.com> wrote:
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
