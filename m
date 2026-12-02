Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187640;
	b=JLWwxHtjt0NJT6Vwz/L/wmD/OkeLRSD3HHX6K3dbEiQQ+BP8yxsTebJndTPpNeelqZd2
	 9xxIv39wG2HgHQ98ZU2T+QOxpOtMBcITHdloFhcFGfyz6/o0Df+/QEXkhSBEnOrBvgwwQ
	 C+FVq4QuB1mfU6miMU1RD+9L7gzP9Mj7/u9WJ9bPokDMPR1cl8fZbGNudXd/6LpPdWox+
	 4pZQFZn7quPx7njJYefZ/hgfat4QsHdch8/q5eL8jWwLzV7C4UthY1/tlJc0Bip7GNcu4
	 unajY2H7NXG+yFuyY/ou4CYOwn9tBnJ0DvXDX9RCR2FVfg3O/YG/4ui1r/RqaW9jaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187640;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=BT2gHluFEoN99ZlEROU+hTSpcnmyfsbQu+UZ57OgY78=;
	b=ibzUP4T8T6abTHQFcn3dLtNBThQOxY3iuehHzF/Vd7vi4pZkcCKDe01rRLlZoSQ6ZRI5
	 6tcLULrdhpwPRdf/9mhYXvExKX44rJnE8qfjl1rRbXQddEpuC6UJcZtNebi8LsYdLNkE0
	 DP1MD+TOIwmVf0YjVa4Kl5efja3pLHu9t8DcHBApvMlvU0wn5ABkgfXcYxle9dEQ1ScST
	 MK3SUUcIlWfJWCIm3Dv4KTH9BJgPBT4oDHV8J4j6Uc5IyoHUX+4OTJAnAiYpbxhaecrq2
	 xA2PaGikrBiwGpNrWuZs0AooIHynip5azBvRno4tfEAr2T6fSeyX1ycYLA393rUpFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Akd1kr8g;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907ED606A329
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Akd1kr8g
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso5605622a91.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187640; x=1796792440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BT2gHluFEoN99ZlEROU+hTSpcnmyfsbQu+UZ57OgY78=;
        b=J0wNqJWzomDW9Ech+vc27DyIhH/VXee0JsHeyaPwwkkkpppzeEdPXZqzMdyp+t/7mC
         OeeY6Jbu7Hzp+4gpfygJ6Y8g/9cigAhZqrplqhRXP4rskifIacGyRMuVBImg6LnVh5yo
         m7iATIi+U77O5e3R30xvJMN1s0OACaWezRfBHzXrJK6TbGztvQF6Nr5fSih/xr8YoGai
         LjhH2G6rMulkRQfUyPJlSSF2+ABYA254ThMb+KpmF7m4ZqfqCo4YKIab3zOnMB65l2Da
         Tx99DWOskqDlcgzahg5f8acwD4QDTkRMyrci83h8nJmr7ZwLEqlLGclLeuFdIzKXaaKP
         B7ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFn3ff0fOjv8cd1CpaTQ/WnSz5Nw2pzoS9PFWmo3CP4rorxkPeA8D0rbOE0kgMXFiGSPshoiWPsWO/X@vger.kernel.org
X-Gm-Message-State: APuU4Z/WESx8WW3Z81QtuX804R00depZtnNmhmTDs9+43vxzysw2faSn
	HYBJBkm/JB9tSfRzV0hwM2L7ymNVADbUk2vT9H9S86wusthI2bMIKUwV4HwpfdW37FmxHemTGJb
	ULdPT8lgxbzkRnlaLH0UfrNRojXSXDAMgNVU7usfmd570idzvXAzpM0dWsHnJZWqD2nFBIObz5P
	EkcMabfArk0IvENdHsOeAD4jfxvyJEDxY1Tl5fMr3Ff1gy+x9TmdThX00aXPcE4xdA50OuTkctC
	BxVW+P+AW1g5avKgtR9wQ==
X-Gm-Gg: AZFdTZck75EH9EqR3SXdKXpam/Qn5/hEdvMfhFjD3xOu91jLywxCBPQyBWcoxQu9HqL
	HT1RVslQVB92snxTltDMTPpYz1FOc12xA6ytU36CU/kMpNlBkml4r/jWIAYS+HntiO0gL6LfLzx
	0U7NjGdqZnZnInTAlp2pvQ/gIkC+UxRJog+CUJCI/SyhcjvumWC3Ar2VW7/Az6pI/4f4StiHNHs
	zJkIrckEuO8cgnyPuZklk+JF6dWx6Sz6oJPwX/jRosjczOx3t+5miqf/uCR9dHIQEjsFmMZ/nQ4
	jdRetNfrwdu0ohg8sHE42+djDIVZL0/TrKqXgwSdnh0SYMnuQ29usPuq4uM4LpEMnsUQZvsePVr
	MpHgNxK3wVHBR05Y2WHYB/y5h9trnHDmRxGLDP9e1bg6kkftclCNjnjZi9sHM/tVhFhxYX1iFWi
	Q49YR2p+IR1lCrbffqJ/cGHX2VGC0mTkXXPGkZ0A9hFtQ=
X-Received: by 2002:a17:90b:5109:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b41c953f98mr42046407a91.49.1796187639530;
        Tue, 01 Dec 2026 21:00:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffe5f2csm10632419a91.2.2026.12.01.21.00.39
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so1661417385a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187638; x=1796792438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT2gHluFEoN99ZlEROU+hTSpcnmyfsbQu+UZ57OgY78=;
        b=Akd1kr8gNl/S8eWIEa5P80ywF7IJzf9wR8v/NDqAGepi1MHBfyO+j9a7AiGFA19tAT
         /Iy3G3iYLPkFmho7Adpj6A7PNnnh52Jgw+a0yeDSGxg37KECoN/YdyYn5J5c/MRXgu96
         jNE/SbOw6KQcWiNz7ibQmOdhLd/JiCwfpJHfc=
X-Forwarded-Encrypted: i=1; AL+hErGo1nbXwttjDiOZCn9ramYN0NRqCCLQmVuCrhoh9oDV3OmE7xxAKC6bn6VrfPSFWn4LAQRF55PMtE4n@vger.kernel.org
X-Received: by 2002:a05:620a:bd3:b0:93c:6417:f9c8 with SMTP id af79cd13be357-949ba9b3e00mr7548316585a.29.1796187638388;
        Tue, 01 Dec 2026 21:00:38 -0800 (PST)
X-Received: by 2002:a05:620a:bd3:b0:93c:6417:f9c8 with SMTP id af79cd13be357-949ba9b3e00mr7548311585a.29.1796187637970;
        Tue, 01 Dec 2026 21:00:37 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a55f9f41csm341909885a.1.2026.12.01.21.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:37 -0800 (PST)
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
Subject: Re: [PATCH v3 05/22] ARM: dts: BCM5301X: EA6300: set gmac2 MAC address from nvram
Date: Tue,  1 Dec 2026 21:00:35 -0800
Message-ID: <20261202050035.4062731-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-6-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-6-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:45 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Describe the et0macaddr nvram cell and assign it to gmac2, so the MAC
> address doesn't have to be set from userspace.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
