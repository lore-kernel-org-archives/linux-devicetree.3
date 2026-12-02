Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187702;
	b=Cse/eM//OT1yJyvmUM2gw1+gJ3GI/2gtj1cYDm8sr6aiGIu7biZz1rTmTwcvAAfaUX0n
	 7j/CsV5WYEDHKdbCx9AMCZQ3FfG9KvJyi5wfL8a6jGVS4vUXEGZFa1Da7zqKiWVYxiTrH
	 SCtvjP9CcBojYav2IsbeM7CBFfzewEzK3k4lflPW9ggJWfXcfK6EJ4cfuFAIxtXH/Fbqh
	 kHGIbCfMOXS4WafddLg60sxjdF6nM37HZpFh6zFd2MdR7kLoWn2MUWD4XtHGSPDFVPsBj
	 xNFhDuDOeN6QTdVJFYPhfDpijYgji+q0AlBVdSQgk3eHdjGqlxVDuSe9ButpjVSl1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187702;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=y1j8+RTW/jnnxEuFtySEpAVNBlM9qtolFszsFDM/o1s=;
	b=uQjLQMWZA4R5vIWy1l8Kt7Wq5HKUrYEFea9eP3dO7x7AglqRynISdoAoNP+Knzqhpqdx
	 1e1+Yc/1qJRuGxNx5X4NJrkLxVHNS8sBteNUg6dBHMgYXFcNpyRVis5bKLDjSxZzlg+0l
	 L5TQd6pwJciG5zK3ST2jZsBdlwh8rxO5U1gQLgmiTqswdjswRrtE44IG299xx+/amUyIo
	 oBzkTjI8CarBvc4m1wBA1mCSj+y91HbMxLs9lf4IPue18GBtWU5v3DAa23Ah0Dec5sB5i
	 8wCHJfXFjhhJEeTG/VUSqXD1P3FNeUmRvzT3svrJHb4DPPLsPggbWm+VKVUJWqSS+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UiLOHq18;
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DEF606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DEF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UiLOHq18
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-71ad047710aso7956927eaf.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187700; x=1796792500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1j8+RTW/jnnxEuFtySEpAVNBlM9qtolFszsFDM/o1s=;
        b=S7Z/pVX7EMwPdK1crk6NPIdCIzFRAb0tFu5pBCzWRVFdzMO7VMor4kwjg0D1ng79Oq
         fRDmhRDKEGNgWKgqzkG+X28XZ/vSHiH74PEoJC5r2EEBx5i7V31y+tuRy7V90d+FWAdm
         9Dl6xxB2Kx2hHuXyd8lfjOmwU+gLwKO1W/k/J61LiXxAq5BpNhTn1PaEoB7wXGCvG7IV
         M/nQ3teJoIH2putQBZLydPmcEVQB4ZsKQH1gXzVDLmIuUaSLUOu16BynwqHuOpGcXyHS
         6XSZKdRdQ/5rbwstsfL+CYLnjIAFJZ/EpKPc35gKmJfl6mX6VFZsvt2x8v3uQ8d4GgBC
         PNHA==
X-Forwarded-Encrypted: i=1; AL+hErEX4EM+w65ML8mZXfHLWuxVo2MzduzkgYMkIqHLqP/P2yW7OQzsnSW5IWptGUpZpJp1zt+HKIk0cIbj@vger.kernel.org
X-Gm-Message-State: APuU4Z+HH/6TroAg7jqHaUjO4fmYgCyw8qEdoQdXPs8v8jrNjt1D9JS5
	n6KdjWKS6Y60FB5VDQrE+AAZZHvrgQmGQvYFkBumd7wT/RwXco6MULHZWJYLSDDuqNO06eZtU4T
	t20zY/HhLHzjG/KCu8Wse6qkJwumP6bDUTyLRNnwLbpXNe3w9fNOdbjDyTRsKLyUWFRQg/YGjCk
	pMfP2NLAiannfEftCqnxO9b3wHgF2cRPiGYrt9JctG2dVIhvJIna+x25Mpr6I6WkJGZuFoYPbfM
	1/EKjCVcpzbbeaGFcLZWg==
X-Gm-Gg: AZFdTZcPT7LesvgO/PIUJeZjySF9lXD/58owV08ckIN1/UctAPCemSEKpFpXyQZQfUx
	TWt4Dpa97XB44PGq1/97eB7szxzHEwXL4fLqD7E1KAHGw6GmJ9zR3EdBjlpN2RxV+vWD8QtIA3k
	62PnUKw9N0TLWhzVJo9D0OEAAMVPWJIMz9ZqKUM4xfhel0wxoUjiK7pa6+TjKuXhV/gLXtRuDai
	FQHulDECdslPJNJdOyvO+MxznJhfOSiPU9fra57Eg+nLPnQfZwOB+yHMlTrRFSDMjx7zUXUsIee
	ifQLJUGzmJ+M0dwMeUtteJv9SQupTyXd9fkNwWX+0PKaSlmGxqBA94mVTSRmr4SvD9eAOmQhf+E
	cHtdiURfLUEQMvEaBwKw27wAmb7oaQ/mDuXA9TPTornOtgtSkI890IXH/Nu+gn6dV/UxQe1pvpP
	H0SZT/1kwHJZwr058DqKc7ch1XlQXpJS4QYdhsXPou
X-Received: by 2002:a05:6820:1343:b0:715:2954:68e4 with SMTP id 006d021491bc7-71b395d474emr32498461eaf.76.1796187700447;
        Tue, 01 Dec 2026 21:01:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8636bd48689sm113594a34.16.2026.12.01.21.01.39
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92106c98714so236499256d6.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187698; x=1796792498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1j8+RTW/jnnxEuFtySEpAVNBlM9qtolFszsFDM/o1s=;
        b=UiLOHq18aUR6ttLHE/ut7+NP27muK7oWMMHRbBgnL+QtQevOCo7LN2Y6JybvbKfxc6
         ET6ioTQKySvSHa6oZw5gVi1Cr6zhm0OTBPaHVl5+bdDd1ipwOw67OTVm96w9vsvz3mCS
         U7F+jgAt644HMPQD8rsfd0r46mFXP5E12TSV4=
X-Forwarded-Encrypted: i=1; AL+hErFACV/DRq5lJq6yM0SPOgWt/DVDRclICTl9BKMLwS6Y4IrQAX6aNPf0CWla0+haw8yw1Q5a3XOCaRqg@vger.kernel.org
X-Received: by 2002:a05:620a:628b:b0:948:e2fb:8ffd with SMTP id af79cd13be357-949bac7fb13mr6480878685a.75.1796187698609;
        Tue, 01 Dec 2026 21:01:38 -0800 (PST)
X-Received: by 2002:a05:620a:628b:b0:948:e2fb:8ffd with SMTP id af79cd13be357-949bac7fb13mr6480874685a.75.1796187698039;
        Tue, 01 Dec 2026 21:01:38 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm3010442585a.10.2026.12.01.21.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:37 -0800 (PST)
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
Subject: Re: [PATCH v3 21/22] ARM: dts: BCM5301X: use gmac2 as the CPU port
Date: Tue,  1 Dec 2026 21:01:35 -0800
Message-ID: <20261202050135.4064201-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-22-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-22-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:26:01 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Port 8 is the switch's IMP port and connects to gmac2, which is present
> on all Northstar SoCs. Several boards with a single CPU port use port 5
> (gmac0) or port 7 (gmac1) instead. Switch them to port 8 and assign the
> nvram MAC address to gmac2:
> 
> - AC87U: the MAC address is assigned to gmac0, but port 5 is disabled
>   and port 7 (gmac1) is the CPU port, so the interface that carries the
>   traffic never gets it.
> - SR400AC, Luxul, R6250 and Meraki MR26/MR32: port 5 is the CPU port.
>   R6250 had no nvram node, so add one. gmac0 got et0macaddr through the
>   SPROM fallback, which gmac2 (et2macaddr) would not.
> 
> The Meraki port 5 fixed-link only repeated the bcm-ns.dtsi default, and
> bcm-ns.dtsi already describes the port 8 fixed-link and links port 8 to
> gmac2, so drop it.
> 
> Boards that use several CPU ports, and boards whose MAC address is only
> known from the SPROM fallback (Buffalo WZR-600DHP2/WZR-1166DHP/
> WZR-1166DHP2, BCM953012ER), are left unchanged.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
